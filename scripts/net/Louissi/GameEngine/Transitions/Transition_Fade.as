package net.louissi.GameEngine.Transitions
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import net.louissi.GameEngine.Interfaces.ITransition;
   
   public class Transition_Fade extends Transition implements ITransition
   {
      
      public var timer:Number;
      
      public var timerMax:Number;
      
      private var bit:Bitmap;
      
      public function Transition_Fade(param1:Number)
      {
         super();
         this.timer = param1;
         this.timerMax = param1;
      }
      
      public function setBitmap(param1:BitmapData) : void
      {
         this.bit = new Bitmap(param1);
         addChild(this.bit);
      }
      
      public function render(param1:Number) : void
      {
         alpha = this.timer / this.timerMax;
         this.timer -= param1;
         if(this.timer <= 0 && !isComplete)
         {
            complete();
         }
      }
      
      public function destroy() : void
      {
         removeChild(this.bit);
         this.bit = null;
      }
   }
}

