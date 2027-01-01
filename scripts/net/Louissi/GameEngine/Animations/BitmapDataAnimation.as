package net.louissi.GameEngine.Animations
{
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import net.louissi.GameEngine.Utils.MovieClipUtil;
   
   public class BitmapDataAnimation
   {
      
      public var anchors:Array;
      
      public var bounds:Array;
      
      public var animationsData:Array;
      
      public var bitmapsData:Array;
      
      public var x:Number;
      
      public var y:Number;
      
      public var w:Number;
      
      public var h:Number;
      
      public var padding:int = 2;
      
      public var scale:Number = 1;
      
      public var fps:int;
      
      public function BitmapDataAnimation(param1:MovieClip, param2:int = 24, param3:Function = null, param4:Number = 1)
      {
         var i:int = 0;
         var width:int = 0;
         var height:int = 0;
         var matrix:Matrix = null;
         var child:DisplayObject = null;
         var tr:Boolean = false;
         var bWidth:Number = NaN;
         var bHeight:Number = NaN;
         var bY:Number = NaN;
         var bX:Number = NaN;
         var left:Number = NaN;
         var right:Number = NaN;
         var up:Number = NaN;
         var down:Number = NaN;
         var rect:Rectangle = null;
         var mc:MovieClip = param1;
         var fps:int = param2;
         var animationCompleteHandler:Function = param3;
         var scale:Number = param4;
         tr = false;
         super();
         this.fps = fps;
         this.scale = scale;
         this.animationsData = MovieClipUtil.getAnimationData(mc);
         this.bitmapsData = new Array(mc.totalFrames);
         this.anchors = new Array(mc.totalFrames);
         if(tr)
         {
            trace("[BitmapDataAnimation] Creating new animation");
         }
         if(tr)
         {
            trace("[BitmapDataAnimation] Getting bounds:");
         }
         this.bounds = new Array(mc.totalFrames);
         i = 0;
         while(i < mc.totalFrames)
         {
            mc.addFrameScript(i,function():void
            {
               var _loc1_:int = 0;
               bounds[mc.currentFrame - 1] = mc.getBounds(mc);
               if(tr)
               {
                  trace("[BitmapDataAnimation] Frame " + mc.currentFrame + " bounds: " + bounds[mc.currentFrame - 1]);
               }
               if(mc.currentFrame == mc.totalFrames)
               {
                  if(tr)
                  {
                     trace("[BitmapDataAnimation] Deleting all frame scripts and rewinding");
                  }
                  _loc1_ = 0;
                  while(_loc1_ < mc.totalFrames)
                  {
                     mc.addFrameScript(_loc1_,null);
                     _loc1_++;
                  }
                  mc.gotoAndStop(1);
               }
               else
               {
                  mc.nextFrame();
               }
            });
            i++;
         }
         mc.gotoAndStop(1);
         rect = Rectangle(this.bounds[0]);
         bX = Math.ceil(rect.x * scale);
         bY = Math.ceil(rect.y * scale);
         up = Math.ceil(rect.top * scale) - this.padding;
         down = Math.ceil(rect.bottom * scale) + this.padding;
         left = Math.ceil(rect.left * scale) - this.padding;
         right = Math.ceil(rect.right * scale) + this.padding;
         bWidth = Math.ceil(right - left);
         bHeight = Math.ceil(down - up);
         matrix = new Matrix();
         matrix.scale(scale,scale);
         matrix.translate(-(bX - this.padding),-(bY - this.padding));
         this.bitmapsData[0] = new BitmapData(bWidth,bHeight,true,0);
         BitmapData(this.bitmapsData[0]).draw(mc,matrix);
         i = 1;
         while(i < mc.totalFrames)
         {
            mc.addFrameScript(i,function():void
            {
               var _loc1_:int = 0;
               rect = Rectangle(bounds[mc.currentFrame - 1]);
               bX = Math.ceil(rect.x * scale);
               bY = Math.ceil(rect.y * scale);
               up = Math.ceil(rect.top * scale) - padding;
               down = Math.ceil(rect.bottom * scale) + padding;
               left = Math.ceil(rect.left * scale) - padding;
               right = Math.ceil(rect.right * scale) + padding;
               bWidth = Math.ceil(right - left);
               bHeight = Math.ceil(down - up);
               matrix = new Matrix();
               matrix.scale(scale,scale);
               matrix.translate(-(bX - padding),-(bY - padding));
               bitmapsData[mc.currentFrame - 1] = new BitmapData(bWidth,bHeight,true,0);
               BitmapData(bitmapsData[mc.currentFrame - 1]).draw(mc,matrix);
               if(tr)
               {
                  trace("[BitmapDataAnimation] Created bitmap for frame " + mc.currentFrame);
               }
               if(mc.currentFrame == mc.totalFrames)
               {
                  if(tr)
                  {
                     trace("[BitmapDataAnimation] Deleting all frame scripts and rewinding");
                  }
                  _loc1_ = 1;
                  while(_loc1_ < mc.totalFrames)
                  {
                     mc.addFrameScript(_loc1_,null);
                     _loc1_++;
                  }
                  mc.gotoAndStop(1);
               }
               else
               {
                  mc.nextFrame();
               }
            });
            i++;
         }
         mc.nextFrame();
         this.w = bWidth;
         this.h = bHeight;
         this.x = bX;
         this.y = bY;
         if(animationCompleteHandler != null)
         {
            animationCompleteHandler(this);
         }
      }
      
      public function getVisibleBounds(param1:DisplayObject) : Rectangle
      {
         var _loc2_:Matrix = new Matrix();
         _loc2_.tx = -param1.getBounds(param1).x;
         _loc2_.ty = -param1.getBounds(param1).y;
         var _loc3_:BitmapData = new BitmapData(param1.width,param1.height,true,0);
         _loc3_.draw(param1,_loc2_);
         var _loc4_:Rectangle = _loc3_.getColorBoundsRect(4294967295,0,false);
         _loc3_.dispose();
         return _loc4_;
      }
      
      public function destroy() : void
      {
         var _loc1_:BitmapData = null;
         for each(_loc1_ in this.bitmapsData)
         {
            _loc1_.dispose();
         }
         this.bitmapsData = null;
         this.animationsData = null;
      }
   }
}

