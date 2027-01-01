package net.Louissi.Frey.game.actors
{
   import flash.display.Sprite;
   import net.Louissi.Frey.dataType.ProjectileType;
   import net.Louissi.Frey.game.actors.base.Actor;
   import net.Louissi.Frey.game.actors.base.IActor;
   import net.Louissi.Frey.global.AnimationDictionary;
   import net.Louissi.Frey.global.GlobalVariables;
   import net.Louissi.Frey.screens.GameScreen;
   import net.louissi.GameEngine.Animations.BitmapAnimation;
   
   public class Projectile extends Actor implements IActor
   {
      
      private var curve:Number;
      
      private var lastX:Number;
      
      private var lastY:Number;
      
      private var lastZ:Number;
      
      private var target:Actor;
      
      private var xMid:Number;
      
      private var yMid:Number;
      
      private var zMid:Number;
      
      private var xDiff:Number;
      
      private var yDiff:Number;
      
      private var zDiff:Number;
      
      private var xDiffTotal:Number;
      
      private var yDiffTotal:Number;
      
      private var zDiffTotal:Number;
      
      private var xTarget:Number;
      
      private var yTarget:Number;
      
      private var zTarget:Number;
      
      private var xStart:Number;
      
      private var yStart:Number;
      
      private var zStart:Number;
      
      private var travelled:Number;
      
      private var distanceToTarget:Number;
      
      private var distanceTotal:Number;
      
      private var speed:Number;
      
      private var angle:Number;
      
      private var damage:Number;
      
      private var yD:Number;
      
      private var decalX:Number;
      
      private var decalY:Number;
      
      public function Projectile(param1:GameScreen, param2:int, param3:Number, param4:Number, param5:Number, param6:Number, param7:Actor, param8:Number = 0)
      {
         super(ActorType.PROJECTILE,param1);
         switch(param2)
         {
            case ProjectileType.ARROW:
               this.curve = 0.1;
               this.speed = 400;
               break;
            case ProjectileType.FIREBALL_ORANGE:
            case ProjectileType.FIREBALL_RED:
               this.curve = 0.2;
               this.speed = 300;
               break;
            case ProjectileType.CATAPULT:
               this.curve = 0.4;
               this.speed = 200;
         }
         if(param8 != 0)
         {
            this.curve = param8;
         }
         this.xStart = param4;
         this.zStart = param6;
         this.target = param7;
         this.damage = param3;
         this.xPos = param4;
         this.zPos = param6;
         this.yStart = -Math.round(-(GlobalVariables.world.GetGroundElevation(xPos) - zPos / 4 + param5));
         this.travelled = 0;
         this.yD = 0;
         if(param7 is Unit)
         {
            this.decalX = Math.random() * Unit(param7).size - Unit(param7).size / 2;
            this.decalY = Math.random() * Unit(param7).h / 3 + Unit(param7).h / 2.5;
         }
         else if(param7 is Building)
         {
            this.decalX = Math.random() * Building(param7).size - Building(param7).size / 2;
            this.decalY = Math.random() * Building(param7).h / 2 + Building(param7).h / 2;
         }
         this.yTarget = -Math.round(-(GlobalVariables.world.GetGroundElevation(param7.xPos) - param7.zPos / 4 + this.decalY));
         this.xTarget = param7.xPos + this.decalX;
         this.zTarget = param7.zPos;
         display = new Sprite();
         animation = new BitmapAnimation(AnimationDictionary.getInstance().getProjectileAnimation(param2));
         display.addChild(animation.bitmap);
         animation.setFrame(0);
         CheckVisible();
         this.Render(1 / 60);
         UpdateDisplay();
      }
      
      public function Render(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         if(this.target != null)
         {
            this.yTarget = -Math.round(-(GlobalVariables.world.GetGroundElevation(this.target.xPos) - this.target.zPos / 4 + this.decalY));
            this.xTarget = this.target.xPos + this.decalX;
            this.zTarget = this.target.zPos;
         }
         this.xDiffTotal = this.xTarget - this.xStart;
         this.yDiffTotal = this.yTarget - this.yStart;
         this.zDiffTotal = this.zTarget - this.zStart;
         this.distanceTotal = Math.sqrt(this.xDiffTotal * this.xDiffTotal + this.yDiffTotal * this.yDiffTotal + this.zDiffTotal * this.zDiffTotal);
         this.travelled += this.speed * param1;
         if(this.travelled + 5 < this.distanceTotal)
         {
            _loc2_ = Math.sin(this.travelled / this.distanceTotal * Math.PI);
            this.lastX = xPos;
            this.lastY = this.yD;
            this.lastZ = zPos;
            xPos = this.xStart + this.xDiffTotal / this.distanceTotal * this.travelled;
            zPos = this.zStart + this.zDiffTotal / this.distanceTotal * this.travelled;
            this.yD = this.yStart + this.yDiffTotal / this.distanceTotal * this.travelled + _loc2_ * (this.curve * this.distanceTotal);
            yPos = this.yD - (GlobalVariables.world.GetGroundElevation(xPos) - zPos / 4);
            if(onStage)
            {
               this.angle = Math.atan2(this.lastY - this.yD,xPos - this.lastX) * (180 / Math.PI);
               if(this.angle < 0)
               {
                  this.angle += 360;
               }
               animation.setFrame(this.angle / 5);
               animation.render(param1);
            }
         }
         else
         {
            if(this.target is Unit)
            {
               if(this.target != null && Unit(this.target).hp > 0)
               {
                  _loc3_ = Math.atan2(this.lastZ - zPos,this.lastX - xPos);
                  Unit(this.target).Damage(this.damage,0,0);
               }
            }
            else if(this.target is Building)
            {
               if(this.target != null && Building(this.target).hp > 0)
               {
                  Building(this.target).Damage(this.damage);
               }
            }
            alive = false;
         }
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

