package net.Louissi.Frey.game.actors
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import net.Louissi.Frey.dataType.BuildingType;
   import net.Louissi.Frey.dataType.FX;
   import net.Louissi.Frey.dataType.Faction;
   import net.Louissi.Frey.dataType.ObjectiveType;
   import net.Louissi.Frey.dataType.ProjectileType;
   import net.Louissi.Frey.dataType.SessionRessourceType;
   import net.Louissi.Frey.dataType.UnitType;
   import net.Louissi.Frey.game.actors.base.Actor;
   import net.Louissi.Frey.game.actors.base.IActor;
   import net.Louissi.Frey.global.AnimationDictionary;
   import net.Louissi.Frey.global.GlobalVariables;
   import net.Louissi.Frey.screens.GameScreen;
   import net.Louissi.Frey.utils.SoundUtils;
   import net.louissi.GameEngine.Animations.BitmapAnimation;
   import net.louissi.GameEngine.Global.GlobalVars;
   import net.louissi.GameEngine.Managers.SoundManager;
   import net.louissi.GameEngine.Utils.MathUtils;
   
   public class Building extends Actor implements IActor
   {
      
      public static const UNIT_ARCHER:int = 0;
      
      public static const UNIT_WIZARD:int = 1;
      
      public static const UNIT_PRINCESS1:int = 2;
      
      public static const UNIT_PRINCESS2:int = 3;
      
      public static const UNIT_PRINCESS3:int = 4;
      
      public static const UNIT_PRINCESS4:int = 5;
      
      public static const UNIT_PRINCESS5:int = 6;
      
      public static const UNIT_KING:int = 7;
      
      public static const UNIT_TRAPPED_SPEARMAN:int = 8;
      
      public static const UNIT_TRAPPED_ARCHER:int = 9;
      
      public static const UNIT_TRAPPED_SWORDMAN:int = 10;
      
      public static const UNIT_TRAPPED_WIZARD:int = 11;
      
      public static const UNIT_TRAPPED_KNIGHT:int = 12;
      
      public static const STATUS_NONE:int = 0;
      
      public static const STATUS_IDLE:int = 1;
      
      public static const STATUS_SHOOTING:int = 2;
      
      public static const STATUS_DEAD:int = 3;
      
      public var buildingType:int;
      
      private var buildingDisplay:Sprite;
      
      private var bgDisplay:Sprite;
      
      private var ctrlSprite:Sprite;
      
      private var ctrlAnim:BitmapAnimation;
      
      private var side:int;
      
      public var unitType1:int;
      
      public var unitType2:int;
      
      public var unitType3:int;
      
      public var unitProjectile1:int;
      
      public var unitProjectile2:int;
      
      public var unitProjectile3:int;
      
      public var range1:int;
      
      public var range2:int;
      
      public var range3:int;
      
      private var unitSide1:int;
      
      private var unitSide2:int;
      
      private var unitSide3:int;
      
      private var unitDamage1:int;
      
      private var unitDamage2:int;
      
      private var unitDamage3:int;
      
      private var unitStatus1:int;
      
      private var unitStatus2:int;
      
      private var unitStatus3:int;
      
      private var unit1x:int;
      
      private var unit1y:int;
      
      private var unit2x:int;
      
      private var unit2y:int;
      
      private var unit3x:int;
      
      private var unit3y:int;
      
      private var timerTarget1:Number;
      
      private var timerTarget2:Number;
      
      private var timerTarget3:Number;
      
      private var unitTarget1:Unit;
      
      private var unitTarget2:Unit;
      
      private var unitTarget3:Unit;
      
      private var unitsDisplay:Sprite;
      
      private var unitDisplay1:Sprite;
      
      private var unitDisplay2:Sprite;
      
      private var unitDisplay3:Sprite;
      
      public var unitAnim1:BitmapAnimation;
      
      public var unitAnim2:BitmapAnimation;
      
      public var unitAnim3:BitmapAnimation;
      
      public var fov:Number;
      
      public var mouseOver:Boolean;
      
      private var healthbar:Sprite;
      
      private var selectionCircle:Sprite;
      
      private var showingHealth:Boolean;
      
      private var showHealthTimer:Number;
      
      public var underConstruction:Boolean;
      
      public var buildTime:Number;
      
      public var selected:Boolean;
      
      public var faction:int;
      
      public var h:Number;
      
      public var dying:Boolean;
      
      public var hp:Number;
      
      public var hpSoon:Number;
      
      public var hpBuild:Number;
      
      public var hpMax:Number;
      
      private var startHp:Number;
      
      public var size:Number;
      
      public var xSound:int;
      
      private var popGain:int;
      
      public var animals:int;
      
      public var timerAnimal:Number;
      
      public var spawnTime:Number;
      
      private var params:Array;
      
      public var sentReinforcments1:Boolean;
      
      public var sentReinforcments2:Boolean;
      
      public var sentReinforcments3:Boolean;
      
      private var borrowedHpUnit1:Boolean;
      
      private var borrowedHpUnit2:Boolean;
      
      private var borrowedHpUnit3:Boolean;
      
      private var dyingUnits:Boolean;
      
      private var unitsDying:int;
      
      private var hbUpdated:Boolean;
      
      public var controlGroup:int = -1;
      
      public var goto:Goto;
      
      public var hasWaypoint:Boolean;
      
      public var spawnX:int;
      
      private var minimapIcon:MovieClip;
      
      public function Building(param1:GameScreen, param2:int, param3:int, param4:Number, param5:Number, param6:Number, param7:Boolean = false, param8:int = -1, param9:Array = null, param10:Boolean = false)
      {
         super(ActorType.BUILDING,param1);
         this.xSound = param4 - param1.cameraX - GlobalVars.stageWidth / 2;
         this.buildingType = param2;
         this.params = param9;
         this.xPos = param4;
         this.yPos = param5;
         this.zPos = param6;
         this.hasWaypoint = false;
         this.unitType1 = -1;
         this.unitType2 = -1;
         this.unitType3 = -1;
         this.unitProjectile1 = 1;
         this.unitProjectile2 = 1;
         this.unitProjectile3 = 1;
         this.unitDamage1 = 0;
         this.unitDamage2 = 0;
         this.unitDamage3 = 0;
         if(param3 == Faction.PLAYER)
         {
            this.unitSide1 = 1;
            this.unitSide2 = 1;
            this.unitSide3 = 1;
         }
         else
         {
            this.unitSide1 = -1;
            this.unitSide2 = -1;
            this.unitSide3 = -1;
         }
         this.dying = false;
         this.range1 = 0;
         this.range2 = 0;
         this.range3 = 0;
         this.spawnX = 0;
         this.showHealthTimer = 0;
         this.showingHealth = false;
         this.selected = false;
         this.size = GlobalVariables.stats_buildings[param2][3];
         this.buildTime = GlobalVariables.stats_buildings[param2][2];
         this.hbUpdated = false;
         this.faction = param3;
         this.h = GlobalVariables.stats_buildings[param2][4];
         this.fov = GlobalVariables.stats_buildings[param2][5];
         this.popGain = -GlobalVariables.cost_buildings[param2][5];
         this.mouseOver = false;
         this.animals = 0;
         this.timerAnimal = Math.random() * 5;
         this.sentReinforcments1 = false;
         this.sentReinforcments2 = false;
         this.sentReinforcments3 = false;
         this.dyingUnits = false;
         this.unitsDying = 0;
         this.spawnX = -5;
         this.unitStatus1 = STATUS_NONE;
         this.unitStatus2 = STATUS_NONE;
         this.unitStatus3 = STATUS_NONE;
         this.timerTarget1 = 0;
         this.timerTarget2 = 0.07;
         this.timerTarget3 = 0.14;
         this.borrowedHpUnit1 = false;
         this.borrowedHpUnit2 = false;
         this.borrowedHpUnit3 = false;
         this.minimapIcon = new (GlobalVariables.assets_sprites.loaderInfo.applicationDomain.getDefinition("minimapIcon"))() as MovieClip;
         this.minimapIcon.cacheAsBitmap = true;
         this.minimapIcon.mouseChildren = false;
         this.minimapIcon.mouseEnabled = false;
         this.minimapIcon.visible = false;
         this.minimapIcon.y = Math.round(0 + -param1.world.GetGroundElevation(param4) * param1.world.minimapRatio);
         this.minimapIcon.x = Math.round(param4 * param1.world.minimapRatio);
         this.minimapIcon.gotoAndStop(param2 + 1);
         param1.hud.visual.minimap.buildings.addChild(this.minimapIcon);
         if(param2 == BuildingType.FARM_CHICKENS)
         {
            this.spawnTime = 10;
         }
         else if(param2 == BuildingType.FARM_PIGS)
         {
            this.spawnTime = 17;
         }
         this.timerAnimal = this.spawnTime;
         switch(param3)
         {
            case Faction.PLAYER:
               this.side = 1;
               break;
            default:
               this.side = -1;
         }
         trace("CREATING BUILDING " + param2);
         animation = new BitmapAnimation(AnimationDictionary.getInstance().getBuildingAnimation(param2 + 1));
         this.ctrlSprite = new Sprite();
         this.ctrlAnim = new BitmapAnimation(AnimationDictionary.getInstance().getFxAnimation(FX.CTRL_GROUP));
         this.ctrlSprite.addChild(this.ctrlAnim.bitmap);
         this.ctrlAnim.setFrame(0);
         this.ctrlSprite.y = -this.h - 30;
         this.ctrlSprite.visible = false;
         switch(param2)
         {
            case BuildingType.HUT:
               this.hasWaypoint = true;
               break;
            case BuildingType.BARRACK:
               this.hasWaypoint = true;
               break;
            case BuildingType.ARCHERY:
               this.hasWaypoint = true;
               break;
            case BuildingType.MAGETOWER:
               this.hasWaypoint = true;
               break;
            case BuildingType.TOWER_BLUE:
               this.bgDisplay = new (GlobalVariables.assets_sprites.loaderInfo.applicationDomain.getDefinition("tower_bg"))() as Sprite;
               this.unit1y = -79;
               this.unit1x = 10;
               this.unit2y = -79;
               this.unit2x = -10;
               this.spawnX = 0;
               break;
            case BuildingType.TOWER_RED:
               this.bgDisplay = new (GlobalVariables.assets_sprites.loaderInfo.applicationDomain.getDefinition("tower_bg"))() as Sprite;
               this.unit1y = -79;
               this.unit1x = -10;
               this.unit2y = -79;
               this.unit2x = 10;
               break;
            case BuildingType.WATCHTOWER_BLUE:
            case BuildingType.WATCHTOWER_RED:
               this.bgDisplay = new (GlobalVariables.assets_sprites.loaderInfo.applicationDomain.getDefinition("watchtower_bg"))() as Sprite;
               this.unit1y = -58;
               this.unit1x = 0;
               break;
            case BuildingType.FORTRESS_BLUE:
               this.bgDisplay = new (GlobalVariables.assets_sprites.loaderInfo.applicationDomain.getDefinition("fortress1_bg"))() as Sprite;
               this.unit1y = -62;
               this.unit1x = 0;
               this.unit2y = -62;
               this.unit2x = 20;
               this.unit3y = -62;
               this.unit3x = -20;
               this.hasWaypoint = true;
               break;
            case BuildingType.FORTRESS_RED:
               this.bgDisplay = new (GlobalVariables.assets_sprites.loaderInfo.applicationDomain.getDefinition("fortress2_bg"))() as Sprite;
               this.unit1y = -62;
               this.unit1x = 0;
               this.unit2y = -62;
               this.unit2x = -20;
               this.unit3y = -62;
               this.unit3x = 20;
               break;
            case BuildingType.TENT:
               this.bgDisplay = new (GlobalVariables.assets_sprites.loaderInfo.applicationDomain.getDefinition("cage_bg"))() as Sprite;
               this.unit1y = -5;
               this.unit1x = 0;
         }
         if(this.hasWaypoint)
         {
            this.goto = new Goto(param1,this,param4,80);
            param1.AddActor(this.goto);
         }
         this.buildingDisplay = new Sprite();
         if(this.bgDisplay != null)
         {
            this.buildingDisplay.addChild(this.bgDisplay);
            this.bgDisplay.cacheAsBitmap = true;
            this.bgDisplay.visible = false;
         }
         this.unitsDisplay = new Sprite();
         this.buildingDisplay.addChild(this.unitsDisplay);
         this.buildingDisplay.addChild(animation.bitmap);
         var _loc11_:Number = Math.atan2(param1.world.GetGroundElevation(param4 - 30) - param1.world.GetGroundElevation(param4 + 30),60) * (180 / Math.PI);
         this.healthbar = new Sprite();
         this.selectionCircle = new Sprite();
         this.selectionCircle.visible = false;
         switch(param3)
         {
            case Faction.CRITTER:
               this.selectionCircle.graphics.lineStyle(2,16777215,1);
               break;
            case Faction.NEUTRAL:
               this.selectionCircle.graphics.lineStyle(2,65535,1);
               break;
            case Faction.PLAYER:
               this.selectionCircle.graphics.lineStyle(2,65280,1);
               break;
            case Faction.ENEMY:
               this.selectionCircle.graphics.lineStyle(2,16711680,1);
         }
         this.selectionCircle.graphics.drawEllipse(-this.size,-this.size / 4,this.size * 2,this.size / 2);
         display = new Sprite();
         display.addChild(this.selectionCircle);
         display.addChild(this.buildingDisplay);
         display.addChild(this.healthbar);
         display.addChild(this.ctrlSprite);
         this.startHp = Math.ceil(GlobalVariables.stats_buildings[param2][1] / 10);
         this.hpMax = GlobalVariables.stats_buildings[param2][1];
         this.hpSoon = this.startHp;
         this.hpBuild = this.hpMax / this.buildTime;
         if(!param10 && param7)
         {
            GlobalVariables.gameProfile.Track_Building_Created(param2);
         }
         if(param7)
         {
            this.doneBuilding(param8,true);
         }
         else
         {
            this.hp = this.startHp;
            this.hpSoon = this.hp;
            this.underConstruction = true;
            this.hpBuild = (this.hpMax - this.startHp) / this.buildTime;
            animation.setFrame(3);
            SoundUtils.Building_Build(this.xSound);
         }
         CheckVisible();
         UpdateDisplay();
      }
      
      public function Select() : void
      {
         this.selected = true;
         if(this.hasWaypoint)
         {
            this.goto.animation.bitmap.visible = true;
         }
      }
      
      public function Deselect() : void
      {
         this.selected = false;
         if(this.hasWaypoint && this.goto.animation != null)
         {
            this.goto.animation.bitmap.visible = false;
         }
      }
      
      public function Damage(param1:Number) : void
      {
         this.hp -= param1;
         if(this.hp > 0)
         {
            this.updateHpAnim();
            this.showHealthTimer = 1;
            this.updateHealthBar();
         }
         else
         {
            this.hp = 0;
         }
      }
      
      public function LostAnimal() : void
      {
         --this.animals;
      }
      
      public function Build(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:int = 0;
         if(this.underConstruction)
         {
            this.hp += this.hpBuild * param1;
            this.hpSoon += this.hpBuild * param1;
            if(this.hp >= this.hpMax)
            {
               this.hp = this.hpMax;
            }
            if(this.hpSoon >= this.hpMax)
            {
               this.hpSoon = this.hpMax;
            }
            _loc2_ = this.hp / this.hpMax;
            _loc3_ = 3 + Math.floor(_loc2_ * 6);
            animation.setFrame(_loc3_);
            if(this.hp >= this.hpMax)
            {
               GlobalVariables.gameProfile.Track_Building_Created(this.buildingType);
               this.doneBuilding(this.hpMax);
            }
         }
         else
         {
            this.hp += this.hpBuild * param1;
            this.hpSoon += this.hpBuild * param1;
            this.updateHpAnim();
            if(this.hp >= this.hpMax)
            {
               game.ObjectiveComplete(ObjectiveType.REPAIR_TOWER);
            }
         }
         if(this.hp >= this.hpMax)
         {
            this.hp = this.hpMax;
         }
         if(this.hpSoon >= this.hpMax)
         {
            this.hpSoon = this.hpMax;
         }
         this.showHealthTimer = 1;
         this.updateHealthBar();
      }
      
      public function SetControlGroup(param1:int) : void
      {
         this.controlGroup = param1;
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
      
      public function Render(param1:Number) : void
      {
         animation.render(param1);
         this.hbUpdated = false;
         if(onStage)
         {
            UpdateDisplay();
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
            if(this.selectionCircle.visible || this.underConstruction)
            {
               this.updateHealthBar();
               this.showHealthTimer = 0.01;
            }
            else if(this.showHealthTimer > 0)
            {
               this.showHealthTimer -= param1;
               if(this.showHealthTimer <= 0)
               {
                  this.healthbar.graphics.clear();
               }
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
         if(this.unitType1 != -1)
         {
            this.renderMountedUnit(1,param1);
         }
         if(this.unitType2 != -1)
         {
            this.renderMountedUnit(2,param1);
         }
         if(this.unitType3 != -1)
         {
            this.renderMountedUnit(3,param1);
         }
         if(!this.dying)
         {
            if(this.hp <= 0)
            {
               this.die();
            }
            else
            {
               if(!this.underConstruction)
               {
                  if(this.buildingType == BuildingType.FARM_CHICKENS || this.buildingType == BuildingType.FARM_PIGS)
                  {
                     this.checkAnimals(param1);
                  }
               }
               if(this.buildingType == BuildingType.TOWER_RED)
               {
                  this.renderAITower(param1);
               }
               else if(this.buildingType == BuildingType.WATCHTOWER_RED)
               {
                  this.renderAIWatchTower(param1);
               }
               else if(this.buildingType == BuildingType.FORTRESS_RED)
               {
                  this.renderAIFortress(param1);
               }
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
                     this.minimapIcon.y = Math.round(0 + -game.world.GetGroundElevation(xPos) * game.world.minimapRatio);
                     this.minimapIcon.x = Math.round(xPos * game.world.minimapRatio);
                  }
               }
            }
         }
         else if(this.dyingUnits && this.unitsDying <= 0)
         {
            this.unitsDieDone();
         }
      }
      
      public function SetWaypoint(param1:int, param2:int) : void
      {
         if(this.hasWaypoint)
         {
            this.goto.UpdateCoords(param1,param2);
         }
      }
      
      public function MountUnit(param1:int, param2:int) : void
      {
         var _loc3_:Sprite = this["unitDisplay" + param1];
         var _loc4_:BitmapAnimation = this["unitAnim" + param1];
         if(_loc3_ != null)
         {
            this.unitsDisplay.removeChild(_loc3_);
            _loc4_.destroy();
         }
         _loc3_ = new Sprite();
         var _loc5_:Number = 5;
         switch(param2)
         {
            case UNIT_ARCHER:
               if(this.faction == Faction.PLAYER)
               {
                  _loc4_ = new BitmapAnimation(AnimationDictionary.getInstance().getUnitAnimation(UnitType.PLAYER_ARCHER + 1));
                  this["unitDamage" + param1] = GlobalVariables.stats_units[UnitType.PLAYER_ARCHER][1] * _loc5_;
                  this["unitProjectile" + param1] = ProjectileType.ARROW;
               }
               else
               {
                  _loc4_ = new BitmapAnimation(AnimationDictionary.getInstance().getUnitAnimation(UnitType.ENEMY_ARCHER + 1));
                  this["unitDamage" + param1] = GlobalVariables.stats_units[UnitType.ENEMY_ARCHER][1] * _loc5_;
                  this["unitProjectile" + param1] = ProjectileType.ARROW;
               }
               break;
            case UNIT_WIZARD:
               if(this.faction == Faction.PLAYER)
               {
                  _loc4_ = new BitmapAnimation(AnimationDictionary.getInstance().getUnitAnimation(UnitType.PLAYER_WIZARD + 1));
                  this["unitDamage" + param1] = GlobalVariables.stats_units[UnitType.PLAYER_ARCHER][1] * _loc5_;
                  this["unitProjectile" + param1] = ProjectileType.FIREBALL_ORANGE;
               }
               else
               {
                  _loc4_ = new BitmapAnimation(AnimationDictionary.getInstance().getUnitAnimation(UnitType.ENEMY_WIZARD + 1));
                  this["unitDamage" + param1] = GlobalVariables.stats_units[UnitType.ENEMY_ARCHER][1] * _loc5_;
                  this["unitProjectile" + param1] = ProjectileType.FIREBALL_RED;
               }
               break;
            case UNIT_PRINCESS1:
               if(this.faction == Faction.ENEMY)
               {
                  _loc4_ = new BitmapAnimation(AnimationDictionary.getInstance().getFxAnimation(FX.PRINCESS1));
               }
               break;
            case UNIT_TRAPPED_ARCHER:
               _loc4_ = new BitmapAnimation(AnimationDictionary.getInstance().getUnitAnimation(UnitType.PLAYER_ARCHER + 1));
               break;
            case UNIT_TRAPPED_SPEARMAN:
               _loc4_ = new BitmapAnimation(AnimationDictionary.getInstance().getUnitAnimation(UnitType.PLAYER_SPEARMAN + 1));
               break;
            case UNIT_TRAPPED_SWORDMAN:
               _loc4_ = new BitmapAnimation(AnimationDictionary.getInstance().getUnitAnimation(UnitType.PLAYER_SWORDMAN + 1));
               break;
            case UNIT_TRAPPED_WIZARD:
               _loc4_ = new BitmapAnimation(AnimationDictionary.getInstance().getUnitAnimation(UnitType.PLAYER_WIZARD + 1));
               break;
            case UNIT_TRAPPED_KNIGHT:
               _loc4_ = new BitmapAnimation(AnimationDictionary.getInstance().getUnitAnimation(UnitType.PLAYER_KNIGHT + 1));
               break;
            case UNIT_KING:
               _loc4_ = new BitmapAnimation(AnimationDictionary.getInstance().getUnitAnimation(UnitType.ENEMY_KING + 1));
         }
         _loc3_.addChild(_loc4_.bitmap);
         _loc4_.fps = 15;
         _loc4_.playLabel("idle");
         this.unitsDisplay.addChild(_loc3_);
         _loc3_.x = this["unit" + param1 + "x"];
         _loc3_.y = this["unit" + param1 + "y"];
         _loc3_.scaleX = this["unitSide" + param1];
         this["unitTarget" + param1] = null;
         this["unitType" + param1] = param2;
         this["unitStatus" + param1] = STATUS_IDLE;
         this["unitDisplay" + param1] = _loc3_;
         this["unitAnim" + param1] = _loc4_;
      }
      
      private function doneBuilding(param1:int = -1, param2:Boolean = false) : void
      {
         game.hud.ActionBar_Refresh();
         if(param1 == -1)
         {
            this.hp = GlobalVariables.stats_buildings[this.buildingType][1];
         }
         else
         {
            this.hp = param1;
         }
         this.hpSoon = param1;
         this.hpMax = GlobalVariables.stats_buildings[this.buildingType][1];
         this.underConstruction = false;
         if(this.bgDisplay)
         {
            this.bgDisplay.visible = true;
         }
         if(this.buildingType == BuildingType.HUT && this.faction == Faction.PLAYER)
         {
            trace("Adding hut pop: " + this.popGain);
            GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_POPMAX,this.popGain);
            game.hud.UpdateRessources();
         }
         else if(this.buildingType == BuildingType.FORTRESS_BLUE && this.faction == Faction.PLAYER)
         {
            GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_POPMAX,this.popGain);
            game.hud.UpdateRessources();
         }
         switch(this.buildingType)
         {
            case BuildingType.CAGE:
            case BuildingType.TOWER_RED:
            case BuildingType.TOWER_BLUE:
            case BuildingType.WATCHTOWER_BLUE:
            case BuildingType.WATCHTOWER_RED:
            case BuildingType.FORTRESS_RED:
            case BuildingType.FORTRESS_BLUE:
               if(this.params != null)
               {
                  this.getUnitsFromParams();
               }
         }
         if(this.faction == Faction.PLAYER)
         {
            if(!param2)
            {
               SoundManager.GetInstance().PlaySound("announcer_building" + MathUtils.getRandomInt(1,2));
            }
            switch(this.buildingType)
            {
               case BuildingType.HUT:
                  game.Done_Build_Hut();
                  break;
               case BuildingType.BARRACK:
               case BuildingType.ARCHERY:
                  game.Done_Build_Barrack();
                  break;
               case BuildingType.BLACKSMITH:
                  game.Done_Build_Blacksmith();
                  break;
               case BuildingType.FORTRESS_BLUE:
               case BuildingType.MAGETOWER:
                  game.Done_Build_Castle();
            }
         }
         if(this.selected)
         {
            game.hud.Selected_Building(this);
         }
         this.updateHpAnim();
      }
      
      private function getUnitsFromParams() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this.params.length)
         {
            if(this.params[_loc1_] != -1)
            {
               this.MountUnit(_loc1_ + 1,this.params[_loc1_]);
            }
            _loc1_++;
         }
      }
      
      private function checkAnimals(param1:Number) : void
      {
         if(this.animals == 0)
         {
            this.timerAnimal += param1;
            if(this.timerAnimal >= this.spawnTime)
            {
               this.timerAnimal = 0;
               if(this.buildingType == BuildingType.FARM_CHICKENS && this.animals < 1)
               {
                  this.spawnAnimal(UnitType.WILD_CHICKEN);
               }
               if(this.buildingType == BuildingType.FARM_PIGS && this.animals < 1)
               {
                  this.spawnAnimal(UnitType.WILD_PIG);
               }
            }
         }
      }
      
      private function spawnAnimal(param1:int) : void
      {
         var _loc2_:Unit = game.CreateUnit(0,param1,Faction.CRITTER,xPos + 20 - Math.random() * 40,0,Math.random() * 20,[this.id]);
         ++this.animals;
      }
      
      private function unitDieDone(param1:BitmapAnimation) : void
      {
         --this.unitsDying;
      }
      
      private function dieAnimDone(param1:BitmapAnimation) : void
      {
         this.releaseHp(1);
         this.releaseHp(2);
         this.releaseHp(3);
         alive = false;
      }
      
      private function renderAITower(param1:Number) : void
      {
         var _loc3_:Array = null;
         var _loc2_:Number = this.hp / this.hpMax;
         if(xPos < 1000)
         {
            _loc3_ = [UnitType.ENEMY_SPEARMAN];
         }
         else if(xPos < 2000)
         {
            _loc3_ = [UnitType.ENEMY_SPEARMAN,UnitType.ENEMY_ARCHER];
         }
         else if(xPos < 3000)
         {
            _loc3_ = [UnitType.ENEMY_SPEARMAN,UnitType.ENEMY_ARCHER,UnitType.ENEMY_SWORDMAN];
         }
         else
         {
            _loc3_ = [UnitType.ENEMY_ARCHER,UnitType.ENEMY_SWORDMAN];
         }
         if(_loc2_ < 0.2)
         {
            if(!this.sentReinforcments3)
            {
               this.sentReinforcments3 = true;
               this.reinforce(_loc3_,2,5,false);
            }
         }
         else if(_loc2_ < 0.5)
         {
            if(!this.sentReinforcments2)
            {
               this.sentReinforcments2 = true;
               this.reinforce(_loc3_,2,3,false);
            }
         }
         else if(_loc2_ < 1)
         {
            if(!this.sentReinforcments1)
            {
               this.sentReinforcments1 = true;
               this.reinforce(_loc3_,1,3,false,true);
            }
         }
      }
      
      private function renderAIWatchTower(param1:Number) : void
      {
         var _loc3_:Array = null;
         var _loc2_:Number = this.hp / this.hpMax;
         if(xPos < 1000)
         {
            _loc3_ = [UnitType.ENEMY_SPEARMAN];
         }
         else if(xPos < 2000)
         {
            _loc3_ = [UnitType.ENEMY_SPEARMAN,UnitType.ENEMY_ARCHER,UnitType.ENEMY_SWORDMAN];
         }
         else if(xPos < 3000)
         {
            _loc3_ = [UnitType.ENEMY_ARCHER,UnitType.ENEMY_SWORDMAN,UnitType.ENEMY_BERZERK];
         }
         else
         {
            _loc3_ = [UnitType.ENEMY_SWORDMAN,UnitType.ENEMY_BERZERK,UnitType.ENEMY_WIZARD];
         }
         if(_loc2_ < 0.2)
         {
            if(!this.sentReinforcments3)
            {
               this.sentReinforcments3 = true;
               this.reinforce(_loc3_,2,5,true,true);
            }
         }
         else if(_loc2_ < 0.5)
         {
            if(!this.sentReinforcments2)
            {
               this.sentReinforcments2 = true;
               this.reinforce(_loc3_,2,3,true,true);
            }
         }
         else if(_loc2_ < 1)
         {
            if(!this.sentReinforcments1)
            {
               this.sentReinforcments1 = true;
               this.reinforce(_loc3_,1,3,true,true);
            }
         }
      }
      
      private function renderAIFortress(param1:Number) : void
      {
         var _loc3_:Array = null;
         var _loc2_:Number = this.hp / this.hpMax;
         if(xPos < 1000)
         {
            _loc3_ = [UnitType.ENEMY_SPEARMAN];
         }
         else if(xPos < 2000)
         {
            _loc3_ = [UnitType.ENEMY_SPEARMAN,UnitType.ENEMY_ARCHER];
         }
         else if(xPos < 4000)
         {
            _loc3_ = [UnitType.ENEMY_SPEARMAN,UnitType.ENEMY_ARCHER,UnitType.ENEMY_SWORDMAN];
         }
         else
         {
            _loc3_ = [UnitType.ENEMY_ARCHER,UnitType.ENEMY_SWORDMAN];
         }
         if(_loc2_ < 0.2)
         {
            if(!this.sentReinforcments3)
            {
               this.sentReinforcments3 = true;
               this.reinforce(_loc3_,2,5,false);
            }
         }
         else if(_loc2_ < 0.5)
         {
            if(!this.sentReinforcments2)
            {
               this.sentReinforcments2 = true;
               this.reinforce(_loc3_,2,3,false);
            }
         }
         else if(_loc2_ < 1)
         {
            if(!this.sentReinforcments1)
            {
               this.sentReinforcments1 = true;
               this.reinforce(_loc3_,1,3,false);
            }
         }
      }
      
      private function reinforce(param1:Array, param2:int = 1, param3:int = 3, param4:Boolean = false, param5:Boolean = false) : void
      {
         var _loc6_:int = 0;
         var _loc7_:Vector.<Unit> = null;
         var _loc8_:int = 0;
         var _loc9_:Unit = null;
         var _loc10_:int = 0;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         _loc6_ = MathUtils.getRandomInt(param2,param3);
         _loc8_ = 0;
         while(_loc8_ < _loc6_)
         {
            _loc10_ = MathUtils.getRandomInt(0,param1.length - 1);
            if(param5)
            {
               _loc11_ = game.world.viewMax + GlobalVars.stageWidth + 20 + Math.random() * 10 - 5;
               _loc12_ = 45 + Math.random() * 50;
            }
            else
            {
               _loc11_ = xPos + Math.random() * 10 - 5;
               _loc12_ = 2 + Math.random() * 5;
            }
            _loc9_ = game.CreateUnit(0,param1[_loc10_],Faction.ENEMY,_loc11_,0,_loc12_);
            if(!param4)
            {
               _loc9_.Order_Move(xPos,40 + Math.random() * 20,true);
            }
            else
            {
               _loc9_.Order_Move(game.world.viewMin + 100,40 + Math.random() * 20,true);
            }
            _loc8_++;
         }
      }
      
      private function updateHpAnim() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:int = 0;
         if(!this.underConstruction)
         {
            _loc1_ = this.hp / this.hpMax;
            if(_loc1_ < 0.33)
            {
               if(animation.currentFrame != 11)
               {
                  animation.setFrame(11);
               }
            }
            else if(_loc1_ < 0.66)
            {
               if(animation.currentFrame != 10)
               {
                  animation.setFrame(10);
               }
            }
            else if(animation.currentFrame != 9)
            {
               animation.setFrame(9);
            }
         }
         else
         {
            _loc2_ = this.hp / this.hpMax;
            _loc3_ = 3 + Math.floor(_loc2_ * 6);
            animation.setFrame(_loc3_);
         }
      }
      
      private function updateHealthBar() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Number = NaN;
         if(!this.hbUpdated)
         {
            _loc1_ = this.h + 10;
            _loc2_ = this.size - 4;
            _loc3_ = 3;
            _loc4_ = this.hp / this.hpMax;
            this.healthbar.graphics.clear();
            this.healthbar.graphics.lineStyle(0,16777215,0);
            this.healthbar.graphics.beginFill(16711680,1);
            this.healthbar.graphics.drawRect(-_loc2_,-_loc1_ - _loc3_,_loc2_ * 2,_loc3_);
            this.healthbar.graphics.endFill();
            this.healthbar.graphics.beginFill(65280,1);
            this.healthbar.graphics.drawRect(-_loc2_,-_loc1_ - _loc3_,_loc2_ * 2 * _loc4_,_loc3_);
            this.healthbar.graphics.endFill();
            this.hbUpdated = true;
         }
      }
      
      private function die() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Unit = null;
         var _loc3_:int = 0;
         if(!this.dying)
         {
            this.releaseHp(1);
            this.releaseHp(2);
            this.releaseHp(3);
            this.dying = true;
            this.dyingUnits = false;
            animation.fps = 20;
            this.hp = 0;
            this.hpSoon = 0;
            this.unitsDying = 0;
            if(this.buildingType == BuildingType.FARM_CHICKENS || this.buildingType == BuildingType.FARM_PIGS)
            {
               _loc1_ = 0;
               while(_loc1_ < game.actorsUnits.length)
               {
                  _loc2_ = game.actorsUnits[_loc1_];
                  if(_loc2_.unitType == UnitType.WILD_CHICKEN || _loc2_.unitType == UnitType.WILD_PIG)
                  {
                     if(_loc2_.farmId == id)
                     {
                        _loc2_.Damage(1000,0,0);
                     }
                  }
                  _loc1_++;
               }
            }
            if(this.buildingType == BuildingType.CAGE)
            {
               switch(this.params[0])
               {
                  case Building.UNIT_TRAPPED_ARCHER:
                     GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_POP,1);
                     game.CreateUnit(0,UnitType.PLAYER_ARCHER,Faction.PLAYER,xPos,0,3);
                     break;
                  case Building.UNIT_TRAPPED_KNIGHT:
                     GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_POP,1);
                     game.CreateUnit(0,UnitType.PLAYER_KNIGHT,Faction.PLAYER,xPos,0,3);
                     break;
                  case Building.UNIT_TRAPPED_SPEARMAN:
                     GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_POP,1);
                     game.CreateUnit(0,UnitType.PLAYER_SPEARMAN,Faction.PLAYER,xPos,0,3);
                     break;
                  case Building.UNIT_TRAPPED_SWORDMAN:
                     GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_POP,1);
                     game.CreateUnit(0,UnitType.PLAYER_SWORDMAN,Faction.PLAYER,xPos,0,3);
                     break;
                  case Building.UNIT_TRAPPED_WIZARD:
                     GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_POP,1);
                     game.CreateUnit(0,UnitType.PLAYER_WIZARD,Faction.PLAYER,xPos,0,3);
               }
               game.Saved_Cage();
            }
            else
            {
               this.xSound = xPos - game.cameraX - GlobalVars.stageWidth / 2;
               if(this.unitType1 != -1)
               {
                  this.unitStatus1 = STATUS_DEAD;
                  if(this.unitType1 == UNIT_KING)
                  {
                     game.CreateKingsGuard(xPos);
                  }
                  else
                  {
                     ++this.unitsDying;
                     this.unitAnim1.fps = 30;
                     this.unitAnim1.playLabel("die",false,this.unitDieDone);
                     if(this.unitType1 == UNIT_PRINCESS1)
                     {
                        GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_POPMAX,5);
                        GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_POPCAP,5);
                        game.AddActor(new GainFx(game,15,xPos,this.h - 10,zPos));
                        this.unitDisplay1.scaleX = 1;
                        game.Saved_Princess();
                     }
                     if(this.unitType1 == UNIT_ARCHER)
                     {
                        if(this.faction == Faction.PLAYER)
                        {
                           SoundUtils.Unit_Die(this.xSound,UnitType.PLAYER_ARCHER);
                        }
                        else
                        {
                           SoundUtils.Unit_Die(this.xSound,UnitType.ENEMY_ARCHER);
                        }
                     }
                     else if(this.unitType1 == UNIT_WIZARD)
                     {
                        if(this.faction == Faction.PLAYER)
                        {
                           SoundUtils.Unit_Die(this.xSound,UnitType.PLAYER_WIZARD);
                        }
                        else
                        {
                           SoundUtils.Unit_Die(this.xSound,UnitType.ENEMY_WIZARD);
                        }
                     }
                  }
               }
               if(this.unitType2 != -1)
               {
                  this.unitStatus2 = STATUS_DEAD;
                  ++this.unitsDying;
                  this.unitAnim2.fps = 30;
                  this.unitAnim2.playLabel("die",false,this.unitDieDone);
                  if(this.unitType2 == UNIT_PRINCESS1)
                  {
                     this.unitDisplay2.scaleX = 1;
                     GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_POPMAX,5);
                     GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_POPCAP,5);
                     game.AddActor(new GainFx(game,15,xPos,this.h - 10,zPos));
                     game.Saved_Princess();
                  }
                  if(this.unitType2 == UNIT_ARCHER)
                  {
                     if(this.faction == Faction.PLAYER)
                     {
                        SoundUtils.Unit_Die(this.xSound,UnitType.PLAYER_ARCHER);
                     }
                     else
                     {
                        SoundUtils.Unit_Die(this.xSound,UnitType.ENEMY_ARCHER);
                     }
                  }
                  else if(this.unitType2 == UNIT_WIZARD)
                  {
                     if(this.faction == Faction.PLAYER)
                     {
                        SoundUtils.Unit_Die(this.xSound,UnitType.PLAYER_WIZARD);
                     }
                     else
                     {
                        SoundUtils.Unit_Die(this.xSound,UnitType.ENEMY_WIZARD);
                     }
                  }
               }
               if(this.unitType3 != -1)
               {
                  this.unitStatus3 = STATUS_DEAD;
                  ++this.unitsDying;
                  this.unitAnim3.fps = 30;
                  this.unitAnim3.playLabel("die",false,this.unitDieDone);
                  if(this.unitType3 == UNIT_PRINCESS1)
                  {
                     this.unitDisplay3.scaleX = 1;
                     GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_POPMAX,5);
                     GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_POPCAP,5);
                     game.AddActor(new GainFx(game,15,xPos,this.h - 10,zPos));
                     game.Saved_Princess();
                  }
                  if(this.unitType3 == UNIT_ARCHER)
                  {
                     if(this.faction == Faction.PLAYER)
                     {
                        SoundUtils.Unit_Die(this.xSound,UnitType.PLAYER_ARCHER);
                     }
                     else
                     {
                        SoundUtils.Unit_Die(this.xSound,UnitType.ENEMY_ARCHER);
                     }
                  }
                  else if(this.unitType3 == UNIT_WIZARD)
                  {
                     if(this.faction == Faction.PLAYER)
                     {
                        SoundUtils.Unit_Die(this.xSound,UnitType.PLAYER_WIZARD);
                     }
                     else
                     {
                        SoundUtils.Unit_Die(this.xSound,UnitType.ENEMY_WIZARD);
                     }
                  }
               }
            }
            if(this.buildingType == BuildingType.FORTRESS_RED)
            {
               GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_GOLD,50);
               game.AddActor(new GainFx(game,11,xPos,this.h,zPos));
            }
            if(this.buildingType == BuildingType.TOWER_RED)
            {
               GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_GOLD,25);
               game.AddActor(new GainFx(game,10,xPos,this.h,zPos));
            }
            if(this.buildingType == BuildingType.WATCHTOWER_RED)
            {
               GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_GOLD,10);
               game.AddActor(new GainFx(game,9,xPos,this.h,zPos));
            }
            if(this.buildingType == BuildingType.TENT)
            {
               GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_GOLD,5);
               game.AddActor(new GainFx(game,8,xPos,this.h,zPos));
            }
            if(this.buildingType == BuildingType.CAGE)
            {
               GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_GOLD,2);
               game.AddActor(new GainFx(game,7,xPos,this.h,zPos));
            }
            GlobalVariables.gameProfile.Track_BuildingDestroyed(this.buildingType);
            if(GlobalVariables.gameProfile.Read_Objective() == ObjectiveType.DESTROY_2_ENEMY_BUILDINGS && this.faction == Faction.ENEMY)
            {
               game.hud.Objective_UpdateTitle();
               _loc3_ = GlobalVariables.gameProfile.Read_Enemy_Buildings_Destroyed();
               if(_loc3_ >= 3)
               {
                  game.ObjectiveComplete(ObjectiveType.DESTROY_2_ENEMY_BUILDINGS);
               }
            }
            this.controlGroup = -1;
            game.hud.UpdateRessources();
            if(!this.underConstruction)
            {
               if(this.buildingType == BuildingType.HUT && this.faction == Faction.PLAYER)
               {
                  GlobalVariables.gameProfile.Track_SpendRessource(SessionRessourceType.RESSOURCE_POPMAX,this.popGain);
               }
               if(this.buildingType == BuildingType.FORTRESS_BLUE && this.faction == Faction.PLAYER)
               {
                  GlobalVariables.gameProfile.Track_SpendRessource(SessionRessourceType.RESSOURCE_POPMAX,this.popGain);
               }
            }
            game.hud.visual.minimap.buildings.removeChild(this.minimapIcon);
            this.minimapIcon = null;
            if(this.unitsDying > 0)
            {
               this.dyingUnits = true;
            }
            else
            {
               this.dyingUnits = false;
               this.unitsDieDone();
            }
         }
      }
      
      private function unitsDieDone() : void
      {
         this.dyingUnits = false;
         if(this.unitsDisplay != null)
         {
            this.unitsDisplay.visible = false;
         }
         if(this.bgDisplay != null)
         {
            this.bgDisplay.visible = false;
         }
         this.xSound = xPos - game.cameraX - GlobalVars.stageWidth / 2;
         SoundUtils.Building_Fall(this.xSound);
         animation.playLabel("die",false,this.dieAnimDone);
      }
      
      private function renderMountedUnit(param1:int, param2:Number) : void
      {
         var _loc7_:Array = null;
         var _loc8_:Number = NaN;
         var _loc3_:BitmapAnimation = this["unitAnim" + param1];
         var _loc4_:int = int(this["unitType" + param1]);
         var _loc5_:int = int(this["unitStatus" + param1]);
         var _loc6_:int = this["unit" + param1 + "x"] + xPos;
         if(this.faction == Faction.PLAYER)
         {
            _loc7_ = [Faction.ENEMY];
         }
         else
         {
            _loc7_ = [Faction.PLAYER];
         }
         if(_loc5_ != STATUS_NONE)
         {
            _loc3_.render(param2);
            if(_loc4_ == UNIT_ARCHER || _loc4_ == UNIT_WIZARD)
            {
               if(this["unitTarget" + param1] == null && _loc5_ == STATUS_IDLE)
               {
                  this["timerTarget" + param1] += param2;
                  if(this["timerTarget" + param1] >= 0.5)
                  {
                     this["timerTarget" + param1] = 0;
                     this["unitTarget" + param1] = this.findUnitTarget(_loc6_);
                     if(this["unitTarget" + param1] != null)
                     {
                        this.startAttackOn(param1,this["unitTarget" + param1]);
                     }
                  }
               }
               else if(_loc5_ == STATUS_SHOOTING)
               {
                  this["timerTarget" + param1] += param2;
                  if(this["timerTarget" + param1] >= 0.2)
                  {
                     this["timerTarget" + param1] = 0;
                     if(this["unitTarget" + param1] != null)
                     {
                        _loc8_ = this["unitTarget" + param1].xPos - _loc6_;
                        if(_loc8_ > 0 && this["unitSide" + param1] != 1)
                        {
                           this["unitSide" + param1] = 1;
                           this["unitDisplay" + param1].scaleX = this["unitSide" + param1];
                        }
                        else if(_loc8_ <= 0 && this["unitSide" + param1] != -1)
                        {
                           this["unitSide" + param1] = -1;
                           this["unitDisplay" + param1].scaleX = this["unitSide" + param1];
                        }
                        if(_loc5_ == STATUS_SHOOTING)
                        {
                           if(Math.abs(_loc8_) > 250)
                           {
                              this.idleMountedUnit(param1);
                           }
                        }
                     }
                  }
               }
            }
         }
      }
      
      private function releaseHp(param1:int) : void
      {
         if(this["borrowedHpUnit" + param1])
         {
            if(this["unitTarget" + param1] != null)
            {
               if(Boolean(this["unitTarget" + param1].alive) && this["unitTarget" + param1].hp > 0)
               {
                  this["unitTarget" + param1].hpSoon += this["unitDamage" + param1];
               }
            }
            this["borrowedHpUnit" + param1] = false;
         }
      }
      
      private function findUnitTarget(param1:Number) : Unit
      {
         var _loc2_:Array = null;
         if(this.faction == Faction.PLAYER)
         {
            _loc2_ = [Faction.ENEMY,Faction.DARK];
         }
         else
         {
            _loc2_ = [Faction.PLAYER];
         }
         return this.getUnit(param1,null,250,_loc2_);
      }
      
      private function startAttackOn(param1:int, param2:Unit) : void
      {
         trace("1st step spot " + param1);
         var _loc3_:BitmapAnimation = this["unitAnim" + param1];
         this["unitTarget" + param1] = param2;
         this["unitTarget" + param1].hpSoon -= this["unitDamage" + param1];
         this["borrowedHpUnit" + param1] = true;
         this["unitStatus" + param1] = STATUS_SHOOTING;
         _loc3_.fps = 40;
         _loc3_.playLabel("attack1",false,this["anim" + param1 + "_attack"]);
      }
      
      private function idleMountedUnit(param1:int) : void
      {
         this.releaseHp(param1);
         var _loc2_:BitmapAnimation = this["unitAnim" + param1];
         this["unitTarget" + param1] = null;
         this["unitStatus" + param1] = STATUS_IDLE;
         _loc2_.fps = 15;
         _loc2_.playLabel("idle");
      }
      
      private function anim1_attack(param1:BitmapAnimation) : void
      {
         this.attack_2ndStep(1);
      }
      
      private function anim2_attack(param1:BitmapAnimation) : void
      {
         this.attack_2ndStep(2);
      }
      
      private function anim3_attack(param1:BitmapAnimation) : void
      {
         this.attack_2ndStep(3);
      }
      
      private function attack_2ndStep(param1:int) : void
      {
         var _loc2_:Projectile = null;
         trace("2nd step spot " + param1);
         var _loc3_:Boolean = false;
         var _loc4_:Number = xPos + this["unit" + param1 + "x"];
         this["borrowedHpUnit" + param1] = false;
         if(this["unitTarget" + param1] != null)
         {
            if(this["unitTarget" + param1].alive)
            {
               if(this["unitTarget" + param1].hp > 0)
               {
                  _loc2_ = new Projectile(game,this["unitProjectile" + param1],this["unitDamage" + param1],_loc4_ + this["unitSide" + param1] * 10,-this["unit" + param1 + "y"] + 25,zPos,this["unitTarget" + param1],0.2);
                  game.AddActor(_loc2_);
               }
            }
         }
         this.xSound = xPos - game.cameraX - GlobalVars.stageWidth / 2;
         if(this["unitType" + param1] == UNIT_ARCHER)
         {
            SoundUtils.Unit_Hit(this.xSound,true,UnitType.PLAYER_ARCHER);
         }
         else if(this["unitType" + param1] == UNIT_WIZARD)
         {
            SoundUtils.Unit_Hit(this.xSound,true,UnitType.PLAYER_WIZARD);
         }
         var _loc5_:BitmapAnimation = this["unitAnim" + param1];
         _loc5_.fps = 40;
         _loc5_.playLabel("attackHit1",false,this["anim" + param1 + "_attackHit"]);
      }
      
      private function anim1_attackHit(param1:BitmapAnimation) : void
      {
         this.attack_3rdStep(1);
      }
      
      private function anim2_attackHit(param1:BitmapAnimation) : void
      {
         this.attack_3rdStep(2);
      }
      
      private function anim3_attackHit(param1:BitmapAnimation) : void
      {
         this.attack_3rdStep(3);
      }
      
      private function attack_3rdStep(param1:int) : void
      {
         trace("3rd step spot " + param1);
         var _loc2_:Boolean = false;
         var _loc3_:BitmapAnimation = this["unitAnim" + param1];
         this["borrowedHpUnit" + param1] = false;
         if(this["unitTarget" + param1] != null)
         {
            if(this["unitTarget" + param1].hp <= 0)
            {
               _loc2_ = true;
            }
         }
         else
         {
            _loc2_ = true;
         }
         if(!_loc2_)
         {
            this.startAttackOn(param1,this["unitTarget" + param1]);
         }
         else
         {
            this.idleMountedUnit(param1);
         }
      }
      
      private function getUnit(param1:Number, param2:Array = null, param3:Number = 200, param4:Array = null) : Unit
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
         var _loc9_:Number = param3 + 1;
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
                  _loc12_ = Math.abs(param1 - _loc6_.xPos);
                  if(_loc12_ > param3)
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
                  else if(param2 != null && param2.indexOf(_loc6_.unitType) == -1)
                  {
                     _loc15_ = false;
                  }
                  else if(param4 != null && param4.indexOf(_loc6_.faction) == -1)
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
                  _loc12_ = Math.abs(param1 - _loc6_.xPos);
                  if(_loc12_ > param3)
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
                  else if(param2 != null && param2.indexOf(_loc6_.unitType) == -1)
                  {
                     _loc15_ = false;
                  }
                  else if(param4 != null && param4.indexOf(_loc6_.faction) == -1)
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
      
      public function Destroy() : void
      {
         display.removeChild(this.ctrlSprite);
         this.ctrlSprite.removeChild(this.ctrlAnim.bitmap);
         this.ctrlSprite = null;
         this.ctrlAnim.destroy();
         this.ctrlAnim = null;
         if(this.hasWaypoint)
         {
            this.goto.alive = false;
            this.goto = null;
         }
         if(this.bgDisplay != null)
         {
            this.buildingDisplay.removeChild(this.bgDisplay);
            this.bgDisplay = null;
         }
         if(this.unitDisplay1 != null)
         {
            this.unitDisplay1.removeChild(this.unitAnim1.bitmap);
            this.unitAnim1.destroy();
            this.unitAnim1 = null;
            this.unitsDisplay.removeChild(this.unitDisplay1);
         }
         if(this.unitDisplay2 != null)
         {
            this.unitDisplay2.removeChild(this.unitAnim2.bitmap);
            this.unitAnim2.destroy();
            this.unitAnim2 = null;
            this.unitsDisplay.removeChild(this.unitDisplay2);
         }
         if(this.unitDisplay3 != null)
         {
            this.unitDisplay3.removeChild(this.unitAnim3.bitmap);
            this.unitAnim3.destroy();
            this.unitAnim3 = null;
            this.unitsDisplay.removeChild(this.unitDisplay3);
         }
         if(this.unitsDisplay != null)
         {
            this.buildingDisplay.removeChild(this.unitsDisplay);
            this.unitsDisplay = null;
         }
         this.buildingDisplay.removeChild(animation.bitmap);
         display.removeChild(this.buildingDisplay);
         display.removeChild(this.healthbar);
         display.removeChild(this.selectionCircle);
         animation.destroy();
         this.buildingDisplay = null;
         this.healthbar = null;
         animation = null;
         display = null;
         this.selectionCircle.graphics.clear();
         this.selectionCircle = null;
         game.hud.UpdateRessources();
         game = null;
      }
   }
}

