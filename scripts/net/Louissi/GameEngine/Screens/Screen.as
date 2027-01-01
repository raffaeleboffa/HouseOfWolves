package net.louissi.GameEngine.Screens
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import net.louissi.GameEngine.Managers.RessourceManager;
   
   public class Screen extends Sprite
   {
      
      public var content:MovieClip;
      
      private var completeHandler:Function;
      
      public var isLoaded:Boolean;
      
      public function Screen()
      {
         super();
         this.isLoaded = false;
      }
      
      public function loadSWF(param1:Class, param2:String, param3:Function) : void
      {
         this.completeHandler = param3;
         RessourceManager.getInstance().loadSWF(param1,param2,this.loadSWF_completeHandler);
      }
      
      private function loadSWF_completeHandler(param1:MovieClip) : void
      {
         var _loc2_:int = 0;
         this.content = param1;
         addChild(param1.loaderInfo.loader);
         _loc2_ = param1.loaderInfo.frameRate;
         if(stage)
         {
            stage.frameRate = _loc2_;
         }
         if(this.completeHandler != null)
         {
            this.completeHandler();
         }
      }
   }
}

