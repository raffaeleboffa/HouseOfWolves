package net.louissi.GameEngine.Utils
{
   import flash.geom.Point;
   
   public class MathUtils
   {
      
      public function MathUtils()
      {
         super();
      }
      
      public static function dist(param1:Point, param2:Point) : Number
      {
         var _loc3_:Number = param1.x - param2.x;
         var _loc4_:Number = param1.y - param2.y;
         return Math.sqrt(_loc3_ * _loc3_ + _loc4_ * _loc4_);
      }
      
      public static function getDistance(param1:Number, param2:Number) : Number
      {
         return Math.sqrt(param1 * param1 + param2 * param2);
      }
      
      public static function dist2(param1:Point, param2:Point) : Number
      {
         var _loc3_:Number = param1.x - param2.x;
         var _loc4_:Number = param1.y - param2.y;
         return Math.round(_loc3_ * _loc3_ + _loc4_ * _loc4_);
      }
      
      public static function distNp(param1:int, param2:int, param3:int, param4:int) : Number
      {
         var _loc5_:int = param1 - param3;
         var _loc6_:int = param2 - param4;
         return Math.sqrt(_loc5_ * _loc5_ + _loc6_ * _loc6_);
      }
      
      public static function dist2Np(param1:int, param2:int, param3:int, param4:int) : int
      {
         var _loc5_:int = param1 - param3;
         var _loc6_:int = param2 - param4;
         return Math.round(_loc5_ * _loc5_ + _loc6_ * _loc6_);
      }
      
      public static function angleDegreeToPoint(param1:Point, param2:Point) : Number
      {
         var _loc3_:Number = param1.x - param2.x;
         var _loc4_:Number = param1.y - param2.y;
         return Math.atan2(_loc4_,_loc3_) / (Math.PI / 180);
      }
      
      public static function getRandomInt(param1:int, param2:int) : int
      {
         var _loc3_:int = param2 - param1;
         _loc3_ = Math.random() * (_loc3_ + 1);
         return int(_loc3_ + param1);
      }
      
      public static function getRandomTrue(param1:Number) : Boolean
      {
         var _loc2_:Boolean = false;
         if(Math.random() <= param1)
         {
            _loc2_ = true;
         }
         return _loc2_;
      }
      
      public static function getAngleDifference(param1:Number, param2:Number) : Number
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = 0;
         if(param1 < 0)
         {
            param1 += 360;
         }
         if(param2 < 0)
         {
            param2 += 360;
         }
         _loc4_ = param1 - param2;
         if(_loc4_ < 0)
         {
            _loc4_ += 360;
         }
         if(_loc4_ > 180)
         {
            _loc4_ = -(180 - _loc4_ + 180);
         }
         return _loc4_;
      }
      
      public static function getTimeString(param1:Number) : String
      {
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc2_:Number = Math.floor(param1 / 60 / 60);
         var _loc3_:Number = Math.floor(param1 / 60) % 60;
         var _loc4_:Number = Math.floor(param1) % 60;
         var _loc5_:Number = Math.floor(param1 * 100) % 100;
         if(_loc2_ > 0)
         {
            _loc6_ = _loc2_ + "h ";
         }
         else
         {
            _loc6_ = "";
         }
         if(_loc3_ < 10)
         {
            _loc7_ = "0" + _loc3_;
         }
         else
         {
            _loc7_ = "" + _loc3_;
         }
         if(_loc4_ < 10)
         {
            _loc8_ = "0" + _loc4_;
         }
         else
         {
            _loc8_ = "" + _loc4_;
         }
         if(_loc5_ < 10)
         {
            _loc9_ = "0" + _loc5_;
         }
         else
         {
            _loc9_ = "" + _loc5_;
         }
         return _loc7_ + ":" + _loc8_;
      }
      
      public static function getRadians(param1:Number, param2:Number) : Number
      {
         var _loc3_:Number = Math.atan2(param2,param1);
         if(param2 < 0)
         {
            _loc3_ += 2 * Math.PI;
         }
         return _loc3_;
      }
      
      public static function getDegrees(param1:Number) : Number
      {
         return Math.floor(param1 / (Math.PI / 180));
      }
      
      public static function deg2Rad(param1:Number) : Number
      {
         return param1 * (Math.PI / 180);
      }
      
      public static function getXVect(param1:Number) : Number
      {
         return Math.cos(Math.PI / 180 * param1);
      }
      
      public static function getYVect(param1:Number) : Number
      {
         return Math.sin(Math.PI / 180 * param1);
      }
      
      public static function RGBtoHEX(param1:Number, param2:Number, param3:Number) : uint
      {
         return param1 << 16 | param2 << 8 | param3;
      }
      
      public static function hsv2rgb(param1:Number, param2:Number, param3:Number) : Object
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         param1 %= 360;
         if(param3 == 0)
         {
            return {
               "r":0,
               "g":0,
               "v":0
            };
         }
         param2 /= 100;
         param3 /= 100;
         param1 /= 60;
         _loc7_ = Math.floor(param1);
         _loc8_ = param1 - _loc7_;
         _loc9_ = param3 * (1 - param2);
         _loc10_ = param3 * (1 - param2 * _loc8_);
         _loc11_ = param3 * (1 - param2 * (1 - _loc8_));
         if(_loc7_ == 0)
         {
            _loc4_ = param3;
            _loc5_ = _loc11_;
            _loc6_ = _loc9_;
         }
         else if(_loc7_ == 1)
         {
            _loc4_ = _loc10_;
            _loc5_ = param3;
            _loc6_ = _loc9_;
         }
         else if(_loc7_ == 2)
         {
            _loc4_ = _loc9_;
            _loc5_ = param3;
            _loc6_ = _loc11_;
         }
         else if(_loc7_ == 3)
         {
            _loc4_ = _loc9_;
            _loc5_ = _loc10_;
            _loc6_ = param3;
         }
         else if(_loc7_ == 4)
         {
            _loc4_ = _loc11_;
            _loc5_ = _loc9_;
            _loc6_ = param3;
         }
         else if(_loc7_ == 5)
         {
            _loc4_ = param3;
            _loc5_ = _loc9_;
            _loc6_ = _loc10_;
         }
         _loc4_ = Math.floor(_loc4_ * 255);
         _loc5_ = Math.floor(_loc5_ * 255);
         _loc6_ = Math.floor(_loc6_ * 255);
         return {
            "r":_loc4_,
            "g":_loc5_,
            "b":_loc6_
         };
      }
      
      public static function rgb2hsv(param1:Number, param2:Number, param3:Number) : Object
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         param1 /= 255;
         param2 /= 255;
         param3 /= 255;
         _loc4_ = Math.min(Math.min(param1,param2),param3);
         _loc9_ = Math.max(Math.max(param1,param2),param3);
         if(_loc4_ == _loc9_)
         {
            return {
               "h":undefined,
               "s":0,
               "v":_loc9_ * 100
            };
         }
         _loc5_ = param1 == _loc4_ ? param2 - param3 : (param2 == _loc4_ ? param3 - param1 : param1 - param2);
         _loc6_ = param1 == _loc4_ ? 3 : (param2 == _loc4_ ? 5 : 1);
         _loc7_ = Math.floor((_loc6_ - _loc5_ / (_loc9_ - _loc4_)) * 60) % 360;
         _loc8_ = Math.floor((_loc9_ - _loc4_) / _loc9_ * 100);
         _loc9_ = Math.floor(_loc9_ * 100);
         return {
            "h":_loc7_,
            "s":_loc8_,
            "v":_loc9_
         };
      }
   }
}

