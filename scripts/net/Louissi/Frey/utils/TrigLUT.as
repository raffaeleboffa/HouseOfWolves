package net.Louissi.Frey.utils
{
   public class TrigLUT
   {
      
      public static const TWO_PI:Number = 2 * Math.PI;
      
      private const TWO_PI:Number = 6.283185307179586;
      
      public var table:Vector.<Number>;
      
      public var pow:Number;
      
      public function TrigLUT(param1:uint, param2:Function)
      {
         super();
         var _loc3_:Number = this.pow = Math.pow(10,param1);
         var _loc4_:Number = 1 / _loc3_;
         var _loc5_:uint = 1 + this.TWO_PI * _loc3_;
         var _loc6_:Vector.<Number> = this.table = new Vector.<Number>(_loc5_);
         var _loc7_:Number = 0;
         for(var _loc8_:uint = 0; _loc8_ < _loc5_; _loc8_++)
         {
            _loc6_[_loc8_] = param2(_loc7_);
            _loc7_ += _loc4_;
         }
      }
      
      public function val(param1:Number) : Number
      {
         return param1 >= 0 ? this.table[int(param1 % this.TWO_PI * this.pow)] : this.table[int((this.TWO_PI + param1 % this.TWO_PI) * this.pow)];
      }
      
      public function valPositive(param1:Number) : Number
      {
         return this.table[int(param1 % this.TWO_PI * this.pow)];
      }
      
      public function valNormalized(param1:Number) : Number
      {
         return param1 >= 0 ? this.table[int(param1 * this.pow)] : this.table[int((this.TWO_PI + param1) * this.pow)];
      }
      
      public function valNormalizedPositive(param1:Number) : Number
      {
         return this.table[int(param1 * this.pow)];
      }
   }
}

