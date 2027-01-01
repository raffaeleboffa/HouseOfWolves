package net.louissi.GameEngine.Animations
{
   import flash.display.PixelSnapping;
   import flash.geom.Rectangle;
   
   public final class BitmapAnimation extends Animation
   {
      
      public var data:BitmapDataAnimation;
      
      public var bitmap:DisplayBitmapAnimation = new DisplayBitmapAnimation(this,null,PixelSnapping.ALWAYS,true);
      
      private var bitmapsData:Array;
      
      public function BitmapAnimation(param1:BitmapDataAnimation)
      {
         this.setData(param1);
         super();
      }
      
      public function setData(param1:BitmapDataAnimation) : void
      {
         fps = param1.fps;
         animationsData = param1.animationsData;
         this.bitmapsData = param1.bitmapsData;
         this.data = param1;
         if(currentData)
         {
            this.setFrame(frame + currentData.start);
         }
         else
         {
            this.setFrame(0);
         }
         this.bitmap.x = int(param1.x);
         this.bitmap.y = int(param1.y);
      }
      
      override public function destroyAnim() : void
      {
         this.bitmapsData = null;
         this.bitmap.bitmapData = null;
         this.bitmap.animation = null;
         this.bitmap = null;
      }
      
      override public function setFrame(param1:int) : void
      {
         this.bitmap.bitmapData = this.bitmapsData[param1];
         this.bitmap.x = Math.ceil(Rectangle(this.data.bounds[param1]).x * this.data.scale - this.data.padding);
         this.bitmap.y = Math.ceil(Rectangle(this.data.bounds[param1]).y * this.data.scale - this.data.padding);
         this.bitmap.smoothing = true;
      }
   }
}

