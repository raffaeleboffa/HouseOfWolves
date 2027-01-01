package net.Louissi.Frey.game.level
{
   import com.greensock.TweenMax;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import net.Louissi.Frey.dataType.BuildingType;
   import net.Louissi.Frey.dataType.FX;
   import net.Louissi.Frey.dataType.Faction;
   import net.Louissi.Frey.dataType.RessourceType;
   import net.Louissi.Frey.dataType.StatType;
   import net.Louissi.Frey.dataType.UnitType;
   import net.Louissi.Frey.game.actors.Building;
   import net.Louissi.Frey.game.actors.Ressource;
   import net.Louissi.Frey.game.actors.Unit;
   import net.Louissi.Frey.game.hud.MinimapSector;
   import net.Louissi.Frey.global.AnimationDictionary;
   import net.Louissi.Frey.global.GlobalVariables;
   import net.Louissi.Frey.global.MusicBox;
   import net.louissi.GameEngine.Animations.BitmapAnimation;
   import net.louissi.GameEngine.Global.GlobalVars;
   import net.louissi.GameEngine.Utils.MathUtils;
   
   public class WorldSection
   {
      
      public const BIOME_PLAINS:int = 0;
      
      public const BIOME_FOREST:int = 1;
      
      public const NB_BIOMES:int = 2;
      
      private var width:int = 224;
      
      public var elevation:int = 0;
      
      public var biome:Number;
      
      public var campType:int;
      
      public var towerType:int;
      
      public var hasTower:Boolean;
      
      public var hasCamp:Boolean;
      
      public var props_camp:Boolean;
      
      public var props_watchtower:Boolean;
      
      public var props_tower:Boolean;
      
      public var props_fortress:Boolean;
      
      public var props_fortress_final:Boolean;
      
      public var props_spiders1:Boolean;
      
      public var props_spiders2:Boolean;
      
      public var props_trolls1:Boolean;
      
      public var props_trolls2:Boolean;
      
      public var props_trolls3:Boolean;
      
      public var mine_rock:Boolean;
      
      public var mine_iron:Boolean;
      
      public var mine_gold:Boolean;
      
      private var deers:Number;
      
      public var treeTimer:Number;
      
      public var hasTrees:Boolean;
      
      public var maxTrees:int;
      
      public var currTrees:int;
      
      public var deerTimer:Number;
      
      public var hasDeers:Boolean;
      
      public var maxDeers:int;
      
      public var currDeers:int;
      
      public var fovTimer:Number;
      
      public var fadeLeft:Sprite;
      
      public var fadeRight:Sprite;
      
      public var fovFadeLeftAnim:BitmapAnimation;
      
      public var fovFadeRightAnim:BitmapAnimation;
      
      public var minimapSector:MinimapSector;
      
      public var id:int;
      
      private var world:World;
      
      private var deerX:Number;
      
      public var explored:Boolean;
      
      public var onStage:Boolean;
      
      public var viewed:Boolean;
      
      private var fov:MovieClip;
      
      private var minX:int;
      
      private var maxX:int;
      
      public var underAttack:Boolean;
      
      public function WorldSection(param1:World, param2:Number, param3:Boolean = false)
      {
         super();
         this.world = param1;
         this.id = param2;
         if(param3 == false)
         {
            this.new_Section();
         }
         this.init_FOV();
      }
      
      public function Load(param1:Boolean, param2:int, param3:int, param4:Boolean, param5:int, param6:int, param7:int, param8:Boolean, param9:int, param10:int, param11:int) : void
      {
         this.set_Vars();
         this.explored = param1;
         this.biome = param2;
         this.elevation = param3;
         this.hasDeers = param4;
         this.currDeers = param5;
         this.maxDeers = param6;
         this.deerTimer = param7;
         this.hasTrees = param8;
         this.currTrees = param9;
         this.maxTrees = param10;
         this.treeTimer = param11;
      }
      
      private function new_Section() : void
      {
         this.set_Vars();
         this.set_Probabilities();
         this.new_Trees();
         this.new_Deers();
         if(this.id > 4)
         {
            if(this.props_fortress_final || this.id % 2 == 0)
            {
               this.new_Enemies();
            }
            if(Math.abs(this.id) % 2 == 1)
            {
               this.new_Mines();
            }
         }
         if(this.id <= -4)
         {
            if(Math.abs(this.id) % 2 == 0)
            {
               this.new_Wild();
            }
            if(Math.abs(this.id) % 4 == 1)
            {
               this.new_Mines();
            }
         }
      }
      
      private function set_Vars() : void
      {
         this.biome = Math.random();
         this.elevation = 50 + Math.random() * 50;
         this.onStage = false;
         this.explored = false;
         this.viewed = false;
         this.currTrees = 0;
         this.currDeers = 0;
         this.maxTrees = 0;
         this.maxDeers = 0;
         this.deerTimer = 0;
         this.hasDeers = false;
         this.hasTrees = false;
         this.hasTower = false;
         this.fovTimer = 0;
         this.treeTimer = Math.random() * 120;
         this.deerTimer = Math.random() * 60;
         this.minX = this.id * this.width;
         this.maxX = this.minX + this.width;
      }
      
      private function set_Probabilities() : void
      {
         if(Math.abs(this.id) > 2)
         {
            if(this.biome > 0.6)
            {
               this.biome = this.BIOME_PLAINS;
            }
            else
            {
               this.biome = this.BIOME_FOREST;
            }
         }
         else
         {
            this.biome = this.BIOME_FOREST;
         }
         var _loc1_:Number = this.world.finalId;
         var _loc2_:Number = this.world.finalId / 4;
         var _loc3_:Number = this.world.finalId / 3;
         var _loc4_:Number = this.world.finalId / 2;
         var _loc5_:Number = this.world.finalId / 3 * 2;
         var _loc6_:Number = 1;
         var _loc7_:Number = 1;
         var _loc8_:Number = _loc6_;
         var _loc9_:Number = Math.max(0,Math.min(1,this.id / _loc4_)) * _loc6_;
         var _loc10_:Number = Math.max(0,Math.min(1,(this.id - _loc2_) / _loc4_)) * _loc6_;
         var _loc11_:Number = Math.max(0,Math.min(1,(this.id - _loc2_) / (_loc2_ * 3))) * _loc6_;
         var _loc12_:Number = 0;
         var _loc13_:Number = 0;
         var _loc14_:Number = 0;
         var _loc15_:Number = 0;
         var _loc16_:Number = 0;
         if(this.id < 0)
         {
            _loc12_ = _loc6_;
            _loc13_ = Math.max(0,Math.min(1,(-this.id - _loc2_) / _loc4_)) * _loc6_;
            _loc14_ = Math.max(0,Math.min(1,(-this.id - _loc2_) / _loc4_)) * _loc6_ * 0.6;
            _loc15_ = Math.max(0,Math.min(1,(-this.id - _loc3_) / _loc3_)) * _loc6_ * 0.4;
            _loc16_ = Math.max(0,Math.min(1,(-this.id - _loc4_) / _loc5_)) * _loc6_ * 0.4;
         }
         var _loc17_:int = Math.abs(this.id);
         var _loc18_:Number = 1;
         var _loc19_:Number = Math.max(0,Math.min(1,(_loc17_ + _loc2_) / _loc2_)) * _loc18_;
         var _loc20_:Number = Math.max(0,Math.min(1,(_loc17_ - 7) / _loc5_)) * _loc18_ * 0.4;
         var _loc21_:Number = Math.max(0,Math.min(1,(_loc17_ - _loc2_) / _loc1_)) * _loc18_ * 0.4;
         this.props_camp = MathUtils.getRandomTrue(_loc8_);
         this.props_watchtower = MathUtils.getRandomTrue(_loc9_);
         this.props_tower = MathUtils.getRandomTrue(_loc10_);
         this.props_fortress = MathUtils.getRandomTrue(_loc11_);
         this.props_fortress_final = false;
         this.props_trolls1 = MathUtils.getRandomTrue(_loc14_);
         this.props_trolls2 = MathUtils.getRandomTrue(_loc15_);
         this.props_trolls3 = MathUtils.getRandomTrue(_loc16_);
         this.props_spiders1 = MathUtils.getRandomTrue(_loc12_);
         this.props_spiders2 = MathUtils.getRandomTrue(_loc13_);
         var _loc22_:Number = Math.random();
         this.mine_rock = MathUtils.getRandomTrue(_loc19_);
         this.mine_iron = MathUtils.getRandomTrue(_loc20_);
         this.mine_gold = MathUtils.getRandomTrue(_loc21_);
         if(this.id > -2)
         {
            this.props_trolls1 = false;
            this.props_trolls2 = false;
            this.props_trolls3 = false;
            this.props_spiders1 = false;
            this.props_spiders2 = false;
         }
         if(this.id < 3)
         {
            this.props_camp = false;
            this.props_tower = false;
            this.props_fortress = false;
            this.props_fortress_final = false;
            this.props_watchtower = false;
         }
         if(this.id == this.world.finalId)
         {
            this.props_fortress_final = true;
            this.props_camp = false;
            this.props_tower = false;
            this.props_fortress = false;
            this.props_watchtower = false;
         }
      }
      
      private function init_FOV() : void
      {
         this.fov = new MovieClip();
         this.fadeLeft = new MovieClip();
         this.fadeRight = new MovieClip();
         this.fov = new MovieClip();
         this.fov.x = this.id * this.world.sectionWidth;
         this.fov.graphics.beginFill(0,1);
         this.fov.graphics.drawRect(0,0,this.world.sectionWidth,-GlobalVars.stageHeight);
         this.fov.graphics.endFill();
         this.fovFadeLeftAnim = new BitmapAnimation(AnimationDictionary.getInstance().getFxAnimation(FX.FOG_FADE));
         this.fovFadeRightAnim = new BitmapAnimation(AnimationDictionary.getInstance().getFxAnimation(FX.FOG_FADE));
         this.fadeLeft.addChild(this.fovFadeLeftAnim.bitmap);
         this.fadeLeft.x = 2;
         this.fadeRight.addChild(this.fovFadeRightAnim.bitmap);
         this.fadeRight.x = this.world.sectionWidth - 2;
         this.fov.addChild(this.fadeLeft);
         this.fov.addChild(this.fadeRight);
         this.fadeLeft.scaleX = -1;
         this.CheckFov();
      }
      
      public function Destroy() : void
      {
         if(this.world.game.fov.contains(this.fov))
         {
            this.world.game.fov.removeChild(this.fov);
         }
         this.fov.graphics.clear();
         this.fov.removeChild(this.fadeLeft);
         this.fov.removeChild(this.fadeRight);
         this.fadeLeft.removeChild(this.fovFadeLeftAnim.bitmap);
         this.fadeRight.removeChild(this.fovFadeRightAnim.bitmap);
         this.fov = null;
         this.fadeLeft = null;
         this.fadeRight = null;
         this.fov = null;
         this.fovFadeLeftAnim.destroy();
         this.fovFadeRightAnim.destroy();
         this.fovFadeLeftAnim = null;
         this.fovFadeRightAnim = null;
      }
      
      private function new_Trees() : void
      {
         this.currTrees = 0;
         this.hasTrees = false;
         this.maxTrees = 0;
         if(this.biome == this.BIOME_FOREST)
         {
            this.hasTrees = true;
            this.maxTrees = Math.random() * 1 + 2;
            this.spawnTrees(this.maxTrees);
         }
         else if(this.biome == this.BIOME_PLAINS)
         {
            if(Math.random() < 0.5)
            {
               this.hasTrees = true;
               this.maxTrees = 1;
               this.spawnTrees(1);
            }
         }
      }
      
      private function new_Deers() : void
      {
         var _loc1_:int = 0;
         this.hasDeers = false;
         this.maxDeers = 0;
         this.currDeers = 0;
         if(this.biome == this.BIOME_FOREST)
         {
            if(Math.random() < 0.3)
            {
               this.hasDeers = true;
               this.maxDeers = 1 + Math.round(Math.random() * 1);
               this.currDeers = Math.ceil(Math.random() * this.maxDeers);
               _loc1_ = 0;
               while(_loc1_ < this.currDeers)
               {
                  this.spawnDeer();
                  _loc1_++;
               }
            }
         }
      }
      
      private function new_Wild() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(GlobalVariables.gameProfile.survival)
         {
            return;
         }
         var _loc1_:Number = Math.min(1,Math.abs(this.id / this.world.finalId));
         if(this.props_trolls2)
         {
            if(_loc1_ < 0.5)
            {
               if(MathUtils.getRandomTrue(0.5))
               {
                  this.world.game.CreateSectorUnits(this.id,6,[UnitType.TROLL_ARCHER,UnitType.TROLL_SPEARMAN,UnitType.TROLL_SWORDMAN,UnitType.TROLL_SWORDMAN],Faction.DARK);
               }
               else
               {
                  this.world.game.CreateSectorUnits(this.id,3,[UnitType.TROLL_SWORDMAN,UnitType.TROLL_CHAMAN],Faction.DARK);
               }
            }
            else
            {
               this.world.game.CreateSectorUnits(this.id,12,[UnitType.TROLL_ARCHER,UnitType.TROLL_CHAMAN,UnitType.TROLL_SPEARMAN,UnitType.TROLL_SWORDMAN,UnitType.TROLL_SWORDMAN],Faction.DARK);
               this.world.game.CreateSectorUnits(this.id,4,[UnitType.DARK_SPIDER,UnitType.DARK_MOTHER_SPIDER],Faction.DARK);
            }
         }
         else if(this.props_trolls1)
         {
            if(_loc1_ < 0.33)
            {
               if(MathUtils.getRandomTrue(0.5))
               {
                  this.world.game.CreateSectorUnits(this.id,5,[UnitType.TROLL_ARCHER,UnitType.TROLL_SPEARMAN],Faction.DARK);
               }
               else
               {
                  this.world.game.CreateSectorUnits(this.id,3,[UnitType.TROLL_SWORDMAN],Faction.DARK);
               }
            }
            else if(_loc1_ < 0.66)
            {
               if(MathUtils.getRandomTrue(0.5))
               {
                  this.world.game.CreateSectorUnits(this.id,10,[UnitType.TROLL_ARCHER,UnitType.TROLL_SPEARMAN],Faction.DARK);
               }
               else
               {
                  this.world.game.CreateSectorUnits(this.id,7,[UnitType.TROLL_SWORDMAN,UnitType.TROLL_CHAMAN],Faction.DARK);
               }
            }
            else if(MathUtils.getRandomTrue(0.5))
            {
               this.world.game.CreateSectorUnits(this.id,12,[UnitType.TROLL_ARCHER,UnitType.TROLL_SPEARMAN,UnitType.TROLL_SPEARMAN,UnitType.TROLL_SWORDMAN,UnitType.TROLL_CHAMAN],Faction.DARK);
            }
            else
            {
               this.world.game.CreateSectorUnits(this.id,7,[UnitType.TROLL_SWORDMAN,UnitType.TROLL_CHAMAN],Faction.DARK);
               this.world.game.CreateSectorUnits(this.id,5,[UnitType.DARK_SPIDER],Faction.DARK);
            }
         }
         else if(this.props_spiders2)
         {
            if(_loc1_ < 0.33)
            {
               this.world.game.CreateSectorUnits(this.id,5,[UnitType.DARK_SPIDER],Faction.DARK);
               this.world.game.CreateSectorUnits(this.id,1,[UnitType.DARK_MOTHER_SPIDER],Faction.DARK);
            }
            else if(_loc1_ < 0.66)
            {
               this.world.game.CreateSectorUnits(this.id,7,[UnitType.DARK_SPIDER],Faction.DARK);
               this.world.game.CreateSectorUnits(this.id,2,[UnitType.DARK_MOTHER_SPIDER],Faction.DARK);
            }
            else
            {
               this.world.game.CreateSectorUnits(this.id,8,[UnitType.DARK_SPIDER],Faction.DARK);
               this.world.game.CreateSectorUnits(this.id,3,[UnitType.DARK_MOTHER_SPIDER],Faction.DARK);
            }
         }
         else if(this.props_spiders1)
         {
            if(_loc1_ < 0.33)
            {
               this.world.game.CreateSectorUnits(this.id,5,[UnitType.DARK_SPIDER],Faction.DARK);
            }
            else if(_loc1_ < 0.66)
            {
               if(MathUtils.getRandomTrue(0.5))
               {
                  this.world.game.CreateSectorUnits(this.id,6,[UnitType.DARK_SPIDER],Faction.DARK);
               }
               else
               {
                  this.world.game.CreateSectorUnits(this.id,2,[UnitType.DARK_SPIDER],Faction.DARK);
                  this.world.game.CreateSectorUnits(this.id,1,[UnitType.DARK_MOTHER_SPIDER],Faction.DARK);
               }
            }
            else if(MathUtils.getRandomTrue(0.5))
            {
               this.world.game.CreateSectorUnits(this.id,8,[UnitType.DARK_SPIDER],Faction.DARK);
            }
            else
            {
               this.world.game.CreateSectorUnits(this.id,1,[UnitType.DARK_SPIDER],Faction.DARK);
               this.world.game.CreateSectorUnits(this.id,2,[UnitType.DARK_MOTHER_SPIDER],Faction.DARK);
            }
         }
      }
      
      private function new_Enemies() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Building = null;
         if(GlobalVariables.gameProfile.survival)
         {
            return;
         }
         var _loc1_:Number = Math.min(1,Math.abs(this.id / this.world.finalId));
         if(this.id == this.world.finalId)
         {
            _loc2_ = this.id * this.world.sectionWidth + this.world.sectionWidth / 2;
            _loc3_ = 0;
            _loc4_ = this.world.game.CreateBuilding(0,BuildingType.FORTRESS_RED,Faction.ENEMY,_loc2_,0,_loc3_,true,-1,[Building.UNIT_KING,Building.UNIT_ARCHER,Building.UNIT_ARCHER]);
            this.world.game.CreateSectorUnits(this.id,10,[UnitType.ENEMY_KNIGHT,UnitType.ENEMY_WIZARD,UnitType.ENEMY_HORSE_KNIGHT,UnitType.ENEMY_ARCHER,UnitType.ENEMY_BERZERK]);
         }
         else if(this.props_fortress)
         {
            _loc2_ = this.id * this.world.sectionWidth + this.world.sectionWidth / 2;
            _loc3_ = 0;
            this.world.game.CreateBuilding(0,BuildingType.FORTRESS_RED,Faction.ENEMY,_loc2_,0,_loc3_,true,-1,[Building.UNIT_PRINCESS1,Building.UNIT_ARCHER,Building.UNIT_ARCHER]);
            if(this.id < this.world.finalId / 2)
            {
               this.world.game.CreateSectorUnits(this.id,10,[UnitType.ENEMY_ARCHER,UnitType.ENEMY_BERZERK]);
            }
            else if(MathUtils.getRandomTrue(0.5))
            {
               this.world.game.CreateSectorUnits(this.id,10,[UnitType.ENEMY_KNIGHT,UnitType.ENEMY_WIZARD,UnitType.ENEMY_BERZERK]);
            }
            else
            {
               this.world.game.CreateSectorUnits(this.id,10,[UnitType.ENEMY_HORSE_KNIGHT,UnitType.ENEMY_BERZERK,UnitType.ENEMY_WIZARD]);
            }
            if(MathUtils.getRandomTrue(0.5))
            {
               this.world.game.CreateBuilding(0,BuildingType.CAGE,Faction.ENEMY,_loc2_ + 100,0,_loc3_,true,-1,this.getCageUnit(this.id));
            }
            if(MathUtils.getRandomTrue(0.5))
            {
               this.world.game.CreateBuilding(0,BuildingType.CAGE,Faction.ENEMY,_loc2_ + 150,0,_loc3_,true,-1,this.getCageUnit(this.id));
            }
         }
         else if(this.props_tower)
         {
            _loc2_ = this.id * this.world.sectionWidth + this.world.sectionWidth / 2;
            _loc3_ = 0;
            this.world.game.CreateBuilding(0,BuildingType.TOWER_RED,Faction.ENEMY,_loc2_,0,_loc3_,true,-1,[Building.UNIT_ARCHER,Building.UNIT_ARCHER]);
            if(MathUtils.getRandomTrue(0.5))
            {
               this.world.game.CreateBuilding(0,BuildingType.CAGE,Faction.ENEMY,_loc2_ + 50,0,_loc3_,true,-1,this.getCageUnit(this.id));
            }
            if(this.id < this.world.finalId / 2)
            {
               this.world.game.CreateSectorUnits(this.id,5,[UnitType.ENEMY_ARCHER,UnitType.ENEMY_BERZERK,UnitType.ENEMY_SWORDMAN]);
            }
            else if(MathUtils.getRandomTrue(0.5))
            {
               this.world.game.CreateSectorUnits(this.id,5,[UnitType.ENEMY_KNIGHT,UnitType.ENEMY_WIZARD,UnitType.ENEMY_BERZERK]);
            }
            else
            {
               this.world.game.CreateSectorUnits(this.id,5,[UnitType.ENEMY_HORSE_KNIGHT,UnitType.ENEMY_BERZERK,UnitType.ENEMY_WIZARD]);
            }
            if(MathUtils.getRandomTrue(0.5))
            {
               this.world.game.CreateBuilding(0,BuildingType.CAGE,Faction.ENEMY,_loc2_ - 30 - 40 * Math.random(),0,_loc3_,true,-1,this.getCageUnit(this.id));
            }
            if(MathUtils.getRandomTrue(0.5))
            {
               this.world.game.CreateBuilding(0,BuildingType.CAGE,Faction.ENEMY,_loc2_ + 30 + 40 * Math.random(),0,_loc3_,true,-1,this.getCageUnit(this.id));
            }
         }
         else if(this.props_watchtower)
         {
            _loc2_ = this.id * this.world.sectionWidth + this.world.sectionWidth / 2;
            _loc3_ = 0;
            this.world.game.CreateBuilding(0,BuildingType.WATCHTOWER_RED,Faction.ENEMY,_loc2_,0,_loc3_,true,-1,[Building.UNIT_ARCHER]);
            if(MathUtils.getRandomTrue(0.2))
            {
               this.world.game.CreateBuilding(0,BuildingType.CAGE,Faction.ENEMY,_loc2_ - 30 - 40 * Math.random(),0,_loc3_,true,-1,this.getCageUnit(this.id));
            }
            if(MathUtils.getRandomTrue(0.2))
            {
               this.world.game.CreateBuilding(0,BuildingType.CAGE,Faction.ENEMY,_loc2_ + 30 + 40 * Math.random(),0,_loc3_,true,-1,this.getCageUnit(this.id));
            }
            if(this.id < this.world.finalId / 2)
            {
               this.world.game.CreateSectorUnits(this.id,4,[UnitType.ENEMY_ARCHER,UnitType.ENEMY_BERZERK,UnitType.ENEMY_SWORDMAN]);
            }
            else if(MathUtils.getRandomTrue(0.5))
            {
               this.world.game.CreateSectorUnits(this.id,4,[UnitType.ENEMY_KNIGHT,UnitType.ENEMY_WIZARD,UnitType.ENEMY_BERZERK]);
            }
            else
            {
               this.world.game.CreateSectorUnits(this.id,4,[UnitType.ENEMY_HORSE_KNIGHT,UnitType.ENEMY_BERZERK,UnitType.ENEMY_WIZARD]);
            }
         }
         else if(this.props_camp)
         {
            _loc2_ = this.id * this.world.sectionWidth + this.world.sectionWidth / 2;
            _loc3_ = 0;
            this.world.game.CreateBuilding(0,BuildingType.TENT,Faction.ENEMY,_loc2_,0,_loc3_,true,-1);
            if(MathUtils.getRandomTrue(0.5))
            {
               this.world.game.CreateBuilding(0,BuildingType.CAGE,Faction.ENEMY,_loc2_ - 30 - 40 * Math.random(),0,_loc3_,true,-1,this.getCageUnit(this.id));
            }
            if(MathUtils.getRandomTrue(0.5))
            {
               this.world.game.CreateBuilding(0,BuildingType.CAGE,Faction.ENEMY,_loc2_ + 30 + 40 * Math.random(),0,_loc3_,true,-1,this.getCageUnit(this.id));
            }
            if(MathUtils.getRandomTrue(0.5))
            {
               this.world.game.CreateSectorUnits(this.id,5,[UnitType.ENEMY_SPEARMAN,UnitType.ENEMY_ARCHER,UnitType.ENEMY_SWORDMAN]);
            }
            else
            {
               this.world.game.CreateSectorUnits(this.id,3,[UnitType.ENEMY_SPEARMAN,UnitType.ENEMY_BERZERK,UnitType.ENEMY_WIZARD]);
            }
         }
      }
      
      private function new_Mines() : void
      {
         var _loc1_:int = this.id * this.width + this.width / 2 + Math.random() * 50 - 25;
         var _loc2_:int = 50 + Math.random() * 20 - 10;
         var _loc3_:Number = Math.min(1,Math.max(0,Math.abs(this.id) / this.world.finalId));
         var _loc4_:Number = Math.random();
         var _loc5_:int = RessourceType.ROCK;
         if(_loc3_ < 0.2)
         {
            _loc5_ = RessourceType.ROCK;
         }
         else if(_loc3_ < 0.3)
         {
            if(_loc4_ < 0.3)
            {
               _loc5_ = RessourceType.IRON;
            }
         }
         else if(_loc3_ < 0.4)
         {
            if(_loc4_ < 0.5)
            {
               _loc5_ = RessourceType.IRON;
            }
            else if(_loc4_ < 0.6)
            {
               _loc5_ = RessourceType.GOLD;
            }
         }
         else if(_loc3_ < 0.5)
         {
            if(_loc4_ < 0.2)
            {
               _loc5_ = RessourceType.IRON;
            }
            else if(_loc4_ < 0.6)
            {
               _loc5_ = RessourceType.GOLD;
            }
         }
         else if(_loc3_ < 0.6)
         {
            if(_loc4_ < 0.4)
            {
               _loc5_ = RessourceType.GOLD;
            }
            else if(_loc4_ < 0.8)
            {
               _loc5_ = RessourceType.IRON;
            }
         }
         else if(_loc3_ < 0.7)
         {
            if(_loc4_ < 0.5)
            {
               _loc5_ = RessourceType.GOLD;
            }
            else if(_loc4_ < 0.8)
            {
               _loc5_ = RessourceType.IRON;
            }
         }
         else if(_loc4_ < 0.33)
         {
            _loc5_ = RessourceType.GOLD;
         }
         else if(_loc4_ < 0.66)
         {
            _loc5_ = RessourceType.IRON;
         }
         this.world.game.CreateRessource(0,_loc5_,_loc1_,_loc2_,0);
      }
      
      public function StickToMinimap() : void
      {
         this.minimapSector = new MinimapSector(this.world.game,this);
      }
      
      private function getCageUnit(param1:int) : Array
      {
         var _loc2_:Array = null;
         if(param1 / this.world.finalId < 0.2)
         {
            if(MathUtils.getRandomTrue(0.5))
            {
               _loc2_ = [Building.UNIT_TRAPPED_SPEARMAN];
            }
            else
            {
               _loc2_ = [Building.UNIT_TRAPPED_ARCHER];
            }
         }
         else if(param1 / this.world.finalId < 0.5)
         {
            if(MathUtils.getRandomTrue(0.5))
            {
               _loc2_ = [Building.UNIT_TRAPPED_SWORDMAN];
            }
            else
            {
               _loc2_ = [Building.UNIT_TRAPPED_ARCHER];
            }
         }
         else if(param1 / this.world.finalId < 0.7)
         {
            if(MathUtils.getRandomTrue(0.5))
            {
               _loc2_ = [Building.UNIT_TRAPPED_SWORDMAN];
            }
            else
            {
               _loc2_ = [Building.UNIT_TRAPPED_WIZARD];
            }
         }
         else if(MathUtils.getRandomTrue(0.5))
         {
            _loc2_ = [Building.UNIT_TRAPPED_SWORDMAN];
         }
         else
         {
            _loc2_ = [Building.UNIT_TRAPPED_KNIGHT];
         }
         return _loc2_;
      }
      
      private function spawnTrees(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         _loc2_ = 0;
         while(_loc2_ < param1)
         {
            _loc3_ = this.id * this.world.sectionWidth + Math.random() * this.world.sectionWidth;
            _loc4_ = 20 + Math.random() * 40;
            ++this.currTrees;
            this.addRessource(_loc3_,_loc4_,RessourceType.WOOD);
            _loc2_++;
         }
      }
      
      private function addRessource(param1:int, param2:int, param3:int, param4:Array = null) : void
      {
         this.world.game.CreateRessource(0,param3,param1,param2,0,param4);
      }
      
      public function Render(param1:Number) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Unit = null;
         var _loc4_:Ressource = null;
         if(!this.onStage)
         {
            if(this.world.game.cameraX + GlobalVars.stageWidth + this.width > this.minX && this.world.game.cameraX - this.width <= this.maxX)
            {
               this.world.game.fov.addChild(this.fov);
               this.onStage = true;
            }
         }
         else if(this.onStage)
         {
            if(this.world.game.cameraX + GlobalVars.stageWidth + this.width <= this.minX || this.world.game.cameraX - this.width > this.maxX)
            {
               this.world.game.fov.removeChild(this.fov);
               this.onStage = false;
            }
         }
         if(this.biome == this.BIOME_FOREST)
         {
            if(this.hasDeers && !this.viewed)
            {
               this.deerTimer += param1;
               if(this.deerTimer >= 60)
               {
                  this.currDeers = 0;
                  this.deerTimer = 0;
                  _loc2_ = 0;
                  while(_loc2_ < this.world.game.actorsUnits.length)
                  {
                     _loc3_ = this.world.game.actorsUnits[_loc2_] as Unit;
                     if(_loc3_.unitType == UnitType.WILD_DEER)
                     {
                        if(_loc3_.sectorId == this.id)
                        {
                           ++this.currDeers;
                        }
                     }
                     _loc2_++;
                  }
                  if(this.currDeers < this.maxDeers)
                  {
                     this.spawnDeer();
                  }
               }
            }
            if(this.hasTrees)
            {
               this.treeTimer += param1;
               if(this.treeTimer >= 50)
               {
                  this.currTrees = 0;
                  this.treeTimer = 0;
                  _loc2_ = 0;
                  while(_loc2_ < this.world.game.actorsRessources.length)
                  {
                     _loc4_ = this.world.game.actorsRessources[_loc2_] as Ressource;
                     if(_loc4_.ressourceType == RessourceType.WOOD)
                     {
                        if(_loc4_.xPos > this.minX && _loc4_.xPos <= this.maxX && _loc4_.qt > 0)
                        {
                           ++this.currTrees;
                        }
                     }
                     _loc2_++;
                  }
                  if(this.currTrees < this.maxTrees)
                  {
                     this.spawnTrees(1);
                  }
               }
            }
         }
         this.fovTimer += param1;
         if(this.fovTimer >= 0.33)
         {
            this.fovTimer = 0;
            this.CheckFov();
         }
      }
      
      public function CheckFov(param1:Boolean = false) : void
      {
         var _loc4_:Unit = null;
         var _loc5_:Building = null;
         var _loc6_:int = 0;
         var _loc8_:WorldSection = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc2_:Boolean = false;
         if(this.id < 0)
         {
            if(Math.abs(this.id) > GlobalVariables.gameProfile.Read_Stat(StatType.SWITCH_LIMIT_LEFT))
            {
               _loc2_ = true;
            }
         }
         if(this.id > 0)
         {
            if(this.id > GlobalVariables.gameProfile.Read_Stat(StatType.SWITCH_LIMIT_RIGHT))
            {
               _loc2_ = true;
            }
         }
         this.underAttack = false;
         var _loc3_:int = 0;
         if(!_loc2_)
         {
            _loc6_ = 0;
            while(_loc6_ < this.world.game.actorsUnits.length)
            {
               _loc4_ = this.world.game.actorsUnits[_loc6_] as Unit;
               if(_loc4_.faction == Faction.PLAYER)
               {
                  if(_loc4_.xPos > this.minX && _loc4_.xPos <= this.maxX && _loc4_.hp > 0 && _loc4_.attackers.length > 0)
                  {
                     this.underAttack = true;
                  }
                  if(_loc4_.xPos > this.minX && _loc4_.xPos <= this.maxX && _loc4_.hp > 0 && _loc4_.state == Unit.STATE_ATTACK_UNIT)
                  {
                     if(_loc4_.targetUnit != null)
                     {
                        if(_loc4_.targetUnit.faction != Faction.CRITTER)
                        {
                           this.underAttack = true;
                        }
                     }
                  }
                  if(_loc4_.xPos > this.minX && _loc4_.xPos <= this.maxX && _loc4_.hp > 0 && _loc4_.state == Unit.STATE_ATTACK_BUILDING)
                  {
                     this.underAttack = true;
                  }
                  if(_loc4_.xPos + _loc4_.fov + 100 > this.minX && _loc4_.xPos - _loc4_.fov - 100 <= this.maxX && _loc4_.hp > 0)
                  {
                     _loc3_++;
                  }
               }
               _loc6_++;
            }
            _loc6_ = 0;
            while(_loc6_ < this.world.game.actorsBuildings.length)
            {
               _loc5_ = this.world.game.actorsBuildings[_loc6_] as Building;
               if(_loc5_.faction == Faction.PLAYER && !_loc5_.underConstruction)
               {
                  if(_loc5_.xPos + _loc5_.fov > this.minX && _loc5_.xPos - _loc5_.fov <= this.maxX && _loc5_.hp > 0)
                  {
                     _loc3_++;
                  }
               }
               _loc6_++;
            }
         }
         var _loc7_:Boolean = false;
         if(_loc3_ > 0)
         {
            this.world.UpdateViewLimits(this.id);
            if(!this.viewed || !this.explored)
            {
               _loc7_ = true;
            }
            this.viewed = true;
            this.explored = true;
         }
         else if(this.viewed)
         {
            this.viewed = false;
            _loc7_ = true;
         }
         if(this.underAttack)
         {
            MusicBox.getInstance().UnderAttack();
         }
         if(_loc7_ || param1)
         {
            this.UpdateFov();
            _loc9_ = this.world.sectorIdsList.indexOf(this.id - 1);
            _loc10_ = this.world.sectorIdsList.indexOf(this.id + 1);
            if(_loc9_ != -1)
            {
               _loc8_ = this.world.sectors[_loc9_];
               _loc8_.UpdateFov();
            }
            if(_loc10_ != -1)
            {
               _loc8_ = this.world.sectors[_loc10_];
               _loc8_.UpdateFov();
            }
         }
      }
      
      public function UpdateFov() : void
      {
         var _loc3_:WorldSection = null;
         var _loc1_:int = this.world.sectorIdsList.indexOf(this.id - 1);
         var _loc2_:int = this.world.sectorIdsList.indexOf(this.id + 1);
         if(_loc1_ == -1)
         {
            TweenMax.to(this.fadeLeft,1,{"alpha":0});
         }
         else
         {
            _loc3_ = this.world.sectors[_loc1_];
            if(!this.viewed && _loc3_.viewed)
            {
               TweenMax.to(this.fadeLeft,0.5,{"alpha":1});
            }
            else if(this.viewed && _loc3_.viewed)
            {
               TweenMax.to(this.fadeLeft,0.5,{"alpha":1});
            }
            else if(!this.explored && _loc3_.explored)
            {
               TweenMax.to(this.fadeLeft,0.5,{"alpha":1});
            }
            else if(this.explored && _loc3_.explored)
            {
               TweenMax.to(this.fadeLeft,0.5,{"alpha":0});
            }
            else if(!this.viewed && !_loc3_.viewed)
            {
               TweenMax.to(this.fadeLeft,0.5,{"alpha":0});
            }
         }
         if(_loc2_ == -1)
         {
            TweenMax.to(this.fadeRight,1,{"alpha":0});
         }
         else
         {
            _loc3_ = this.world.sectors[_loc2_];
            if(!this.viewed && _loc3_.viewed)
            {
               TweenMax.to(this.fadeRight,0.5,{"alpha":1});
            }
            else if(this.viewed && _loc3_.viewed)
            {
               TweenMax.to(this.fadeRight,0.5,{"alpha":1});
            }
            else if(!this.explored && _loc3_.explored)
            {
               TweenMax.to(this.fadeRight,0.5,{"alpha":1});
            }
            else if(this.explored && _loc3_.explored)
            {
               TweenMax.to(this.fadeRight,0.5,{"alpha":0});
            }
            else if(!this.viewed && !_loc3_.viewed)
            {
               TweenMax.to(this.fadeRight,0.5,{"alpha":0});
            }
         }
         if(this.viewed)
         {
            TweenMax.to(this.fov,1,{"alpha":0});
         }
         else if(this.explored)
         {
            TweenMax.to(this.fov,1,{"alpha":0.5});
         }
         else
         {
            TweenMax.to(this.fov,1,{"alpha":1});
         }
         if(this.minimapSector != null)
         {
            this.minimapSector.Udpate();
         }
      }
      
      private function spawnDeer() : void
      {
         var _loc1_:Number = this.id * this.width + Math.random() * this.width;
         this.world.game.CreateUnit(0,UnitType.WILD_DEER,Faction.CRITTER,_loc1_,0,Math.random() * 100,[this.id]);
      }
   }
}

