package net.louissi.GameEngine.Transitions.Actors
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.geom.Matrix;
   
   public class SquareScaleAndRotate extends MovieClip
   {
      
      public var isAlive:Boolean = true;
      
      private var isReady:Boolean = false;
      
      private var isMoving:Boolean = false;
      
      public var timer:Number = 0;
      
      public var startTimer:Number;
      
      public var stayTime:Number;
      
      public var timeLeft:Number;
      
      private var bit:Bitmap;
      
      public function SquareScaleAndRotate(param1:Number, param2:Number, param3:Number, param4:int, param5:Number, param6:int, param7:BitmapData)
      {
         super();
         x = param4 * param3 + param3 / 2;
         y = param6 * param5 + param5 / 2;
         var _loc8_:BitmapData = new BitmapData(param3,param5,true);
         var _loc9_:Matrix = new Matrix();
         _loc9_.translate(-x + param3 / 2,-y + param5 / 2);
         _loc8_.draw(param7,_loc9_);
         this.bit = new Bitmap(_loc8_);
         this.bit.x = -(param3 / 2);
         this.bit.y = -(param5 / 2);
         addChild(this.bit);
         this.startTimer = param1;
         this.stayTime = param2;
         this.timeLeft = param2;
         this.isReady = true;
      }
      
      public function render(param1:Number) : void
      {
         if(this.isReady)
         {
            if(this.isMoving == false)
            {
               this.startTimer -= param1;
               if(this.startTimer <= 0)
               {
                  this.isMoving = true;
               }
            }
            else
            {
               this.timeLeft -= param1;
               scaleX = this.timeLeft / this.stayTime;
               scaleY = this.timeLeft / this.stayTime;
               rotation = 90 * (1 - this.timeLeft / this.stayTime);
               if(this.timeLeft <= 0)
               {
                  removeChild(this.bit);
                  this.bit = null;
                  this.isAlive = false;
               }
            }
         }
      }
   }
}

