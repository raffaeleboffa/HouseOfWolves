package net.louissi.GameEngine.Transitions
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import net.louissi.GameEngine.Global.GlobalVars;
   import net.louissi.GameEngine.Interfaces.ITransition;
   import net.louissi.GameEngine.Transitions.Actors.SquareScaleAndRotate;
   
   public class Transition_Checkers extends Transition implements ITransition
   {
      
      private var squares:Array;
      
      private var timer:Number;
      
      private var timerMax:Number;
      
      private var nh:int;
      
      private var nw:int;
      
      private var squareStayTime:Number;
      
      private var squaresCreated:Boolean;
      
      private var bit:Bitmap;
      
      public function Transition_Checkers(param1:Number, param2:int, param3:int, param4:Number)
      {
         super();
         this.timer = param1;
         this.timerMax = param1;
         this.nw = param2;
         this.nh = param3;
         this.squareStayTime = param4;
         this.squaresCreated = false;
      }
      
      public function setBitmap(param1:BitmapData) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:SquareScaleAndRotate = null;
         this.bit = new Bitmap(param1);
         addChild(this.bit);
         this.squares = new Array();
         var _loc2_:Number = 0;
         var _loc3_:Number = 0;
         var _loc4_:Number = this.timerMax / (this.nw * this.nh);
         var _loc7_:Number = GlobalVars.stageWidth / this.nw;
         var _loc8_:Number = GlobalVars.stageHeight / this.nh;
         _loc5_ = 0;
         while(_loc5_ < this.nh)
         {
            _loc6_ = 0;
            while(_loc6_ < this.nw)
            {
               _loc3_ = (_loc5_ + 1) * (_loc6_ + 1) * _loc4_;
               _loc9_ = new SquareScaleAndRotate(_loc3_,this.squareStayTime,_loc7_,_loc6_,_loc8_,_loc5_,param1);
               addChild(_loc9_);
               this.squares.push(_loc9_);
               _loc2_ += _loc4_;
               _loc6_++;
            }
            _loc5_++;
         }
         this.squaresCreated = true;
      }
      
      public function render(param1:Number) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:SquareScaleAndRotate = null;
         var _loc5_:Array = null;
         if(this.bit)
         {
            removeChild(this.bit);
            this.bit = null;
         }
         _loc5_ = new Array();
         _loc3_ = int(this.squares.length);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _loc4_ = this.squares[_loc2_];
            if(!_loc4_.isAlive)
            {
               removeChild(_loc4_);
               _loc5_.push(_loc4_);
            }
            else
            {
               _loc4_.render(param1);
            }
            _loc2_++;
         }
         _loc3_ = int(_loc5_.length);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            this.squares.splice(this.squares.indexOf(_loc5_[_loc2_]),1);
            _loc2_++;
         }
         if(this.squaresCreated)
         {
            if(this.squares.length <= 0)
            {
               complete();
            }
         }
      }
      
      public function destroy() : void
      {
      }
   }
}

