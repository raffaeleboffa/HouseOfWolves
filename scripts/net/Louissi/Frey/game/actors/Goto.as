package net.Louissi.Frey.game.actors
{
   import flash.display.Sprite;
   import net.Louissi.Frey.dataType.FX;
   import net.Louissi.Frey.game.actors.base.Actor;
   import net.Louissi.Frey.game.actors.base.IActor;
   import net.Louissi.Frey.global.AnimationDictionary;
   import net.Louissi.Frey.screens.GameScreen;
   import net.louissi.GameEngine.Animations.BitmapAnimation;
   
   public class Goto extends Actor implements IActor
   {
      
      private var host:Building;
      
      public function Goto(param1:GameScreen, param2:Building, param3:int, param4:int)
      {
         super(ActorType.FX,param1);
         this.zPos = param4;
         this.xPos = param3;
         this.host = param2;
         animation = new BitmapAnimation(AnimationDictionary.getInstance().getFxAnimation(net.Louissi.Frey.dataType.FX.TARGET));
         display = new Sprite();
         display.addChild(animation.bitmap);
         animation.bitmap.visible = false;
         animation.playLabel("goto");
         CheckVisible();
      }
      
      public function Render(param1:Number) : void
      {
         if(onStage)
         {
            animation.render(param1);
         }
      }
      
      public function UpdateCoords(param1:int, param2:int) : void
      {
         this.zPos = param2;
         this.xPos = param1;
         animation.playLabel("gotoSpawn",false,this.setDone);
      }
      
      private function setDone(param1:BitmapAnimation) : void
      {
         animation.playLabel("goto");
      }
      
      public function Destroy() : void
      {
         this.host = null;
      }
   }
}

