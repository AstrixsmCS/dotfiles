#version 320 es

precision highp float;
precision highp int;

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;

// Enable for animated noise and flickering.
#define ANIMATED 0

#if ANIMATED
uniform float time;
#endif

// ============================================================
// Configuration
// ============================================================

// Phosphor colors
const vec3 PHOSPHOR_COLOR = vec3(0.30, 1.00, 0.18);
const vec3 GLOW_COLOR     = vec3(0.08, 0.85, 0.04);
const vec3 BLACK_COLOR    = vec3(0.003, 0.012, 0.003);

// Color correction
const float BRIGHTNESS = 1.20;
const float CONTRAST   = 1.15;
const float GAMMA      = 0.90;
const float BLACK_LEVEL = 0.005;

// Screen geometry
const float CURVATURE     = 0.055;
const float CORNER_RADIUS = 0.045;
const float EDGE_SOFTNESS = 0.006;

// Scanlines
const float SCANLINE_STRENGTH = 0.18;
const float SCANLINE_SIZE     = 3.0;

// Phosphor mask
const float MASK_STRENGTH = 0.08;
const float MASK_SIZE     = 3.0;

// Bloom
const float BLOOM_STRENGTH  = 0.35;
const float BLOOM_RADIUS    = 2.5;
const float BLOOM_THRESHOLD = 0.35;

// Horizontal phosphor trails
const float TRAIL_STRENGTH = 0.08;
const float TRAIL_LENGTH   = 5.0;

// Vignette
const float VIGNETTE_STRENGTH = 0.40;
const float VIGNETTE_RADIUS   = 0.45;
const float VIGNETTE_SOFTNESS = 0.65;

// Noise
const float NOISE_STRENGTH = 0.025;
const float NOISE_SIZE     = 1.0;

// Animated effects
const float FLICKER_STRENGTH = 0.015;
const float FLICKER_SPEED    = 12.0;
const float ROLLING_STRENGTH = 0.035;
const float ROLLING_SPEED    = 0.15;

const float PI = 3.14159265359;
const float TAU = PI * 2.0;

// ============================================================
// Utility
// ============================================================

float random(vec2 p)
{
    vec3 p3 = fract(vec3(p.xyx) * 0.1031);

    p3 += dot(p3, p3.yzx + 33.33);

    return fract((p3.x + p3.y) * p3.z);
}

float luminance(vec3 color)
{
    return dot(color, vec3(0.2126, 0.7152, 0.0722));
}

float getTime()
{
#if ANIMATED
    return time;
#else
    return 0.0;
#endif
}

float sampleLuminance(vec2 uv)
{
    return luminance(
        texture(tex, clamp(uv, 0.0, 1.0)).rgb
    );
}

// ============================================================
// CRT Geometry
// ============================================================

vec2 curveScreen(vec2 uv)
{
    vec2 p = uv * 2.0 - 1.0;

    vec2 offset = p.yx * p.yx;

    p += p * offset * CURVATURE;

    return p * 0.5 + 0.5;
}

float screenMask(vec2 uv)
{
    vec2 p = abs(uv - 0.5);

    vec2 q = p - vec2(0.5 - CORNER_RADIUS);

    float distance =
        length(max(q, vec2(0.0))) +
        min(max(q.x, q.y), 0.0) -
        CORNER_RADIUS;

    return 1.0 - smoothstep(
        -EDGE_SOFTNESS,
        0.0,
        distance
    );
}

// ============================================================
// Color Correction
// ============================================================

float correctLuminance(float value)
{
    value = max(value - BLACK_LEVEL, 0.0);

    value = (value - 0.5) * CONTRAST + 0.5;

    value = pow(max(value, 0.0), GAMMA);

    return max(value * BRIGHTNESS, 0.0);
}

vec3 phosphorColor(float value)
{
    vec3 color = PHOSPHOR_COLOR * value;

    return color + BLACK_COLOR;
}

// ============================================================
// Phosphor Bloom
// ============================================================

float bloomSample(vec2 uv)
{
    float value = sampleLuminance(uv);

    return max(value - BLOOM_THRESHOLD, 0.0);
}

float phosphorBloom(vec2 uv, vec2 pixel)
{
    vec2 offset = pixel * BLOOM_RADIUS;

    float bloom = 0.0;

    // Horizontal samples
    bloom += bloomSample(
        uv + vec2(offset.x, 0.0)
    ) * 0.15;

    bloom += bloomSample(
        uv - vec2(offset.x, 0.0)
    ) * 0.15;

    // Vertical samples
    bloom += bloomSample(
        uv + vec2(0.0, offset.y)
    ) * 0.15;

    bloom += bloomSample(
        uv - vec2(0.0, offset.y)
    ) * 0.15;

    // Diagonal samples
    bloom += bloomSample(
        uv + offset
    ) * 0.10;

    bloom += bloomSample(
        uv - offset
    ) * 0.10;

    bloom += bloomSample(
        uv + vec2(offset.x, -offset.y)
    ) * 0.10;

    bloom += bloomSample(
        uv + vec2(-offset.x, offset.y)
    ) * 0.10;

    return bloom * BLOOM_STRENGTH;
}

