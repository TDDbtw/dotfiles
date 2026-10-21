// ~/.config/hypr/shaders/blur.frag
// High-quality Gaussian blur shader for layer effects
// Provides smooth, optimized blur for UI elements

precision mediump float;
varying vec2 v_texcoord;
uniform sampler2D tex;
uniform vec2 resolution;

// Configurable parameters
const float blurRadius = 5.0;    // Blur radius (larger = more blur)
const float blurQuality = 2.0;   // Quality multiplier (higher = better quality but slower)
const float brightness = 1.0;    // Brightness adjustment after blur
const float contrast = 1.05;     // Contrast adjustment after blur

// Optimized two-pass Gaussian blur
vec4 gaussianBlur(sampler2D image, vec2 uv, vec2 resolution, float radius, float quality) {
    vec4 color = vec4(0.0);
    float weight_total = 0.0;
    
    // Calculate optimal sigma for given radius
    float sigma = radius / 2.0;
    float sigma_squared = sigma * sigma;
    
    // Sample count based on quality setting
    int samples = int(radius * quality);
    samples = max(1, min(samples, 15)); // Limit for performance reasons
    
    // Horizontal pass
    for (int x = -samples; x <= samples; x++) {
        float weight = exp(-(float(x) * float(x)) / (2.0 * sigma_squared));
        weight_total += weight;
        vec2 offset = vec2(float(x) / resolution.x, 0.0);
        color += texture2D(image, uv + offset) * weight;
    }
    color /= weight_total;
    
    vec4 blurredH = color;
    color = vec4(0.0);
    weight_total = 0.0;
    
    // Vertical pass
    for (int y = -samples; y <= samples; y++) {
        float weight = exp(-(float(y) * float(y)) / (2.0 * sigma_squared));
        weight_total += weight;
        vec2 offset = vec2(0.0, float(y) / resolution.y);
        color += texture2D(image, uv + offset) * weight;
    }
    color /= weight_total;
    
    // Blend horizontal and vertical passes for better quality
    return mix(blurredH, color, 0.5);
}

// Apply brightness and contrast adjustments
vec3 adjustBrightnessContrast(vec3 color, float brightness, float contrast) {
    color = color * brightness;
    color = (color - 0.5) * contrast + 0.5;
    return clamp(color, 0.0, 1.0);
}

void main() {
    // Apply blur
    vec4 blurred = gaussianBlur(tex, v_texcoord, resolution, blurRadius, blurQuality);
    
    // Apply brightness and contrast adjustments
    blurred.rgb = adjustBrightnessContrast(blurred.rgb, brightness, contrast);
    
    gl_FragColor = blurred;
}
