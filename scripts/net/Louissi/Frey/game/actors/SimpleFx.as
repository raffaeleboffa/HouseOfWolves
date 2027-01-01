package net.Louissi.Frey.game.actors
{
   import flash.display.Sprite;
   import net.Louissi.Frey.game.actors.base.Actor;
   import net.Louissi.Frey.game.actors.base.IActor;
   import net.Louissi.Frey.global.AnimationDictionary;
   import net.Louissi.Frey.screens.GameScreen;
   import net.louissi.GameEngine.Animations.BitmapAnimation;
   
   public class SimpleFx extends Actor implements IActor
   {
      
      public var target:Actor;
      
      public function SimpleFx(param1:GameScreen, param2:int, param3:int, param4:int, param5:int)
      {
         super(ActorType.FX,param1);
         this.xPos = param3;
         this.yPos = param4;
         this.zPos = param5;
         this.target = this.target;
         animation = new BitmapAnimation(AnimationDictionary.getInstance().getFxAnimation(param2));
         animation.playLabel("anim",false,this.animDone);
         display = new Sprite();
         display.addChild(animation.bitmap);
         CheckVisible();
      }
      
      private function animDone(param1:BitmapAnimation) : void
      {
         alive = false;
      }
      
      public function Render(param1:Number) : void
      {
         animation.render(param1);
      }
      
      public function Unload() : void
      {
         alive = false;
      }
      
      public function Destroy() : void
      {
         display.removeChild(animation.bitmap);
         animation.destroy();
         animation = null;
         display = null;
      }
   }
}

