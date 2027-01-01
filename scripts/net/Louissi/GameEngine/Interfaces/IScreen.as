package net.louissi.GameEngine.Interfaces
{
   public interface IScreen
   {
      
      function init() : void;
      
      function render(param1:Number) : void;
      
      function keyPress(param1:Boolean, param2:int) : void;
      
      function mouseUp() : void;
      
      function mouseDown() : void;
      
      function deactivate() : void;
      
      function activate() : void;
      
      function destroy() : void;
   }
}

