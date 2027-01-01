package net.louissi.GameEngine.Animations
{
   public class AnimationData
   {
      
      public var start:int;
      
      public var end:int;
      
      public var length:int;
      
      public var label:String;
      
      public function AnimationData(param1:String, param2:int, param3:int)
      {
         super();
         this.label = param1;
         this.start = param2;
         this.end = param3;
         this.length = param3 - param2 + 1;
      }
   }
}

