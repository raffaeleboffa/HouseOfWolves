package net.Louissi.Frey.game.actors
{
   import com.greensock.TweenMax;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import net.Louissi.Frey.dataType.BuildingType;
   import net.Louissi.Frey.dataType.FX;
   import net.Louissi.Frey.dataType.Faction;
   import net.Louissi.Frey.dataType.ObjectiveType;
   import net.Louissi.Frey.dataType.ProjectileType;
   import net.Louissi.Frey.dataType.RessourceType;
   import net.Louissi.Frey.dataType.SessionRessourceType;
   import net.Louissi.Frey.dataType.StatType;
   import net.Louissi.Frey.dataType.UnitType;
   import net.Louissi.Frey.dataType.UpgradeType;
   import net.Louissi.Frey.game.actors.base.Actor;
   import net.Louissi.Frey.game.actors.base.IActor;
   import net.Louissi.Frey.global.AnimationDictionary;
   import net.Louissi.Frey.global.GlobalVariables;
   import net.Louissi.Frey.screens.GameScreen;
   import net.Louissi.Frey.utils.SoundUtils;
   import net.louissi.GameEngine.Animations.BitmapAnimation;
   import net.louissi.GameEngine.Global.GlobalVars;
   import net.louissi.GameEngine.Utils.MathUtils;
   
   public class Unit extends Actor implements IActor
   {
      
      public static const STATE_IDLE:int = 0;
      
      public static const STATE_MOVETO:int = 1;
      
      public static const STATE_ATTACK_UNIT:int = 2;
      
      public static const STATE_ATTACK_BUILDING:int = 3;
      
      public static const STATE_CHOP:int = 4;
      
      public static const STATE_BUILD_BUILDING:int = 5;
      
      public static const STATE_RETURN_RESSOURCE:int = 6;
      
      public static const STATE_DEAD:int = 7;
      
      public static const STATE_WAITFORCARCASS:int = 8;
      
      public static const STATE_SPECIAL:int = 9;
      
      public static const STATE_STUNNED:int = 10;
      
      private const ENGAGE_NEVER:int = 0;
      
      private const ENGAGE_DEFEND:int = 1;
      
      private const ENGAGE_ON_SIGHT:int = 2;
      
      private var projectileType:int;
      
      private var ctrlSprite:Sprite;
      
      private var ctrlAnim:BitmapAnimation;
      
      private var chargeSprite:Sprite;
      
      private var chargeAnim:BitmapAnimation;
      
      private var stunnedSprite:Sprite;
      
      private var stunnedAnim:BitmapAnimation;
      
      private var minimapIcon:MovieClip;
      
      private var healthbar:Sprite;
      
      private var unitDisplay:Sprite;
      
      private var killDisplay:Sprite;
      
      private var killAnim:BitmapAnimation;
      
      private var debugTXT:TextField;
      
      private var selectionCircle:Sprite;
      
      private var showingHealth:Boolean;
      
      private var showHealthTimer:Number;
      
      private var carryAnim:BitmapAnimation;
      
      public var mouseOver:Boolean;
      
      public var moveToX:int;
      
      public var moveToZ:int;
      
      public var vx:Number;
      
      public var vz:Number;
      
      private var side:int = 1;
      
      private var zMax:Number = 100;
      
      public var fov:int;
      
      public var selected:Boolean;
      
      public var state:int;
      
      public var controlGroup:int = -1;
      
      public var attackers:Vector.<Unit>;
      
      public var nbChallengers:int;
      
      public var targetUnit:Unit;
      
      public var targetRessource:Ressource;
      
      public var targetBuilding:Building;
      
      private var targetUnitInRange:Boolean;
      
      private var targetBuildingInRange:Boolean;
      
      private var targetRessourceInRange:Boolean;
      
      public var targetPriorityBuildings:Boolean;
      
      private var isAttacking:Boolean;
      
      private var isBuilding:Boolean;
      
      private var isGathering:Boolean;
      
      private var isHunting:Boolean;
      
      private var isSpecialing:Boolean;
      
      private var wasMoving:Boolean;
      
      private var wasAttacking:Boolean;
      
      private var wasGathering:Boolean;
      
      private var wasBuilding:Boolean;
      
      private var wasReturning:Boolean;
      
      private var wasHunting:Boolean;
      
      private var engageRule:int;
      
      public var engageRange:Number;
      
      private var rangedRange:Number = 120;
      
      private var meleeRange:Number = 5;
      
      private var chopRange:Number = 5;
      
      private var buildRange:Number = 5;
      
      private var soundTimer_hurt:Number;
      
      private var ranged:Boolean;
      
      private var engagedVx:Number;
      
      private var engagedVz:Number;
      
      private var lastBuildType:int;
      
      private var borrowedHpUnit:Boolean;
      
      private var borrowedHpBuilding:Boolean;
      
      public var isCarrying:Boolean;
      
      public var damage:int;
      
      public var unitType:int;
      
      public var faction:int;
      
      public var h:int;
      
      public var size:int;
      
      public var hp:Number;
      
      public var mana:Number;
      
      public var hpSoon:Number;
      
      public var hpMax:Number;
      
      public var manaMax:Number;
      
      private var speedGain:Number;
      
      private var speedMax:Number;
      
      private var regenTimer:Number;
      
      private var ressource_hits:int;
      
      private var ressource_hits_max:int;
      
      public var ressourceType:int = 0;
      
      public var sectorId:int;
      
      private var tickerTrouble:Number;
      
      private var tickerWildTrouble:int;
      
      private var tickerWildLost:int;
      
      private var tickerWildSector:int;
      
      private var tickerDeath:Number;
      
      private var tickerCarcass:Number;
      
      private var params:Array;
      
      public var farmId:int;
      
      private var bulletStartX:Number;
      
      private var bulletStartY:Number;
      
      public var xSound:int;
      
      public var bonusDamage:int;
      
      public var effect_heal:int;
      
      public var effect_charge:int;
      
      public var effect_stunned:int;
      
      private var spellCost:int;
      
      private var effect_ticker:Number;
      
      private var effect_emitTimer:Number;
      
      public function Unit(param1:GameScreen, param2:int, param3:int, param4:Number = 0, param5:Number = 0, param6:Number = 0, param7:Array = null, param8:Boolean = false)
      {
         super(ActorType.UNIT,param1);
         if(!param8)
         {
            GlobalVariables.gameProfile.Track_Unit_Created(param2);
         }
         this.state = STATE_IDLE;
         this.selected = false;
         this.borrowedHpBuilding = false;
         this.borrowedHpUnit = false;
         this.params = param7;
         this.xPos = param4;
         this.yPos = param5;
         this.zPos = param6;
         this.vx = 0;
         this.vz = 0;
         this.unitType = param2;
         this.faction = param3;
         this.effect_emitTimer = Math.random();
         this.effect_ticker = 0;
         this.fov = 200;
         this.mana = 0;
         this.manaMax = 0;
         this.hp = GlobalVariables.stats_units[param2][0];
         this.hpMax = this.hp;
         this.damage = GlobalVariables.stats_units[param2][1];
         this.bonusDamage = 0;
         this.speedGain = GlobalVariables.stats_units[param2][2];
         this.speedMax = GlobalVariables.stats_units[param2][3];
         this.size = GlobalVariables.stats_units[param2][4];
         this.h = GlobalVariables.stats_units[param2][5];
         this.ranged = GlobalVariables.stats_units[param2][6];
         this.rangedRange = 120;
         this.hpSoon = this.hp;
         this.moveToX = param4;
         this.moveToZ = param6;
         this.UpdateStats();
         this.engageRule = this.ENGAGE_ON_SIGHT;
         this.engageRange = 180;
         this.engagedVx = 0;
         this.engagedVz = 0;
         this.regenTimer = 0;
         this.targetUnitInRange = false;
         this.targetBuildingInRange = false;
         this.targetRessourceInRange = false;
         this.targetPriorityBuildings = false;
         this.targetUnit = null;
         this.targetRessource = null;
         this.targetBuilding = null;
         this.bulletStartX = 0;
         this.bulletStartY = 0;
         this.isCarrying = false;
         this.isAttacking = false;
         this.isBuilding = false;
         this.isGathering = false;
         this.isHunting = false;
         this.isSpecialing = false;
         this.wasAttacking = false;
         this.wasHunting = false;
         this.wasBuilding = false;
         this.wasGathering = false;
         this.wasMoving = false;
         this.wasReturning = false;
         this.mouseOver = false;
         this.minimapIcon = new (GlobalVariables.assets_sprites.loaderInfo.applicationDomain.getDefinition("minimapIcon"))() as MovieClip;
         this.minimapIcon.cacheAsBitmap = true;
         this.minimapIcon.mouseChildren = false;
         this.minimapIcon.mouseEnabled = false;
         this.minimapIcon.visible = false;
         param1.hud.visual.minimap.units.addChild(this.minimapIcon);
         if(param3 == Faction.PLAYER)
         {
            this.minimapIcon.gotoAndStop(16);
         }
         else if(param3 == Faction.CRITTER)
         {
            this.minimapIcon.gotoAndStop(18);
         }
         else
         {
            this.minimapIcon.gotoAndStop(17);
         }
         this.projectileType = 1;
         this.mana = 0;
         this.manaMax = 0;
         if(param2 == UnitType.PLAYER_HORSE_KNIGHT || param2 == UnitType.PLAYER_WIZARD || param2 == UnitType.ENEMY_BERZERK)
         {
            this.mana = 100;
            this.manaMax = this.mana;
         }
         switch(param2)
         {
            case UnitType.PLAYER_ARCHER:
            case UnitType.ENEMY_ARCHER:
               this.projectileType = ProjectileType.ARROW;
               break;
            case UnitType.PLAYER_CATAPULT:
            case UnitType.ENEMY_CATAPULT:
               this.projectileType = ProjectileType.CATAPULT;
               break;
            case UnitType.PLAYER_WIZARD:
               this.projectileType = ProjectileType.FIREBALL_ORANGE;
               this.mana = 100;
               this.manaMax = this.mana;
               this.spellCost = 75;
               break;
            case UnitType.PLAYER_HORSE_KNIGHT:
               this.mana = 100;
               this.manaMax = this.mana;
               this.spellCost = 100;
               break;
            case UnitType.ENEMY_BERZERK:
               this.mana = 100;
               this.manaMax = this.mana;
               this.spellCost = 60;
               break;
            case UnitType.ENEMY_WIZARD:
            case UnitType.TROLL_CHAMAN:
               this.projectileType = ProjectileType.FIREBALL_RED;
         }
         this.attackers = new Vector.<Unit>();
         this.nbChallengers = 0;
         this.tickerTrouble = 0;
         this.tickerWildTrouble = 0;
         this.tickerWildSector = 0;
         this.tickerWildLost = 0;
         this.tickerCarcass = 0;
         this.tickerDeath = 0;
         this.showHealthTimer = 0;
         this.showingHealth = false;
         this.ressource_hits = 0;
         this.ressourceType = -1;
         this.lastBuildType = -1;
         if(param2 == UnitType.WILD_DEER)
         {
            this.sectorId = param7[0];
         }
         else if(param2 == UnitType.WILD_PIG || param2 == UnitType.WILD_CHICKEN)
         {
            this.farmId = param7[0];
         }
         this.debugTXT = new TextField();
         this.debugTXT.width = 200;
         this.debugTXT.selectable = false;
         this.debugTXT.height = 50;
         this.debugTXT.textColor = 16777215;
         this.debugTXT.y = -50;
         this.debugTXT.filters = [new GlowFilter(0,1,1.3,1.3,10,1)];
         display = new Sprite();
         this.healthbar = new Sprite();
         this.unitDisplay = new Sprite();
         this.unitDisplay.alpha = 0;
         if(param2 == UnitType.ENEMY_KING)
         {
            this.killAnim = new BitmapAnimation(AnimationDictionary.getInstance().getFxAnimation(FX.KILL_LORD));
            this.killDisplay = new Sprite();
            this.killDisplay.y = -75;
            this.killDisplay.alpha = 0;
            TweenMax.to(this.killDisplay,2,{"alpha":1});
            this.killAnim.setFrame(0);
            this.killDisplay.addChild(this.killAnim.bitmap);
            display.addChild(this.killDisplay);
         }
         this.ctrlSprite = new Sprite();
         this.ctrlAnim = new BitmapAnimation(AnimationDictionary.getInstance().getFxAnimation(FX.CTRL_GROUP));
         this.ctrlSprite.addChild(this.ctrlAnim.bitmap);
         this.ctrlAnim.setFrame(0);
         this.ctrlSprite.y = -this.h - 50;
         this.ctrlSprite.visible = false;
         this.chargeSprite = new Sprite();
         this.chargeAnim = new BitmapAnimation(AnimationDictionary.getInstance().getFxAnimation(FX.CHARGED));
         this.chargeSprite.addChild(this.chargeAnim.bitmap);
         this.chargeAnim.playLabel("anim");
         this.chargeAnim.fps = 20;
         this.chargeSprite.y = 0;
         this.chargeSprite.visible = false;
         this.stunnedSprite = new Sprite();
         this.stunnedAnim = new BitmapAnimation(AnimationDictionary.getInstance().getFxAnimation(FX.STUNNED));
         this.stunnedAnim.fps = 30;
         this.stunnedAnim.playLabel("anim");
         this.stunnedSprite.addChild(this.stunnedAnim.bitmap);
         this.stunnedSprite.y = -this.h - 7;
         this.stunnedSprite.visible = false;
         this.selectionCircle = new Sprite();
         this.selectionCircle.visible = false;
         switch(param3)
         {
            case Faction.CRITTER:
               this.selectionCircle.graphics.lineStyle(2,16776960,1);
               break;
            case Faction.NEUTRAL:
               this.selectionCircle.graphics.lineStyle(2,65535,1);
               break;
            case Faction.PLAYER:
               this.selectionCircle.graphics.lineStyle(2,65280,1);
               break;
            case Faction.DARK:
               this.selectionCircle.graphics.lineStyle(2,12189951,1);
               break;
            case Faction.ENEMY:
               this.selectionCircle.graphics.lineStyle(2,16711680,1);
         }
         switch(param2)
         {
            case UnitType.PLAYER_ARCHER:
            case UnitType.PLAYER_SETTLER:
            case UnitType.TROLL_ARCHER:
            case UnitType.ENEMY_ARCHER:
               this.bulletStartX = 7;
               this.bulletStartY = 22;
               break;
            case UnitType.TROLL_CHAMAN:
            case UnitType.PLAYER_WIZARD:
            case UnitType.ENEMY_WIZARD:
               this.bulletStartX = 16;
               this.bulletStartY = 39;
               break;
            case UnitType.PLAYER_CATAPULT:
            case UnitType.ENEMY_CATAPULT:
               this.bulletStartX = 8;
               this.bulletStartY = 44;
         }
         this.selectionCircle.graphics.drawEllipse(-this.size,-this.size / 4,this.size * 2,this.size / 2);
         display.addChild(this.selectionCircle);
         display.addChild(this.unitDisplay);
         display.addChild(this.healthbar);
         display.addChild(this.stunnedSprite);
         display.addChild(this.chargeSprite);
         display.addChild(this.ctrlSprite);
         if(param2 == UnitType.PLAYER_SETTLER)
         {
            this.carryAnim = new BitmapAnimation(AnimationDictionary.getInstance().getFxAnimation(FX.CARRY));
            this.carryAnim.setFrame(0);
            display.addChild(this.carryAnim.bitmap);
            this.carryAnim.bitmap.visible = false;
         }
         animation = new BitmapAnimation(AnimationDictionary.getInstance().getUnitAnimation(param2 + 1));
         this.unitDisplay.addChild(animation.bitmap);
         TweenMax.to(this.unitDisplay,1,{"alpha":1});
         this.State_Idle_Enter();
         UpdateDisplay();
         CheckVisible();
      }
      
      public function UpdateStats() : void
      {
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         this.bonusDamage = game.GetUnitBonusDamage(this.unitType);
         var _loc1_:Number = 0;
         var _loc2_:Number = 0;
         var _loc3_:Number = 0;
         var _loc4_:Number = 0;
         if(this.unitType == UnitType.PLAYER_ARCHER || this.unitType == UnitType.PLAYER_SETTLER)
         {
            if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.BOW_1) == 1)
            {
               _loc3_ += GlobalVariables.stats_upgrades[UpgradeType.BOW_1][2];
            }
            else if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.BOW_2) == 1)
            {
               _loc3_ += GlobalVariables.stats_upgrades[UpgradeType.BOW_2][2];
            }
         }
         if(this.unitType == UnitType.PLAYER_CATAPULT)
         {
            if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.CATAPULT) == 1)
            {
               _loc3_ += GlobalVariables.stats_upgrades[UpgradeType.CATAPULT][2];
            }
         }
         if(this.faction == Faction.PLAYER)
         {
            if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.ARMOR_1) == 1)
            {
               _loc1_ += GlobalVariables.stats_upgrades[UpgradeType.ARMOR_1][2];
            }
            else if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.ARMOR_2) == 1)
            {
               _loc1_ += GlobalVariables.stats_upgrades[UpgradeType.ARMOR_2][2];
            }
         }
         if(this.unitType == UnitType.PLAYER_HORSE_KNIGHT)
         {
            if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.KNIGHT) == 1)
            {
               _loc2_ += GlobalVariables.stats_upgrades[UpgradeType.KNIGHT][2];
            }
         }
         if(this.unitType == UnitType.PLAYER_WIZARD)
         {
            if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.WIZARD) == 1)
            {
               _loc2_ += GlobalVariables.stats_upgrades[UpgradeType.WIZARD][2];
            }
         }
         var _loc5_:Number = this.mana;
         var _loc6_:Number = this.manaMax;
         var _loc7_:Number = this.hp;
         var _loc8_:Number = this.hpMax;
         var _loc9_:Number = this.hpSoon;
         var _loc13_:int = 0;
         _loc12_ = GlobalVariables.stats_units[this.unitType][0] * (1 + _loc1_);
         if(this.unitType == UnitType.PLAYER_WIZARD || this.unitType == UnitType.PLAYER_HORSE_KNIGHT || this.unitType == UnitType.ENEMY_BERZERK)
         {
            _loc13_ = 100 * (1 + _loc2_);
         }
         if(_loc12_ > _loc8_)
         {
            this.hp += _loc12_ - _loc8_;
            this.hpSoon += _loc12_ - _loc8_;
            this.hpMax = _loc12_;
         }
         if(_loc13_ > _loc6_)
         {
            this.mana += _loc13_ - _loc6_;
            this.manaMax = _loc13_;
         }
         this.releaseBorrowedHp();
         this.speedGain = GlobalVariables.stats_units[this.unitType][2] * (1 + _loc4_);
         this.speedMax = GlobalVariables.stats_units[this.unitType][3] * (1 + _loc4_);
         this.rangedRange = 120 * (1 + _loc3_);
      }
      
      public function SetControlGroup(param1:int) : void
      {
         this.controlGroup = param1;
         if(this.faction == Faction.PLAYER)
         {
            if(this.controlGroup != -1)
            {
               this.ctrlSprite.visible = true;
               this.ctrlAnim.setFrame(this.controlGroup);
            }
            else if(this.ctrlSprite.visible && this.controlGroup == -1)
            {
               this.ctrlSprite.visible = false;
            }
         }
      }
      
      public function Select() : void
      {
         this.selected = true;
         if(this.faction == Faction.PLAYER && this.unitType == UnitType.PLAYER_SETTLER)
         {
            game.Done_Select();
         }
      }
      
      public function Deselect() : void
      {
         this.selected = false;
      }
      
      public function Damage(param1:Number, param2:Number, param3:Number) : void
      {
         this.hp -= param1;
         this.vx += param2 * 200;
         this.vz += param3 * 200;
         if(this.hp <= 0)
         {
            this.hp = 0;
            this.hpSoon = 0;
         }
         if(MathUtils.getRandomTrue(0.5) && this.soundTimer_hurt >= 1)
         {
            this.soundTimer_hurt = 0;
            SoundUtils.Unit_Hurt(this.xSound,this.unitType);
         }
         this.showHealthTimer = 1;
         this.updateHealthBar();
      }
      
      public function Effect_Charge(param1:int) : void
      {
         this.effect_charge += param1;
         if(this.effect_charge > 4)
         {
            this.effect_charge = 4;
         }
         TweenMax.to(this.unitDisplay,0.2,{"colorMatrixFilter":{
            "colorize":16777164,
            "amount":0.4,
            "brightness":1.8
         }});
         TweenMax.to(this.unitDisplay,0.4,{
            "delay":0.21,
            "colorMatrixFilter":{}
         });
      }
      
      public function Effect_Stun(param1:int, param2:int) : void
      {
         this.effect_stunned += param2;
         if(this.effect_stunned > 4)
         {
            this.effect_stunned = 10;
         }
         this.Damage(param1,0,0);
         this.State_Stunned_Enter();
         TweenMax.to(this.unitDisplay,0.2,{"colorMatrixFilter":{
            "colorize":16737894,
            "amount":0.7,
            "contrast":1.4,
            "brightness":2
         }});
         TweenMax.to(this.unitDisplay,0.4,{
            "delay":0.21,
            "colorMatrixFilter":{}
         });
      }
      
      public function Effect_Heal(param1:int, param2:int) : void
      {
         if(this.hp < this.hpMax)
         {
            this.hp += param1;
            this.hpSoon += param1;
            TweenMax.to(this.unitDisplay,0.8,{"tint":6749952});
            TweenMax.to(this.unitDisplay,0.2,{
               "delay":0.2,
               "removeTint":true
            });
            this.showHealthTimer = 1;
            this.updateHealthBar();
         }
         this.effect_heal += param2;
         if(this.effect_heal > 10)
         {
            this.effect_heal = 10;
         }
         if(this.hp >= this.hpMax)
         {
            this.hp = this.hpMax;
            this.hpSoon = this.hp;
         }
      }
      
      public function Render(param1:Number) : void
      {
         this.regenTimer += param1;
         if(this.regenTimer >= 1)
         {
            this.regenerate();
            this.regenTimer = 0;
         }
         if(this.faction == Faction.PLAYER)
         {
            if(xPos < game.control.minActionX)
            {
               xPos = game.control.minActionX;
            }
            if(xPos > game.control.maxActionX)
            {
               xPos = game.control.maxActionX;
            }
         }
         this.effect_ticker += param1;
         if(this.effect_ticker >= 1)
         {
            this.effect_ticker = 0;
            if(this.effect_heal > 0)
            {
               --this.effect_heal;
               if(this.hp < this.hpMax)
               {
                  this.Effect_Heal(5,0);
               }
            }
            if(this.effect_charge > 0)
            {
               --this.effect_charge;
            }
            if(this.effect_stunned > 0)
            {
               --this.effect_stunned;
            }
         }
         if(this.effect_charge > 0)
         {
            if(onStage)
            {
               if(!this.chargeSprite.visible)
               {
                  this.chargeSprite.visible = true;
               }
               this.chargeAnim.render(param1);
            }
         }
         else if(onStage)
         {
            if(this.chargeSprite.visible)
            {
               this.chargeSprite.visible = false;
            }
         }
         if(this.effect_stunned > 0)
         {
            if(onStage)
            {
               if(!this.stunnedSprite.visible)
               {
                  this.stunnedSprite.visible = true;
               }
               this.stunnedAnim.render(param1);
            }
         }
         else if(onStage)
         {
            if(this.stunnedSprite.visible)
            {
               this.stunnedSprite.visible = false;
            }
         }
         if(this.effect_heal > 0)
         {
            this.effect_emitTimer += param1;
            if(this.effect_emitTimer >= 0.5)
            {
               if(this.hp < this.hpMax)
               {
                  game.AddActor(new HealFx(game,xPos - this.size + Math.random() * this.size * 2,yPos + Math.random() * this.h,zPos + 1));
               }
               this.effect_emitTimer = 0;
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
            if(this.faction == Faction.PLAYER)
            {
               if(this.ctrlSprite.visible == false && this.controlGroup != -1)
               {
                  this.ctrlSprite.visible = true;
                  this.ctrlAnim.setFrame(this.controlGroup);
               }
               else if(this.ctrlSprite.visible && this.controlGroup == -1)
               {
                  this.ctrlSprite.visible = false;
               }
            }
         }
         if(this.hp <= 0 && this.state != STATE_DEAD)
         {
            this.State_Die_Enter();
         }
         this.soundTimer_hurt += param1;
         this.xSound = xPos - game.cameraX - GlobalVars.stageWidth / 2;
         switch(this.state)
         {
            case STATE_IDLE:
               this.State_Idle_Render(param1);
               break;
            case STATE_MOVETO:
               this.State_MoveTo_Render(param1);
               break;
            case STATE_ATTACK_UNIT:
               this.State_EngageUnit_Render(param1);
               break;
            case STATE_CHOP:
               this.State_Ressource_Render(param1);
               break;
            case STATE_BUILD_BUILDING:
            case STATE_ATTACK_BUILDING:
            case STATE_RETURN_RESSOURCE:
               this.State_EngageBuilding_Render(param1);
               break;
            case STATE_DEAD:
               this.State_Die_Render(param1);
               break;
            case STATE_WAITFORCARCASS:
               this.State_WaitForCarcass_Render(param1);
               break;
            case STATE_STUNNED:
               this.State_Stunned_Render(param1);
         }
         var _loc2_:Number = 6;
         if(this.isAttacking)
         {
            if(this.unitType == UnitType.PLAYER_ARCHER)
            {
               _loc2_ = 10;
            }
            else
            {
               _loc2_ = 15;
            }
         }
         if(this.effect_charge > 0)
         {
            _loc2_ = 10;
         }
         this.vx /= 1 + _loc2_ * param1;
         this.vz /= 1 + _loc2_ * param1;
         if(this.effect_charge <= 0)
         {
            this.vx = Math.max(-this.speedMax,Math.min(this.speedMax,this.vx));
            this.vz = Math.max(-this.speedMax,Math.min(this.speedMax,this.vz));
         }
         else if(this.effect_charge <= 0)
         {
            this.vx = Math.max(-this.speedMax * 1.4,Math.min(this.speedMax * 1.4,this.vx));
            this.vz = Math.max(-this.speedMax * 1.4,Math.min(this.speedMax * 1.4,this.vz));
         }
         xPos += this.vx * param1;
         zPos += this.vz * param1;
         if(zPos < 0)
         {
            zPos = 0;
            if(this.vz < 0)
            {
               this.vz *= -1;
            }
         }
         else if(zPos > this.zMax)
         {
            zPos = this.zMax;
            if(this.vz > 0)
            {
               this.vz *= -1;
            }
         }
         if(onStage)
         {
            if(this.selectionCircle.visible)
            {
               this.updateHealthBar();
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
         }
         animation.render(param1);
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
               this.minimapIcon.y = Math.round(2 + -game.world.GetGroundElevation(xPos) * game.world.minimapRatio);
               this.minimapIcon.x = Math.round(xPos * game.world.minimapRatio);
            }
         }
      }
      
      public function Order_Move(param1:Number, param2:Number, param3:Boolean = false) : void
      {
         if(this.state == STATE_STUNNED || this.state == STATE_SPECIAL)
         {
            return;
         }
         this.releaseBorrowedHp();
         this.moveToX = param1;
         this.moveToZ = param2;
         if(param3)
         {
            this.engageRule = this.ENGAGE_ON_SIGHT;
         }
         else
         {
            this.engageRule = this.ENGAGE_NEVER;
         }
         this.State_MoveTo_Enter(param1,param2);
         if(this.faction == Faction.PLAYER && this.unitType == UnitType.PLAYER_SETTLER)
         {
            game.Done_Move();
         }
      }
      
      public function Order_Stop() : void
      {
         if(this.state == STATE_STUNNED || this.state == STATE_SPECIAL)
         {
            return;
         }
         this.releaseBorrowedHp();
         this.moveToX = xPos;
         this.moveToZ = zPos;
         this.engageRule = this.ENGAGE_ON_SIGHT;
         this.State_Idle_Enter();
      }
      
      public function Order_Guard() : void
      {
         if(this.state == STATE_STUNNED || this.state == STATE_SPECIAL)
         {
            return;
         }
         this.releaseBorrowedHp();
         this.moveToX = xPos;
         this.moveToZ = zPos;
         this.engageRule = this.ENGAGE_DEFEND;
         this.State_Idle_Enter();
      }
      
      public function Order_AttackUnit(param1:Unit) : void
      {
         if(this.state == STATE_STUNNED || this.state == STATE_SPECIAL)
         {
            return;
         }
         this.releaseBorrowedHp();
         if(param1 != null)
         {
            this.engageRule = this.ENGAGE_ON_SIGHT;
            this.targetPriorityBuildings = false;
            this.State_EngageUnit_Enter(param1);
            trace("ATTACK UNIT");
         }
      }
      
      public function Order_AttackBuilding(param1:Building) : void
      {
         if(this.state == STATE_STUNNED || this.state == STATE_SPECIAL)
         {
            return;
         }
         this.releaseBorrowedHp();
         this.targetPriorityBuildings = true;
         this.engageRule = this.ENGAGE_DEFEND;
         this.State_EngageBuilding_Enter(param1,STATE_ATTACK_BUILDING);
      }
      
      public function Order_Gather(param1:Ressource) : void
      {
         var _loc2_:Building = null;
         if(this.state == STATE_STUNNED || this.state == STATE_SPECIAL)
         {
            return;
         }
         this.releaseBorrowedHp();
         if(GlobalVariables.gameProfile.Read_Stat(StatType.SWITCH_SETTLER_GATHERING) == 1)
         {
            if(!this.isCarrying)
            {
               this.State_Ressource_Enter(param1);
            }
            else if(this.ressourceType == param1.ressourceType)
            {
               _loc2_ = this.getBuilding([BuildingType.HUT],600,[this.faction],true,false);
               if(_loc2_ != null)
               {
                  this.State_EngageBuilding_Enter(_loc2_,STATE_RETURN_RESSOURCE);
               }
            }
            else
            {
               this.ressourceType = param1.ressourceType;
               this.ressource_hits = 0;
               this.isCarrying = false;
               this.targetBuilding = null;
               this.carryAnim.bitmap.visible = false;
               this.State_Ressource_Enter(param1);
            }
         }
      }
      
      public function Order_Hunt(param1:Unit) : void
      {
         var _loc2_:Building = null;
         if(this.state == STATE_STUNNED || this.state == STATE_SPECIAL)
         {
            return;
         }
         this.releaseBorrowedHp();
         if(param1 == null)
         {
            return;
         }
         if(GlobalVariables.gameProfile.Read_Stat(StatType.SWITCH_SETTLER_HUNTING) == 1)
         {
            if(this.isCarrying && (this.ressourceType == RessourceType.DEER || this.ressourceType == RessourceType.CHICKEN || this.ressourceType == RessourceType.PIG))
            {
               _loc2_ = this.getBuilding([BuildingType.HUT],600,[this.faction],true,false);
               if(_loc2_ != null)
               {
                  this.State_EngageBuilding_Enter(_loc2_,STATE_RETURN_RESSOURCE);
                  return;
               }
            }
         }
         this.wasHunting = true;
         this.wasBuilding = false;
         this.wasMoving = false;
         this.wasAttacking = false;
         this.wasBuilding = false;
         this.wasGathering = false;
         this.isGathering = false;
         this.isAttacking = false;
         this.isCarrying = false;
         this.State_EngageUnit_Enter(param1);
      }
      
      public function Order_Build(param1:Building) : void
      {
         var _loc2_:Building = null;
         if(this.state == STATE_STUNNED || this.state == STATE_SPECIAL)
         {
            return;
         }
         this.releaseBorrowedHp();
         if(param1.underConstruction)
         {
            if(GlobalVariables.gameProfile.Read_Stat(StatType.SWITCH_SETTLER_REPAIR) == 1)
            {
               this.State_EngageBuilding_Enter(param1,STATE_BUILD_BUILDING);
            }
            return;
         }
         if(this.isCarrying)
         {
            _loc2_ = this.getBuilding([BuildingType.HUT],600,[this.faction],true,false);
            if(_loc2_ != null)
            {
               this.State_EngageBuilding_Enter(_loc2_,STATE_RETURN_RESSOURCE);
               return;
            }
         }
         else if(param1.hp < param1.hpMax)
         {
            this.State_EngageBuilding_Enter(param1,STATE_BUILD_BUILDING);
            return;
         }
      }
      
      private function CheckCollisions(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc8_:int = 0;
         var _loc9_:Unit = null;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc5_:Number = 10;
         var _loc6_:int = game.actorsUnits.indexOf(this);
         var _loc7_:int = 5;
         var _loc10_:Number = 100;
         var _loc13_:Number = 0;
         _loc8_ = 1;
         while(_loc8_ < _loc7_)
         {
            if(_loc6_ + _loc8_ < game.actorsUnits.length)
            {
               _loc9_ = game.actorsUnits[_loc6_ + _loc8_];
               _loc2_ = xPos - _loc9_.xPos;
               _loc3_ = zPos - _loc9_.zPos;
               if(_loc9_.hp > 0)
               {
                  if(Math.abs(_loc2_) <= this.size + _loc9_.size && Math.abs(_loc3_) <= this.size + _loc9_.size)
                  {
                     _loc4_ = _loc2_ * _loc2_ + _loc3_ * _loc3_;
                     if(_loc4_ == 0)
                     {
                        _loc4_ = 0.001;
                     }
                     if(_loc4_ < (this.size + _loc9_.size) * (this.size + _loc9_.size))
                     {
                        _loc13_ = 1 - _loc4_ / ((this.size + _loc9_.size) * (this.size + _loc9_.size));
                        _loc11_ = _loc2_ / _loc4_ * _loc13_ * _loc10_;
                        _loc12_ = _loc3_ / _loc4_ * _loc13_ * _loc10_;
                        this.vx += _loc11_;
                        this.vz += _loc12_ * 2;
                     }
                  }
               }
            }
            if(_loc6_ - _loc8_ >= 0)
            {
               _loc9_ = game.actorsUnits[_loc6_ - _loc8_];
               _loc2_ = xPos - _loc9_.xPos;
               _loc3_ = zPos - _loc9_.zPos;
               if(_loc9_.hp > 0)
               {
                  if(Math.abs(_loc2_) <= this.size + _loc9_.size && Math.abs(_loc3_) <= this.size + _loc9_.size)
                  {
                     _loc4_ = _loc2_ * _loc2_ + _loc3_ * _loc3_;
                     if(_loc4_ == 0)
                     {
                        _loc4_ = 0.001;
                     }
                     if(_loc4_ < (this.size + _loc9_.size) * (this.size + _loc9_.size))
                     {
                        _loc13_ = 1 - _loc4_ / ((this.size + _loc9_.size) * (this.size + _loc9_.size));
                        _loc11_ = _loc2_ / _loc4_ * _loc13_ * _loc10_;
                        _loc12_ = _loc3_ / _loc4_ * _loc13_ * _loc10_;
                        this.vx += _loc11_;
                        this.vz += _loc12_;
                     }
                  }
               }
            }
            _loc8_++;
         }
      }
      
      private function CheckRessourceComplete() : Boolean
      {
         var _loc1_:Building = null;
         if(this.ressource_hits >= this.ressource_hits_max)
         {
            this.ressource_hits = 0;
            this.isCarrying = true;
            display.addChild(this.carryAnim.bitmap);
            this.carryAnim.bitmap.visible = true;
            switch(this.ressourceType)
            {
               case RessourceType.WOOD:
               case RessourceType.ROCK:
               case RessourceType.IRON:
               case RessourceType.GOLD:
                  this.carryAnim.setFrame(this.ressourceType);
                  break;
               case RessourceType.DEER:
               case RessourceType.CHICKEN:
               case RessourceType.PIG:
                  this.carryAnim.setFrame(4);
            }
            _loc1_ = this.getBuilding([BuildingType.HUT],1200,[this.faction],true,false);
            if(_loc1_ != null)
            {
               this.State_EngageBuilding_Enter(_loc1_,STATE_RETURN_RESSOURCE);
               return true;
            }
            this.State_Idle_Enter();
            return true;
         }
         return false;
      }
      
      private function CheckForTrouble(param1:Number, param2:Boolean = false, param3:Boolean = false) : Boolean
      {
         this.tickerTrouble += param1;
         if(this.tickerTrouble >= 0.5)
         {
            this.tickerTrouble = 0;
            if(this.faction == Faction.CRITTER)
            {
               return this.CheckForTrouble_Wild();
            }
            if(this.faction == Faction.PLAYER || this.faction == Faction.ENEMY || this.faction == Faction.DARK)
            {
               return this.CheckForTrouble_Normal(param2,param3);
            }
         }
         return false;
      }
      
      private function CheckForTrouble_Normal(param1:Boolean = false, param2:Boolean = false) : Boolean
      {
         if(param2 == true && param1 == true)
         {
            return false;
         }
         var _loc3_:Building = this.Target_Find_Building();
         if(!param2 && this.targetPriorityBuildings)
         {
            if(_loc3_ != null)
            {
               this.State_EngageBuilding_Enter(_loc3_,STATE_ATTACK_BUILDING);
               return true;
            }
         }
         var _loc4_:Unit = this.Target_Find_Unit();
         if(!param1)
         {
            if(_loc4_ != null)
            {
               this.State_EngageUnit_Enter(_loc4_);
               return true;
            }
         }
         if(!param2)
         {
            if(_loc3_ != null)
            {
               this.State_EngageBuilding_Enter(_loc3_,STATE_ATTACK_BUILDING);
               return true;
            }
         }
         return false;
      }
      
      private function CheckForSpecial_Wizard() : Boolean
      {
         var _loc1_:Unit = null;
         var _loc4_:Unit = null;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Boolean = false;
         if(this.mana < this.spellCost)
         {
            return false;
         }
         var _loc2_:Boolean = false;
         var _loc3_:Number = 150;
         var _loc5_:int = 0;
         var _loc6_:int = game.actorsMain.indexOf(this);
         var _loc7_:Number = _loc3_ + 1;
         var _loc8_:* = 20;
         while(_loc8_ > 0 && _loc2_ == false)
         {
            _loc5_++;
            if(_loc6_ + _loc5_ < game.actorsMain.length)
            {
               if(game.actorsMain[_loc6_ + _loc5_].type == ActorType.UNIT)
               {
                  _loc4_ = game.actorsMain[_loc6_ + _loc5_] as Unit;
                  _loc13_ = true;
                  _loc10_ = Math.abs(xPos - _loc4_.xPos);
                  if(_loc10_ > _loc3_)
                  {
                     _loc13_ = false;
                     _loc8_ = 0;
                  }
                  else if(_loc4_.hp <= 0)
                  {
                     _loc13_ = false;
                  }
                  else if(_loc4_.hp >= _loc4_.hpMax / 3 * 2)
                  {
                     _loc13_ = false;
                  }
                  else if(_loc4_.faction != this.faction)
                  {
                     _loc13_ = false;
                  }
                  if(_loc13_)
                  {
                     _loc2_ = true;
                  }
                  _loc8_--;
               }
            }
            else
            {
               _loc8_ = 0;
            }
         }
         _loc5_ = 0;
         _loc8_ = 20;
         while(_loc8_ > 0 && _loc2_ == false)
         {
            _loc5_++;
            if(_loc6_ - _loc5_ >= 0)
            {
               if(game.actorsMain[_loc6_ - _loc5_].type == ActorType.UNIT)
               {
                  _loc4_ = game.actorsMain[_loc6_ - _loc5_] as Unit;
                  _loc13_ = true;
                  _loc10_ = Math.abs(xPos - _loc4_.xPos);
                  if(_loc10_ > _loc3_)
                  {
                     _loc13_ = false;
                     _loc8_ = 0;
                  }
                  else if(_loc4_.hp <= 0)
                  {
                     _loc13_ = false;
                  }
                  else if(_loc4_.hp >= _loc4_.hpMax / 3 * 2)
                  {
                     _loc13_ = false;
                  }
                  else if(_loc4_.faction != this.faction)
                  {
                     _loc13_ = false;
                  }
                  if(_loc13_)
                  {
                     _loc2_ = true;
                  }
                  _loc8_--;
               }
            }
            else
            {
               _loc8_ = 0;
            }
         }
         if(_loc2_)
         {
            this.State_Special_Enter();
            return true;
         }
         return false;
      }
      
      private function CheckForSpecial_Aggressive(param1:int) : Boolean
      {
         var _loc3_:Unit = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Boolean = false;
         if(this.mana < this.spellCost)
         {
            return false;
         }
         var _loc2_:Boolean = false;
         var _loc4_:int = 0;
         var _loc5_:int = game.actorsMain.indexOf(this);
         var _loc6_:Number = param1 + 1;
         var _loc7_:* = 20;
         while(_loc7_ > 0 && _loc2_ == false)
         {
            _loc4_++;
            if(_loc5_ + _loc4_ < game.actorsMain.length)
            {
               if(game.actorsMain[_loc5_ + _loc4_].type == ActorType.UNIT)
               {
                  _loc3_ = game.actorsMain[_loc5_ + _loc4_] as Unit;
                  _loc13_ = true;
                  _loc8_ = Math.abs(xPos - _loc3_.xPos);
                  _loc9_ = Math.abs(zPos - _loc3_.zPos);
                  if(_loc8_ > param1 || _loc9_ > param1)
                  {
                     _loc13_ = false;
                  }
                  else if(_loc3_.hp <= 0)
                  {
                     _loc13_ = false;
                  }
                  if(_loc3_.faction == this.faction)
                  {
                     _loc13_ = false;
                  }
                  else if(_loc3_.faction == Faction.CRITTER)
                  {
                     _loc13_ = false;
                  }
                  if(_loc13_)
                  {
                     _loc2_ = true;
                  }
                  _loc7_--;
               }
            }
            else
            {
               _loc7_ = 0;
            }
         }
         _loc4_ = 0;
         _loc7_ = 20;
         while(_loc7_ > 0 && _loc2_ == false)
         {
            _loc4_++;
            if(_loc5_ - _loc4_ >= 0)
            {
               if(game.actorsMain[_loc5_ - _loc4_].type == ActorType.UNIT)
               {
                  _loc3_ = game.actorsMain[_loc5_ - _loc4_] as Unit;
                  _loc13_ = true;
                  _loc8_ = Math.abs(xPos - _loc3_.xPos);
                  _loc9_ = Math.abs(zPos - _loc3_.zPos);
                  if(_loc8_ > param1 || _loc9_ > param1)
                  {
                     _loc13_ = false;
                  }
                  else if(_loc3_.hp <= 0)
                  {
                     _loc13_ = false;
                  }
                  else if(_loc3_.faction == this.faction)
                  {
                     _loc13_ = false;
                  }
                  else if(_loc3_.faction == Faction.CRITTER)
                  {
                     _loc13_ = false;
                  }
                  if(_loc13_)
                  {
                     _loc2_ = true;
                  }
                  _loc7_--;
               }
            }
            else
            {
               _loc7_ = 0;
            }
         }
         if(_loc2_)
         {
            this.State_Special_Enter();
            return true;
         }
         return false;
      }
      
      private function CheckForTrouble_Wild() : Boolean
      {
         var _loc1_:int = 0;
         var _loc2_:Unit = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Building = null;
         var _loc6_:Number = NaN;
         ++this.tickerWildTrouble;
         if(this.tickerWildTrouble >= 2)
         {
            this.tickerWildTrouble = 0;
            if(this.unitType == UnitType.WILD_DEER)
            {
               _loc4_ = Math.floor(xPos / game.world.sectionWidth);
               if(_loc4_ != this.sectorId)
               {
                  ++this.tickerWildLost;
                  ++this.tickerWildSector;
                  if(this.tickerWildSector >= 2)
                  {
                     this.tickerWildSector = 0;
                     this.engageRule = this.ENGAGE_NEVER;
                     _loc1_ = _loc4_ * game.world.sectionWidth - xPos;
                     this.State_MoveTo_Enter(_loc4_ * game.world.sectionWidth + game.world.sectionWidth / 2,50 + Math.random() * 20);
                     return true;
                  }
               }
               else
               {
                  this.tickerWildLost = 0;
               }
            }
            else if(this.unitType == UnitType.WILD_CHICKEN || this.unitType == UnitType.WILD_PIG)
            {
               ++this.tickerWildSector;
               if(this.tickerWildSector >= 2)
               {
                  this.tickerWildSector = 0;
                  _loc5_ = game.GetActorById(this.farmId) as Building;
                  if(_loc5_ != null)
                  {
                     _loc1_ = _loc5_.xPos - xPos;
                     if(Math.abs(_loc1_) > 10)
                     {
                        this.engageRule = this.ENGAGE_NEVER;
                        this.State_MoveTo_Enter(_loc5_.xPos + 5 - Math.random() * 10,Math.random() * 20);
                        return true;
                     }
                  }
               }
            }
            if(this.unitType == UnitType.WILD_DEER)
            {
               _loc2_ = this.getUnit(null,50,[Faction.PLAYER,Faction.ENEMY],false);
               _loc3_ = Math.random() * 70 + 30;
            }
            else
            {
               _loc2_ = this.getUnit(null,10,[Faction.PLAYER],false);
               _loc3_ = Math.random() * 10 + 5;
            }
            if(_loc2_ != null)
            {
               _loc6_ = _loc2_.xPos - xPos;
               if(_loc6_ > 0)
               {
                  this.engageRule = this.ENGAGE_NEVER;
                  this.State_MoveTo_Enter(xPos - 5 - Math.random() * 10,_loc3_);
               }
               else
               {
                  this.engageRule = this.ENGAGE_NEVER;
                  this.State_MoveTo_Enter(xPos + 5 + Math.random() * 10,_loc3_);
               }
               return true;
            }
         }
         return false;
      }
      
      private function State_Idle_Enter() : void
      {
         this.releaseBorrowedHp();
         this.engageRule = this.ENGAGE_ON_SIGHT;
         this.state = STATE_IDLE;
         this.lastBuildType = -1;
         this.targetUnit = null;
         this.targetBuilding = null;
         this.targetRessource = null;
         this.moveToX = xPos;
         this.moveToZ = zPos;
         if(this.unitType != UnitType.WILD_CHICKEN && this.unitType != UnitType.WILD_PIG)
         {
            this.farmId = 0;
         }
         this.isAttacking = false;
         this.isBuilding = false;
         this.isGathering = false;
         this.isHunting = false;
         this.isSpecialing = false;
         this.wasBuilding = false;
         this.wasAttacking = false;
         this.wasGathering = false;
         this.wasMoving = false;
         this.wasReturning = false;
         this.targetPriorityBuildings = false;
         this.animStart_Idle();
         if(this.selected)
         {
            game.control.UpdateMarkers();
         }
         if(this.unitType == UnitType.PLAYER_SETTLER && this.faction == Faction.PLAYER)
         {
            game.hud.Workers_Update();
         }
      }
      
      private function State_Idle_Render(param1:Number) : void
      {
         if(this.unitType == UnitType.PLAYER_WIZARD)
         {
            if(this.CheckForSpecial_Wizard())
            {
               return;
            }
         }
         if(this.unitType == UnitType.ENEMY_BERZERK)
         {
            if(this.CheckForSpecial_Aggressive(30))
            {
               return;
            }
         }
         if(this.unitType == UnitType.PLAYER_HORSE_KNIGHT)
         {
            if(this.CheckForSpecial_Aggressive(100))
            {
               return;
            }
         }
         if(this.CheckForTrouble(param1))
         {
            return;
         }
      }
      
      private function State_Special_Enter() : void
      {
         this.releaseBorrowedHp();
         this.state = STATE_SPECIAL;
         this.lastBuildType = -1;
         this.targetUnit = null;
         this.isAttacking = false;
         this.isBuilding = false;
         this.isGathering = false;
         this.isHunting = false;
         this.isSpecialing = true;
         this.wasBuilding = false;
         this.wasGathering = false;
         this.wasReturning = false;
         SoundUtils.Unit_Special(this.xSound,this.unitType);
         this.animStart_Special();
         if(this.selected)
         {
            game.control.UpdateMarkers();
         }
      }
      
      private function State_Special_Render(param1:Number) : void
      {
      }
      
      public function State_Stunned_Enter() : void
      {
         this.releaseBorrowedHp();
         this.state = STATE_STUNNED;
         this.isAttacking = false;
         this.isBuilding = false;
         this.isGathering = false;
         this.isHunting = false;
         this.isSpecialing = false;
         this.animStart_Idle();
         if(this.selected)
         {
            game.control.UpdateMarkers();
         }
      }
      
      private function State_Stunned_Render(param1:Number) : void
      {
         if(this.effect_stunned <= 0)
         {
            if(this.wasMoving)
            {
               this.State_MoveTo_Enter(this.moveToX,this.moveToZ);
               return;
            }
            this.State_Idle_Enter();
         }
      }
      
      private function State_MoveTo_Enter(param1:int, param2:int) : void
      {
         this.releaseBorrowedHp();
         this.moveToX = param1;
         this.moveToZ = param2;
         this.isAttacking = false;
         this.wasAttacking = false;
         this.wasBuilding = false;
         this.wasGathering = false;
         this.wasMoving = true;
         this.targetUnit = null;
         this.state = STATE_MOVETO;
         this.animStart_Walk();
         if(this.selected)
         {
            game.control.UpdateMarkers();
         }
         if(this.unitType == UnitType.PLAYER_SETTLER && this.faction == Faction.PLAYER)
         {
            game.hud.Workers_Update();
         }
      }
      
      private function State_MoveTo_Render(param1:Number) : void
      {
         if(this.engageRule == this.ENGAGE_ON_SIGHT)
         {
            if(this.unitType == UnitType.PLAYER_WIZARD)
            {
               if(this.CheckForSpecial_Wizard())
               {
                  return;
               }
            }
            if(this.unitType == UnitType.ENEMY_BERZERK)
            {
               if(this.CheckForSpecial_Aggressive(30))
               {
                  return;
               }
            }
            if(this.unitType == UnitType.PLAYER_HORSE_KNIGHT)
            {
               if(this.CheckForSpecial_Aggressive(100))
               {
                  return;
               }
            }
         }
         if(this.CheckForTrouble(param1))
         {
            return;
         }
         var _loc2_:Number = this.moveTo(this.moveToX,this.moveToZ,param1);
         if(_loc2_ < this.size + 10)
         {
            if(this.faction == Faction.CRITTER)
            {
               this.engageRule = this.ENGAGE_NEVER;
            }
            else
            {
               this.engageRule = this.ENGAGE_ON_SIGHT;
            }
            this.State_Idle_Enter();
            return;
         }
      }
      
      private function State_Ressource_Enter(param1:Ressource) : void
      {
         this.releaseBorrowedHp();
         if(this.isCarrying)
         {
            this.State_Idle_Enter();
            return;
         }
         this.targetRessource = param1;
         this.state = STATE_CHOP;
         this.engageRule = this.ENGAGE_ON_SIGHT;
         this.wasAttacking = false;
         this.wasBuilding = false;
         this.wasGathering = true;
         this.wasReturning = false;
         this.wasMoving = false;
         this.wasHunting = false;
         this.isGathering = false;
         this.isBuilding = false;
         this.isAttacking = false;
         this.isHunting = false;
         this.isSpecialing = false;
         if(this.ressourceType != param1.ressourceType)
         {
            this.ressource_hits = 0;
         }
         this.ressourceType = param1.ressourceType;
         this.targetRessourceInRange = false;
         switch(this.ressourceType)
         {
            case RessourceType.WOOD:
               this.ressource_hits_max = 7;
               break;
            case RessourceType.ROCK:
               this.ressource_hits_max = 5;
               break;
            case RessourceType.IRON:
            case RessourceType.GOLD:
               this.ressource_hits_max = 5;
               break;
            case RessourceType.DEER:
               this.ressource_hits_max = 7;
               this.wasHunting = true;
               break;
            case RessourceType.CHICKEN:
               this.ressource_hits_max = 2;
               this.wasHunting = true;
               break;
            case RessourceType.PIG:
               this.ressource_hits_max = 5;
               this.wasHunting = true;
         }
         var _loc2_:int = this.targetRessource.xPos - xPos;
         var _loc3_:int = zPos - this.targetRessource.zPos;
         if(Math.abs(_loc2_) < this.targetRessource.size + this.size && Math.abs(_loc3_) < this.targetRessource.size + this.size)
         {
            this.targetRessourceInRange = true;
         }
         if(!this.targetRessourceInRange)
         {
            this.animStart_Walk();
         }
         if(this.selected)
         {
            game.control.UpdateMarkers();
         }
         if(this.unitType == UnitType.PLAYER_SETTLER && this.faction == Faction.PLAYER)
         {
            game.hud.Workers_Update();
         }
      }
      
      private function State_Ressource_Render(param1:Number) : void
      {
         if(this.targetRessource == null)
         {
            this.Target_Lost_Ressource();
            return;
         }
         if(this.targetRessource.qt <= 0 && this.isCarrying)
         {
            if(!this.CheckRessourceComplete())
            {
               this.Target_Lost_Ressource();
            }
            return;
         }
         if(!this.targetRessource.alive)
         {
            if(!this.CheckRessourceComplete())
            {
               this.Target_Lost_Ressource();
            }
            return;
         }
         if(this.CheckForTrouble(param1))
         {
            return;
         }
         this.targetRessourceInRange = false;
         var _loc2_:int = this.targetRessource.xPos - xPos;
         var _loc3_:int = zPos - this.targetRessource.zPos;
         if(Math.abs(_loc2_) < this.targetRessource.size + this.size && Math.abs(_loc3_) < this.targetRessource.size + this.size)
         {
            this.targetRessourceInRange = true;
         }
         if(_loc2_ > 0)
         {
            if(this.side != 1)
            {
               this.side = 1;
               this.unitDisplay.scaleX = this.side;
               this.chargeSprite.scaleX = this.side;
            }
         }
         else if(this.side != -1)
         {
            this.side = -1;
            this.unitDisplay.scaleX = this.side;
            this.chargeSprite.scaleX = this.side;
         }
         if(this.isGathering)
         {
            if(!this.targetRessourceInRange)
            {
               this.isGathering = false;
               this.animStart_Walk();
            }
         }
         else if(this.targetRessourceInRange)
         {
            this.isGathering = true;
            this.animStart_Chop();
         }
         else
         {
            this.moveTo(this.targetRessource.xPos,this.targetRessource.zPos + 10,param1);
         }
      }
      
      private function State_EngageBuilding_Enter(param1:Building, param2:int) : void
      {
         this.releaseBorrowedHp();
         this.state = param2;
         this.targetBuilding = param1;
         switch(param2)
         {
            case STATE_ATTACK_BUILDING:
               this.wasAttacking = true;
               this.lastBuildType = -1;
               break;
            case STATE_BUILD_BUILDING:
               this.wasAttacking = false;
               this.wasBuilding = true;
               this.wasReturning = false;
               this.wasHunting = false;
               this.wasMoving = false;
               this.wasGathering = false;
               this.lastBuildType = this.targetBuilding.buildingType;
               break;
            case STATE_RETURN_RESSOURCE:
               this.wasAttacking = false;
               this.wasBuilding = false;
               this.wasReturning = true;
               this.wasMoving = false;
               this.wasGathering = false;
               this.lastBuildType = -1;
         }
         this.isAttacking = false;
         this.isBuilding = false;
         this.isGathering = false;
         this.isHunting = false;
         this.isSpecialing = false;
         this.targetBuildingInRange = false;
         var _loc3_:int = this.targetBuilding.xPos - xPos;
         var _loc4_:int = Math.abs(_loc3_);
         var _loc5_:int = zPos - this.targetBuilding.zPos;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = false;
         switch(param2)
         {
            case STATE_BUILD_BUILDING:
               if(_loc4_ < this.targetBuilding.size + this.buildRange + this.size && _loc5_ < this.targetBuilding.size / 2 + this.buildRange + this.size)
               {
                  this.targetBuildingInRange = true;
               }
               break;
            case STATE_RETURN_RESSOURCE:
               if(_loc4_ < this.targetBuilding.size + this.size && _loc5_ < this.targetBuilding.size / 2)
               {
                  this.targetBuildingInRange = true;
               }
               break;
            case STATE_ATTACK_BUILDING:
               if(this.ranged)
               {
                  if(_loc4_ < this.targetBuilding.size + this.rangedRange + this.size && _loc5_ < this.targetBuilding.size / 2 + this.rangedRange)
                  {
                     this.targetBuildingInRange = true;
                     _loc7_ = true;
                  }
               }
               if(_loc4_ < this.targetBuilding.size + this.meleeRange + this.size && _loc5_ < this.targetBuilding.size / 2 + this.meleeRange)
               {
                  this.targetBuildingInRange = true;
                  _loc6_ = true;
               }
         }
         if(!this.targetBuildingInRange)
         {
            this.animStart_Walk();
         }
         if(this.selected)
         {
            game.control.UpdateMarkers();
         }
         if(this.unitType == UnitType.PLAYER_SETTLER && this.faction == Faction.PLAYER)
         {
            game.hud.Workers_Update();
         }
      }
      
      private function State_EngageBuilding_Render(param1:Number) : void
      {
         if(this.unitType == UnitType.PLAYER_WIZARD)
         {
            if(this.CheckForSpecial_Wizard())
            {
               return;
            }
         }
         if(this.unitType == UnitType.ENEMY_BERZERK)
         {
            if(this.CheckForSpecial_Aggressive(30))
            {
               return;
            }
         }
         if(this.unitType == UnitType.PLAYER_HORSE_KNIGHT)
         {
            if(this.CheckForSpecial_Aggressive(100))
            {
               return;
            }
         }
         var _loc2_:Number = 2;
         if(this.targetBuilding == null)
         {
            this.Target_Lost_Building();
            return;
         }
         if(!this.targetBuilding.alive)
         {
            this.Target_Lost_Building();
            return;
         }
         if(this.targetBuilding.hp <= 0)
         {
            this.Target_Lost_Building();
            return;
         }
         if(this.state == STATE_BUILD_BUILDING)
         {
            if(this.targetBuilding.hp >= this.targetBuilding.hpMax)
            {
               this.Target_Lost_Building();
               return;
            }
         }
         if(this.CheckForTrouble(param1,false,true))
         {
            return;
         }
         this.targetBuildingInRange = false;
         var _loc3_:int = this.targetBuilding.xPos - xPos;
         var _loc4_:int = Math.abs(_loc3_);
         var _loc5_:int = zPos - this.targetBuilding.zPos;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = false;
         switch(this.state)
         {
            case STATE_BUILD_BUILDING:
               if(_loc4_ < this.targetBuilding.size + this.buildRange + this.size && _loc5_ < this.targetBuilding.size / 2 + this.buildRange + this.size)
               {
                  this.targetBuildingInRange = true;
               }
               break;
            case STATE_RETURN_RESSOURCE:
               if(_loc4_ < this.targetBuilding.size + this.size && _loc5_ < this.targetBuilding.size / 2)
               {
                  this.targetBuildingInRange = true;
               }
               break;
            case STATE_ATTACK_BUILDING:
               if(this.ranged)
               {
                  if(_loc4_ < this.targetBuilding.size + this.rangedRange + this.size && _loc5_ < this.targetBuilding.size / 2 + this.rangedRange)
                  {
                     this.targetBuildingInRange = true;
                     _loc7_ = true;
                  }
               }
               if(_loc4_ < this.targetBuilding.size + this.meleeRange + this.size && _loc5_ < this.targetBuilding.size / 2 + this.meleeRange)
               {
                  this.targetBuildingInRange = true;
                  _loc6_ = true;
               }
         }
         if(_loc3_ > 0)
         {
            if(this.side != 1)
            {
               this.side = 1;
               this.unitDisplay.scaleX = this.side;
            }
         }
         else if(this.side != -1)
         {
            this.side = -1;
            this.unitDisplay.scaleX = this.side;
         }
         if(this.isBuilding || this.isAttacking)
         {
            if(!this.targetBuildingInRange)
            {
               this.isBuilding = false;
               this.isAttacking = false;
               this.animStart_Walk();
            }
            else if(this.isBuilding)
            {
               this.targetBuilding.Build(param1 * _loc2_);
            }
         }
         else if(!this.isBuilding && !this.isAttacking)
         {
            if(this.targetBuildingInRange)
            {
               switch(this.state)
               {
                  case STATE_BUILD_BUILDING:
                     this.animStart_Build();
                     break;
                  case STATE_ATTACK_BUILDING:
                     this.animStart_Attack(_loc7_);
                     break;
                  case STATE_RETURN_RESSOURCE:
                     this.returnedRessource();
               }
            }
            else
            {
               this.moveTo(this.targetBuilding.xPos,this.targetBuilding.zPos + this.targetBuilding.size / 3,param1);
            }
         }
      }
      
      private function State_EngageUnit_Enter(param1:Unit) : void
      {
         this.releaseBorrowedHp();
         this.targetUnit = param1;
         this.targetUnit.attackers.push(this);
         this.state = STATE_ATTACK_UNIT;
         this.targetUnitInRange = false;
         this.isAttacking = false;
         if(this.targetUnit.faction == Faction.CRITTER)
         {
            this.wasHunting = true;
            this.isHunting = true;
            switch(this.targetUnit.unitType)
            {
               case UnitType.WILD_DEER:
                  this.ressourceType = RessourceType.DEER;
                  this.farmId = 0;
                  break;
               case UnitType.WILD_CHICKEN:
                  this.ressourceType = RessourceType.CHICKEN;
                  this.farmId = this.targetUnit.farmId;
                  break;
               case UnitType.WILD_PIG:
                  this.ressourceType = RessourceType.PIG;
                  this.farmId = this.targetUnit.farmId;
            }
         }
         var _loc2_:Number = this.getDistanceToTarget2();
         var _loc3_:Boolean = _loc2_ <= (this.meleeRange + this.size + this.targetUnit.size) * (this.meleeRange + this.size + this.targetUnit.size);
         var _loc4_:Boolean = _loc2_ <= (this.rangedRange + this.size + this.targetUnit.size) * (this.rangedRange + this.size + this.targetUnit.size);
         this.targetUnitInRange = false;
         if(this.ranged && _loc4_)
         {
            this.targetUnitInRange = true;
         }
         else if(_loc3_)
         {
            this.targetUnitInRange = true;
         }
         if(!this.targetUnitInRange)
         {
            this.animStart_Walk();
         }
         if(this.selected)
         {
            game.control.UpdateMarkers();
         }
         if(this.unitType == UnitType.PLAYER_SETTLER && this.faction == Faction.PLAYER)
         {
            game.hud.Workers_Update();
         }
      }
      
      private function State_EngageUnit_Render(param1:Number) : void
      {
         if(this.targetUnit == null)
         {
            this.Target_Lost_Unit();
            return;
         }
         if(this.targetUnit.hp <= 0 && !this.isAttacking)
         {
            this.Target_Lost_Unit();
            return;
         }
         if(!this.isAttacking)
         {
            if(this.unitType == UnitType.PLAYER_WIZARD)
            {
               if(this.CheckForSpecial_Wizard())
               {
                  return;
               }
            }
            if(this.unitType == UnitType.ENEMY_BERZERK)
            {
               if(this.CheckForSpecial_Aggressive(30))
               {
                  return;
               }
            }
            if(this.unitType == UnitType.PLAYER_HORSE_KNIGHT)
            {
               if(this.CheckForSpecial_Aggressive(80))
               {
                  return;
               }
            }
         }
         var _loc2_:Number = this.targetUnit.xPos - xPos;
         var _loc3_:Number = this.targetUnit.zPos - zPos;
         var _loc4_:Boolean = Math.abs(_loc2_) <= this.engageRange;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = false;
         if(_loc2_ > 0)
         {
            if(this.side != 1)
            {
               this.side = 1;
               this.unitDisplay.scaleX = this.side;
            }
         }
         else if(this.side != -1)
         {
            this.side = -1;
            this.unitDisplay.scaleX = this.side;
         }
         if(!_loc4_ && this.targetUnit.faction != Faction.CRITTER && this.faction != Faction.PLAYER)
         {
            this.Target_Lost_Unit();
            return;
         }
         if(this.ranged)
         {
            if(Math.abs(_loc2_) <= this.rangedRange + this.size + this.targetUnit.size && Math.abs(_loc3_) < this.rangedRange + this.size + this.targetUnit.size)
            {
               _loc6_ = true;
            }
         }
         if(Math.abs(_loc2_) <= this.meleeRange + this.size + this.targetUnit.size && Math.abs(_loc3_) < this.meleeRange + this.size + this.targetUnit.size)
         {
            _loc5_ = true;
            _loc6_ = false;
         }
         this.targetUnitInRange = false;
         if(this.ranged && _loc6_)
         {
            this.targetUnitInRange = true;
         }
         else if(_loc5_)
         {
            this.targetUnitInRange = true;
         }
         if(this.isAttacking)
         {
            this.moveTo(this.targetUnit.xPos,this.targetUnit.zPos,param1 / 10);
         }
         else if(this.targetUnitInRange)
         {
            if(this.ranged)
            {
               this.animStart_Attack(_loc6_);
            }
            else
            {
               this.animStart_Attack(false);
            }
         }
         else
         {
            this.moveTo(this.targetUnit.xPos,this.targetUnit.zPos,param1);
            if(this.targetUnit.faction != Faction.CRITTER)
            {
               this.CheckForTrouble(param1);
            }
         }
      }
      
      private function State_Die_Enter() : void
      {
         var _loc1_:int = 0;
         this.effect_charge = 0;
         this.effect_heal = 0;
         this.effect_stunned = 0;
         this.releaseBorrowedHp();
         SoundUtils.Unit_Die(this.xSound,this.unitType);
         if(this.selected)
         {
            game.control.RemoveUnitFromSelection(this);
            this.selected = false;
         }
         if(this.unitType == UnitType.ENEMY_KING)
         {
            TweenMax.to(this.killDisplay,1,{"alpha":0});
         }
         if(this.targetUnit != null)
         {
            this.targetUnit.attackers.splice(this.targetUnit.attackers.indexOf(this),1);
         }
         this.targetUnit = null;
         this.targetBuilding = null;
         this.targetRessource = null;
         this.state = STATE_DEAD;
         this.controlGroup = -1;
         if(this.unitType == UnitType.ENEMY_SWORDMAN)
         {
            GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_GOLD,1);
            GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_IRON,1);
            game.AddActor(new GainFx(game,6,xPos,this.h - 15,zPos));
            game.AddActor(new GainFx(game,3,xPos,this.h - 5,zPos));
         }
         else if(this.unitType == UnitType.ENEMY_BERZERK)
         {
            GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_GOLD,2);
            GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_IRON,2);
            game.AddActor(new GainFx(game,6,xPos - 20,this.h - 15,zPos));
            game.AddActor(new GainFx(game,6,xPos + 20,this.h - 15,zPos));
            game.AddActor(new GainFx(game,4,xPos,this.h - 5,zPos));
         }
         else if(this.unitType == UnitType.ENEMY_KNIGHT)
         {
            GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_GOLD,5);
            GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_IRON,5);
            game.AddActor(new GainFx(game,8,xPos,this.h - 15,zPos));
            game.AddActor(new GainFx(game,5,xPos,this.h - 5,zPos));
         }
         else if(this.unitType == UnitType.ENEMY_WIZARD)
         {
            GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_GOLD,10);
            game.AddActor(new GainFx(game,9,xPos,this.h - 15,zPos));
         }
         else if(this.unitType == UnitType.ENEMY_HORSE_KNIGHT)
         {
            GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_GOLD,10);
            GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_IRON,5);
            game.AddActor(new GainFx(game,9,xPos,this.h - 15,zPos));
            game.AddActor(new GainFx(game,5,xPos,this.h - 5,zPos));
         }
         else if(this.unitType == UnitType.ENEMY_KING)
         {
            GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_GOLD,300);
            game.AddActor(new GainFx(game,11,xPos - 20,this.h - 25,zPos));
            game.AddActor(new GainFx(game,11,xPos - 20,this.h - 15,zPos));
            game.AddActor(new GainFx(game,11,xPos - 20,this.h - 5,zPos));
            game.AddActor(new GainFx(game,11,xPos + 20,this.h - 25,zPos));
            game.AddActor(new GainFx(game,11,xPos + 20,this.h - 15,zPos));
            game.AddActor(new GainFx(game,11,xPos + 20,this.h - 5,zPos));
         }
         this.animStart_Die();
         if(this.faction == Faction.PLAYER)
         {
            GlobalVariables.gameProfile.Track_SpendRessource(SessionRessourceType.RESSOURCE_POP,GlobalVariables.cost_units[this.unitType][5]);
         }
         GlobalVariables.gameProfile.Track_UnitDied(this.unitType,this.faction);
         if(GlobalVariables.gameProfile.Read_Objective() == ObjectiveType.SLAY_3_DARK)
         {
            game.hud.Objective_UpdateTitle();
            _loc1_ = GlobalVariables.gameProfile.Read_Dark_Units_Killed();
            if(_loc1_ >= 3)
            {
               game.ObjectiveComplete(ObjectiveType.SLAY_3_DARK);
            }
         }
         if(GlobalVariables.gameProfile.Read_Objective() == ObjectiveType.SLAY_3_ENEMY_TROOPS)
         {
            game.hud.Objective_UpdateTitle();
            _loc1_ = GlobalVariables.gameProfile.Read_Enemy_Units_Killed();
            if(_loc1_ >= 3)
            {
               game.ObjectiveComplete(ObjectiveType.SLAY_3_ENEMY_TROOPS);
            }
         }
         if(this.minimapIcon != null)
         {
            game.hud.visual.minimap.units.removeChild(this.minimapIcon);
            this.minimapIcon = null;
         }
         game.control.UpdateMarkers();
      }
      
      private function State_Die_Render(param1:Number) : void
      {
         this.tickerDeath += param1;
         if(this.tickerDeath >= 5)
         {
            alive = false;
         }
      }
      
      public function State_WaitForCarcass_Enter() : void
      {
         this.releaseBorrowedHp();
         this.state = STATE_WAITFORCARCASS;
         this.tickerCarcass = 0;
         this.targetUnit = null;
         this.targetRessource = null;
         this.targetBuilding = null;
         this.animStart_Idle();
         if(this.selected)
         {
            game.control.UpdateMarkers();
         }
         if(this.unitType == UnitType.PLAYER_SETTLER && this.faction == Faction.PLAYER)
         {
            game.hud.Workers_Update();
         }
      }
      
      private function State_WaitForCarcass_Render(param1:Number) : void
      {
         var _loc2_:Ressource = null;
         this.tickerCarcass += param1;
         if(this.tickerCarcass > 2)
         {
            this.tickerCarcass = 0;
            _loc2_ = this.getRessource(1600,[this.ressourceType],this.farmId);
            if(_loc2_ != null)
            {
               this.Order_Gather(_loc2_);
               return;
            }
            this.State_Idle_Enter();
            return;
         }
      }
      
      private function regenerate() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         if(this.state == STATE_IDLE)
         {
            _loc1_ = 60;
            _loc2_ = this.hpMax / _loc1_;
            if(this.hp < this.hpMax)
            {
               this.hp += _loc2_;
               this.hpSoon += _loc2_;
               if(this.hp > this.hpMax)
               {
                  this.hp = this.hpMax;
               }
               if(this.hpSoon > this.hpMax)
               {
                  this.hpSoon = this.hpMax;
               }
            }
         }
         if(this.mana < this.manaMax)
         {
            this.mana += this.manaMax / 20;
            if(this.mana > this.manaMax)
            {
               this.mana = this.manaMax;
            }
         }
      }
      
      private function returnedRessource() : void
      {
         var _loc1_:int = 0;
         this.ressource_hits = 0;
         this.isCarrying = false;
         this.targetBuilding = null;
         this.carryAnim.bitmap.visible = false;
         switch(this.ressourceType)
         {
            case RessourceType.WOOD:
               GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_WOOD,7);
               break;
            case RessourceType.ROCK:
               GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_ROCK,5);
               break;
            case RessourceType.IRON:
               GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_IRON,5);
               break;
            case RessourceType.GOLD:
               GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_GOLD,5);
               break;
            case RessourceType.DEER:
               GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_FOOD,7);
               break;
            case RessourceType.PIG:
               GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_FOOD,5);
               break;
            case RessourceType.CHICKEN:
               GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_FOOD,3);
         }
         if(GlobalVariables.gameProfile.Read_Objective() == ObjectiveType.GATHER_25_FOOD)
         {
            game.hud.Objective_UpdateTitle();
            if(GlobalVariables.gameProfile.Read_Ressource_Gained(SessionRessourceType.RESSOURCE_FOOD) >= 25)
            {
               game.ObjectiveComplete(ObjectiveType.GATHER_25_FOOD);
            }
         }
         else if(GlobalVariables.gameProfile.Read_Objective() == ObjectiveType.GATHER_5_WOOD)
         {
            game.hud.Objective_UpdateTitle();
            if(GlobalVariables.gameProfile.Read_Ressource_Gained(SessionRessourceType.RESSOURCE_WOOD) >= 14)
            {
               game.ObjectiveComplete(ObjectiveType.GATHER_5_WOOD);
            }
         }
         switch(this.ressourceType)
         {
            case RessourceType.DEER:
               _loc1_ = 14;
               break;
            case RessourceType.CHICKEN:
               _loc1_ = 12;
               break;
            case RessourceType.PIG:
               _loc1_ = 13;
               break;
            case RessourceType.WOOD:
               _loc1_ = 1;
               break;
            case RessourceType.ROCK:
               _loc1_ = 2;
               break;
            case RessourceType.IRON:
               _loc1_ = 5;
               break;
            case RessourceType.GOLD:
               _loc1_ = 8;
         }
         game.AddActor(new GainFx(game,_loc1_,xPos,this.h + 20,zPos));
         game.hud.UpdateRessources();
         if(this.targetRessource != null)
         {
            if(this.targetRessource.qt > 0)
            {
               this.Order_Gather(this.targetRessource);
               return;
            }
         }
         this.Target_Lost_Ressource();
      }
      
      private function moveTo(param1:int, param2:int, param3:Number, param4:Number = 1) : Number
      {
         var _loc5_:Number = this.speedGain;
         var _loc6_:Number = 10;
         if(this.effect_charge > 0)
         {
            _loc5_ *= 2;
         }
         var _loc7_:Number = param1 - xPos;
         var _loc8_:Number = param2 - zPos;
         var _loc9_:Number = Math.sqrt(_loc7_ * _loc7_ + _loc8_ * _loc8_);
         if(_loc9_ == 0)
         {
            return 0.01;
         }
         if(_loc7_ > 0)
         {
            if(this.side != 1)
            {
               this.side = 1;
               this.unitDisplay.scaleX = this.side;
            }
         }
         else if(this.side != -1)
         {
            this.side = -1;
            this.unitDisplay.scaleX = this.side;
         }
         var _loc10_:Number = _loc7_ / _loc9_ * _loc5_ * param3 * param4;
         var _loc11_:Number = _loc8_ / _loc9_ * _loc5_ * param3 * param4;
         this.vx += _loc10_;
         this.vz += _loc11_;
         return _loc9_;
      }
      
      private function getDistanceToTarget2() : Number
      {
         var _loc1_:int = this.targetUnit.xPos - xPos;
         var _loc2_:int = this.targetUnit.zPos - zPos;
         var _loc3_:Number = _loc1_ * _loc1_ + _loc2_ * _loc2_;
         this.engagedVx = _loc1_ / (_loc1_ + _loc2_);
         this.engagedVz = _loc2_ / (_loc1_ + _loc2_);
         return _loc3_;
      }
      
      private function getDistanceToTarget() : Number
      {
         var _loc1_:int = this.targetUnit.xPos - xPos;
         var _loc2_:int = this.targetUnit.zPos - zPos;
         var _loc3_:Number = Math.sqrt(_loc1_ * _loc1_ + _loc2_ * _loc2_);
         this.engagedVx = Math.min(1,_loc1_ / _loc3_);
         this.engagedVz = Math.min(1,_loc2_ / _loc3_);
         return _loc3_;
      }
      
      private function collideRessources() : void
      {
         var _loc1_:Ressource = null;
         var _loc2_:Ressource = null;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:int = 0;
         var _loc12_:* = 0;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc3_:Array = new Array();
         var _loc4_:int = 0;
         var _loc5_:int = game.actorsMain.indexOf(this);
         var _loc11_:int = 0;
         var _loc16_:Number = 200;
         _loc4_ = 0;
         _loc12_ = 7;
         while(_loc12_ > 0)
         {
            _loc4_++;
            if(_loc5_ + _loc4_ < game.actorsMain.length)
            {
               _loc10_ = 0;
               if(game.actorsMain[_loc5_ + _loc4_] is Ressource)
               {
                  _loc2_ = game.actorsMain[_loc5_ + _loc4_] as Ressource;
                  if(_loc2_.qt > 0 && _loc2_.collide)
                  {
                     _loc12_--;
                     _loc6_ = xPos - _loc2_.xPos;
                     _loc7_ = zPos - _loc2_.zPos;
                     if(Math.abs(_loc6_) <= _loc2_.size && Math.abs(_loc7_) <= _loc2_.size)
                     {
                        _loc8_ = _loc6_ * _loc6_ + _loc7_ * _loc7_;
                        _loc13_ = _loc2_.size * _loc2_.size;
                        if(_loc8_ <= _loc13_)
                        {
                           _loc9_ = 1 - _loc8_ / _loc13_;
                           if(_loc8_ == 0)
                           {
                              _loc8_ = 0.001;
                           }
                           if(_loc8_ < (this.size + _loc2_.size) * (this.size + _loc2_.size))
                           {
                              _loc9_ = 1 - _loc8_ / ((this.size + _loc2_.size) * (this.size + _loc2_.size));
                              _loc14_ = _loc6_ / _loc8_ * _loc9_ * _loc16_;
                              _loc15_ = _loc7_ / _loc8_ * _loc9_ * _loc16_;
                              this.vx += _loc14_;
                              this.vz += _loc15_;
                           }
                        }
                     }
                  }
               }
            }
            else
            {
               _loc12_ = 0;
            }
         }
         _loc4_ = 0;
         _loc12_ = 7;
         while(_loc12_ > 0)
         {
            _loc4_++;
            if(_loc5_ - _loc4_ > 0)
            {
               _loc10_ = 0;
               if(game.actorsMain[_loc5_ - _loc4_] is Ressource)
               {
                  _loc2_ = game.actorsMain[_loc5_ - _loc4_] as Ressource;
                  if(_loc2_.qt > 0 && _loc2_.collide)
                  {
                     _loc12_--;
                     _loc6_ = xPos - _loc2_.xPos;
                     _loc7_ = zPos - _loc2_.zPos;
                     if(Math.abs(_loc6_) <= _loc2_.size && Math.abs(_loc7_) <= _loc2_.size)
                     {
                        _loc8_ = _loc6_ * _loc6_ + _loc7_ * _loc7_;
                        _loc13_ = _loc2_.size * _loc2_.size;
                        if(_loc8_ <= _loc13_)
                        {
                           _loc9_ = 1 - _loc8_ / _loc13_;
                           if(_loc8_ == 0)
                           {
                              _loc8_ = 0.001;
                           }
                           if(_loc8_ < (this.size + _loc2_.size) * (this.size + _loc2_.size))
                           {
                              _loc9_ = 1 - _loc8_ / ((this.size + _loc2_.size) * (this.size + _loc2_.size));
                              _loc14_ = _loc6_ / _loc8_ * _loc9_ * _loc16_;
                              _loc15_ = _loc7_ / _loc8_ * _loc9_ * _loc16_;
                              this.vx += _loc14_;
                              this.vz += _loc15_;
                           }
                        }
                     }
                  }
               }
            }
            else
            {
               _loc12_ = 0;
            }
         }
      }
      
      private function getBuilding(param1:Array = null, param2:Number = 600, param3:Array = null, param4:Boolean = true, param5:Boolean = false) : Building
      {
         var _loc6_:Building = null;
         var _loc7_:Building = null;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:int = 0;
         var _loc16_:Boolean = false;
         var _loc8_:int = 0;
         var _loc9_:int = game.actorsMain.indexOf(this);
         var _loc10_:int = param2;
         var _loc11_:* = 3;
         while(_loc11_ > 0)
         {
            _loc8_++;
            if(_loc9_ + _loc8_ < game.actorsMain.length)
            {
               if(game.actorsMain[_loc9_ + _loc8_].type == ActorType.BUILDING)
               {
                  _loc7_ = game.actorsMain[_loc9_ + _loc8_] as Building;
                  _loc16_ = true;
                  _loc13_ = Math.abs(xPos - _loc7_.xPos);
                  if(_loc13_ > param2)
                  {
                     _loc16_ = false;
                     _loc11_ = 0;
                  }
                  else if(!param5 && _loc7_.underConstruction)
                  {
                     _loc16_ = false;
                  }
                  else if(!param4 && !_loc7_.underConstruction)
                  {
                     _loc16_ = false;
                  }
                  else if(_loc7_.hp <= 0)
                  {
                     _loc16_ = false;
                  }
                  else if(param1 != null && param1.indexOf(_loc7_.buildingType) == -1)
                  {
                     _loc16_ = false;
                  }
                  else if(param3 != null && param3.indexOf(_loc7_.faction) == -1)
                  {
                     _loc16_ = false;
                  }
                  else if(_loc7_.xPos < game.control.minActionX)
                  {
                     _loc16_ = false;
                  }
                  else if(_loc7_.xPos > game.control.maxActionX)
                  {
                     _loc16_ = false;
                  }
                  if(_loc16_)
                  {
                     _loc15_ = _loc13_;
                     if(_loc15_ < _loc10_)
                     {
                        _loc10_ = _loc15_;
                        _loc6_ = _loc7_;
                     }
                     _loc11_--;
                  }
               }
            }
            else
            {
               _loc11_ = 0;
            }
         }
         _loc8_ = 0;
         _loc11_ = 3;
         while(_loc11_ > 0)
         {
            _loc8_++;
            if(_loc9_ - _loc8_ >= 0)
            {
               if(game.actorsMain[_loc9_ - _loc8_].type == ActorType.BUILDING)
               {
                  _loc7_ = game.actorsMain[_loc9_ - _loc8_] as Building;
                  _loc16_ = true;
                  _loc13_ = Math.abs(xPos - _loc7_.xPos);
                  if(_loc13_ > param2)
                  {
                     _loc16_ = false;
                     _loc11_ = 0;
                  }
                  else if(!param5 && _loc7_.underConstruction)
                  {
                     _loc16_ = false;
                  }
                  else if(!param4 && !_loc7_.underConstruction)
                  {
                     _loc16_ = false;
                  }
                  else if(_loc7_.hp <= 0)
                  {
                     _loc16_ = false;
                  }
                  else if(param1 != null && param1.indexOf(_loc7_.buildingType) == -1)
                  {
                     _loc16_ = false;
                  }
                  else if(param3 != null && param3.indexOf(_loc7_.faction) == -1)
                  {
                     _loc16_ = false;
                  }
                  else if(_loc7_.xPos < game.control.minActionX)
                  {
                     _loc16_ = false;
                  }
                  else if(_loc7_.xPos > game.control.maxActionX)
                  {
                     _loc16_ = false;
                  }
                  if(_loc16_)
                  {
                     _loc15_ = _loc13_;
                     if(_loc15_ < _loc10_)
                     {
                        _loc10_ = _loc15_;
                        _loc6_ = _loc7_;
                     }
                     _loc11_--;
                  }
               }
            }
            else
            {
               _loc11_ = 0;
            }
         }
         return _loc6_;
      }
      
      private function getRessource(param1:Number = 600, param2:Array = null, param3:int = 0) : Ressource
      {
         var _loc4_:Actor = null;
         var _loc5_:Ressource = null;
         var _loc6_:Ressource = null;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:int = 0;
         var _loc16_:Boolean = false;
         var _loc17_:Building = null;
         if(param3 != 0)
         {
            _loc4_ = game.GetActorById(param3);
         }
         else
         {
            _loc17_ = this.getBuilding([BuildingType.HUT],1000);
            if(_loc17_ != null)
            {
               _loc4_ = _loc17_;
            }
            else
            {
               _loc4_ = this;
            }
         }
         var _loc7_:int = 0;
         var _loc8_:int = game.actorsMain.indexOf(_loc4_);
         var _loc9_:int = param1 + 1;
         var _loc10_:int;
         var _loc11_:* = _loc10_ = 1;
         while(_loc11_ > 0)
         {
            _loc7_++;
            if(_loc8_ + _loc7_ < game.actorsMain.length)
            {
               if(game.actorsMain[_loc8_ + _loc7_].type == ActorType.RESSOURCE)
               {
                  _loc6_ = game.actorsMain[_loc8_ + _loc7_] as Ressource;
                  _loc16_ = true;
                  _loc13_ = Math.abs(_loc4_.xPos - _loc6_.xPos);
                  if(_loc13_ >= param1)
                  {
                     _loc16_ = false;
                     _loc11_ = 0;
                  }
                  if(param3 != 0)
                  {
                     if(_loc6_.farmId != 0)
                     {
                        if(param3 != _loc6_.farmId)
                        {
                           _loc16_ = false;
                        }
                     }
                     else
                     {
                        _loc16_ = false;
                     }
                  }
                  if(_loc6_.xPos < game.control.minActionX)
                  {
                     _loc16_ = false;
                  }
                  else if(_loc6_.xPos > game.control.maxActionX)
                  {
                     _loc16_ = false;
                  }
                  if(param2 != null && param2.indexOf(_loc6_.ressourceType) == -1)
                  {
                     _loc16_ = false;
                  }
                  if(_loc16_)
                  {
                     _loc15_ = _loc13_;
                     if(_loc15_ < _loc9_)
                     {
                        _loc9_ = _loc15_;
                        _loc5_ = _loc6_;
                     }
                     _loc11_--;
                  }
               }
            }
            else
            {
               _loc11_ = 0;
            }
         }
         _loc7_ = 0;
         _loc11_ = _loc10_;
         while(_loc11_ > 0)
         {
            _loc7_++;
            if(_loc8_ - _loc7_ >= 0)
            {
               if(game.actorsMain[_loc8_ - _loc7_].type == ActorType.RESSOURCE)
               {
                  _loc6_ = game.actorsMain[_loc8_ - _loc7_] as Ressource;
                  _loc16_ = true;
                  _loc13_ = Math.abs(_loc4_.xPos - _loc6_.xPos);
                  if(_loc13_ >= param1)
                  {
                     _loc16_ = false;
                     _loc11_ = 0;
                  }
                  if(_loc6_.xPos < game.control.minActionX)
                  {
                     _loc16_ = false;
                  }
                  else if(_loc6_.xPos > game.control.maxActionX)
                  {
                     _loc16_ = false;
                  }
                  if(param3 != 0)
                  {
                     if(_loc6_.farmId != 0)
                     {
                        if(param3 != _loc6_.farmId)
                        {
                           _loc16_ = false;
                        }
                     }
                     else
                     {
                        _loc16_ = false;
                     }
                  }
                  if(param2 != null && param2.indexOf(_loc6_.ressourceType) == -1)
                  {
                     _loc16_ = false;
                  }
                  if(_loc16_)
                  {
                     _loc15_ = _loc13_ * (0.6 + Math.random() * 0.4);
                     if(_loc15_ < _loc9_)
                     {
                        _loc9_ = _loc15_;
                        _loc5_ = _loc6_;
                     }
                     _loc11_--;
                  }
               }
            }
            else
            {
               _loc11_ = 0;
            }
         }
         return _loc5_;
      }
      
      private function getAnimal(param1:Number = 1000, param2:int = 0) : Unit
      {
         var _loc3_:Unit = null;
         var _loc4_:Unit = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:int = 0;
         var _loc14_:Boolean = false;
         var _loc15_:Actor = null;
         var _loc5_:int = 0;
         var _loc6_:int = game.actorsMain.indexOf(this);
         var _loc7_:int = param1 + 1;
         var _loc8_:int;
         var _loc9_:* = _loc8_ = 10;
         if(param2 != 0)
         {
            _loc6_ = game.actorsMain.indexOf(game.GetActorById(param2));
            _loc15_ = game.GetActorById(param2);
         }
         while(_loc9_ > 0)
         {
            _loc5_++;
            if(_loc6_ + _loc5_ < game.actorsMain.length)
            {
               if(game.actorsMain[_loc6_ + _loc5_].type == ActorType.UNIT)
               {
                  _loc4_ = game.actorsMain[_loc6_ + _loc5_] as Unit;
                  _loc14_ = true;
                  if(param2 != 0)
                  {
                     if(_loc4_.farmId != 0)
                     {
                        if(_loc4_.farmId != param2)
                        {
                           _loc14_ = false;
                        }
                     }
                     _loc11_ = Math.abs(_loc15_.xPos - _loc4_.xPos);
                  }
                  else
                  {
                     _loc11_ = Math.abs(xPos - _loc4_.xPos);
                  }
                  if(_loc11_ > param1)
                  {
                     _loc14_ = false;
                     _loc9_ = 0;
                  }
                  if(param2 != 0)
                  {
                     if(_loc4_.farmId != 0)
                     {
                        if(param2 != _loc4_.farmId)
                        {
                           _loc14_ = false;
                        }
                     }
                     else
                     {
                        _loc14_ = false;
                     }
                  }
                  else if(_loc4_.farmId != 0)
                  {
                     _loc14_ = false;
                  }
                  if(_loc4_.unitType != UnitType.WILD_DEER && _loc4_.unitType != UnitType.WILD_PIG && _loc4_.unitType != UnitType.WILD_CHICKEN)
                  {
                     _loc14_ = false;
                  }
                  if(_loc4_.xPos < game.control.minActionX)
                  {
                     _loc14_ = false;
                  }
                  else if(_loc4_.xPos > game.control.maxActionX)
                  {
                     _loc14_ = false;
                  }
                  if(_loc14_)
                  {
                     _loc13_ = _loc11_;
                     if(_loc13_ < _loc7_)
                     {
                        _loc7_ = _loc13_;
                        _loc3_ = _loc4_;
                     }
                     _loc9_--;
                  }
               }
            }
            else
            {
               _loc9_ = 0;
            }
         }
         _loc5_ = 0;
         _loc9_ = _loc8_;
         while(_loc9_ > 0)
         {
            _loc5_++;
            if(_loc6_ - _loc5_ >= 0)
            {
               if(game.actorsMain[_loc6_ - _loc5_].type == ActorType.UNIT)
               {
                  _loc4_ = game.actorsMain[_loc6_ - _loc5_] as Unit;
                  _loc14_ = true;
                  if(param2 != 0)
                  {
                     if(_loc4_.farmId != 0)
                     {
                        if(_loc4_.farmId != param2)
                        {
                           _loc14_ = false;
                        }
                     }
                     _loc11_ = Math.abs(_loc15_.xPos - _loc4_.xPos);
                  }
                  else
                  {
                     _loc11_ = Math.abs(xPos - _loc4_.xPos);
                  }
                  if(_loc11_ > param1)
                  {
                     _loc14_ = false;
                     _loc9_ = 0;
                  }
                  if(param2 != 0)
                  {
                     if(_loc4_.farmId != 0)
                     {
                        if(param2 != _loc4_.farmId)
                        {
                           _loc14_ = false;
                        }
                     }
                     else
                     {
                        _loc14_ = false;
                     }
                  }
                  else if(_loc4_.farmId != 0)
                  {
                     _loc14_ = false;
                  }
                  if(_loc4_.unitType != UnitType.WILD_DEER && _loc4_.unitType != UnitType.WILD_PIG && _loc4_.unitType != UnitType.WILD_CHICKEN)
                  {
                     _loc14_ = false;
                  }
                  if(_loc4_.xPos < game.control.minActionX)
                  {
                     _loc14_ = false;
                  }
                  else if(_loc4_.xPos > game.control.maxActionX)
                  {
                     _loc14_ = false;
                  }
                  if(_loc14_)
                  {
                     _loc13_ = _loc11_;
                     if(_loc13_ < _loc7_)
                     {
                        _loc7_ = _loc13_;
                        _loc3_ = _loc4_;
                     }
                     _loc9_--;
                  }
               }
            }
            else
            {
               _loc9_ = 0;
            }
         }
         return _loc3_;
      }
      
      private function getUnit(param1:Array = null, param2:Number = 300, param3:Array = null, param4:Boolean = false) : Unit
      {
         var _loc5_:Unit = null;
         var _loc6_:Unit = null;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Boolean = false;
         var _loc7_:int = 0;
         var _loc8_:int = game.actorsMain.indexOf(this);
         var _loc9_:Number = param2 + 1;
         var _loc10_:* = 6;
         while(_loc10_ > 0)
         {
            _loc7_++;
            if(_loc8_ + _loc7_ < game.actorsMain.length)
            {
               if(game.actorsMain[_loc8_ + _loc7_].type == ActorType.UNIT)
               {
                  _loc6_ = game.actorsMain[_loc8_ + _loc7_] as Unit;
                  _loc15_ = true;
                  _loc12_ = Math.abs(xPos - _loc6_.xPos);
                  if(_loc12_ > param2)
                  {
                     _loc15_ = false;
                     _loc10_ = 0;
                  }
                  else if(_loc6_.hp <= 0)
                  {
                     _loc15_ = false;
                  }
                  else if(_loc6_.hpSoon <= 0)
                  {
                     _loc15_ = false;
                  }
                  else if(param1 != null && param1.indexOf(_loc6_.unitType) == -1)
                  {
                     _loc15_ = false;
                  }
                  else if(param3 != null && param3.indexOf(_loc6_.faction) == -1)
                  {
                     _loc15_ = false;
                  }
                  else if(param4 && this.attackers.indexOf(_loc6_) == -1)
                  {
                     _loc15_ = false;
                  }
                  else if(_loc6_.xPos < game.control.minActionX)
                  {
                     _loc15_ = false;
                  }
                  else if(_loc6_.xPos > game.control.maxActionX)
                  {
                     _loc15_ = false;
                  }
                  if(_loc15_)
                  {
                     _loc14_ = _loc12_;
                     if(_loc14_ < _loc9_)
                     {
                        _loc9_ = _loc14_;
                        _loc5_ = _loc6_;
                     }
                     _loc10_--;
                  }
               }
            }
            else
            {
               _loc10_ = 0;
            }
         }
         _loc7_ = 0;
         _loc10_ = 6;
         while(_loc10_ > 0)
         {
            _loc7_++;
            if(_loc8_ - _loc7_ >= 0)
            {
               if(game.actorsMain[_loc8_ - _loc7_].type == ActorType.UNIT)
               {
                  _loc6_ = game.actorsMain[_loc8_ - _loc7_] as Unit;
                  _loc15_ = true;
                  _loc12_ = Math.abs(xPos - _loc6_.xPos);
                  if(_loc12_ > param2)
                  {
                     _loc15_ = false;
                     _loc10_ = 0;
                  }
                  else if(_loc6_.hp <= 0)
                  {
                     _loc15_ = false;
                  }
                  else if(_loc6_.hpSoon <= 0)
                  {
                     _loc15_ = false;
                  }
                  else if(param1 != null && param1.indexOf(_loc6_.unitType) == -1)
                  {
                     _loc15_ = false;
                  }
                  else if(param3 != null && param3.indexOf(_loc6_.faction) == -1)
                  {
                     _loc15_ = false;
                  }
                  else if(param4 && this.attackers.indexOf(_loc6_) == -1)
                  {
                     _loc15_ = false;
                  }
                  else if(_loc6_.xPos < game.control.minActionX)
                  {
                     _loc15_ = false;
                  }
                  else if(_loc6_.xPos > game.control.maxActionX)
                  {
                     _loc15_ = false;
                  }
                  if(_loc15_)
                  {
                     _loc14_ = _loc12_;
                     if(_loc14_ < _loc9_)
                     {
                        _loc9_ = _loc14_;
                        _loc5_ = _loc6_;
                     }
                     _loc10_--;
                  }
               }
            }
            else
            {
               _loc10_ = 0;
            }
         }
         return _loc5_;
      }
      
      private function Target_Find_Unit() : Unit
      {
         var _loc1_:Array = null;
         var _loc2_:Unit = null;
         if(this.faction == Faction.PLAYER)
         {
            _loc1_ = [Faction.ENEMY,Faction.DARK];
         }
         else if(this.faction == Faction.DARK)
         {
            _loc1_ = [Faction.ENEMY,Faction.PLAYER];
         }
         else
         {
            _loc1_ = [Faction.PLAYER,Faction.DARK];
         }
         if(this.engageRule == this.ENGAGE_ON_SIGHT)
         {
            _loc2_ = this.getUnit(null,this.engageRange,_loc1_);
         }
         else if(this.engageRule == this.ENGAGE_DEFEND)
         {
            _loc2_ = this.getUnit(null,this.engageRange,_loc1_,true);
         }
         return _loc2_;
      }
      
      private function Target_Find_Building() : Building
      {
         var _loc1_:Array = null;
         var _loc2_:Building = null;
         if(this.faction == Faction.PLAYER)
         {
            _loc1_ = [Faction.ENEMY,Faction.DARK];
         }
         else if(this.faction == Faction.DARK)
         {
            _loc1_ = [Faction.ENEMY,Faction.PLAYER];
         }
         else
         {
            _loc1_ = [Faction.PLAYER,Faction.DARK];
         }
         if(this.engageRule == this.ENGAGE_ON_SIGHT)
         {
            _loc2_ = this.getBuilding(null,this.engageRange,_loc1_,true,true);
         }
         return _loc2_;
      }
      
      private function Target_Lost_Unit() : void
      {
         this.releaseBorrowedHp();
         if(this.wasHunting && this.unitType == UnitType.PLAYER_SETTLER)
         {
            this.State_WaitForCarcass_Enter();
            return;
         }
         var _loc1_:Unit = this.Target_Find_Unit();
         if(_loc1_ != null)
         {
            this.State_EngageUnit_Enter(_loc1_);
            return;
         }
         if(this.wasMoving)
         {
            this.State_MoveTo_Enter(this.moveToX,this.moveToZ);
            return;
         }
         this.State_Idle_Enter();
      }
      
      private function Target_Lost_Ressource() : void
      {
         var _loc1_:Ressource = null;
         var _loc2_:Ressource = null;
         var _loc3_:Unit = null;
         var _loc4_:Unit = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 800;
         var _loc8_:int = 700;
         if(this.ressourceType == RessourceType.DEER)
         {
            _loc1_ = this.getRessource(_loc8_,[RessourceType.DEER]);
            _loc3_ = this.getAnimal(_loc8_,0);
            if(_loc3_ != null && _loc1_ != null)
            {
               _loc5_ = Math.abs(_loc1_.xPos - xPos);
               _loc6_ = Math.abs(_loc3_.xPos - xPos);
               if(_loc5_ <= _loc6_)
               {
                  this.Order_Gather(_loc1_);
                  return;
               }
               this.Order_Hunt(_loc3_);
               return;
            }
            if(_loc3_ != null)
            {
               this.Order_Hunt(_loc3_);
               return;
            }
            if(_loc1_ != null)
            {
               this.Order_Gather(_loc1_);
               return;
            }
            this.Order_Stop();
            return;
         }
         if(this.ressourceType == RessourceType.CHICKEN)
         {
            _loc1_ = this.getRessource(_loc7_,[RessourceType.CHICKEN],this.farmId);
            _loc3_ = this.getAnimal(_loc7_,this.farmId);
            if(_loc3_ != null && _loc1_ != null)
            {
               _loc5_ = Math.abs(_loc1_.xPos - xPos);
               _loc6_ = Math.abs(_loc3_.xPos - xPos);
               if(_loc5_ <= _loc6_)
               {
                  this.Order_Gather(_loc1_);
                  return;
               }
               this.Order_Hunt(_loc3_);
               return;
            }
            if(_loc3_ != null)
            {
               this.Order_Hunt(_loc3_);
               return;
            }
            if(_loc1_ != null)
            {
               this.Order_Gather(_loc1_);
               return;
            }
            this.Order_Stop();
            return;
         }
         if(this.ressourceType == RessourceType.PIG)
         {
            _loc1_ = this.getRessource(_loc7_,[RessourceType.PIG],this.farmId);
            _loc3_ = this.getAnimal(_loc7_,this.farmId);
            if(_loc3_ != null && _loc1_ != null)
            {
               _loc5_ = Math.abs(_loc1_.xPos - xPos);
               _loc6_ = Math.abs(_loc3_.xPos - xPos);
               if(_loc5_ <= _loc6_)
               {
                  this.Order_Gather(_loc1_);
                  return;
               }
               this.Order_Hunt(_loc3_);
               return;
            }
            if(_loc3_ != null)
            {
               this.Order_Hunt(_loc3_);
               return;
            }
            if(_loc1_ != null)
            {
               this.Order_Gather(_loc1_);
               return;
            }
            this.Order_Stop();
            return;
         }
         _loc1_ = this.getRessource(_loc7_,[this.ressourceType]);
         if(_loc1_ == null)
         {
            _loc1_ = this.getRessource(_loc8_,[RessourceType.WOOD]);
         }
         if(_loc1_ != null)
         {
            this.Order_Gather(_loc1_);
            return;
         }
         this.Order_Stop();
      }
      
      private function Target_Lost_Building() : void
      {
         var _loc1_:Array = null;
         var _loc2_:Building = null;
         var _loc3_:Ressource = null;
         this.targetBuilding = null;
         this.engageRule = this.ENGAGE_ON_SIGHT;
         this.targetPriorityBuildings = false;
         switch(this.state)
         {
            case STATE_BUILD_BUILDING:
               _loc2_ = this.getBuilding(null,300,[this.faction],false,true);
               if(_loc2_ != null)
               {
                  this.State_EngageBuilding_Enter(_loc2_,STATE_BUILD_BUILDING);
                  return;
               }
               break;
            case STATE_ATTACK_BUILDING:
               if(this.faction == Faction.PLAYER)
               {
                  _loc1_ = [Faction.ENEMY,Faction.DARK];
               }
               else if(this.faction == Faction.DARK)
               {
                  _loc1_ = [Faction.ENEMY,Faction.PLAYER];
               }
               else if(this.faction == Faction.ENEMY)
               {
                  _loc1_ = [Faction.PLAYER,Faction.DARK];
               }
               _loc2_ = this.getBuilding([BuildingType.HUT],600,_loc1_,true,false);
               if(_loc2_ != null)
               {
                  this.State_EngageBuilding_Enter(_loc2_,STATE_ATTACK_BUILDING);
                  return;
               }
               break;
            case STATE_RETURN_RESSOURCE:
               _loc2_ = this.getBuilding([BuildingType.HUT],600,[this.faction],true,false);
               if(_loc2_ != null)
               {
                  this.State_EngageBuilding_Enter(_loc2_,STATE_RETURN_RESSOURCE);
                  return;
               }
         }
         if(this.state == STATE_ATTACK_BUILDING)
         {
            if(this.wasMoving)
            {
               this.State_MoveTo_Enter(this.moveToX,this.moveToZ);
               return;
            }
         }
         if(this.state == STATE_BUILD_BUILDING)
         {
            if(this.lastBuildType == BuildingType.HUT)
            {
               if(this.isCarrying)
               {
                  _loc2_ = this.getBuilding([BuildingType.HUT],600,[this.faction],true,false);
                  if(_loc2_ != null)
                  {
                     this.State_EngageBuilding_Enter(_loc2_,STATE_RETURN_RESSOURCE);
                     return;
                  }
               }
               else
               {
                  _loc3_ = this.getRessource();
                  if(_loc3_ != null)
                  {
                     this.State_Ressource_Enter(_loc3_);
                     return;
                  }
               }
            }
         }
         this.State_Idle_Enter();
      }
      
      private function updateHealthBar() : void
      {
         var _loc1_:int = this.h + 10;
         var _loc2_:int = 8;
         var _loc3_:int = 2;
         var _loc4_:Number = this.hp / this.hpMax;
         var _loc5_:Number = this.mana / this.manaMax;
         if(this.healthbar != null)
         {
            this.healthbar.graphics.clear();
            this.healthbar.graphics.beginFill(0,1);
            this.healthbar.graphics.drawRect(-_loc2_ - 1,-_loc1_ - _loc3_ - 1,_loc2_ * 2 + 2,_loc3_ + 2);
            this.healthbar.graphics.endFill();
            this.healthbar.graphics.beginFill(14483456,1);
            this.healthbar.graphics.drawRect(-_loc2_,-_loc1_ - _loc3_,_loc2_ * 2,_loc3_);
            this.healthbar.graphics.endFill();
            this.healthbar.graphics.beginFill(65280,1);
            this.healthbar.graphics.drawRect(-_loc2_,-_loc1_ - _loc3_,_loc2_ * 2 * _loc4_,_loc3_);
            this.healthbar.graphics.endFill();
            if(this.manaMax > 0)
            {
               this.healthbar.graphics.beginFill(0,1);
               this.healthbar.graphics.drawRect(-_loc2_ - 1,-_loc1_ + 1 - 1,_loc2_ * 2 + 2,2 + 2);
               this.healthbar.graphics.endFill();
               this.healthbar.graphics.beginFill(17487,1);
               this.healthbar.graphics.drawRect(-_loc2_,-_loc1_ + 1,_loc2_ * 2,2);
               this.healthbar.graphics.endFill();
               this.healthbar.graphics.beginFill(56319,1);
               this.healthbar.graphics.drawRect(-_loc2_,-_loc1_ + 1,_loc2_ * 2 * _loc5_,2);
               this.healthbar.graphics.endFill();
            }
         }
      }
      
      private function clearHealthBar() : void
      {
         this.healthbar.graphics.clear();
      }
      
      private function animStart_Walk() : void
      {
         if(!this.isCarrying && animation.currentLabel != "walkLoop" && animation.currentLabel != "walkStart")
         {
            animation.fps = MathUtils.getRandomInt(20,40);
            animation.playLabel("walkStart",false,this.animDone_Walk,true);
         }
         else if(this.isCarrying && animation.currentLabel != "walkLoaded")
         {
            animation.fps = 30;
            animation.playLabel("walkLoaded");
         }
      }
      
      private function animStart_Idle() : void
      {
         animation.fps = 10;
         if(!this.isCarrying && animation.currentLabel != "idle")
         {
            animation.playLabel("idle");
         }
         else if(this.isCarrying && animation.currentLabel != "idleLoaded")
         {
            animation.playLabel("idleLoaded");
         }
      }
      
      private function animStart_Die() : void
      {
         animation.fps = 30;
         animation.playLabel("die",false,this.animDone_Die);
      }
      
      private function animStart_Attack(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         this.releaseBorrowedHp();
         this.isAttacking = true;
         animation.fps = 30;
         if(this.ranged)
         {
            if(param1)
            {
               animation.playLabel("attack1",false,this.animDone_Attack1);
            }
            else
            {
               animation.playLabel("attack2",false,this.animDone_Attack2);
            }
         }
         else
         {
            _loc2_ = MathUtils.getRandomInt(1,2);
            if(_loc2_ == 1)
            {
               animation.playLabel("attack1",false,this.animDone_Attack1);
            }
            else
            {
               animation.playLabel("attack2",false,this.animDone_Attack2);
            }
         }
         if(this.state == STATE_ATTACK_UNIT)
         {
            this.borrowedHpUnit = true;
            this.targetUnit.hpSoon -= this.damage;
         }
         else if(this.state == STATE_ATTACK_BUILDING)
         {
         }
      }
      
      private function animStart_Build(param1:BitmapAnimation = null) : void
      {
         this.isBuilding = true;
         animation.fps = 30;
         if(!this.isCarrying)
         {
            animation.playLabel("build",false,this.animDone_Build);
         }
         else
         {
            animation.playLabel("buildLoaded",false,this.animDone_BuildLoaded);
         }
      }
      
      private function animStart_Chop() : void
      {
         animation.fps = 30;
         if(this.ressourceType == RessourceType.WOOD)
         {
            animation.playLabel("attack2",false,this.animDone_Chop);
         }
         else if(this.ressourceType == RessourceType.DEER || this.ressourceType == RessourceType.CHICKEN || this.ressourceType == RessourceType.PIG)
         {
            animation.playLabel("butcher",false,this.animDone_Butcher);
         }
         else
         {
            animation.playLabel("mine",false,this.animDone_Mine);
         }
      }
      
      private function animStart_Special() : void
      {
         animation.fps = 30;
         animation.playLabel("special",false,this.animDone_Special);
      }
      
      private function animDone_Walk(param1:BitmapAnimation) : void
      {
         animation.playLabel("walkLoop");
         animation.fps = 30;
      }
      
      private function animDone_Mine(param1:BitmapAnimation) : void
      {
         if(this.targetRessource != null && this.targetRessource.qt > 0)
         {
            this.targetRessource.Gather();
            ++this.ressource_hits;
            SoundUtils.Settler_Gather(this.xSound,this.targetRessource.ressourceType);
         }
         animation.playLabel("mineHit",false,this.animDone_ChopHit);
      }
      
      private function animDone_Chop(param1:BitmapAnimation) : void
      {
         if(this.targetRessource != null && this.targetRessource.qt > 0)
         {
            this.targetRessource.Gather();
            ++this.ressource_hits;
            SoundUtils.Settler_Gather(this.xSound,this.targetRessource.ressourceType);
         }
         animation.playLabel("attackHit2",false,this.animDone_ChopHit);
      }
      
      private function animDone_Butcher(param1:BitmapAnimation) : void
      {
         if(this.targetRessource != null && this.targetRessource.qt > 0)
         {
            this.targetRessource.Gather();
            ++this.ressource_hits;
            SoundUtils.Settler_Gather(this.xSound,this.targetRessource.ressourceType);
         }
         animation.playLabel("butcherHit",false,this.animDone_ChopHit);
      }
      
      private function animDone_Build(param1:BitmapAnimation) : void
      {
         SoundUtils.Settler_Build(this.xSound);
         animation.playLabel("buildHit",false,this.animStart_Build);
      }
      
      private function animDone_BuildLoaded(param1:BitmapAnimation) : void
      {
         SoundUtils.Settler_Build(this.xSound);
         animation.playLabel("buildHitLoaded",false,this.animStart_Build);
      }
      
      private function animDone_Die(param1:BitmapAnimation) : void
      {
         if(MathUtils.getRandomTrue(0.5) && this.unitType == UnitType.PLAYER_HORSE_SWORDMAN)
         {
            animation.playLabel("getUp",false,this.animDone_GetUp);
         }
         if(MathUtils.getRandomTrue(0.7) && this.unitType == UnitType.PLAYER_HORSE_KNIGHT)
         {
            animation.playLabel("getUp",false,this.animDone_GetUp);
         }
         if(MathUtils.getRandomTrue(0.7) && this.unitType == UnitType.ENEMY_HORSE_KNIGHT)
         {
            animation.playLabel("getUp",false,this.animDone_GetUp);
         }
         if(this.unitType == UnitType.WILD_DEER)
         {
            game.CreateRessource(0,RessourceType.DEER,xPos,zPos,0,[this.side,this.sectorId]);
            alive = false;
         }
         if(this.unitType == UnitType.WILD_PIG)
         {
            game.CreateRessource(0,RessourceType.PIG,xPos,zPos,0,[this.side,this.farmId]);
            alive = false;
         }
         if(this.unitType == UnitType.WILD_CHICKEN)
         {
            game.CreateRessource(0,RessourceType.CHICKEN,xPos,zPos,0,[this.side,this.farmId]);
            alive = false;
         }
      }
      
      private function animDone_ChopHit(param1:BitmapAnimation) : void
      {
         if(!this.CheckRessourceComplete())
         {
            this.animStart_Chop();
         }
      }
      
      private function animDone_GetUp(param1:BitmapAnimation) : void
      {
         animation.playLabel("getUpDone",false);
         if(this.unitType == UnitType.PLAYER_HORSE_SWORDMAN)
         {
            game.CreateUnit(0,UnitType.PLAYER_SWORDMAN,this.faction,xPos,yPos,zPos);
         }
         else if(this.unitType == UnitType.PLAYER_HORSE_KNIGHT)
         {
            game.CreateUnit(0,UnitType.PLAYER_KNIGHT,this.faction,xPos,yPos,zPos);
         }
         else if(this.unitType == UnitType.ENEMY_HORSE_KNIGHT)
         {
            game.CreateUnit(0,UnitType.ENEMY_KNIGHT,this.faction,xPos,yPos,zPos);
         }
      }
      
      private function animDone_Attack1(param1:BitmapAnimation) : void
      {
         var _loc2_:Projectile = null;
         animation.playLabel("attackHit1",false,this.animDone_AttackHit);
         var _loc3_:Boolean = false;
         if(this.state == STATE_ATTACK_UNIT)
         {
            this.releaseBorrowedHp();
            if(this.ranged)
            {
               if(this.targetUnit != null)
               {
                  if(this.targetUnit.hp <= 0)
                  {
                     _loc3_ = true;
                  }
               }
               else
               {
                  _loc3_ = true;
               }
               if(_loc3_)
               {
                  this.targetUnit = this.Target_Find_Unit();
               }
            }
            if(this.targetUnit != null)
            {
               if(this.targetUnit.alive)
               {
                  if(this.targetUnit.hp > 0)
                  {
                     if(this.ranged)
                     {
                        _loc2_ = new Projectile(game,this.projectileType,this.damage,xPos + this.side * this.bulletStartX,this.bulletStartY,zPos,this.targetUnit);
                        game.AddActor(_loc2_);
                        SoundUtils.Unit_Hit(this.xSound,true,this.unitType);
                     }
                     else
                     {
                        this.targetUnit.Damage(this.damage,0,0);
                        SoundUtils.Unit_Hit(this.xSound,false,this.unitType);
                     }
                  }
               }
            }
         }
         else if(this.state == STATE_ATTACK_BUILDING)
         {
            this.releaseBorrowedHp();
            if(this.ranged)
            {
               if(this.targetBuilding != null)
               {
                  if(this.targetBuilding.hp <= 0)
                  {
                     _loc3_ = true;
                  }
               }
               else
               {
                  _loc3_ = true;
               }
               if(_loc3_)
               {
                  this.targetBuilding = this.Target_Find_Building();
               }
            }
            if(this.targetBuilding != null)
            {
               if(this.targetBuilding.alive)
               {
                  if(this.targetBuilding.hp > 0)
                  {
                     if(this.ranged)
                     {
                        _loc2_ = new Projectile(game,this.projectileType,this.damage,xPos + this.side * this.bulletStartX,this.bulletStartY,zPos,this.targetBuilding);
                        game.AddActor(_loc2_);
                        SoundUtils.Unit_Hit(this.xSound,true,this.unitType);
                     }
                     else
                     {
                        this.targetBuilding.Damage(this.damage);
                        SoundUtils.Unit_Hit(this.xSound,false,this.unitType);
                     }
                  }
               }
            }
         }
      }
      
      private function animDone_Attack2(param1:BitmapAnimation) : void
      {
         animation.playLabel("attackHit2",false,this.animDone_AttackHit);
         if(this.state == STATE_ATTACK_UNIT)
         {
            if(this.targetUnit != null)
            {
               if(this.targetUnit.alive)
               {
                  if(this.targetUnit.hp > 0)
                  {
                     this.targetUnit.Damage(this.damage,0,0);
                     SoundUtils.Unit_Hit(this.xSound,false,this.unitType);
                  }
               }
            }
            this.borrowedHpUnit = false;
         }
         else if(this.state == STATE_ATTACK_BUILDING)
         {
            if(this.targetBuilding != null)
            {
               if(this.targetBuilding.alive)
               {
                  if(this.targetBuilding.hp > 0)
                  {
                     this.targetBuilding.Damage(this.damage);
                     SoundUtils.Unit_Hit(this.xSound,false,this.unitType);
                  }
               }
            }
            this.borrowedHpBuilding = false;
         }
      }
      
      private function animDone_AttackHit(param1:BitmapAnimation) : void
      {
         if(this.isAttacking)
         {
            this.isAttacking = false;
            this.animStart_Walk();
            this.Render(1 / 60);
         }
      }
      
      private function animDone_Special(param1:BitmapAnimation) : void
      {
         animation.fps = 30;
         this.special_Cast();
         animation.playLabel("specialHit",false,this.animDone_SpecialHit);
      }
      
      private function animDone_SpecialHit(param1:BitmapAnimation) : void
      {
         this.special_Finished();
      }
      
      private function releaseBorrowedHp() : void
      {
         if(this.targetUnit != null)
         {
            if(this.targetUnit.attackers.indexOf(this) != -1)
            {
               this.targetUnit.attackers.splice(this.targetUnit.attackers.indexOf(this),1);
            }
         }
         if(this.borrowedHpUnit)
         {
            if(this.targetUnit != null)
            {
               if(this.targetUnit.alive && this.targetUnit.hp > 0)
               {
                  this.targetUnit.hpSoon += this.damage;
               }
            }
            this.borrowedHpUnit = false;
         }
         if(this.borrowedHpBuilding)
         {
            if(this.targetBuilding != null)
            {
               if(this.targetBuilding.alive && this.targetBuilding.hp > 0)
               {
                  this.targetBuilding.hpSoon += this.damage;
               }
            }
            this.borrowedHpBuilding = false;
         }
      }
      
      private function special_Cast() : void
      {
         this.mana -= this.spellCost;
         if(this.mana < 0)
         {
            this.mana = 0;
         }
         this.showHealthTimer = 1;
         this.updateHealthBar();
         if(this.unitType == UnitType.PLAYER_WIZARD)
         {
            this.special_Heal();
         }
         if(this.unitType == UnitType.PLAYER_HORSE_KNIGHT)
         {
            this.special_Charge();
         }
         if(this.unitType == UnitType.ENEMY_BERZERK)
         {
            this.special_Stun();
         }
         SoundUtils.Unit_SpecialHit(this.xSound,this.unitType);
      }
      
      private function special_Finished() : void
      {
         if(this.wasMoving)
         {
            this.State_MoveTo_Enter(this.moveToX,this.moveToZ);
            return;
         }
         this.State_Idle_Enter();
      }
      
      private function special_Heal() : void
      {
         var _loc3_:Unit = null;
         var _loc4_:Unit = null;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Boolean = false;
         GlobalVariables.gameProfile.Track_Heal();
         var _loc1_:int = 20;
         var _loc2_:int = 4;
         var _loc5_:int = 0;
         var _loc6_:int = game.actorsMain.indexOf(this);
         var _loc7_:Number = 150;
         var _loc8_:* = 15;
         while(_loc8_ > 0)
         {
            _loc5_++;
            if(_loc6_ + _loc5_ < game.actorsMain.length)
            {
               if(game.actorsMain[_loc6_ + _loc5_].type == ActorType.UNIT)
               {
                  _loc4_ = game.actorsMain[_loc6_ + _loc5_] as Unit;
                  _loc13_ = true;
                  _loc10_ = Math.abs(xPos - _loc4_.xPos);
                  if(_loc10_ > _loc7_)
                  {
                     _loc13_ = false;
                     _loc8_ = 0;
                  }
                  else if(_loc4_.hp <= 0)
                  {
                     _loc13_ = false;
                  }
                  else if(_loc4_.hpSoon <= 0)
                  {
                     _loc13_ = false;
                  }
                  else if(_loc4_.faction != this.faction)
                  {
                     _loc13_ = false;
                  }
                  if(_loc13_)
                  {
                     _loc4_.Effect_Heal(_loc1_,_loc2_);
                     _loc8_--;
                  }
               }
            }
            else
            {
               _loc8_ = 0;
            }
         }
         _loc5_ = 0;
         _loc8_ = 30;
         while(_loc8_ > 0)
         {
            _loc5_++;
            if(_loc6_ - _loc5_ >= 0)
            {
               if(game.actorsMain[_loc6_ - _loc5_].type == ActorType.UNIT)
               {
                  _loc4_ = game.actorsMain[_loc6_ - _loc5_] as Unit;
                  _loc13_ = true;
                  _loc10_ = Math.abs(xPos - _loc4_.xPos);
                  if(_loc10_ > _loc7_)
                  {
                     _loc13_ = false;
                     _loc8_ = 0;
                  }
                  else if(_loc4_.hp <= 0)
                  {
                     _loc13_ = false;
                  }
                  else if(_loc4_.hpSoon <= 0)
                  {
                     _loc13_ = false;
                  }
                  else if(_loc4_.faction != this.faction)
                  {
                     _loc13_ = false;
                  }
                  if(_loc13_)
                  {
                     _loc4_.Effect_Heal(_loc1_,_loc2_);
                     _loc8_--;
                  }
               }
            }
            else
            {
               _loc8_ = 0;
            }
         }
      }
      
      private function special_Stun() : void
      {
         var _loc3_:Unit = null;
         var _loc4_:Unit = null;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Boolean = false;
         var _loc1_:int = 2;
         var _loc2_:int = 4;
         var _loc5_:int = 0;
         var _loc6_:int = game.actorsMain.indexOf(this);
         var _loc7_:Number = 40;
         var _loc8_:* = 30;
         while(_loc8_ > 0)
         {
            _loc5_++;
            if(_loc6_ + _loc5_ < game.actorsMain.length)
            {
               if(game.actorsMain[_loc6_ + _loc5_].type == ActorType.UNIT)
               {
                  _loc4_ = game.actorsMain[_loc6_ + _loc5_] as Unit;
                  _loc14_ = true;
                  _loc9_ = Math.abs(xPos - _loc4_.xPos);
                  _loc10_ = Math.abs(zPos - _loc4_.zPos);
                  if(_loc9_ > _loc7_ || _loc10_ > _loc7_)
                  {
                     _loc14_ = false;
                  }
                  else if(_loc4_.hp <= 0)
                  {
                     _loc14_ = false;
                  }
                  else if(_loc4_.hpSoon <= 0)
                  {
                     _loc14_ = false;
                  }
                  else if(_loc4_.faction == this.faction)
                  {
                     _loc14_ = false;
                  }
                  else if(_loc4_.faction == Faction.CRITTER)
                  {
                     _loc14_ = false;
                  }
                  if(_loc14_)
                  {
                     _loc4_.Effect_Stun(_loc2_,_loc1_);
                     _loc8_--;
                  }
               }
            }
            else
            {
               _loc8_ = 0;
            }
         }
         _loc5_ = 0;
         _loc8_ = 30;
         while(_loc8_ > 0)
         {
            _loc5_++;
            if(_loc6_ - _loc5_ >= 0)
            {
               if(game.actorsMain[_loc6_ - _loc5_].type == ActorType.UNIT)
               {
                  _loc4_ = game.actorsMain[_loc6_ - _loc5_] as Unit;
                  _loc14_ = true;
                  _loc9_ = Math.abs(xPos - _loc4_.xPos);
                  _loc10_ = Math.abs(zPos - _loc4_.zPos);
                  if(_loc9_ > _loc7_ || _loc10_ > _loc7_)
                  {
                     _loc14_ = false;
                  }
                  else if(_loc4_.hp <= 0)
                  {
                     _loc14_ = false;
                  }
                  else if(_loc4_.hpSoon <= 0)
                  {
                     _loc14_ = false;
                  }
                  else if(_loc4_.faction == this.faction)
                  {
                     _loc14_ = false;
                  }
                  else if(_loc4_.faction == Faction.CRITTER)
                  {
                     _loc14_ = false;
                  }
                  if(_loc14_)
                  {
                     _loc4_.Effect_Stun(_loc2_,_loc1_);
                     _loc8_--;
                  }
               }
            }
            else
            {
               _loc8_ = 0;
            }
         }
      }
      
      private function special_Charge() : void
      {
         var _loc2_:Unit = null;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Boolean = false;
         GlobalVariables.gameProfile.Track_Charge();
         var _loc1_:int = 2;
         var _loc3_:int = 0;
         var _loc4_:int = game.actorsMain.indexOf(this);
         var _loc5_:Number = 50;
         var _loc6_:* = 30;
         while(_loc6_ > 0)
         {
            _loc3_++;
            if(_loc4_ + _loc3_ < game.actorsMain.length)
            {
               if(game.actorsMain[_loc4_ + _loc3_].type == ActorType.UNIT)
               {
                  _loc2_ = game.actorsMain[_loc4_ + _loc3_] as Unit;
                  _loc12_ = true;
                  _loc7_ = Math.abs(xPos - _loc2_.xPos);
                  _loc8_ = Math.abs(zPos - _loc2_.zPos);
                  if(_loc7_ > _loc5_ || _loc8_ > _loc5_)
                  {
                     _loc12_ = false;
                  }
                  else if(_loc2_.hp <= 0)
                  {
                     _loc12_ = false;
                  }
                  else if(_loc2_.hpSoon <= 0)
                  {
                     _loc12_ = false;
                  }
                  else if(_loc2_.faction != this.faction)
                  {
                     _loc12_ = false;
                  }
                  if(_loc12_)
                  {
                     _loc2_.Effect_Charge(_loc1_);
                     _loc6_--;
                  }
               }
            }
            else
            {
               _loc6_ = 0;
            }
         }
         _loc3_ = 0;
         _loc6_ = 30;
         while(_loc6_ > 0)
         {
            _loc3_++;
            if(_loc4_ - _loc3_ >= 0)
            {
               if(game.actorsMain[_loc4_ - _loc3_].type == ActorType.UNIT)
               {
                  _loc2_ = game.actorsMain[_loc4_ - _loc3_] as Unit;
                  _loc12_ = true;
                  _loc7_ = Math.abs(xPos - _loc2_.xPos);
                  _loc8_ = Math.abs(zPos - _loc2_.zPos);
                  if(_loc7_ > _loc5_ || _loc8_ > _loc5_)
                  {
                     _loc12_ = false;
                  }
                  else if(_loc2_.hp <= 0)
                  {
                     _loc12_ = false;
                  }
                  else if(_loc2_.hpSoon <= 0)
                  {
                     _loc12_ = false;
                  }
                  else if(_loc2_.faction != this.faction)
                  {
                     _loc12_ = false;
                  }
                  if(_loc12_)
                  {
                     _loc2_.Effect_Charge(_loc1_);
                     _loc6_--;
                  }
               }
            }
            else
            {
               _loc6_ = 0;
            }
         }
      }
      
      public function Destroy() : void
      {
         var _loc1_:Building = null;
         this.releaseBorrowedHp();
         if(this.minimapIcon != null)
         {
            game.hud.visual.minimap.units.removeChild(this.minimapIcon);
            this.minimapIcon = null;
         }
         if(this.unitType == UnitType.WILD_PIG || this.unitType == UnitType.WILD_CHICKEN)
         {
            _loc1_ = game.GetActorById(this.farmId) as Building;
            if(_loc1_ != null)
            {
               _loc1_.LostAnimal();
            }
         }
         if(this.unitType == UnitType.ENEMY_KING)
         {
            game.Killed_Malreck();
         }
         if(this.unitType == UnitType.ENEMY_KING)
         {
            display.removeChild(this.killDisplay);
            this.killDisplay.removeChild(this.killAnim.bitmap);
            this.killAnim.destroy();
            this.killAnim = null;
            this.killDisplay = null;
         }
         this.clearHealthBar();
         display.removeChild(this.stunnedSprite);
         display.removeChild(this.chargeSprite);
         display.removeChild(this.ctrlSprite);
         this.chargeSprite.removeChild(this.chargeAnim.bitmap);
         this.stunnedSprite.removeChild(this.stunnedAnim.bitmap);
         this.ctrlSprite.removeChild(this.ctrlAnim.bitmap);
         this.unitDisplay.removeChild(animation.bitmap);
         display.removeChild(this.unitDisplay);
         display.removeChild(this.healthbar);
         display.removeChild(this.selectionCircle);
         if(this.unitType == UnitType.PLAYER_SETTLER)
         {
            display.removeChild(this.carryAnim.bitmap);
            this.carryAnim.destroy();
            this.carryAnim = null;
         }
         this.ctrlAnim.destroy();
         this.chargeAnim.destroy();
         this.stunnedAnim.destroy();
         animation.destroy();
         this.ctrlAnim = null;
         this.stunnedAnim = null;
         this.chargeAnim = null;
         this.ctrlSprite = null;
         this.stunnedSprite = null;
         this.chargeSprite = null;
         this.unitDisplay = null;
         this.healthbar = null;
         this.selectionCircle = null;
         _loc1_ = null;
         animation = null;
         display = null;
      }
   }
}