// ============================================================
// Phosphor Trails
// ============================================================

float phosphorTrail(vec2 uv, vec2 pixel)
{
    float trail = 0.0;

    for (int i = 1; i <= 4; ++i)
    {
        float distance = float(i) / 4.0;

        vec2 offset = vec2(
            pixel.x * TRAIL_LENGTH * distance,
            0.0
        );

        float weight = exp(-distance * 3.0);

        trail += sampleLuminance(
            uv - offset
        ) * weight;
    }

    return trail * TRAIL_STRENGTH;
}

// ============================================================
// Scanlines
// ============================================================

float scanlines(vec2 uv, vec2 resolution)
{
    float row = uv.y * resolution.y;

    float wave = 0.5 + 0.5 * cos(
        row * TAU / SCANLINE_SIZE
    );

    return 1.0 - wave * SCANLINE_STRENGTH;
}

// ============================================================
// Phosphor Mask
// ============================================================

float phosphorMask(vec2 uv, vec2 resolution)
{
    float column = uv.x * resolution.x;

    float mask = 0.5 + 0.5 * cos(
        column * TAU / MASK_SIZE
    );

    return 1.0 - mask * MASK_STRENGTH;
}

// ============================================================
// Vignette
// ============================================================

float vignette(vec2 uv)
{
    vec2 p = (uv - 0.5) * 2.0;

    float distance = length(p);

    float edge = smoothstep(
        VIGNETTE_RADIUS,
        VIGNETTE_RADIUS + VIGNETTE_SOFTNESS,
        distance
    );

    return 1.0 - edge * VIGNETTE_STRENGTH;
}

// ============================================================
// Screen Noise
// ============================================================

float screenNoise(vec2 uv, vec2 resolution)
{
    vec2 coordinate = floor(
        uv * resolution / NOISE_SIZE
    );

#if ANIMATED
    coordinate += floor(getTime() * 30.0);
#endif

    return (random(coordinate) - 0.5)
        * NOISE_STRENGTH;
}

// ============================================================
// CRT Flickering
// ============================================================

float flicker()
{
#if ANIMATED
    float t = getTime();

    float wave =
        sin(t * FLICKER_SPEED) * 0.6 +
        sin(t * FLICKER_SPEED * 2.37) * 0.4;

    return 1.0 + wave * FLICKER_STRENGTH;
#else
    return 1.0;
#endif
}

// ============================================================
// Rolling Scan Band
// ============================================================

float rollingBand(vec2 uv)
{
#if ANIMATED
    float position = fract(
        uv.y - getTime() * ROLLING_SPEED
    );

    float band = exp(
        -pow((position - 0.5) * 8.0, 2.0)
    );

    return 1.0 - band * ROLLING_STRENGTH;
#else
    return 1.0;
#endif
}

// ============================================================
// Main
// ============================================================

void main()
{
    vec2 resolution = vec2(textureSize(tex, 0));
    vec2 pixel = 1.0 / resolution;

    // Apply CRT curvature.
    vec2 uv = curveScreen(v_texcoord);

    // Prevent sampling outside the screen.
    if (any(lessThan(uv, vec2(0.0))) ||
        any(greaterThan(uv, vec2(1.0))))
    {
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
        return;
    }

    // Sample the desktop.
    vec3 source = texture(tex, uv).rgb;

    // Convert to monochrome phosphor.
    float value = luminance(source);

    value = correctLuminance(value);

    vec3 color = phosphorColor(value);

    // Add local phosphor glow.
    float bloom = phosphorBloom(uv, pixel);

    color += GLOW_COLOR * bloom;

    // Simulate horizontal phosphor smearing.
    float trail = phosphorTrail(uv, pixel);

    color += PHOSPHOR_COLOR * trail;

    // Apply CRT display characteristics.
    color *= scanlines(uv, resolution);
    color *= phosphorMask(uv, resolution);

    // Add noise without introducing non-green pixels.
    color += PHOSPHOR_COLOR *
        screenNoise(uv, resolution);

    // Apply optional animated effects.
    color *= flicker();
    color *= rollingBand(uv);

    // Darken the edges of the screen.
    color *= vignette(uv);

    // Apply rounded screen corners.
    color *= screenMask(uv);

    fragColor = vec4(
        clamp(color, 0.0, 1.0),
        1.0
    );
}