package net.louissi.GameEngine.Animations
{
   import flash.display.MovieClip;
   import net.louissi.GameEngine.Utils.MovieClipUtil;
   
   public final class MovieClipAnimation extends Animation
   {
      
      public var mc:MovieClip;
      
      public var recursive:Boolean;
      
      public function MovieClipAnimation(param1:MovieClip, param2:Array, param3:int, param4:Boolean = true)
      {
         this.mc = param1;
         this.fps = param3;
         this.animationsData = param2;
         this.recursive = param4;
         super();
      }
      
      override public function destroyAnim() : void
      {
         this.mc = null;
      }
      
      override public function setFrame(param1:int) : void
      {
         if(this.recursive)
         {
            MovieClipUtil.gotoAndStopNextFrame(this.mc,param1 + 1);
         }
         else
         {
            this.mc.gotoAndStop(param1 + 1);
         }
      }
   }
}

