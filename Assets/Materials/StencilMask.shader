Shader "Custom/StencilMask"
{
    SubShader
    {
        Tags { "RenderType" = "Opaque" }
        LOD 100
        
        ZWrite Off      
        ColorMask 0     
        Cull Off        
        
        Pass
        {
            Stencil {
                Ref 1         
                Comp Always   
                Pass Replace   
            }
            
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"
            
            struct appdata
            {
                float4 vertex : POSITION;
            };
            
            struct v2f
            {
                float4 vertex : SV_POSITION;
            };
            
            v2f vert(appdata v)
            {
                v2f o;
                o.vertex = UnityObjectToClipPos(v.vertex);
                return o;
            }
            
            fixed4 frag(v2f i) : SV_Target
            {
                return fixed4(0.0, 0.0, 0.0, 0.0);
            }
            ENDCG
        }
    }
}