package net.Louissi.Frey.game.actors
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Cubic;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import net.Louissi.Frey.dataType.FX;
   import net.Louissi.Frey.dataType.RessourceType;
   import net.Louissi.Frey.game.actors.base.Actor;
   import net.Louissi.Frey.game.actors.base.IActor;
   import net.Louissi.Frey.global.AnimationDictionary;
   import net.Louissi.Frey.global.GlobalVariables;
   import net.Louissi.Frey.screens.GameScreen;
   import net.louissi.GameEngine.Animations.BitmapAnimation;
   import net.louissi.GameEngine.Utils.MathUtils;
   
   public class Ressource extends Actor implements IActor
   {
      
      public var qt:int;
      
      public var qtMax:int;
      
      public var size:Number;
      
      public var collide:Boolean;
      
      public var ressourceType:int;
      
      public var selected:Boolean;
      
      public var h:Number;
      
      public var mouseOver:Boolean;
      
      public var sectorId:int;
      
      private var decay:BitmapAnimation;
      
      private var healthbar:Sprite;
      
      private var selectionCircle:Sprite;
      
      private var showingHealth:Boolean;
      
      private var onFloor:Boolean;
      
      private var falling:Boolean;
      
      private var showHealthTimer:Number;
      
      private var params:Array;
      
      private var checkInFrontTimer:Number;
      
      public var decayTime:Number;
      
      public var decayTimer:Number;
      
      public var isDecaying:Boolean;
      
      private var minimapIcon:MovieClip;
      
      private var hasIcon:Boolean;
      
      public var farmId:int;
      
      public function Ressource(param1:GameScreen, param2:int = 0, param3:Number = 0, param4:Number = 0, param5:int = 0, param6:Array = null)
      {
         var _loc7_:int = 0;
         super(ActorType.RESSOURCE,param1);
         this.params = param6;
         this.xPos = param3;
         this.yPos = yPos;
         this.zPos = param4;
         this.selected = false;
         this.ressourceType = param2;
         this.checkInFrontTimer = 0;
         this.mouseOver = false;
         this.decayTime = -1;
         this.decayTimer = Math.random();
         this.isDecaying = false;
         this.hasIcon = false;
         switch(param2)
         {
            case RessourceType.WOOD:
               _loc7_ = MathUtils.getRandomInt(1,3);
               animation = new BitmapAnimation(AnimationDictionary.getInstance().getRessourceAnimation(_loc7_));
               this.hasIcon = true;
               this.collide = false;
               this.size = 17;
               this.h = 80;
               this.qtMax = 80;
               break;
            case RessourceType.ROCK:
               animation = new BitmapAnimation(AnimationDictionary.getInstance().getRessourceAnimation(4));
               this.hasIcon = true;
               this.collide = true;
               this.size = 30;
               this.h = 40;
               this.qtMax = 350;
               break;
            case RessourceType.IRON:
               animation = new BitmapAnimation(AnimationDictionary.getInstance().getRessourceAnimation(5));
               this.hasIcon = true;
               this.collide = true;
               this.size = 30;
               this.h = 40;
               this.qtMax = 400;
               break;
            case RessourceType.GOLD:
               animation = new BitmapAnimation(AnimationDictionary.getInstance().getRessourceAnimation(6));
               this.hasIcon = true;
               this.collide = true;
               this.size = 30;
               this.h = 40;
               this.qtMax = 500;
               break;
            case RessourceType.DEER:
               animation = new BitmapAnimation(AnimationDictionary.getInstance().getRessourceAnimation(7));
               this.collide = true;
               this.size = 17;
               this.h = 25;
               this.qtMax = 60;
               this.decayTime = 40;
               break;
            case RessourceType.CHICKEN:
               animation = new BitmapAnimation(AnimationDictionary.getInstance().getRessourceAnimation(8));
               this.collide = true;
               this.size = 17;
               this.h = 25;
               this.qtMax = 12;
               this.decayTime = 20;
               break;
            case RessourceType.PIG:
               animation = new BitmapAnimation(AnimationDictionary.getInstance().getRessourceAnimation(9));
               this.collide = true;
               this.size = 17;
               this.h = 25;
               this.qtMax = 20;
               this.decayTime = 30;
         }
         if(param5 == 0)
         {
            this.qt = this.qtMax;
         }
         else
         {
            this.qt = param5;
         }
         this.onFloor = false;
         this.falling = false;
         display = new Sprite();
         this.healthbar = new Sprite();
         this.selectionCircle = new Sprite();
         this.selectionCircle.visible = false;
         this.decay = new BitmapAnimation(AnimationDictionary.getInstance().getFxAnimation(FX.DECAY));
         this.decay.bitmap.alpha = 0;
         this.selectionCircle.graphics.lineStyle(2,16776960,1);
         this.selectionCircle.graphics.drawEllipse(-this.size,-this.size / 4,this.size * 2,this.size / 2);
         display.addChild(this.selectionCircle);
         display.addChild(animation.bitmap);
         display.addChild(this.decay.bitmap);
         display.addChild(this.healthbar);
         animation.setFrame(0);
         if(param2 == RessourceType.WOOD)
         {
            display.scaleX = 0.2;
            display.scaleY = 0.2;
            TweenMax.to(display,1,{
               "scaleX":1,
               "scaleY":1,
               "alpha":1,
               "ease":Cubic.easeOut
            });
         }
         if(param2 == RessourceType.DEER)
         {
            if(param6[0] == -1)
            {
               display.scaleX = -1;
               this.healthbar.scaleX = -1;
            }
            this.sectorId = param6[1];
            trace("DEER TEST: " + this.sectorId);
         }
         if(param2 == RessourceType.CHICKEN || param2 == RessourceType.PIG)
         {
            if(param6[0] == -1)
            {
               display.scaleX = -1;
               this.healthbar.scaleX = -1;
            }
            if(param6[1] != null)
            {
               this.farmId = param6[1];
            }
         }
         if(this.hasIcon)
         {
            this.minimapIcon = new (GlobalVariables.assets_sprites.loaderInfo.applicationDomain.getDefinition("minimapIcon"))() as MovieClip;
            param1.hud.visual.minimap.buildings.addChild(this.minimapIcon);
            this.minimapIcon.gotoAndStop(param2 + 19);
            this.minimapIcon.cacheAsBitmap = true;
            this.minimapIcon.mouseChildren = false;
            this.minimapIcon.mouseEnabled = false;
            this.minimapIcon.visible = false;
            this.minimapIcon.y = Math.round(1 + -param1.world.GetGroundElevation(param3) * param1.world.minimapRatio);
            this.minimapIcon.x = Math.round(param3 * param1.world.minimapRatio);
         }
         AddToStage();
         UpdateDisplay();
      }
      
      public function Gather() : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         --this.qt;
         if(this.qt <= 0)
         {
            this.qt = 0;
            alive = false;
         }
         this.UpdateHealthBar();
         var _loc1_:Number = this.qt / this.qtMax;
         if(this.ressourceType == RessourceType.WOOD)
         {
            if(!this.onFloor && !this.falling)
            {
               if(this.qt / this.qtMax <= 0.4)
               {
                  this.falling = true;
                  animation.playLabel("fall",false,this.fallAnimDone);
               }
               else
               {
                  _loc2_ = MathUtils.getRandomInt(1,3);
                  animation.playLabel("hit" + _loc2_,false);
               }
            }
            else if(this.onFloor)
            {
               if(_loc1_ >= 0.3)
               {
                  if(animation.currentLabel != "down1")
                  {
                     animation.playLabel("down1");
                  }
               }
               else if(_loc1_ >= 0.15)
               {
                  if(animation.currentLabel != "down2")
                  {
                     animation.playLabel("down2");
                  }
               }
               else if(animation.currentLabel != "down3")
               {
                  animation.playLabel("down3");
               }
            }
         }
         else if(_loc1_ > 0.75)
         {
            animation.setFrame(0);
         }
         else if(_loc1_ > 0.5)
         {
            animation.setFrame(1);
         }
         else if(_loc1_ > 0.25)
         {
            animation.setFrame(2);
         }
         else
         {
            animation.setFrame(3);
         }
      }
      
      private function fallAnimDone(param1:BitmapAnimation) : void
      {
         this.falling = false;
         this.onFloor = true;
         this.h = 30;
      }
      
      public function UpdateHealthBar() : void
      {
         var _loc1_:int = this.h + 10;
         var _loc2_:int = this.size - 4;
         var _loc3_:int = 3;
         var _loc4_:Number = this.qt / this.qtMax;
         this.healthbar.graphics.clear();
         this.healthbar.graphics.lineStyle(0,16777215,0);
         this.healthbar.graphics.beginFill(3946774,1);
         this.healthbar.graphics.drawRect(-_loc2_,-_loc1_ - _loc3_,_loc2_ * 2,_loc3_);
         this.healthbar.graphics.endFill();
         this.healthbar.graphics.beginFill(16445019,1);
         this.healthbar.graphics.drawRect(-_loc2_,-_loc1_ - _loc3_,_loc2_ * 2 * _loc4_,_loc3_);
         this.healthbar.graphics.endFill();
         this.healthbar.graphics.beginFill(0,0);
         this.healthbar.graphics.lineStyle(1,0,0.7,true);
         this.healthbar.graphics.drawRect(-_loc2_ - 1,-_loc1_ - 1 - _loc3_,_loc2_ * 2 + 1,_loc3_ + 1);
         this.healthbar.graphics.endFill();
         this.showHealthTimer = 2.1;
      }
      
      private function clearHealthBar() : void
      {
         this.healthbar.graphics.clear();
      }
      
      public function CheckInfront() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Actor = null;
         var _loc5_:int = 0;
         var _loc1_:Boolean = false;
         if(onStage)
         {
            _loc2_ = game.actorsOnStage.indexOf(this);
            _loc3_ = 0;
            while(_loc3_ < game.actorsOnStage.length)
            {
               _loc4_ = game.actorsOnStage[_loc3_];
               if(_loc4_.zPos < zPos)
               {
                  _loc5_ = Math.abs(_loc4_.xPos - xPos);
                  if(this.ressourceType == RessourceType.WOOD)
                  {
                     if(_loc4_.type == ActorType.UNIT)
                     {
                        if(_loc5_ < 30)
                        {
                           _loc1_ = true;
                        }
                     }
                     if(_loc4_.type == ActorType.BUILDING)
                     {
                        if(_loc5_ < 30)
                        {
                           _loc1_ = true;
                        }
                     }
                  }
               }
               _loc3_++;
            }
            if(_loc1_)
            {
               animation.bitmap.alpha = 0.5;
            }
            else
            {
               animation.bitmap.alpha = 1;
            }
         }
      }
      
      public function Select() : void
      {
         this.selected = true;
      }
      
      public function Deselect() : void
      {
         this.selected = false;
      }
      
      public function Render(param1:Number) : void
      {
         if(this.hasIcon)
         {
            if(this.minimapIcon != null)
            {
               if(fov_hidden && this.minimapIcon.visible)
               {
                  this.minimapIcon.visible = false;
               }
               else if(!fov_hidden && !this.minimapIcon.visible)
               {
                  this.minimapIcon.visible = true;
               }
            }
            if(this.minimapIcon != null)
            {
               if(!fov_hidden)
               {
                  this.minimapIcon.y = Math.round(1 + -game.world.GetGroundElevation(xPos) * game.world.minimapRatio);
               }
            }
         }
         if(this.decayTime > 0 && !this.isDecaying)
         {
            this.decayTimer += param1;
            if(this.decayTimer >= this.decayTime)
            {
               this.StartDecay();
            }
         }
         if(this.isDecaying)
         {
            if(onStage)
            {
               this.decay.render(param1 / 2);
            }
            this.decayTimer += param1;
            if(this.decayTimer >= 2)
            {
               this.decayTimer = 0;
               this.Gather();
            }
         }
         if(onStage)
         {
            if(this.selectionCircle.visible)
            {
               if(!this.selected && !marked && !this.mouseOver)
               {
                  this.selectionCircle.visible = false;
               }
            }
            else if(this.selected || marked || this.mouseOver)
            {
               this.selectionCircle.visible = true;
            }
            this.checkInFrontTimer += param1;
            if(this.checkInFrontTimer >= 0.3)
            {
               this.CheckInfront();
               this.checkInFrontTimer = 0;
            }
            if(this.selectionCircle.visible)
            {
               this.UpdateHealthBar();
               this.showHealthTimer = 0.01;
            }
            else if(this.showHealthTimer > 0)
            {
               this.showHealthTimer -= param1;
               if(this.showHealthTimer <= 0)
               {
                  this.clearHealthBar();
               }
            }
            animation.render(param1);
         }
      }
      
      public function StartDecay(param1:Number = 0) : void
      {
         this.isDecaying = true;
         this.decay.playLabel("anim");
         TweenMax.to(this.decay.bitmap,0.5,{"alpha":1});
         this.decayTimer = param1;
      }
      
      public function Unload() : void
      {
         alive = false;
      }
      
      public function Destroy() : void
      {
         this.farmId = 0;
         if(this.selected)
         {
            game.control.ClearRessourceSelection();
            game.hud.Selection_Clear();
         }
         if(this.hasIcon)
         {
            game.hud.visual.minimap.buildings.removeChild(this.minimapIcon);
            this.minimapIcon = null;
         }
         TweenMax.killTweensOf(this.decay.bitmap);
         display.removeChild(this.selectionCircle);
         display.removeChild(animation.bitmap);
         display.removeChild(this.decay.bitmap);
         display.removeChild(this.healthbar);
         this.healthbar.graphics.clear();
         this.healthbar = null;
         this.selectionCircle.graphics.clear();
         this.selectionCircle = null;
         this.decay.destroy();
         this.decay = null;
         animation.destroy();
         animation = null;
         display = null;
      }
   }
}

