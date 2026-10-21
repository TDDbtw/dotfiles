// ~/.config/hypr/shaders/vibrance.frag
// Enhanced color vibrance shader for Hyprland
// Increases color saturation while preserving skin tones and natural appearance

precision mediump float;
varying vec2 v_texcoord;
uniform sampler2D tex;

const float vibrance = 0.15; // Vibrance level (0.0 to 0.3 recommended)
const float saturationBalance = 0.12; // Controls balance between RGB channels
const vec3 lumCoeff = vec3(0.2126, 0.7152, 0.0722); // Standard luminance coefficients

vec3 adjustVibrance(vec3 color, float vibrance) {
    float lum = dot(color, lumCoeff);
    float maxColor = max(color.r, max(color.g, color.b));
    float minColor = min(color.r, min(color.g, color.b));
    float colorSat = maxColor - minColor;
    
    // Apply vibrance, preserving luminance and skin tones
    vec3 result = mix(
        vec3(lum),
        color,
        1.0 + (vibrance * (1.0 - (sign(vibrance) * colorSat)))
    );
    
    // Fine-tune individual channels for better balance
    float rAdjust = (result.r - lum) * saturationBalance + lum;
    float gAdjust = (result.g - lum) * saturationBalance + lum;
    float bAdjust = (result.b - lum) * saturationBalance + lum;
    
    // Protect skin tones from over-saturation
    float skinDetect = (color.r > 0.6 && color.g > 0.4 && color.g < 0.7 && color.b < 0.5) ? 0.5 : 1.0;
    
    return mix(color, vec3(rAdjust, gAdjust, bAdjust), skinDetect);
}

void main() {
    vec4 texColor = texture2D(tex, v_texcoord);
    vec3 adjusted = adjustVibrance(texColor.rgb, vibrance);
    gl_FragColor = vec4(adjusted, texColor.a);
}
