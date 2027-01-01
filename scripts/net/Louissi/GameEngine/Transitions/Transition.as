package net.louissi.GameEngine.Transitions
{
   import flash.display.MovieClip;
   
   public class Transition extends MovieClip
   {
      
      public var isComplete:Boolean = false;
      
      public function Transition()
      {
         super();
      }
      
      public function complete() : void
      {
         this.isComplete = true;
      }
   }
}

