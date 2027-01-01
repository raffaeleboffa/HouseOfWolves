package net.Louissi.Frey.profile
{
   import net.Louissi.Frey.dataType.AchievementsType;
   import net.Louissi.Frey.dataType.BuildingType;
   import net.Louissi.Frey.dataType.Faction;
   import net.Louissi.Frey.dataType.ObjectiveType;
   import net.Louissi.Frey.dataType.PopupType;
   import net.Louissi.Frey.dataType.ProfileDataType;
   import net.Louissi.Frey.dataType.SessionRessourceType;
   import net.Louissi.Frey.dataType.StatType;
   import net.Louissi.Frey.dataType.UnitType;
   import net.Louissi.Frey.dataType.UpgradeType;
   import net.Louissi.Frey.game.actors.Building;
   import net.Louissi.Frey.game.actors.Ressource;
   import net.Louissi.Frey.game.actors.Unit;
   import net.Louissi.Frey.game.level.WorldSection;
   import net.Louissi.Frey.global.GlobalVariables;
   import net.Louissi.Frey.screens.GameScreen;
   import net.louissi.GameEngine.Global.GlobalVars;
   
   public class GameProfile
   {
      
      public var str_data:String = "";
      
      public var str_sectors:String = "";
      
      public var str_buildings:String = "";
      
      public var str_ressources:String = "";
      
      public var str_units:String = "";
      
      public var str_waves:String = "";
      
      public var saveString:String = "";
      
      public var allArrays:Array;
      
      public var profileData:Array;
      
      private var story_stats:Array;
      
      private var story_upgrades:Array;
      
      private var story_ressources_now:Array;
      
      private var story_ressources_spent:Array;
      
      private var story_ressources_gained:Array;
      
      private var story_viewedPopUps:Array;
      
      public var story_units_now:Array;
      
      private var story_units_recruited:Array;
      
      private var story_units_kills:Array;
      
      private var story_units_killed:Array;
      
      private var story_units_lost:Array;
      
      private var story_buildings_now:Array;
      
      private var story_buildings_built:Array;
      
      private var story_buildings_destroyed:Array;
      
      private var survival_stats:Array;
      
      private var survival_upgrades:Array;
      
      private var survival_ressources_now:Array;
      
      private var survival_ressources_spent:Array;
      
      private var survival_ressources_gained:Array;
      
      private var survival_viewedPopUps:Array;
      
      private var survival_units_now:Array;
      
      private var survival_units_recruited:Array;
      
      private var survival_units_kills:Array;
      
      private var survival_units_killed:Array;
      
      private var survival_units_lost:Array;
      
      private var survival_buildings_now:Array;
      
      private var survival_buildings_built:Array;
      
      private var survival_buildings_destroyed:Array;
      
      private var survival_waves:Array;
      
      private var archive_stats:Array;
      
      private var archive_achievements:Array;
      
      private var archive_ressources_spent:Array;
      
      private var archive_ressources_gained:Array;
      
      private var archive_units_recruited:Array;
      
      private var archive_units_kills:Array;
      
      private var archive_units_killed:Array;
      
      private var archive_units_lost:Array;
      
      private var archive_buildings_built:Array;
      
      private var archive_buildings_destroyed:Array;
      
      public var survival:Boolean;
      
      public function GameProfile(param1:String = "")
      {
         super();
         trace("[PROFILE] BOOT");
         this.Init();
         if(param1 != "")
         {
            this.Load(param1);
         }
      }
      
      public function GetSaveString() : String
      {
         this.Generate_Data_String();
         this.saveString = this.str_data + ":" + this.str_sectors + ":" + this.str_buildings + ":" + this.str_ressources + ":" + this.str_units + ":" + this.str_waves;
         trace("[GAME PROFILE] ASKED SAVE STRING: " + this.saveString);
         return this.saveString;
      }
      
      public function NewStory(param1:int) : void
      {
         var _loc2_:int = 0;
         this.survival = false;
         this.resetStoryArrays();
         this.story_stats[StatType.GAME_DIFFICULTY] = param1;
         this.story_ressources_now[SessionRessourceType.RESSOURCE_WOOD] = 200;
         this.story_ressources_now[SessionRessourceType.RESSOURCE_ROCK] = 100;
         this.story_ressources_now[SessionRessourceType.RESSOURCE_IRON] = 50;
         this.story_ressources_now[SessionRessourceType.RESSOURCE_GOLD] = 50;
         this.story_ressources_now[SessionRessourceType.RESSOURCE_FOOD] = 100;
         this.story_ressources_now[SessionRessourceType.RESSOURCE_POP] = 1;
         this.story_ressources_now[SessionRessourceType.RESSOURCE_POPMAX] = 0;
         this.story_ressources_now[SessionRessourceType.RESSOURCE_POPCAP] = 100;
         this.story_stats[StatType.NEXT_ID] = 1;
         this.story_stats[StatType.CAM_X] = int(-GlobalVars.stageWidth / 2);
         this.story_stats[StatType.CAM_Y] = int(300);
         this.story_stats[StatType.GAME_OBJECTIVE] = ObjectiveType.INTRO;
         this.story_stats[StatType.GAME_TIMER] = 0;
         this.str_buildings = "";
         this.str_ressources = "";
         this.str_sectors = "";
         this.str_units = "";
         this.str_waves = "";
         this.Generate_Data_String();
         SaveManager.GetInstance().Save();
      }
      
      public function NewSurvival() : void
      {
         var _loc1_:int = 0;
         this.survival = true;
         this.resetSurvivalArrays();
         this.survival_ressources_now[SessionRessourceType.RESSOURCE_WOOD] = 800;
         this.survival_ressources_now[SessionRessourceType.RESSOURCE_ROCK] = 400;
         this.survival_ressources_now[SessionRessourceType.RESSOURCE_IRON] = 50;
         this.survival_ressources_now[SessionRessourceType.RESSOURCE_GOLD] = 0;
         this.survival_ressources_now[SessionRessourceType.RESSOURCE_FOOD] = 200;
         this.survival_ressources_now[SessionRessourceType.RESSOURCE_POP] = 1;
         this.survival_ressources_now[SessionRessourceType.RESSOURCE_POPMAX] = 0;
         this.survival_ressources_now[SessionRessourceType.RESSOURCE_POPCAP] = 200;
         this.survival_stats[StatType.NEXT_ID] = 1;
         this.survival_stats[StatType.CAM_X] = int(-GlobalVars.stageWidth / 2);
         this.survival_stats[StatType.CAM_Y] = int(300);
         this.survival_stats[StatType.GAME_OBJECTIVE] = ObjectiveType.INTRO;
         this.survival_stats[StatType.GAME_TIMER] = 0;
         this.Generate_Data_String();
      }
      
      public function Init() : void
      {
         trace("[PROFILE] INITING ");
         this.survival = false;
         this.resetProfileArrays();
         this.resetStoryArrays();
         this.resetSurvivalArrays();
         this.Generate_Data_String();
      }
      
      public function SetGameMode(param1:Boolean) : void
      {
         this.survival = param1;
      }
      
      public function Load(param1:String) : void
      {
         trace("[ GAME PROFILE ] loading from string: " + param1);
         var _loc2_:Array = param1.split(":");
         this.str_data = _loc2_[0];
         this.str_sectors = _loc2_[1];
         this.str_buildings = _loc2_[2];
         this.str_ressources = _loc2_[3];
         this.str_units = _loc2_[4];
         this.str_waves = _loc2_[5];
         this.GetDataFromString();
      }
      
      private function GetDataFromString() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:Array = null;
         var _loc6_:Array = null;
         var _loc1_:Array = this.str_data.split("|");
         var _loc4_:Array = [this.profileData,this.story_stats,this.story_upgrades,this.story_ressources_now,this.story_ressources_spent,this.story_ressources_gained,this.story_viewedPopUps,this.story_units_now,this.story_units_recruited,this.story_units_kills,this.story_units_killed,this.story_units_lost,this.story_buildings_now,this.story_buildings_built,this.story_buildings_destroyed,this.archive_stats,this.archive_ressources_spent,this.archive_ressources_gained,this.archive_units_recruited,this.archive_units_kills,this.archive_units_killed,this.archive_units_lost,this.archive_buildings_built,this.archive_buildings_destroyed,this.archive_achievements];
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc6_ = _loc4_[_loc2_];
            _loc5_ = _loc1_[_loc2_].split(",");
            _loc3_ = 0;
            while(_loc3_ < _loc5_.length)
            {
               if(_loc2_ == 0 && _loc3_ == 0)
               {
                  _loc6_[_loc3_] = String(_loc5_[_loc3_]);
               }
               else
               {
                  _loc6_[_loc3_] = int(_loc5_[_loc3_]);
               }
               _loc3_++;
            }
            _loc2_++;
         }
         trace("[ GAME PROFILE ] LOADED DATA FROM STRING");
         trace("[ GAME PROFILE ] Units Now:" + this.story_units_now);
      }
      
      public function LoadScene(param1:GameScreen) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Boolean = false;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Boolean = false;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:Boolean = false;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc18_:int = 0;
         var _loc19_:int = 0;
         var _loc20_:int = 0;
         var _loc21_:int = 0;
         var _loc22_:int = 0;
         var _loc23_:int = 0;
         var _loc24_:Boolean = false;
         var _loc25_:int = 0;
         var _loc26_:int = 0;
         var _loc27_:int = 0;
         var _loc28_:int = 0;
         var _loc29_:int = 0;
         var _loc30_:int = 0;
         var _loc31_:Boolean = false;
         var _loc32_:int = 0;
         var _loc33_:int = 0;
         var _loc34_:int = 0;
         var _loc35_:int = 0;
         var _loc36_:int = 0;
         var _loc37_:Boolean = false;
         var _loc38_:Boolean = false;
         var _loc39_:Boolean = false;
         var _loc40_:int = 0;
         var _loc41_:int = 0;
         var _loc42_:int = 0;
         var _loc43_:int = 0;
         var _loc44_:int = 0;
         var _loc45_:int = 0;
         var _loc46_:int = 0;
         var _loc47_:int = 0;
         var _loc48_:int = 0;
         var _loc49_:int = 0;
         var _loc50_:Boolean = false;
         var _loc51_:int = 0;
         var _loc52_:int = 0;
         var _loc53_:int = 0;
         var _loc54_:int = 0;
         var _loc55_:int = 0;
         var _loc56_:int = 0;
         var _loc57_:int = 0;
         var _loc58_:int = 0;
         var _loc59_:int = 0;
         var _loc60_:int = 0;
         var _loc61_:int = 0;
         var _loc62_:int = 0;
         var _loc63_:int = 0;
         var _loc64_:int = 0;
         var _loc65_:int = 0;
         var _loc66_:int = 0;
         var _loc67_:int = 0;
         var _loc68_:int = 0;
         var _loc69_:Boolean = false;
         var _loc70_:int = 0;
         var _loc71_:int = 0;
         var _loc72_:Boolean = false;
         var _loc73_:int = 0;
         var _loc74_:int = 0;
         var _loc75_:Array = null;
         var _loc76_:Array = null;
         trace("[ PROFILE LOAD SCENE ] LOADING SCENE ");
         trace("[ PROFILE LOAD SCENE ] Units Now: " + this.story_units_now);
         trace("[ PROFILE LOAD SCENE ] Data String: " + this.str_data);
         trace("[ PROFILE LOAD SCENE ] Sectors String: " + this.str_sectors);
         trace("[ PROFILE LOAD SCENE ] Ressources String: " + this.str_ressources);
         trace("[ PROFILE LOAD SCENE ] Buildings String: " + this.str_buildings);
         trace("[ PROFILE LOAD SCENE ] Units String: " + this.str_units);
         if(this.str_sectors != "")
         {
            _loc2_ = this.str_sectors.split("|");
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc3_ = _loc2_[_loc4_].split(",");
               _loc6_ = int(_loc3_[0]);
               _loc7_ = Boolean(int(_loc3_[1]));
               _loc8_ = int(_loc3_[2]);
               _loc9_ = int(_loc3_[3]);
               _loc10_ = Boolean(int(_loc3_[4]));
               _loc11_ = int(_loc3_[5]);
               _loc12_ = int(_loc3_[6]);
               _loc13_ = int(_loc3_[7]);
               _loc14_ = Boolean(int(_loc3_[8]));
               _loc15_ = int(_loc3_[9]);
               _loc16_ = int(_loc3_[10]);
               _loc17_ = int(_loc3_[11]);
               param1.world.LoadSector(_loc6_,_loc7_,_loc8_,_loc9_,_loc10_,_loc11_,_loc12_,_loc13_,_loc14_,_loc15_,_loc16_,_loc17_);
               _loc4_++;
            }
         }
         if(this.str_ressources != "")
         {
            _loc2_ = this.str_ressources.split("|");
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc3_ = _loc2_[_loc4_].split(",");
               _loc18_ = int(_loc3_[0]);
               _loc19_ = int(_loc3_[1]);
               _loc20_ = int(_loc3_[2]);
               _loc21_ = int(_loc3_[3]);
               _loc22_ = int(_loc3_[4]);
               _loc23_ = int(_loc3_[5]);
               _loc24_ = Boolean(int(_loc3_[6]));
               _loc25_ = int(_loc3_[7]);
               _loc26_ = int(_loc3_[8]);
               param1.LoadRessource(_loc18_,_loc19_,_loc20_,_loc21_,_loc22_,_loc23_,_loc24_,_loc25_,_loc26_);
               _loc4_++;
            }
         }
         if(this.str_buildings != "")
         {
            _loc2_ = this.str_buildings.split("|");
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc3_ = _loc2_[_loc4_].split(",");
               _loc27_ = int(_loc3_[0]);
               _loc28_ = int(_loc3_[1]);
               _loc29_ = int(_loc3_[2]);
               _loc30_ = int(_loc3_[3]);
               _loc31_ = Boolean(int(_loc3_[4]));
               _loc32_ = int(_loc3_[5]);
               _loc33_ = int(_loc3_[6]);
               _loc34_ = int(_loc3_[7]);
               _loc35_ = int(_loc3_[8]);
               _loc36_ = int(_loc3_[9]);
               _loc37_ = Boolean(int(_loc3_[10]));
               _loc38_ = Boolean(int(_loc3_[11]));
               _loc39_ = Boolean(int(_loc3_[12]));
               _loc40_ = int(_loc3_[13]);
               _loc41_ = int(_loc3_[14]);
               _loc42_ = int(_loc3_[15]);
               _loc43_ = int(_loc3_[16]);
               _loc44_ = int(_loc3_[17]);
               param1.LoadBuilding(_loc27_,_loc28_,_loc29_,_loc30_,_loc31_,_loc32_,_loc33_,_loc34_,_loc35_,_loc36_,_loc37_,_loc38_,_loc39_,_loc40_,_loc41_,_loc42_,_loc43_,_loc44_);
               _loc4_++;
            }
         }
         if(this.str_units != "")
         {
            _loc2_ = this.str_units.split("|");
            _loc68_ = 1;
            while(_loc68_ < 3)
            {
               _loc4_ = 0;
               while(_loc4_ < _loc2_.length)
               {
                  _loc3_ = _loc2_[_loc4_].split(",");
                  _loc45_ = int(_loc3_[0]);
                  _loc47_ = int(_loc3_[1]);
                  _loc46_ = int(_loc3_[2]);
                  _loc48_ = int(_loc3_[3]);
                  _loc49_ = int(_loc3_[4]);
                  _loc50_ = Boolean(int(_loc3_[5]));
                  _loc51_ = int(_loc3_[6]);
                  _loc52_ = int(_loc3_[7]);
                  _loc53_ = int(_loc3_[8]);
                  _loc54_ = int(_loc3_[9]);
                  _loc55_ = int(_loc3_[10]);
                  _loc56_ = int(_loc3_[11]);
                  _loc57_ = int(_loc3_[12]);
                  _loc58_ = int(_loc3_[13]);
                  _loc59_ = int(_loc3_[14]);
                  _loc60_ = int(_loc3_[15]);
                  _loc61_ = int(_loc3_[16]);
                  _loc62_ = int(_loc3_[17]);
                  _loc63_ = int(_loc3_[18]);
                  _loc64_ = int(_loc3_[19]);
                  _loc65_ = int(_loc3_[20]);
                  _loc66_ = int(_loc3_[21]);
                  _loc67_ = int(_loc3_[22]);
                  if(_loc68_ == 1)
                  {
                     param1.LoadUnit(_loc45_,_loc47_,_loc46_,_loc48_,_loc49_,_loc50_,_loc51_,_loc52_,_loc53_,_loc54_,_loc55_,_loc56_,_loc57_,_loc58_,_loc59_,_loc60_,_loc61_,_loc62_,_loc63_,_loc64_,_loc65_,_loc66_,_loc67_);
                  }
                  else
                  {
                     param1.LoadUnitStep2(_loc45_,_loc47_,_loc46_,_loc48_,_loc49_,_loc50_,_loc51_,_loc52_,_loc53_,_loc54_,_loc55_,_loc56_,_loc57_,_loc58_,_loc59_,_loc60_,_loc61_,_loc62_,_loc63_,_loc64_);
                  }
                  _loc4_++;
               }
               _loc68_++;
            }
         }
         if(this.str_waves != "")
         {
            _loc2_ = this.str_waves.split("|");
            _loc69_ = Boolean(int(_loc2_[0]));
            _loc70_ = int(_loc2_[1]);
            _loc71_ = int(_loc2_[2]);
            _loc72_ = Boolean(int(_loc2_[4]));
            _loc73_ = int(_loc2_[5]);
            _loc74_ = int(_loc2_[6]);
            _loc75_ = _loc2_[3].split("&");
            _loc76_ = _loc2_[7].split("&");
            if(_loc69_)
            {
               param1.waves.activeLeft = _loc69_;
               param1.waves.timerLeft = _loc70_;
               param1.waves.timerLeftTotal = _loc71_;
               param1.waves.groupsLeft = new Array();
               _loc4_ = 0;
               while(_loc4_ < _loc75_.length)
               {
                  param1.waves.groupsLeft.push(int(_loc75_[_loc4_]));
                  _loc4_++;
               }
               param1.hud.Waves_Started_Left();
            }
            if(_loc72_)
            {
               param1.waves.activeRight = _loc72_;
               param1.waves.timerRight = _loc73_;
               param1.waves.timerRightTotal = _loc74_;
               param1.waves.groupsRight = new Array();
               _loc4_ = 0;
               while(_loc4_ < _loc76_.length)
               {
                  param1.waves.groupsRight.push(int(_loc76_[_loc4_]));
                  _loc4_++;
               }
               param1.hud.Waves_Started_Right();
            }
         }
         trace("[ PROFILE LOAD SCENE ] DONE LOADING SCENE");
      }
      
      public function Generate_Data_String() : String
      {
         trace("[ PROFILE GENERATE DATA STRING ] GENERATING...");
         trace("[ PROFILE GENERATE DATA STRING ] String before generation: " + this.str_data);
         trace("[ PROFILE GENERATE DATA STRING ] story_units_now: " + this.story_units_now);
         this.str_data = "";
         this.str_data += this.gS(this.profileData);
         this.str_data += "|";
         this.str_data += this.gS(this.story_stats) + "|";
         this.str_data += this.gS(this.story_upgrades) + "|";
         this.str_data += this.gS(this.story_ressources_now) + "|";
         this.str_data += this.gS(this.story_ressources_spent) + "|";
         this.str_data += this.gS(this.story_ressources_gained) + "|";
         this.str_data += this.gS(this.story_viewedPopUps) + "|";
         this.str_data += this.gS(this.story_units_now) + "|";
         this.str_data += this.gS(this.story_units_recruited) + "|";
         this.str_data += this.gS(this.story_units_kills) + "|";
         this.str_data += this.gS(this.story_units_killed) + "|";
         this.str_data += this.gS(this.story_units_lost) + "|";
         this.str_data += this.gS(this.story_buildings_now) + "|";
         this.str_data += this.gS(this.story_buildings_built) + "|";
         this.str_data += this.gS(this.story_buildings_destroyed) + "|";
         this.str_data += this.gS(this.archive_stats) + "|";
         this.str_data += this.gS(this.archive_ressources_spent) + "|";
         this.str_data += this.gS(this.archive_ressources_gained) + "|";
         this.str_data += this.gS(this.archive_units_recruited) + "|";
         this.str_data += this.gS(this.archive_units_kills) + "|";
         this.str_data += this.gS(this.archive_units_killed) + "|";
         this.str_data += this.gS(this.archive_units_lost) + "|";
         this.str_data += this.gS(this.archive_buildings_built) + "|";
         this.str_data += this.gS(this.archive_buildings_destroyed) + "|";
         this.str_data += this.gS(this.archive_achievements);
         trace("[ PROFILE GENERATE DATA STRING ] String after generation: " + this.str_data);
         trace("[ PROFILE GENERATE DATA STRING ] story_units_now: " + this.story_units_now);
         return this.str_data;
      }
      
      public function SaveWaves(param1:GameScreen) : String
      {
         var _loc2_:int = 0;
         this.str_waves = "";
         this.str_waves += int(param1.waves.activeLeft) + "|";
         this.str_waves += int(param1.waves.timerLeft) + "|";
         this.str_waves += int(param1.waves.timerLeftTotal) + "|";
         _loc2_ = 0;
         while(_loc2_ < param1.waves.groupsLeft.length)
         {
            if(_loc2_ != 0)
            {
               this.str_waves += ",";
            }
            this.str_waves += int(param1.waves.groupsLeft[_loc2_]);
            _loc2_++;
         }
         this.str_waves += "|";
         this.str_waves += int(param1.waves.activeRight) + "|";
         this.str_waves += int(param1.waves.timerRight) + "|";
         this.str_waves += int(param1.waves.timerRightTotal) + "|";
         _loc2_ = 0;
         while(_loc2_ < param1.waves.groupsRight.length)
         {
            if(_loc2_ != 0)
            {
               this.str_waves += ",";
            }
            this.str_waves += int(param1.waves.groupsRight[_loc2_]);
            _loc2_++;
         }
         return this.str_waves;
      }
      
      public function SaveUnits(param1:GameScreen) : String
      {
         var _loc2_:int = 0;
         var _loc3_:Unit = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         this.str_units = "";
         _loc2_ = 0;
         while(_loc2_ < param1.actorsUnits.length)
         {
            _loc3_ = param1.actorsUnits[_loc2_];
            if(_loc3_.state != Unit.STATE_DEAD)
            {
               if(_loc3_.hp > 0)
               {
                  if(this.str_units != "")
                  {
                     this.str_units += "|";
                  }
                  this.str_units += _loc3_.id + "," + int(_loc3_.unitType) + "," + int(_loc3_.faction) + "," + int(_loc3_.state) + "," + int(_loc3_.controlGroup) + "," + int(_loc3_.isCarrying) + "," + int(_loc3_.ressourceType) + "," + int(_loc3_.xPos) + "," + int(_loc3_.zPos) + "," + int(_loc3_.moveToX) + "," + int(_loc3_.moveToZ) + "," + int(_loc3_.hp) + "," + int(_loc3_.hpMax) + "," + int(_loc3_.mana) + "," + int(_loc3_.manaMax);
                  if(_loc3_.targetUnit != null)
                  {
                     this.str_units += "," + _loc3_.targetUnit.id;
                  }
                  else
                  {
                     this.str_units += ",0";
                  }
                  if(_loc3_.targetRessource != null)
                  {
                     this.str_units += "," + _loc3_.targetRessource.id;
                  }
                  else
                  {
                     this.str_units += ",0";
                  }
                  if(_loc3_.targetBuilding != null)
                  {
                     this.str_units += "," + _loc3_.targetBuilding.id;
                  }
                  else
                  {
                     this.str_units += ",0";
                  }
                  this.str_units += "," + _loc3_.farmId;
                  this.str_units += "," + _loc3_.sectorId;
                  this.str_units += "," + _loc3_.effect_heal;
                  this.str_units += "," + _loc3_.effect_charge;
                  this.str_units += "," + _loc3_.effect_stunned;
               }
            }
            _loc2_++;
         }
         return this.str_units;
      }
      
      public function SaveBuildings(param1:GameScreen) : String
      {
         var _loc2_:int = 0;
         var _loc3_:Building = null;
         this.str_buildings = "";
         _loc2_ = 0;
         while(_loc2_ < param1.actorsBuildings.length)
         {
            _loc3_ = param1.actorsBuildings[_loc2_];
            if(!_loc3_.dying)
            {
               if(_loc3_.hp > 0)
               {
                  if(this.str_buildings != "")
                  {
                     this.str_buildings += "|";
                  }
                  this.str_buildings += _loc3_.id + "," + int(_loc3_.buildingType) + "," + int(_loc3_.faction) + "," + int(_loc3_.controlGroup) + "," + int(_loc3_.underConstruction) + "," + int(_loc3_.xPos) + "," + int(_loc3_.hp) + "," + int(_loc3_.hpMax) + "," + int(_loc3_.animals) + "," + int(_loc3_.timerAnimal) + "," + int(_loc3_.sentReinforcments1) + "," + int(_loc3_.sentReinforcments2) + "," + int(_loc3_.sentReinforcments3) + "," + int(_loc3_.unitType1) + "," + int(_loc3_.unitType2) + "," + int(_loc3_.unitType3);
                  if(_loc3_.goto != null)
                  {
                     this.str_buildings += "," + int(_loc3_.goto.xPos) + "," + int(_loc3_.goto.zPos);
                  }
                  else
                  {
                     this.str_buildings += ",0,0";
                  }
               }
            }
            _loc2_++;
         }
         return this.str_buildings;
      }
      
      public function SaveRessources(param1:GameScreen) : String
      {
         var _loc2_:int = 0;
         var _loc3_:Ressource = null;
         this.str_ressources = "";
         _loc2_ = 0;
         while(_loc2_ < param1.actorsRessources.length)
         {
            _loc3_ = param1.actorsRessources[_loc2_];
            if(_loc3_.qt > 0)
            {
               if(this.str_ressources != "")
               {
                  this.str_ressources += "|";
               }
               this.str_ressources += _loc3_.id + "," + int(_loc3_.ressourceType) + "," + int(_loc3_.qt) + "," + int(_loc3_.xPos) + "," + int(_loc3_.zPos) + "," + int(_loc3_.decayTimer) + "," + int(_loc3_.isDecaying);
               if(_loc3_.farmId != 0)
               {
                  this.str_ressources += "," + _loc3_.farmId;
               }
               else
               {
                  this.str_ressources += ",0";
               }
               if(_loc3_.sectorId)
               {
                  this.str_ressources += "," + _loc3_.sectorId;
               }
               else
               {
                  this.str_ressources += ",0";
               }
            }
            _loc2_++;
         }
         return this.str_ressources;
      }
      
      public function SaveSectors(param1:GameScreen) : String
      {
         var _loc2_:int = 0;
         var _loc3_:WorldSection = null;
         this.str_sectors = "";
         _loc2_ = 0;
         while(_loc2_ < param1.world.sectors.length)
         {
            _loc3_ = param1.world.sectors[_loc2_];
            if(_loc2_ != 0)
            {
               this.str_sectors += "|";
            }
            this.str_sectors += _loc3_.id + "," + int(_loc3_.explored) + "," + _loc3_.biome + "," + _loc3_.elevation + "," + int(_loc3_.hasDeers) + "," + int(_loc3_.currDeers) + "," + int(_loc3_.maxDeers) + "," + int(_loc3_.deerTimer) + "," + int(_loc3_.hasTrees) + "," + int(_loc3_.currTrees) + "," + int(_loc3_.maxTrees) + "," + int(_loc3_.treeTimer);
            _loc2_++;
         }
         return this.str_sectors;
      }
      
      public function SaveGame(param1:GameScreen) : void
      {
         trace("[ PROFILE SAVE GAME ] SAVING GAME");
         trace("[ PROFILE SAVE GAME ] story_units_now: " + this.story_units_now);
         if(!this.survival)
         {
            this.story_stats[StatType.CAM_Y] = Math.round(param1.cameraY);
            this.story_stats[StatType.CAM_X] = Math.round(param1.cameraX);
            this.story_stats[StatType.NEXT_ID] = param1.nextActorId;
            this.SaveUnits(param1);
            this.SaveRessources(param1);
            this.SaveBuildings(param1);
            this.SaveSectors(param1);
            this.SaveWaves(param1);
         }
         this.Generate_Data_String();
         SaveManager.GetInstance().Save();
      }
      
      public function Track_Objective(param1:int) : void
      {
         if(this.survival)
         {
            this.survival_stats[StatType.GAME_OBJECTIVE] = param1;
         }
         else
         {
            this.story_stats[StatType.GAME_OBJECTIVE] = param1;
         }
      }
      
      public function Track_UpgradeDone(param1:int) : void
      {
         if(this.survival)
         {
            GlobalVariables.gameProfile.survival_upgrades[param1] = 1;
         }
         else
         {
            GlobalVariables.gameProfile.story_upgrades[param1] = 1;
         }
      }
      
      public function Track_GainRessource(param1:int, param2:int) : void
      {
         if(this.survival)
         {
            this.survival_ressources_gained[param1] += param2;
            this.archive_ressources_gained[param1] += param2;
            this.survival_ressources_now[param1] += param2;
         }
         else
         {
            this.story_ressources_gained[param1] += param2;
            this.archive_ressources_gained[param1] += param2;
            this.story_ressources_now[param1] += param2;
         }
      }
      
      public function Track_SpendRessource(param1:int, param2:int) : void
      {
         if(this.survival)
         {
            this.survival_ressources_spent[param1] += param2;
            this.archive_ressources_spent[param1] += param2;
            this.survival_ressources_now[param1] -= param2;
         }
         else
         {
            this.story_ressources_spent[param1] += param2;
            this.archive_ressources_spent[param1] += param2;
            this.story_ressources_now[param1] -= param2;
         }
      }
      
      public function Track_UnitDied(param1:int, param2:int) : void
      {
         if(this.survival)
         {
            --this.survival_units_now[param1];
            if(param2 != Faction.PLAYER)
            {
               ++this.survival_units_killed[param1];
               ++this.archive_units_killed[param1];
            }
            else
            {
               ++this.survival_units_lost[param1];
               ++this.archive_units_lost[param1];
            }
         }
         else
         {
            --this.story_units_now[param1];
            if(param2 != Faction.PLAYER)
            {
               ++this.story_units_killed[param1];
               ++this.archive_units_killed[param1];
            }
            else
            {
               ++this.story_units_lost[param1];
               ++this.archive_units_lost[param1];
            }
         }
      }
      
      public function Track_DeerDissapeared() : void
      {
         if(this.survival)
         {
            --this.survival_units_now[UnitType.WILD_DEER];
         }
         else
         {
            --this.story_units_now[UnitType.WILD_DEER];
         }
      }
      
      public function Track_Unit_Created(param1:int) : void
      {
         if(this.survival)
         {
            ++this.survival_units_recruited[param1];
            ++this.archive_units_recruited[param1];
            ++this.survival_units_now[param1];
         }
         else
         {
            ++this.story_units_recruited[param1];
            ++this.archive_units_recruited[param1];
            ++this.story_units_now[param1];
         }
      }
      
      public function Track_Achievement(param1:int, param2:int) : void
      {
         this.archive_achievements[param1] = param2;
      }
      
      public function Track_Building_Created(param1:int) : void
      {
         if(this.survival)
         {
            ++this.survival_buildings_now[param1];
            ++this.survival_buildings_built[param1];
            ++this.archive_buildings_built[param1];
         }
         else
         {
            ++this.story_buildings_now[param1];
            ++this.story_buildings_built[param1];
            ++this.archive_buildings_built[param1];
         }
      }
      
      public function Track_BuildingDestroyed(param1:int) : void
      {
         if(this.survival)
         {
            --this.survival_buildings_now[param1];
            ++this.survival_buildings_destroyed[param1];
            ++this.archive_buildings_destroyed[param1];
         }
         else
         {
            --this.story_buildings_now[param1];
            ++this.story_buildings_destroyed[param1];
            ++this.archive_buildings_destroyed[param1];
         }
      }
      
      public function Track_TimerAdd(param1:int) : void
      {
         if(this.survival)
         {
            this.survival_stats[StatType.GAME_TIMER] += param1;
            this.archive_stats[StatType.GAME_TIMER] += param1;
         }
         else
         {
            this.story_stats[StatType.GAME_TIMER] += param1;
            this.archive_stats[StatType.GAME_TIMER] += param1;
         }
      }
      
      public function Track_Viewed_Popup(param1:int) : void
      {
         var _loc2_:Boolean = false;
         if(this.survival)
         {
            this.survival_viewedPopUps[param1] = 1;
         }
         else
         {
            this.story_viewedPopUps[param1] = 1;
         }
      }
      
      public function Read_Stat(param1:int) : int
      {
         if(this.survival)
         {
            return this.survival_stats[param1];
         }
         return this.story_stats[param1];
      }
      
      public function Read_Timer() : int
      {
         if(this.survival)
         {
            return this.survival_stats[StatType.GAME_TIMER];
         }
         return this.story_stats[StatType.GAME_TIMER];
      }
      
      public function Read_Difficulty() : int
      {
         if(this.survival)
         {
            return this.survival_stats[StatType.GAME_DIFFICULTY];
         }
         return this.story_stats[StatType.GAME_DIFFICULTY];
      }
      
      public function Read_Ressource_Now(param1:int) : int
      {
         if(this.survival)
         {
            return this.survival_ressources_now[param1];
         }
         return this.story_ressources_now[param1];
      }
      
      public function Read_Ressource_Gained(param1:int) : int
      {
         if(this.survival)
         {
            return this.survival_ressources_gained[param1];
         }
         return this.story_ressources_gained[param1];
      }
      
      public function Read_Units_Recruited(param1:int) : int
      {
         if(this.survival)
         {
            return this.survival_units_recruited[param1];
         }
         return this.story_units_recruited[param1];
      }
      
      public function Read_Units_Recruited_Archive(param1:int) : int
      {
         return this.archive_units_recruited[param1];
      }
      
      public function Read_Units_Now(param1:int) : int
      {
         if(this.survival)
         {
            return this.survival_units_now[param1];
         }
         return this.story_units_now[param1];
      }
      
      public function Read_Dark_Units_Killed() : int
      {
         var _loc1_:int = 0;
         if(this.survival)
         {
            _loc1_ += this.survival_units_killed[UnitType.DARK_MOTHER_SPIDER];
            _loc1_ += this.survival_units_killed[UnitType.DARK_SPIDER];
            _loc1_ += this.survival_units_killed[UnitType.TROLL_ARCHER];
            _loc1_ += this.survival_units_killed[UnitType.TROLL_CHAMAN];
            _loc1_ += this.survival_units_killed[UnitType.TROLL_SPEARMAN];
            _loc1_ += this.survival_units_killed[UnitType.TROLL_SWORDMAN];
         }
         else
         {
            _loc1_ += this.story_units_killed[UnitType.DARK_MOTHER_SPIDER];
            _loc1_ += this.story_units_killed[UnitType.DARK_SPIDER];
            _loc1_ += this.story_units_killed[UnitType.TROLL_ARCHER];
            _loc1_ += this.story_units_killed[UnitType.TROLL_CHAMAN];
            _loc1_ += this.story_units_killed[UnitType.TROLL_SPEARMAN];
            _loc1_ += this.story_units_killed[UnitType.TROLL_SWORDMAN];
         }
         return _loc1_;
      }
      
      public function Read_PlayerStuff() : int
      {
         var _loc1_:int = 0;
         if(this.survival)
         {
            _loc1_ += this.survival_units_now[UnitType.PLAYER_ARCHER];
            _loc1_ += this.survival_units_now[UnitType.PLAYER_CATAPULT];
            _loc1_ += this.survival_units_now[UnitType.PLAYER_HORSE_KNIGHT];
            _loc1_ += this.survival_units_now[UnitType.PLAYER_HORSE_SWORDMAN];
            _loc1_ += this.survival_units_now[UnitType.PLAYER_KNIGHT];
            _loc1_ += this.survival_units_now[UnitType.PLAYER_SETTLER];
            _loc1_ += this.survival_units_now[UnitType.PLAYER_SPEARMAN];
            _loc1_ += this.survival_units_now[UnitType.PLAYER_SWORDMAN];
            _loc1_ += this.survival_units_now[UnitType.PLAYER_WIZARD];
            _loc1_ += this.survival_buildings_now[BuildingType.ARCHERY];
            _loc1_ += this.survival_buildings_now[BuildingType.BARRACK];
            _loc1_ += this.survival_buildings_now[BuildingType.FORTRESS_BLUE];
            _loc1_ += this.survival_buildings_now[BuildingType.HUT];
         }
         else
         {
            _loc1_ += this.story_units_now[UnitType.PLAYER_ARCHER];
            _loc1_ += this.story_units_now[UnitType.PLAYER_CATAPULT];
            _loc1_ += this.story_units_now[UnitType.PLAYER_HORSE_KNIGHT];
            _loc1_ += this.story_units_now[UnitType.PLAYER_HORSE_SWORDMAN];
            _loc1_ += this.story_units_now[UnitType.PLAYER_KNIGHT];
            _loc1_ += this.story_units_now[UnitType.PLAYER_SETTLER];
            _loc1_ += this.story_units_now[UnitType.PLAYER_SPEARMAN];
            _loc1_ += this.story_units_now[UnitType.PLAYER_SWORDMAN];
            _loc1_ += this.story_units_now[UnitType.PLAYER_WIZARD];
            _loc1_ += this.story_buildings_now[BuildingType.ARCHERY];
            _loc1_ += this.story_buildings_now[BuildingType.BARRACK];
            _loc1_ += this.story_buildings_now[BuildingType.FORTRESS_BLUE];
            _loc1_ += this.story_buildings_now[BuildingType.HUT];
         }
         return _loc1_;
      }
      
      public function Read_Enemy_Units_Killed() : int
      {
         var _loc1_:int = 0;
         if(this.survival)
         {
            _loc1_ += this.survival_units_killed[UnitType.ENEMY_ARCHER];
            _loc1_ += this.survival_units_killed[UnitType.ENEMY_BERZERK];
            _loc1_ += this.survival_units_killed[UnitType.ENEMY_CATAPULT];
            _loc1_ += this.survival_units_killed[UnitType.ENEMY_HORSE_KNIGHT];
            _loc1_ += this.survival_units_killed[UnitType.ENEMY_KING];
            _loc1_ += this.survival_units_killed[UnitType.ENEMY_KNIGHT];
            _loc1_ += this.survival_units_killed[UnitType.ENEMY_SPEARMAN];
            _loc1_ += this.survival_units_killed[UnitType.ENEMY_SWORDMAN];
            _loc1_ += this.survival_units_killed[UnitType.ENEMY_WIZARD];
         }
         else
         {
            _loc1_ += this.story_units_killed[UnitType.ENEMY_ARCHER];
            _loc1_ += this.story_units_killed[UnitType.ENEMY_BERZERK];
            _loc1_ += this.story_units_killed[UnitType.ENEMY_CATAPULT];
            _loc1_ += this.story_units_killed[UnitType.ENEMY_HORSE_KNIGHT];
            _loc1_ += this.story_units_killed[UnitType.ENEMY_KING];
            _loc1_ += this.story_units_killed[UnitType.ENEMY_KNIGHT];
            _loc1_ += this.story_units_killed[UnitType.ENEMY_SPEARMAN];
            _loc1_ += this.story_units_killed[UnitType.ENEMY_SWORDMAN];
            _loc1_ += this.story_units_killed[UnitType.ENEMY_WIZARD];
         }
         return _loc1_;
      }
      
      public function Read_Enemy_Units_Killed_Archive() : int
      {
         var _loc1_:int = 0;
         _loc1_ += this.archive_units_killed[UnitType.ENEMY_ARCHER];
         _loc1_ += this.archive_units_killed[UnitType.ENEMY_BERZERK];
         _loc1_ += this.archive_units_killed[UnitType.ENEMY_CATAPULT];
         _loc1_ += this.archive_units_killed[UnitType.ENEMY_HORSE_KNIGHT];
         _loc1_ += this.archive_units_killed[UnitType.ENEMY_KING];
         _loc1_ += this.archive_units_killed[UnitType.ENEMY_KNIGHT];
         _loc1_ += this.archive_units_killed[UnitType.ENEMY_SPEARMAN];
         _loc1_ += this.archive_units_killed[UnitType.ENEMY_SWORDMAN];
         return int(_loc1_ + this.archive_units_killed[UnitType.ENEMY_WIZARD]);
      }
      
      public function Read_Unit_Killed_Archive(param1:int) : int
      {
         var _loc2_:int = 0;
         return int(_loc2_ + this.archive_units_killed[param1]);
      }
      
      public function Read_Enemy_Buildings_Destroyed() : int
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         if(this.survival)
         {
            _loc1_ += this.survival_buildings_destroyed[BuildingType.CAGE];
            _loc1_ += this.survival_buildings_destroyed[BuildingType.TENT];
            _loc1_ += this.survival_buildings_destroyed[BuildingType.WATCHTOWER_RED];
            _loc1_ += this.survival_buildings_destroyed[BuildingType.TOWER_RED];
            _loc1_ += this.survival_buildings_destroyed[BuildingType.FORTRESS_RED];
         }
         else
         {
            _loc1_ += this.story_buildings_destroyed[BuildingType.CAGE];
            _loc1_ += this.story_buildings_destroyed[BuildingType.TENT];
            _loc1_ += this.story_buildings_destroyed[BuildingType.WATCHTOWER_RED];
            _loc1_ += this.story_buildings_destroyed[BuildingType.TOWER_RED];
            _loc1_ += this.story_buildings_destroyed[BuildingType.FORTRESS_RED];
         }
         return _loc1_;
      }
      
      public function Read_Objective() : int
      {
         var _loc1_:int = ObjectiveType.SURVIVAL;
         if(!this.survival)
         {
            _loc1_ = int(this.story_stats[StatType.GAME_OBJECTIVE]);
         }
         return _loc1_;
      }
      
      public function Read_Viewed_Popup(param1:int) : Boolean
      {
         var _loc2_:Boolean = false;
         if(this.survival)
         {
            if(this.survival_viewedPopUps[param1] == 1)
            {
               _loc2_ = true;
            }
         }
         else if(this.story_viewedPopUps[param1] == 1)
         {
            _loc2_ = true;
         }
         return _loc2_;
      }
      
      public function Track_Heal() : void
      {
         ++this.archive_stats[StatType.SPECIAL_HEAL];
      }
      
      public function Track_Charge() : void
      {
         ++this.archive_stats[StatType.SPECIAL_CHARGE];
      }
      
      public function Track_Princess() : void
      {
         ++this.archive_stats[StatType.RESCUED_PRINCESSES];
      }
      
      public function Track_Prisoner() : void
      {
         ++this.archive_stats[StatType.RESCUED_PRISONERS];
      }
      
      public function Read_Heals() : int
      {
         return this.archive_stats[StatType.SPECIAL_HEAL];
      }
      
      public function Read_Charges() : int
      {
         return this.archive_stats[StatType.SPECIAL_CHARGE];
      }
      
      public function Read_Princesses() : int
      {
         return this.archive_stats[StatType.RESCUED_PRINCESSES];
      }
      
      public function Read_Prisoners() : int
      {
         return this.archive_stats[StatType.RESCUED_PRISONERS];
      }
      
      public function Read_Buildings_Now(param1:int) : int
      {
         var _loc2_:int = 0;
         if(this.survival)
         {
            _loc2_ += GlobalVariables.gameProfile.survival_buildings_now[param1];
         }
         else
         {
            _loc2_ += GlobalVariables.gameProfile.story_buildings_now[param1];
         }
         return _loc2_;
      }
      
      public function Read_Building_Destroyed(param1:int) : int
      {
         return this.archive_buildings_destroyed[param1];
      }
      
      public function Read_Achievement(param1:int) : int
      {
         return this.archive_achievements[param1];
      }
      
      public function Read_Upgrade(param1:int) : int
      {
         if(this.survival)
         {
            return GlobalVariables.gameProfile.survival_upgrades[param1];
         }
         return GlobalVariables.gameProfile.story_upgrades[param1];
      }
      
      public function SetObjectiveSwitches(param1:int) : void
      {
         var _loc2_:int = 2;
         var _loc3_:int = 50;
         var _loc4_:int = 300;
         var _loc5_:int = 30;
         if(this.survival)
         {
            trace("[ PROFILE ] Set survival switches");
            this.survival_stats[StatType.SWITCH_BUILD] = 1;
            this.survival_stats[StatType.SWITCH_LIMIT_LEFT] = _loc5_;
            this.survival_stats[StatType.SWITCH_LIMIT_RIGHT] = _loc5_;
            this.survival_stats[StatType.SWITCH_RECRUIT_OFF] = 0;
            this.survival_stats[StatType.SWITCH_RECRUIT_SETTLER_ONLY] = 0;
            this.survival_stats[StatType.SWITCH_SETTLER_REPAIR] = 1;
            this.survival_stats[StatType.SWITCH_SETTLER_GATHERING] = 1;
            this.survival_stats[StatType.SWITCH_SETTLER_HUNTING] = 1;
            this.survival_stats[StatType.SWITCH_WAVES] = 1;
         }
         else
         {
            switch(param1)
            {
               case ObjectiveType.INTRO:
               case ObjectiveType.SELECT_SETTLER:
               case ObjectiveType.MOVE_SETTLER:
                  this.story_stats[StatType.SWITCH_BUILD] = 0;
                  this.story_stats[StatType.SWITCH_LIMIT_LEFT] = _loc2_;
                  this.story_stats[StatType.SWITCH_LIMIT_RIGHT] = _loc2_;
                  this.story_stats[StatType.SWITCH_RECRUIT_OFF] = 1;
                  this.story_stats[StatType.SWITCH_RECRUIT_SETTLER_ONLY] = 0;
                  this.story_stats[StatType.SWITCH_SETTLER_REPAIR] = 0;
                  this.story_stats[StatType.SWITCH_SETTLER_GATHERING] = 0;
                  this.story_stats[StatType.SWITCH_SETTLER_HUNTING] = 0;
                  this.story_stats[StatType.SWITCH_WAVES] = 0;
                  break;
               case ObjectiveType.REPAIR_TOWER:
                  this.story_stats[StatType.SWITCH_BUILD] = 0;
                  this.story_stats[StatType.SWITCH_LIMIT_LEFT] = _loc2_;
                  this.story_stats[StatType.SWITCH_LIMIT_RIGHT] = _loc2_;
                  this.story_stats[StatType.SWITCH_RECRUIT_OFF] = 1;
                  this.story_stats[StatType.SWITCH_RECRUIT_SETTLER_ONLY] = 0;
                  this.story_stats[StatType.SWITCH_SETTLER_REPAIR] = 1;
                  this.story_stats[StatType.SWITCH_SETTLER_GATHERING] = 0;
                  this.story_stats[StatType.SWITCH_SETTLER_HUNTING] = 0;
                  this.story_stats[StatType.SWITCH_WAVES] = 0;
                  break;
               case ObjectiveType.BUILD_HUT:
                  this.story_stats[StatType.SWITCH_BUILD] = 1;
                  this.story_stats[StatType.SWITCH_LIMIT_LEFT] = _loc2_;
                  this.story_stats[StatType.SWITCH_LIMIT_RIGHT] = _loc2_;
                  this.story_stats[StatType.SWITCH_RECRUIT_OFF] = 1;
                  this.story_stats[StatType.SWITCH_RECRUIT_SETTLER_ONLY] = 0;
                  this.story_stats[StatType.SWITCH_SETTLER_REPAIR] = 1;
                  this.story_stats[StatType.SWITCH_SETTLER_GATHERING] = 0;
                  this.story_stats[StatType.SWITCH_SETTLER_HUNTING] = 0;
                  this.story_stats[StatType.SWITCH_WAVES] = 0;
                  break;
               case ObjectiveType.GATHER_5_WOOD:
                  this.story_stats[StatType.SWITCH_BUILD] = 1;
                  this.story_stats[StatType.SWITCH_LIMIT_LEFT] = _loc2_;
                  this.story_stats[StatType.SWITCH_LIMIT_RIGHT] = _loc2_;
                  this.story_stats[StatType.SWITCH_RECRUIT_OFF] = 1;
                  this.story_stats[StatType.SWITCH_RECRUIT_SETTLER_ONLY] = 0;
                  this.story_stats[StatType.SWITCH_SETTLER_REPAIR] = 1;
                  this.story_stats[StatType.SWITCH_SETTLER_GATHERING] = 1;
                  this.story_stats[StatType.SWITCH_SETTLER_HUNTING] = 0;
                  this.story_stats[StatType.SWITCH_WAVES] = 0;
                  break;
               case ObjectiveType.RECRUIT_5_SETTLERS:
                  this.story_stats[StatType.SWITCH_BUILD] = 1;
                  this.story_stats[StatType.SWITCH_LIMIT_LEFT] = _loc2_;
                  this.story_stats[StatType.SWITCH_LIMIT_RIGHT] = _loc2_;
                  this.story_stats[StatType.SWITCH_RECRUIT_OFF] = 0;
                  this.story_stats[StatType.SWITCH_RECRUIT_SETTLER_ONLY] = 1;
                  this.story_stats[StatType.SWITCH_SETTLER_REPAIR] = 1;
                  this.story_stats[StatType.SWITCH_SETTLER_GATHERING] = 1;
                  this.story_stats[StatType.SWITCH_SETTLER_HUNTING] = 0;
                  this.story_stats[StatType.SWITCH_WAVES] = 0;
                  break;
               case ObjectiveType.GATHER_25_FOOD:
                  this.story_stats[StatType.SWITCH_BUILD] = 1;
                  this.story_stats[StatType.SWITCH_LIMIT_LEFT] = _loc2_;
                  this.story_stats[StatType.SWITCH_LIMIT_RIGHT] = _loc2_;
                  this.story_stats[StatType.SWITCH_RECRUIT_OFF] = 0;
                  this.story_stats[StatType.SWITCH_RECRUIT_SETTLER_ONLY] = 0;
                  this.story_stats[StatType.SWITCH_SETTLER_REPAIR] = 1;
                  this.story_stats[StatType.SWITCH_SETTLER_GATHERING] = 1;
                  this.story_stats[StatType.SWITCH_SETTLER_HUNTING] = 1;
                  this.story_stats[StatType.SWITCH_WAVES] = 0;
                  break;
               case ObjectiveType.SLAY_3_DARK:
               case ObjectiveType.BUILD_BARRACK:
                  this.story_stats[StatType.SWITCH_BUILD] = 1;
                  this.story_stats[StatType.SWITCH_LIMIT_LEFT] = _loc3_;
                  this.story_stats[StatType.SWITCH_LIMIT_RIGHT] = _loc2_;
                  this.story_stats[StatType.SWITCH_RECRUIT_OFF] = 0;
                  this.story_stats[StatType.SWITCH_RECRUIT_SETTLER_ONLY] = 0;
                  this.story_stats[StatType.SWITCH_SETTLER_REPAIR] = 1;
                  this.story_stats[StatType.SWITCH_SETTLER_GATHERING] = 1;
                  this.story_stats[StatType.SWITCH_SETTLER_HUNTING] = 1;
                  this.story_stats[StatType.SWITCH_WAVES] = 0;
                  break;
               case ObjectiveType.SLAY_3_ENEMY_TROOPS:
                  this.story_stats[StatType.SWITCH_BUILD] = 1;
                  this.story_stats[StatType.SWITCH_LIMIT_LEFT] = _loc3_;
                  this.story_stats[StatType.SWITCH_LIMIT_RIGHT] = _loc2_;
                  this.story_stats[StatType.SWITCH_RECRUIT_OFF] = 0;
                  this.story_stats[StatType.SWITCH_RECRUIT_SETTLER_ONLY] = 0;
                  this.story_stats[StatType.SWITCH_SETTLER_REPAIR] = 1;
                  this.story_stats[StatType.SWITCH_SETTLER_GATHERING] = 1;
                  this.story_stats[StatType.SWITCH_SETTLER_HUNTING] = 1;
                  this.story_stats[StatType.SWITCH_WAVES] = 1;
                  break;
               case ObjectiveType.UNLIMITED_MODE:
                  this.story_stats[StatType.SWITCH_BUILD] = 1;
                  this.story_stats[StatType.SWITCH_LIMIT_LEFT] = _loc4_;
                  this.story_stats[StatType.SWITCH_LIMIT_RIGHT] = _loc4_;
                  this.story_stats[StatType.SWITCH_RECRUIT_OFF] = 0;
                  this.story_stats[StatType.SWITCH_RECRUIT_SETTLER_ONLY] = 0;
                  this.story_stats[StatType.SWITCH_SETTLER_REPAIR] = 1;
                  this.story_stats[StatType.SWITCH_SETTLER_GATHERING] = 1;
                  this.story_stats[StatType.SWITCH_SETTLER_HUNTING] = 1;
                  this.story_stats[StatType.SWITCH_WAVES] = 1;
                  break;
               default:
                  this.story_stats[StatType.SWITCH_BUILD] = 1;
                  this.story_stats[StatType.SWITCH_LIMIT_LEFT] = _loc3_;
                  this.story_stats[StatType.SWITCH_LIMIT_RIGHT] = _loc3_;
                  this.story_stats[StatType.SWITCH_RECRUIT_OFF] = 0;
                  this.story_stats[StatType.SWITCH_RECRUIT_SETTLER_ONLY] = 0;
                  this.story_stats[StatType.SWITCH_SETTLER_REPAIR] = 1;
                  this.story_stats[StatType.SWITCH_SETTLER_GATHERING] = 1;
                  this.story_stats[StatType.SWITCH_SETTLER_HUNTING] = 1;
                  this.story_stats[StatType.SWITCH_WAVES] = 1;
            }
         }
      }
      
      public function IsUnitLocked(param1:int) : Boolean
      {
         var _loc3_:Array = null;
         var _loc2_:Boolean = false;
         if(this.survival)
         {
            _loc3_ = this.survival_buildings_now;
         }
         else
         {
            _loc3_ = this.story_buildings_now;
         }
         if(param1 == UnitType.PLAYER_ARCHER && _loc3_[BuildingType.ARCHERY] < 1)
         {
            _loc2_ = true;
         }
         if((param1 == UnitType.PLAYER_SWORDMAN || param1 == UnitType.PLAYER_HORSE_SWORDMAN) && _loc3_[BuildingType.BARRACK] < 1)
         {
            _loc2_ = true;
         }
         if((param1 == UnitType.PLAYER_KNIGHT || param1 == UnitType.PLAYER_HORSE_KNIGHT) && _loc3_[BuildingType.FORTRESS_BLUE] < 1)
         {
            _loc2_ = true;
         }
         if(param1 == UnitType.PLAYER_CATAPULT && (_loc3_[BuildingType.FORTRESS_BLUE] < 1 || _loc3_[BuildingType.BLACKSMITH] < 1))
         {
            _loc2_ = true;
         }
         return _loc2_;
      }
      
      public function IsBuildingLocked(param1:int) : Boolean
      {
         var _loc3_:Array = null;
         var _loc2_:Boolean = false;
         if(this.survival)
         {
            _loc3_ = this.survival_buildings_now;
         }
         else
         {
            _loc3_ = this.story_buildings_now;
         }
         if(param1 != BuildingType.HUT && _loc3_[BuildingType.HUT] < 1)
         {
            _loc2_ = true;
         }
         if((param1 == BuildingType.TOWER_BLUE || param1 == BuildingType.WATCHTOWER_BLUE) && _loc3_[BuildingType.ARCHERY] < 1)
         {
            _loc2_ = true;
         }
         if((param1 == BuildingType.BLACKSMITH || param1 == BuildingType.MAGETOWER) && (_loc3_[BuildingType.ARCHERY] < 1 && _loc3_[BuildingType.BARRACK] < 1))
         {
            _loc2_ = true;
         }
         if(param1 == BuildingType.FORTRESS_BLUE && (_loc3_[BuildingType.ARCHERY] < 1 || _loc3_[BuildingType.BARRACK] < 1))
         {
            _loc2_ = true;
         }
         return _loc2_;
      }
      
      private function resetStoryArrays() : void
      {
         trace(" reset story arrays ");
         this.story_stats = new Array(StatType.TOTAL);
         this.fill(this.story_stats);
         this.story_upgrades = new Array(UpgradeType.TOTAL);
         this.fill(this.story_upgrades);
         this.story_ressources_now = new Array(SessionRessourceType.TOTAL);
         this.fill(this.story_ressources_now);
         this.story_ressources_spent = new Array(SessionRessourceType.TOTAL);
         this.fill(this.story_ressources_spent);
         this.story_ressources_gained = new Array(SessionRessourceType.TOTAL);
         this.fill(this.story_ressources_gained);
         this.story_viewedPopUps = new Array(PopupType.TOTAL);
         this.fill(this.story_viewedPopUps);
         this.story_units_now = new Array(UnitType.TOTAL);
         this.fill(this.story_units_now);
         this.story_units_recruited = new Array(UnitType.TOTAL);
         this.fill(this.story_units_recruited);
         this.story_units_kills = new Array(UnitType.TOTAL);
         this.fill(this.story_units_kills);
         this.story_units_killed = new Array(UnitType.TOTAL);
         this.fill(this.story_units_killed);
         this.story_units_lost = new Array(UnitType.TOTAL);
         this.fill(this.story_units_lost);
         this.story_buildings_now = new Array(BuildingType.TOTAL);
         this.fill(this.story_buildings_now);
         this.story_buildings_built = new Array(BuildingType.TOTAL);
         this.fill(this.story_buildings_built);
         this.story_buildings_destroyed = new Array(BuildingType.TOTAL);
         this.fill(this.story_buildings_destroyed);
      }
      
      private function resetSurvivalArrays() : void
      {
         trace(" reset survival arrays ");
         this.survival_stats = new Array(StatType.TOTAL);
         this.fill(this.survival_stats);
         this.survival_upgrades = new Array(UpgradeType.TOTAL);
         this.fill(this.survival_upgrades);
         this.survival_ressources_now = new Array(SessionRessourceType.TOTAL);
         this.fill(this.survival_ressources_now);
         this.survival_ressources_spent = new Array(SessionRessourceType.TOTAL);
         this.fill(this.survival_ressources_spent);
         this.survival_ressources_gained = new Array(SessionRessourceType.TOTAL);
         this.fill(this.survival_ressources_gained);
         this.survival_viewedPopUps = new Array(PopupType.TOTAL);
         this.fill(this.survival_viewedPopUps);
         this.survival_units_now = new Array(UnitType.TOTAL);
         this.fill(this.survival_units_now);
         this.survival_units_recruited = new Array(UnitType.TOTAL);
         this.fill(this.survival_units_recruited);
         this.survival_units_kills = new Array(UnitType.TOTAL);
         this.fill(this.survival_units_kills);
         this.survival_units_killed = new Array(UnitType.TOTAL);
         this.fill(this.survival_units_killed);
         this.survival_units_lost = new Array(UnitType.TOTAL);
         this.fill(this.survival_units_lost);
         this.survival_buildings_now = new Array(BuildingType.TOTAL);
         this.fill(this.survival_buildings_now);
         this.survival_buildings_built = new Array(BuildingType.TOTAL);
         this.fill(this.survival_buildings_built);
         this.survival_buildings_destroyed = new Array(BuildingType.TOTAL);
         this.fill(this.survival_buildings_destroyed);
      }
      
      private function resetProfileArrays() : void
      {
         trace("[ PROFILE ] RESETTING PROFILE ARRAYS");
         this.profileData = new Array(ProfileDataType.TOTAL);
         this.fill(this.profileData);
         this.profileData[ProfileDataType.GAME_NAME] = "New Profile";
         this.profileData[ProfileDataType.OPTION_VOLUME_FX] = 100;
         this.profileData[ProfileDataType.OPTION_VOLUME_MUSIC] = 100;
         this.archive_stats = new Array(StatType.TOTAL);
         this.fill(this.archive_stats);
         this.archive_ressources_spent = new Array(SessionRessourceType.TOTAL);
         this.fill(this.archive_ressources_spent);
         this.archive_ressources_gained = new Array(SessionRessourceType.TOTAL);
         this.fill(this.archive_ressources_gained);
         this.archive_units_recruited = new Array(UnitType.TOTAL);
         this.fill(this.archive_units_recruited);
         this.archive_units_kills = new Array(UnitType.TOTAL);
         this.fill(this.archive_units_kills);
         this.archive_units_killed = new Array(UnitType.TOTAL);
         this.fill(this.archive_units_killed);
         this.archive_units_lost = new Array(UnitType.TOTAL);
         this.fill(this.archive_units_lost);
         this.archive_buildings_built = new Array(BuildingType.TOTAL);
         this.fill(this.archive_buildings_built);
         this.archive_buildings_destroyed = new Array(BuildingType.TOTAL);
         this.fill(this.archive_buildings_destroyed);
         this.archive_achievements = new Array(AchievementsType.TOTAL);
         this.fill(this.archive_achievements);
      }
      
      private function gS(param1:Array) : String
      {
         var _loc3_:int = 0;
         var _loc2_:String = "";
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            if(_loc3_ != 0)
            {
               _loc2_ += ",";
            }
            _loc2_ += param1[_loc3_];
            _loc3_++;
         }
         return _loc2_;
      }
      
      private function fill(param1:Array) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            param1[_loc2_] = new int(0);
            _loc2_++;
         }
      }
   }
}

