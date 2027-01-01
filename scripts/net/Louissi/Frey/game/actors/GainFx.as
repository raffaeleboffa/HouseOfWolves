package net.Louissi.Frey.game.actors
{
   import com.greensock.TweenMax;
   import flash.display.Sprite;
   import net.Louissi.Frey.dataType.FX;
   import net.Louissi.Frey.game.actors.base.Actor;
   import net.Louissi.Frey.game.actors.base.IActor;
   import net.Louissi.Frey.global.AnimationDictionary;
   import net.Louissi.Frey.screens.GameScreen;
   import net.louissi.GameEngine.Animations.BitmapAnimation;
   
   public class GainFx extends Actor implements IActor
   {
      
      public var target:Actor;
      
      public function GainFx(param1:GameScreen, param2:int, param3:int, param4:int, param5:int)
      {
         super(ActorType.FX,param1);
         this.xPos = param3;
         this.yPos = param4;
         this.zPos = param5;
         animation = new BitmapAnimation(AnimationDictionary.getInstance().getFxAnimation(net.Louissi.Frey.dataType.FX.GAIN_WOOD));
         animation.setFrame(param2 - 1);
         display = new Sprite();
         display.addChild(animation.bitmap);
         TweenMax.to(this,2,{
            "yPos":param4 + 40,
            "onComplete":this.animDone
         });
         CheckVisible();
      }
      
      private function animDone() : void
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

