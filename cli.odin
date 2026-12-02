/*
 *add screen width andheight automaticaly recognizable
 check for dead pixel 
 *
 * */


package pixelChecker

import "core:c"
import "core:fmt"
import rl "vendor:raylib"

SCREEN_WIDTH :: 1920
SCREEN_HEIGHT :: 1080

main ::proc(){
  // log()
  window()
  fmt.println("pixel checker by notchkxge")
  // fmt.println("made with odinlang + raylib")
}

window ::proc(){
  rl.InitWindow(1920, 1080, "pixelChecker")
  rl.SetTargetFPS(60)
    
    for !rl.WindowShouldClose(){
    rl.BeginDrawing()
    // rl.ClearBackground(rl.BLACK)
    // fps()
    r1:= rectangle()
    r1.color = loopColour()
    // rl.DrawText("pixel checker", 800, 440, 45, rl.WHITE)
    // rl.DrawText("by notchkxge", 860, 700, 29, rl.WHITE)

    rl.DrawRectangleV(r1.pos, r1.size, r1.color)
    // fmt.println("position: ",  r1.pos)
    // fmt.println("size : ",  r1.size)
    rl.EndDrawing()
    }
    rl.CloseWindow()
}

fps ::proc(){
  rl.DrawFPS(0, 0)
}

log ::proc(){
  rl.SetTraceLogLevel(.ALL)
  rl.TraceLog(.DEBUG,
    "\n*-----------------------------------------------------*\n                      this is LOG                    \n*-----------------------------------------------------*\n")
}

// animate_y ::proc(){
//   r1, r2, r3 := rectangle()
// }

Rectangle :: struct{
  pos : rl.Vector2,
  size : rl.Vector2,
  color : rl.Color,
}

 rectangle ::proc() -> (Rectangle){
  c := colours()
  size : rl.Vector2 = {SCREEN_WIDTH, SCREEN_HEIGHT}
  pos : rl.Vector2 = {0, 0}

  r1 := Rectangle{pos= pos, size =size, color=  c.red}
  return r1
}

Colour :: struct{
  red: rl.Color,
  green: rl.Color,
  blue: rl.Color,
}

colours :: proc() -> Colour{
  colour1 := Colour{

  red = rl.RED,
  green = rl.GREEN,
  blue = rl.BLUE,
  }
  return colour1
}

loopColour :: proc() -> rl.Color{
  typeC : rl.Color
  c := colours()
  timer:=i32(rl.GetTime())
  // fmt.println("timer in integer: ", timer)
  
  modulo0 := timer % 3 ==0
  modulo1 := timer % 3 == 1
  modulo2 := timer % 3 == 2
  if modulo0{
    typeC = c.red
  }
  else if modulo1{
    typeC = c.green
  }else{
    typeC = c.blue
  }

  return typeC

}

