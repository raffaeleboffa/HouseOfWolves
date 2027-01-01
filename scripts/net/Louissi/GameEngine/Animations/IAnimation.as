package net.louissi.GameEngine.Animations
{
   public interface IAnimation
   {
      
      function playAnim(param1:int = -1, param2:int = -1, param3:Boolean = false) : void;
      
      function playLabel(param1:String, param2:Boolean = true, param3:Function = null, param4:Boolean = false) : void;
      
      function stopAnim(param1:Boolean = false) : void;
      
      function destroy() : void;
      
      function render(param1:Number) : void;
   }
}

