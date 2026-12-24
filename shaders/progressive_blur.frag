#version 460 core

#include <flutter/runtime_effect.glsl>

precision highp float;

uniform vec2 uSize;
uniform vec2 uDirection;   // (1,0) = horizontal, (0,1) = vertical
uniform float uMaxSigma;   // blur strength at the very bottom
uniform float uBlurHeight; // height of the blur zone
uniform float uFade;       // fade for text, 0 to 1
uniform vec3 uFadeColor;
uniform sampler2D uTexture;

out vec4 fragColor;

void main() {
  vec2 pos = FlutterFragCoord().xy;
  vec2 uv = pos / uSize;

  // 0 at the top of the blur zone, 1 at the bottom edge
  float t = clamp((pos.y - (uSize.y - uBlurHeight)) / uBlurHeight, 0.0, 1.0);
  float sigma = uMaxSigma * pow(t, 1.6);

  if (sigma < 0.1) {
    fragColor = texture(uTexture, uv);
    return;
  }

  float spacing = sigma * 3.0 / 32.0;
  vec4 color = vec4(0.0);
  float total = 0.0;

  for (int i = -32; i <= 32; i++) {
    float x = float(i) * spacing;
    float w = exp(-0.5 * x * x / (sigma * sigma));
    vec2 p = clamp(uv + uDirection * x / uSize, 0.0, 1.0);
    color += texture(uTexture, p) * w;
    total += w;
  }

  vec4 result = color / total;

  // Fade only black/grey/white areas (text). Colored blocks keep their color.
  float high = max(result.r, max(result.g, result.b));
  float low = min(result.r, min(result.g, result.b));
  float saturation = (high - low) / max(high, 0.001);
  float grey = 1.0 - smoothstep(0.05, 0.2, saturation);
  float amount = uFade * grey * clamp((t - 0.4) / 0.6, 0.0, 1.0);

  fragColor = vec4(mix(result.rgb, uFadeColor * result.a, amount), result.a);
}
