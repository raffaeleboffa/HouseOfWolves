package net.louissi.GameEngine.Utils
{
   public final class ArrayUtil
   {
      
      public function ArrayUtil()
      {
         super();
      }
      
      public static function randomArray(param1:Array) : *
      {
         var _loc2_:int = 0;
         var _loc3_:* = undefined;
         _loc2_ = Math.random() * param1.length;
         _loc3_ = param1[_loc2_];
         param1.splice(_loc2_,1);
         return _loc3_;
      }
      
      public static function removeElement(param1:Array, param2:*) : Boolean
      {
         var _loc3_:int = 0;
         _loc3_ = param1.indexOf(param2);
         if(_loc3_ != -1)
         {
            param1.splice(_loc3_,1);
            return true;
         }
         return false;
      }
   }
}

