package net.louissi.GameEngine.Animations
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   
   public class DisplayBitmapAnimation extends Bitmap
   {
      
      public var animation:BitmapAnimation;
      
      public function DisplayBitmapAnimation(param1:BitmapAnimation, param2:BitmapData = null, param3:String = "auto", param4:Boolean = false)
      {
         super(param2,param3,param4);
         this.animation = param1;
      }
   }
}

