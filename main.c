#include "raylib.h"

int main(void) {
  InitWindow(800, 600, "Let's See");
  SetTargetFPS(60);

  while (!WindowShouldClose()) {
    BeginDrawing();

    ClearBackground(RAYWHITE);

    DrawText("Howdy", 100, 100, 20, GREEN);

    EndDrawing();
  }

  CloseWindow();

  return 0;
}
