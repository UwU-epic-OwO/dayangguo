Includes = {
	"cw/terrain.fxh"
	"cw/shadow.fxh"
	"jomini/jomini_water_pdxmesh.fxh"
	"jomini/jomini_mapobject.fxh"
	"sharedconstants.fxh"
	"distance_fog.fxh"
	"coloroverlay.fxh"
	"harvest_condition_variables.fxh"
	"coloroverlay_naval_mission.fxh"
	"fog_of_war.fxh"
	"ssao_struct.fxh"
	"pdxwater_game.fxh"
	"lowspec_water.fxh"
}

RasterizerState RasterizerStateBorderLerp
{
	DepthBias = -200
	SlopeScaleDepthBias = -1
}

DepthStencilState DepthStencilStateBorderLerp
{
	DepthWriteEnable = no
}

PixelShader =
{
	TextureSampler FlatmapTexture
	{
		Ref = Flatmap
		MagFilter = "Linear"
		MinFilter = "Linear"
		MipFilter = "Linear"
		SampleModeU = "Wrap"
		SampleModeV = "Clamp"
	}
	TextureSampler ShadowMap
	{
		Ref = PdxShadowmap
		MagFilter = "Linear"
		MinFilter = "Linear"
		MipFilter = "Linear"
		SampleModeU = "Clamp"
		SampleModeV = "Clamp"
		CompareFunction = less_equal
		SamplerType = "Compare"
	}

	Code
	[[
		SWaterParameters SetWaterParameters( VS_OUTPUT_WATER Input )
		{
			float2 HeightmapCoordinate = Input.WorldSpacePos.xz;
			#ifdef JOMINIWATER_BORDER_LERP
				HeightmapCoordinate.x -= JOMINIWATER_MapSize.x;
			#endif
			float Height = GetHeightMultisample( HeightmapCoordinate, 0.65 );
			float Depth = Input.WorldSpacePos.y - Height;

			SWaterParameters Params;
			Params._ScreenSpacePos = Input.Position;
			Params._WorldSpacePos = Input.WorldSpacePos;
			Params._WorldUV = Input.UV01;
			Params._Depth = Depth;
			Params._NoiseScale = 0.05f;
			Params._WaveSpeedScale = 1.0f;
			Params._WaveNoiseFlattenMult = 1.0f;

			#if !defined( WATER_UI )
				Params._FlowNormal = CalcFlowGame( FlowMapTexture, FlowNormalTexture, Params._WorldUV, Params._WorldSpacePos.xz, Params._FlowFoamMask );
			#else
				SWaterMeshShaderData UserData;
				UserData = GetWaterMeshShaderData( Input.InstanceIndex );
				Params._FlowNormal = CalcUiFlowGame( FlowNormalTexture, FlowNormalTexture, Params._FlowFoamMask, Params._WorldSpacePos, UserData._ShipSpeed );
			#endif


			return Params;
		}
	]]

	MainCode GameWaterPixelShader
	{
		Input = "VS_OUTPUT_WATER"
		Output = "PS_COLOR_SSAO"
		Code
		[[
			PDX_MAIN
			{
				// These meshes only cover three disjoint catchments. No extra texture slot.
                float YLX = Input.WorldSpacePos.x;
                float2 YLPoint = YLX > 7055.0 ? float2(8108.5, 0.5) :
                    ( YLX > 6970.0 ? float2(8112.5, 0.5) : float2(8116.5, 0.5) );
                float2 YLIndex = PdxTex2DLod0( ProvinceColorIndirectionTexture, YLPoint / _ProvinceMapSize ).rg;
                int YLId = YLIndex.x * 255.0 + YLIndex.y * 255.0 * 256.0;
                float4 YLData = PdxReadBuffer4( HarvestConditionProvinceDataBuffer, YLId );
                clip( 0.1 - abs( YLData.r - 2.0 ) );
                PS_COLOR_SSAO Out;
				float4 Water = float4( 0.0f, 0.0f, 1.0f, 1.0f );

				#if defined( LOW_QUALITY_SHADERS )
					Water = CalcWaterLowSpec( Input );
				#else
					SWaterParameters Params = SetWaterParameters( Input );
					#if defined( POND )
						Water = GameCalcWaterPond( Params );
					#elif defined( WATER_UI )
						Water = GameCalcWaterUi( Params, Input.InstanceIndex );
					#else
						Water = GameCalcWater( Params );
					#endif
				#endif

				#ifdef CANAL
					Water.a = 1.0f;
				#endif
				clip( Water.a - 0.001f );
				float2 ProvinceCoords = Input.WorldSpacePos.xz / _ProvinceMapSize;

				// Simple shadows
				#ifndef LOW_QUALITY_SHADERS
					float4 ShadowProj = mul( ShadowMapTextureMatrix, float4( Input.WorldSpacePos, 1.0 ) );
					float ShadowTerm = CalculateShadow( ShadowProj, ShadowMap );
					Water.rgb = Water.rgb * saturate( ShadowTerm + _WaterShadowMultiplier );
				#endif

				// Fog
				Water.rgb = ApplyFogOfWar( Water.rgb, Input.WorldSpacePos, 0.4 );
				Water.rgb = GameApplyDistanceFog( Water.rgb, Input.WorldSpacePos );

				// Flatmap texture and style
				#if !defined ( POND ) && !defined( GUI_SHADER )
					if( _FlatmapLerp > 0.0f )
					{
						float3 Flatmap = PdxTex2D( FlatmapTexture, Input.UV01 ).rgb;
						Flatmap = ApplyDynamicFlatmap( Flatmap, ProvinceCoords, Input.WorldSpacePos.xz );
						Water.rgb = lerp( Water.rgb, Flatmap, _FlatmapLerp );
					}
				#endif

				// Naval mission overlay, weighted so it hands over to the terrain pass on the flatmap
				#if !defined( POND ) && !defined( GUI_SHADER )
					if ( _EnableMapNavalMission == true )
					{
						ApplyNavalMissionOverlay( Water.rgb, ProvinceCoords, Input.WorldSpacePos.xz * _WorldSpaceToTerrain0To1, 1.0 - _FlatmapLerp );
					}
				#endif

				// Output
				Out.Color = Water;

				// Process to mask out SSAO where water become opaque, using SSAO color
				Out.SSAOColor = float4( 1.0f, 1.0f, 1.0f, Water.a );

				return Out;
			}
		]]
	}
}

RasterizerState RasterizerState
{
	DepthBias = 0
	SlopeScaleDepthBias = 0
}

Effect day_yl_full
{
	VertexShader = "VS_jomini_water_mesh"
	PixelShader = "GameWaterPixelShader"

	Defines = { "LAKE" }
}
Effect day_yl_full_mapobject
{
	VertexShader = "VS_jomini_water_mapobject"
	PixelShader = "GameWaterPixelShader"

	Defines = { "LAKE" }
}
