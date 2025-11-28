Shader "Custom/PortalDoor"
{
    Properties
    {
        _MainTex ("Texture", 2D) = "white" {}
        _Color ("Portal Color", Color) = (0, 0.5, 1, 0.5)
        _DistortionStrength ("Distortion", Range(0, 1)) = 0.1
        _Speed ("Animation Speed", Range(0, 5)) = 1
    }
    
    SubShader
    {
        Tags { "Queue"="Transparent" "RenderType"="Transparent" }
        
        Blend SrcAlpha OneMinusSrcAlpha
        ZWrite Off
        
        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"
            
            struct appdata
            {
                float4 vertex : POSITION;
                float2 uv : TEXCOORD0;
            };
            
            struct v2f
            {
                float2 uv : TEXCOORD0;
                float4 vertex : SV_POSITION;
            };
            
            sampler2D _MainTex;
            float4 _MainTex_ST;
            float4 _Color;
            float _DistortionStrength;
            float _Speed;
            
            v2f vert (appdata v)
            {
                v2f o;
                o.vertex = UnityObjectToClipPos(v.vertex);
                o.uv = TRANSFORM_TEX(v.uv, _MainTex);
                return o;
            }
            
            fixed4 frag (v2f i) : SV_Target
            {
                // Анімація хвиль
                float2 distortion = float2(
                    sin(i.uv.y * 10 + _Time.y * _Speed) * _DistortionStrength,
                    cos(i.uv.x * 10 + _Time.y * _Speed) * _DistortionStrength
                );
                
                float2 uv = i.uv + distortion;
                fixed4 col = tex2D(_MainTex, uv) * _Color;
                
                // Додаємо ефект "енергії" по краях
                float edge = 1.0 - length(i.uv - 0.5) * 2.0;
                col.a *= edge;
                
                return col;
            }
            ENDCG
        }
    }
}