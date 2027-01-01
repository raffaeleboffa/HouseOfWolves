package net.louissi.GameEngine.Animations
{
   public class Animation implements IAnimation
   {
      
      public var stop:Boolean;
      
      public var fps:int;
      
      public var currentData:AnimationData;
      
      public var animationsData:Array;
      
      private var stopHandler:Function;
      
      private var looping:Boolean;
      
      private var skipLastFrame:Boolean;
      
      private var lastFrame:int;
      
      public var currentFrame:Number;
      
      public var frame:int;
      
      public var currentLabel:String;
      
      public function Animation()
      {
         super();
         this.looping = false;
         this.stopAnim();
      }
      
      public function playLabel(param1:String, param2:Boolean = true, param3:Function = null, param4:Boolean = false) : void
      {
         var _loc5_:AnimationData = null;
         var _loc6_:int = 0;
         var _loc7_:Boolean = false;
         _loc7_ = false;
         for each(_loc5_ in this.animationsData)
         {
            if(_loc5_.label == param1)
            {
               _loc7_ = true;
               break;
            }
         }
         if(_loc7_)
         {
            this.frame = 0;
            this.currentFrame = 0;
            this.currentLabel = param1;
            this.looping = param2;
            this.stop = false;
            this.currentData = _loc5_;
            if(param4)
            {
               this.lastFrame = this.currentData.length - 1;
            }
            else
            {
               this.lastFrame = this.currentData.length;
            }
            this.stopHandler = param3;
            this.skipLastFrame = param4;
            this.setFrame(this.frame + this.currentData.start);
         }
      }
      
      public function checkLabel(param1:String) : Boolean
      {
         var _loc2_:AnimationData = null;
         var _loc3_:int = 0;
         var _loc4_:Boolean = false;
         _loc4_ = false;
         for each(_loc2_ in this.animationsData)
         {
            if(_loc2_.label == param1)
            {
               _loc4_ = true;
               break;
            }
         }
         return _loc4_;
      }
      
      public function stopAnim(param1:Boolean = true) : void
      {
         var _loc2_:Function = null;
         if(param1)
         {
            _loc2_ = this.stopHandler;
         }
         this.stopHandler = null;
         this.stop = true;
         if(_loc2_ != null && param1)
         {
            _loc2_(this);
         }
      }
      
      public function destroy() : void
      {
         this.stopHandler = null;
         this.stopAnim();
         this.animationsData = null;
         this.destroyAnim();
         this.currentData = null;
      }
      
      public function render(param1:Number) : void
      {
         this.currentFrame += param1 * this.fps;
         if(int(this.currentFrame) != this.frame)
         {
            if(this.stop || !this.looping && int(this.currentFrame) >= this.lastFrame)
            {
               this.frame = this.lastFrame - 1;
               this.currentFrame = this.lastFrame - 1;
               this.setFrame(this.lastFrame + this.currentData.start - 1);
               this.stopAnim();
            }
            else
            {
               this.frame = int(this.currentFrame) % this.lastFrame;
               this.currentFrame %= this.lastFrame;
               this.setFrame(this.frame + this.currentData.start);
            }
         }
      }
      
      public function playAnim(param1:int = -1, param2:int = -1, param3:Boolean = false) : void
      {
      }
      
      public function get loop() : Boolean
      {
         return this.looping;
      }
      
      public function destroyAnim() : void
      {
      }
      
      public function setFrame(param1:int) : void
      {
      }
   }
}

