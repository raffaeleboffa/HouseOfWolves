package net.louissi.GameEngine.Utils
{
   import flash.display.DisplayObject;
   import flash.display.FrameLabel;
   import flash.display.MovieClip;
   import net.louissi.GameEngine.Animations.AnimationData;
   import net.louissi.GameEngine.Animations.MovieClipAnimation;
   
   public final class MovieClipUtil
   {
      
      public function MovieClipUtil()
      {
         super();
      }
      
      public static function nextFrame(param1:MovieClip) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:DisplayObject = null;
         _loc2_ = param1.numChildren;
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = param1.getChildAt(_loc3_);
            if(_loc4_ is MovieClip)
            {
               nextFrame(_loc4_ as MovieClip);
            }
            _loc3_++;
         }
         if(param1.currentFrame == param1.totalFrames)
         {
            param1.gotoAndStop(1);
         }
         else
         {
            param1.nextFrame();
         }
      }
      
      public static function nextFrameAnimation(param1:MovieClip) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:DisplayObject = null;
         _loc2_ = param1.numChildren;
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = param1.getChildAt(_loc3_);
            if(_loc4_ is MovieClip && (Boolean(!MovieClip(_loc4_).animation) || Boolean(MovieClip(_loc4_).animation && MovieClipAnimation(MovieClip(_loc4_).animation).animationsData.length > 2)))
            {
               nextFrameAnimation(_loc4_ as MovieClip);
            }
            _loc3_++;
         }
         if(param1.currentFrame == param1.totalFrames)
         {
            param1.gotoAndStop(1);
         }
         else
         {
            param1.nextFrame();
         }
      }
      
      public static function gotoAndStop(param1:MovieClip, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:DisplayObject = null;
         _loc3_ = param1.numChildren;
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = param1.getChildAt(_loc4_);
            if(_loc5_ is MovieClip)
            {
               gotoAndStop(_loc5_ as MovieClip,param2);
            }
            _loc4_++;
         }
         param1.gotoAndStop(param2);
      }
      
      public static function gotoAndStopNextFrame(param1:MovieClip, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:DisplayObject = null;
         _loc3_ = param1.numChildren;
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = param1.getChildAt(_loc4_);
            if(_loc5_ is MovieClip && !MovieClip(_loc5_).animation)
            {
               nextFrame(_loc5_ as MovieClip);
            }
            _loc4_++;
         }
         param1.gotoAndStop(param2);
      }
      
      public static function getAnimationData(param1:MovieClip) : Array
      {
         var _loc2_:FrameLabel = null;
         var _loc3_:AnimationData = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         _loc6_ = [];
         _loc5_ = int(param1.currentLabels.length);
         _loc6_.push(new AnimationData("",0,param1.totalFrames - 1));
         _loc4_ = 0;
         while(_loc4_ < _loc5_)
         {
            _loc2_ = param1.currentLabels[_loc4_];
            if(_loc4_ == _loc5_ - 1)
            {
               _loc3_ = new AnimationData(_loc2_.name,_loc2_.frame - 1,param1.totalFrames - 1);
            }
            else
            {
               _loc3_ = new AnimationData(_loc2_.name,_loc2_.frame - 1,FrameLabel(param1.currentLabels[_loc4_ + 1]).frame - 2);
            }
            _loc6_.push(_loc3_);
            _loc4_++;
         }
         return _loc6_;
      }
   }
}

