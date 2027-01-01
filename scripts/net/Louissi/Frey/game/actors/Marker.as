package net.Louissi.Frey.game.actors
{
   import flash.display.Sprite;
   import net.Louissi.Frey.dataType.FX;
   import net.Louissi.Frey.dataType.RessourceType;
   import net.Louissi.Frey.game.actors.base.Actor;
   import net.Louissi.Frey.game.actors.base.IActor;
   import net.Louissi.Frey.global.AnimationDictionary;
   import net.Louissi.Frey.screens.GameScreen;
   import net.louissi.GameEngine.Animations.BitmapAnimation;
   
   public class Marker extends Actor implements IActor
   {
      
      public var target:Actor;
      
      private var h:Number;
      
      public function Marker(param1:GameScreen, param2:Actor, param3:Unit)
      {
         super(ActorType.FX,param1);
         this.target = param2;
         animation = new BitmapAnimation(AnimationDictionary.getInstance().getFxAnimation(net.Louissi.Frey.dataType.FX.TARGET));
         display = new Sprite();
         display.addChild(animation.bitmap);
         switch(param2.type)
         {
            case ActorType.BUILDING:
               this.h = Building(param2).h;
               if(param3.faction != Building(param2).faction)
               {
                  animation.setFrame(5);
               }
               else if(param3.state == Unit.STATE_RETURN_RESSOURCE)
               {
                  animation.setFrame(4);
               }
               else
               {
                  animation.setFrame(0);
               }
               break;
            case ActorType.RESSOURCE:
               this.h = Ressource(param2).h;
               switch(Ressource(param2).ressourceType)
               {
                  case RessourceType.WOOD:
                     animation.setFrame(2);
                     break;
                  case RessourceType.ROCK:
                  case RessourceType.IRON:
                  case RessourceType.GOLD:
                     animation.setFrame(1);
                     break;
                  case RessourceType.DEER:
                  case RessourceType.CHICKEN:
                  case RessourceType.PIG:
                     animation.setFrame(3);
               }
               break;
            case ActorType.UNIT:
               this.h = Unit(param2).h;
               animation.setFrame(5);
         }
         zPos = param2.zPos + 0.01;
         xPos = param2.xPos;
         yPos = param2.yPos + this.h + 20;
         CheckVisible();
      }
      
      public function Render(param1:Number) : void
      {
         if(this.target == null || !this.target.alive)
         {
            alive = false;
            return;
         }
         zPos = this.target.zPos + 0.01;
         xPos = this.target.xPos;
         if(onStage)
         {
         }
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

