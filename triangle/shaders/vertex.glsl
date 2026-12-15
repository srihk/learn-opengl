#version 330 core

layout(location = 0) in vec3 aPos;
layout(location = 1) in vec2 aTexCoord;

uniform vec4 ourColor;

uniform mat4 transform;

out vec4 VertColor;

out vec2 TexCoord;

void main() {
    gl_Position = transform * vec4(aPos.x, aPos.y, aPos.z, 1.0);
    VertColor = vec4(
            max(ourColor.y, aPos.x + 0.5),
            max(ourColor.y, aPos.y + 0.5),
            max(ourColor.y, max(-aPos.x - aPos.y, -0.5) + 0.5),
            1.0
        );
	TexCoord = aTexCoord;
}
