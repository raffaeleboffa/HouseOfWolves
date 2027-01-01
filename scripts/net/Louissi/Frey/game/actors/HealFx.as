package net.Louissi.Frey.game.actors
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Cubic;
   import flash.display.Sprite;
   import net.Louissi.Frey.dataType.FX;
   import net.Louissi.Frey.game.actors.base.Actor;
   import net.Louissi.Frey.game.actors.base.IActor;
   import net.Louissi.Frey.global.AnimationDictionary;
   import net.Louissi.Frey.screens.GameScreen;
   import net.louissi.GameEngine.Animations.BitmapAnimation;
   
   public class HealFx extends Actor implements IActor
   {
      
      public var target:Actor;
      
      public function HealFx(param1:GameScreen, param2:int, param3:int, param4:int)
      {
         super(ActorType.FX,param1);
         this.xPos = param2;
         this.yPos = param3;
         this.zPos = param4;
         animation = new BitmapAnimation(AnimationDictionary.getInstance().getFxAnimation(net.Louissi.Frey.dataType.FX.HEAL));
         animation.setFrame(0);
         display = new Sprite();
         display.addChild(animation.bitmap);
         TweenMax.to(display,1.5,{"alpha":0});
         TweenMax.to(this,1.5,{
            "yPos":param3 + Math.random() * 10 + 50,
            "onComplete":this.animDone,
            "ease":Cubic.easeOut
         });
         CheckVisible();
      }
      
      private function animDone() : void
      {
         alive = false;
      }
      
      public function Render(param1:Number) : void
      {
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

