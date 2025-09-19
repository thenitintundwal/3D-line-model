precision mediump float;

attribute vec3 position;
attribute float size;
attribute vec3 color;
varying vec3 vColor;

void main() {
  vColor = color;
  vec4 mvPosition = modelViewMatrix * vec4(position, 1.0);
  gl_PointSize = size * (300.0 / max(-mvPosition.z, 1.0));
  gl_Position = projectionMatrix * mvPosition;
}