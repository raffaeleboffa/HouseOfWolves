package net.Louissi.Frey.screens
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.ui.Keyboard;
   import flash.utils.getTimer;
   import net.Louissi.Frey.achievements.Achievements;
   import net.Louissi.Frey.dataType.BuildingType;
   import net.Louissi.Frey.dataType.Faction;
   import net.Louissi.Frey.dataType.GameDifficulty;
   import net.Louissi.Frey.dataType.GameStatus;
   import net.Louissi.Frey.dataType.ObjectiveType;
   import net.Louissi.Frey.dataType.PopupType;
   import net.Louissi.Frey.dataType.ProfileDataType;
   import net.Louissi.Frey.dataType.SessionRessourceType;
   import net.Louissi.Frey.dataType.StatType;
   import net.Louissi.Frey.dataType.UnitType;
   import net.Louissi.Frey.dataType.UpgradeType;
   import net.Louissi.Frey.game.Control;
   import net.Louissi.Frey.game.Waves;
   import net.Louissi.Frey.game.actors.Building;
   import net.Louissi.Frey.game.actors.Ressource;
   import net.Louissi.Frey.game.actors.Unit;
   import net.Louissi.Frey.game.actors.base.Actor;
   import net.Louissi.Frey.game.actors.base.IActor;
   import net.Louissi.Frey.game.hud.Hud;
   import net.Louissi.Frey.game.level.Ground;
   import net.Louissi.Frey.game.level.Pan;
   import net.Louissi.Frey.game.level.World;
   import net.Louissi.Frey.global.Analytics;
   import net.Louissi.Frey.global.GlobalVariables;
   import net.Louissi.Frey.global.MusicBox;
   import net.Louissi.Frey.global.Ressources;
   import net.Louissi.Frey.profile.SaveManager;
   import net.louissi.GameEngine.Global.GlobalVars;
   import net.louissi.GameEngine.Interfaces.IScreen;
   import net.louissi.GameEngine.Screens.Screen;
   import net.louissi.GameEngine.Utils.MathUtils;
   
   public class GameScreen extends Screen implements IScreen
   {
      
      private var ground:Ground;
      
      private var pan1:Pan;
      
      private var pan2:Pan;
      
      private var pan3:Pan;
      
      private var bg:Sprite;
      
      private var gameDisplay:MovieClip;
      
      public var layer_actors:Sprite;
      
      public var fov:Sprite;
      
      private var needActorSort:Boolean;
      
      public var actorsMain:Array;
      
      public var actorsUnits:Array;
      
      public var actorsOnStage:Array;
      
      public var actorsAll:Array;
      
      public var actorsRessources:Array;
      
      public var actorsBuildings:Array;
      
      public var nextActorId:int;
      
      public var cameraX:Number;
      
      public var cameraXWanted:Number;
      
      public var cameraXVector:Number;
      
      public var cameraY:Number;
      
      public var cameraYVector:Number;
      
      public var focusedUnit:Unit;
      
      private var codeTXT:TextField;
      
      public var world:World;
      
      public var control:Control;
      
      public var hud:Hud;
      
      private var ticker:Number;
      
      private var timeTicker:Number;
      
      private var achievementChecktimer:Number;
      
      public var md:Boolean = false;
      
      public var md_just:Boolean = false;
      
      public var md_time:Number = 0;
      
      private var selectingSquare:Boolean;
      
      private var viewport:Bitmap;
      
      private var viewportData:BitmapData;
      
      private var needToSort:Boolean;
      
      private var kSpace:Boolean;
      
      private var kRight:Boolean;
      
      private var kLeft:Boolean;
      
      private var renderId:int = 0;
      
      private var controlGroups:Array;
      
      public var waves:Waves;
      
      public function GameScreen()
      {
         super();
      }
      
      public function init() : void
      {
         loadSWF(Ressources.GAMESCREEN_SWF,Ressources.GAMESCREEN_PATH,this.screenLoaded);
      }
      
      private function screenLoaded() : void
      {
         GlobalVariables.assets_game = content;
         GlobalVars.stage.frameRate = 60;
         this.addEventListener(MouseEvent.RIGHT_CLICK,this.rightClick);
         MusicBox.getInstance().PlayPeacefull();
         this.initGame();
      }
      
      private function initGame() : void
      {
         Analytics.trackPlay();
         trace("[ GAMESCREEN ] INITING GAME");
         this.ticker = 0;
         this.achievementChecktimer = 0;
         this.selectingSquare = false;
         this.md_time = 0;
         this.needToSort = false;
         this.kSpace = false;
         this.timeTicker = 0;
         this.cameraXVector = 0;
         this.cameraYVector = 0;
         this.cameraY = GlobalVariables.gameProfile.Read_Stat(StatType.CAM_Y);
         this.cameraX = GlobalVariables.gameProfile.Read_Stat(StatType.CAM_X);
         this.cameraXWanted = this.cameraX;
         this.control = new Control(this);
         this.world = new World(this);
         GlobalVariables.world = this.world;
         this.hud = new Hud(this);
         this.bg = new (GlobalVariables.assets_sprites.loaderInfo.applicationDomain.getDefinition("bg") as Class)() as Sprite;
         this.bg.cacheAsBitmap = true;
         this.bg.mouseEnabled = false;
         this.bg.mouseChildren = false;
         this.pan1 = new Pan("forest1",0.6);
         this.pan2 = new Pan("forest2",0.75);
         this.pan3 = new Pan("forest3",0.9);
         this.ground = new Ground();
         this.nextActorId = GlobalVariables.gameProfile.Read_Stat(StatType.NEXT_ID);
         this.layer_actors = new Sprite();
         this.fov = new Sprite();
         this.actorsUnits = new Array();
         this.actorsRessources = new Array();
         this.actorsAll = new Array();
         this.actorsMain = new Array();
         this.actorsOnStage = new Array();
         this.actorsBuildings = new Array();
         this.waves = new Waves(this,GlobalVariables.gameProfile.survival);
         addChild(this.bg);
         addChild(this.pan3);
         addChild(this.pan2);
         addChild(this.pan1);
         this.gameDisplay = new MovieClip();
         this.gameDisplay.y = GlobalVars.stageHeight;
         this.gameDisplay.addChild(this.ground);
         addChild(this.gameDisplay);
         this.gameDisplay.addChild(this.layer_actors);
         this.gameDisplay.addChild(this.fov);
         this.gameDisplay.addChild(this.world.debugDisplay);
         this.gameDisplay.addChild(this.control.display);
         addChild(this.hud.visual);
         if(GlobalVariables.gameProfile.survival)
         {
            trace("[ GAMESCREEN ] CREATING SURVIVAL UNITS");
            this.CreateUnit(0,UnitType.PLAYER_SETTLER,Faction.PLAYER,-75,0,50);
            this.CreateUnit(0,UnitType.PLAYER_SETTLER,Faction.PLAYER,-25,0,50);
            this.CreateUnit(0,UnitType.PLAYER_SETTLER,Faction.PLAYER,25,0,50);
            this.CreateUnit(0,UnitType.PLAYER_SETTLER,Faction.PLAYER,75,0,50);
            this.CreateBuilding(0,BuildingType.WATCHTOWER_BLUE,Faction.PLAYER,400,0,0,true,-1,[Building.UNIT_ARCHER]);
            this.CreateBuilding(0,BuildingType.WATCHTOWER_BLUE,Faction.PLAYER,-400,0,0,true,-1,[Building.UNIT_ARCHER]);
            this.CreateBuilding(0,BuildingType.FORTRESS_BLUE,Faction.PLAYER,0,0,0,true,-1,[Building.UNIT_ARCHER,Building.UNIT_ARCHER,Building.UNIT_ARCHER]);
            this.LoadObjective(ObjectiveType.SURVIVAL,false);
            trace("[ GAMESCREEN ] TEST VARS:");
            trace("World limits: (" + this.world.viewMin + "," + this.world.viewMax + ")");
         }
         else if(GlobalVariables.gameProfile.Read_Timer() == 0)
         {
            trace("[ GAMESCREEN ] CREATING STATING UNITS");
            this.CreateUnit(0,UnitType.PLAYER_SETTLER,Faction.PLAYER,0,0,50);
            this.CreateBuilding(0,BuildingType.WATCHTOWER_BLUE,Faction.PLAYER,120,0,0,true,450,[Building.UNIT_ARCHER]);
            this.LoadObjective(GlobalVariables.gameProfile.Read_Objective(),false);
            GlobalVariables.gameProfile.Track_TimerAdd(1);
            GlobalVariables.gameProfile.SaveGame(this);
         }
         else
         {
            trace("[ GAMESCREEN ] LOADING A SCENE");
            GlobalVariables.gameProfile.LoadScene(this);
            this.SortActors();
            this.LoadObjective(GlobalVariables.gameProfile.Read_Objective(),true);
         }
         this.world.CheckSectorsAll();
         this.world.UpdateFOVs();
         this.ground.DrawAll();
         this.hud.UpdateRessources();
         this.codeTXT = new TextField();
         this.codeTXT.width = 200;
         this.codeTXT.selectable = false;
         this.codeTXT.height = 50;
         this.codeTXT.textColor = 16777215;
         this.codeTXT.filters = [new GlowFilter(0,1,1.3,1.3,10,1)];
         isLoaded = true;
      }
      
      public function LoadRessource(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int, param7:Boolean, param8:int, param9:int) : void
      {
         var _loc10_:Array = null;
         if(param8 != 0)
         {
            _loc10_ = [1,param8];
         }
         else
         {
            _loc10_ = [1,param9];
         }
         var _loc11_:Ressource = this.CreateRessource(param1,param2,param4,param5,param3,_loc10_);
         if(param7 == true)
         {
            _loc11_.StartDecay(param6);
         }
      }
      
      public function LoadUnitStep2(param1:int, param2:int, param3:int, param4:int, param5:int, param6:Boolean, param7:int, param8:int, param9:int, param10:int, param11:int, param12:int, param13:int, param14:int, param15:int, param16:int, param17:int, param18:int, param19:int, param20:int) : void
      {
         var _loc21_:Building = null;
         var _loc22_:Building = null;
         var _loc23_:Ressource = null;
         var _loc24_:Unit = null;
         var _loc25_:Array = null;
         if(param19 != 0)
         {
            _loc21_ = this.GetActorById(param19) as Building;
         }
         if(param18 != 0)
         {
            _loc22_ = this.GetActorById(param18) as Building;
         }
         if(param17 != 0)
         {
            _loc23_ = this.GetActorById(param17) as Ressource;
         }
         if(param16 != 0)
         {
            _loc24_ = this.GetActorById(param16) as Unit;
         }
         if(param2 == UnitType.WILD_CHICKEN || param2 == UnitType.WILD_PIG)
         {
            _loc25_ = [_loc21_];
         }
         else if(param2 == UnitType.WILD_DEER)
         {
            _loc25_ = [param20];
         }
         var _loc26_:Unit = this.GetActorById(param1) as Unit;
         _loc26_.ressourceType = param7;
         _loc26_.isCarrying = param6;
         _loc26_.sectorId = param20;
         _loc26_.farmId = param19;
         _loc26_.state = param4;
         switch(param4)
         {
            case Unit.STATE_ATTACK_BUILDING:
               _loc26_.Order_AttackBuilding(_loc22_);
               break;
            case Unit.STATE_ATTACK_UNIT:
               _loc26_.Order_AttackUnit(_loc24_);
               break;
            case Unit.STATE_BUILD_BUILDING:
               _loc26_.Order_Build(_loc22_);
               break;
            case Unit.STATE_CHOP:
               _loc26_.Order_Gather(_loc23_);
               break;
            case Unit.STATE_IDLE:
            case Unit.STATE_SPECIAL:
               break;
            case Unit.STATE_MOVETO:
               _loc26_.Order_Move(param10,param11,true);
               break;
            case Unit.STATE_RETURN_RESSOURCE:
               _loc26_.Order_Build(_loc22_);
               break;
            case Unit.STATE_WAITFORCARCASS:
               _loc26_.State_WaitForCarcass_Enter();
               break;
            case Unit.STATE_STUNNED:
               _loc26_.State_Stunned_Enter();
         }
      }
      
      public function LoadUnit(param1:int, param2:int, param3:int, param4:int, param5:int, param6:Boolean, param7:int, param8:int, param9:int, param10:int, param11:int, param12:int, param13:int, param14:int, param15:int, param16:int, param17:int, param18:int, param19:int, param20:int, param21:int, param22:int, param23:int) : void
      {
         var _loc24_:Building = null;
         var _loc25_:Building = null;
         var _loc26_:Ressource = null;
         var _loc27_:Unit = null;
         var _loc28_:Array = null;
         if(param2 == UnitType.WILD_CHICKEN || param2 == UnitType.WILD_PIG)
         {
            _loc28_ = [param19];
         }
         else if(param2 == UnitType.WILD_DEER)
         {
            _loc28_ = [param20];
         }
         var _loc29_:Unit = this.CreateUnit(param1,param2,param3,param8,0,param9,_loc28_);
         _loc29_.ressourceType = param7;
         _loc29_.isCarrying = param6;
         _loc29_.sectorId = param20;
         _loc29_.farmId = param19;
         _loc29_.state = param4;
         _loc29_.effect_charge = param22;
         _loc29_.effect_heal = param21;
         _loc29_.effect_stunned = param23;
         _loc29_.SetControlGroup(param5);
      }
      
      public function LoadBuilding(param1:int, param2:int, param3:int, param4:int, param5:Boolean, param6:int, param7:int, param8:int, param9:int, param10:int, param11:Boolean, param12:Boolean, param13:Boolean, param14:int, param15:int, param16:int, param17:int, param18:int) : void
      {
         var _loc19_:Array = [param14,param15,param16];
         var _loc20_:Building = this.CreateBuilding(param1,param2,param3,param6,0,0,!param5,param7,_loc19_);
         _loc20_.sentReinforcments1 = param11;
         _loc20_.sentReinforcments2 = param12;
         _loc20_.sentReinforcments3 = param13;
         _loc20_.animals = param9;
         _loc20_.timerAnimal = param10;
         _loc20_.SetControlGroup(param4);
         if(param17 != 0 || param18 != 0)
         {
            if(_loc20_.goto)
            {
               _loc20_.goto.UpdateCoords(param17,param18);
            }
         }
      }
      
      public function GetActorById(param1:int) : Actor
      {
         var _loc2_:int = 0;
         var _loc3_:Actor = null;
         var _loc4_:Actor = null;
         _loc2_ = 0;
         while(_loc2_ < this.actorsAll.length)
         {
            _loc3_ = this.actorsAll[_loc2_];
            if(_loc3_.id == param1)
            {
               _loc4_ = _loc3_;
               break;
            }
            _loc2_++;
         }
         return _loc4_;
      }
      
      public function CamFocusUnit(param1:Unit) : void
      {
         this.focusedUnit = param1;
         this.cameraXWanted = param1.xPos - GlobalVars.stageWidth / 2;
      }
      
      public function CamToBuilding(param1:Building) : void
      {
         this.cameraXWanted = param1.xPos - GlobalVars.stageWidth / 2;
      }
      
      public function CamTo(param1:int) : void
      {
         this.cameraXWanted = param1 - GlobalVars.stageWidth / 2;
      }
      
      public function CamFocusUnitOff() : void
      {
         this.focusedUnit = null;
      }
      
      public function Done_Select() : void
      {
         this.ObjectiveComplete(ObjectiveType.SELECT_SETTLER);
      }
      
      public function Done_Move() : void
      {
         this.ObjectiveComplete(ObjectiveType.MOVE_SETTLER);
      }
      
      public function Done_Build_Hut() : void
      {
         this.ObjectiveComplete(ObjectiveType.BUILD_HUT);
      }
      
      public function Done_Build_Barrack() : void
      {
         this.ObjectiveComplete(ObjectiveType.BUILD_BARRACK);
      }
      
      public function Done_Build_Blacksmith() : void
      {
         this.ObjectiveComplete(ObjectiveType.BUILD_BLACKSMITH);
      }
      
      public function Done_Build_Castle() : void
      {
         this.ObjectiveComplete(ObjectiveType.BUILD_CASTLE);
      }
      
      public function Saved_Cage() : void
      {
         GlobalVariables.gameProfile.Track_Prisoner();
         if(!GlobalVariables.gameProfile.Read_Viewed_Popup(PopupType.CAGES))
         {
            this.hud.PopUp_Queue(PopupType.CAGES);
         }
      }
      
      public function Saved_Princess() : void
      {
         GlobalVariables.gameProfile.Track_Princess();
         if(!GlobalVariables.gameProfile.Read_Viewed_Popup(PopupType.PRINCESSES))
         {
            this.hud.PopUp_Queue(PopupType.PRINCESSES);
         }
      }
      
      public function ObjectiveComplete(param1:int) : void
      {
         if(GlobalVariables.gameProfile.Read_Objective() == param1)
         {
            this.LoadObjective(param1 + 1);
         }
      }
      
      public function LoadObjective(param1:int, param2:Boolean = false) : void
      {
         GlobalVariables.gameProfile.Track_Objective(param1);
         GlobalVariables.gameProfile.SetObjectiveSwitches(param1);
         this.world.CheckSectorsAll();
         this.hud.Refresh();
         if(param1 < ObjectiveType.UNLIMITED_MODE)
         {
            this.hud.Objective_Display(param1);
            if(param1 != ObjectiveType.MOVE_SETTLER && !param2)
            {
               this.hud.PopUp_Display_FromObjective(param1);
            }
            if(param1 == ObjectiveType.KILL_LORD_VILERECK)
            {
               this.hud.Tutorial_End();
            }
            switch(param1)
            {
               case ObjectiveType.BUILD_HUT:
                  if(GlobalVariables.gameProfile.Read_Buildings_Now(BuildingType.HUT) >= 1)
                  {
                     this.Done_Build_Hut();
                  }
                  break;
               case ObjectiveType.BUILD_BARRACK:
                  if(GlobalVariables.gameProfile.Read_Buildings_Now(BuildingType.BARRACK) >= 1 || GlobalVariables.gameProfile.Read_Buildings_Now(BuildingType.ARCHERY) >= 1)
                  {
                     this.Done_Build_Barrack();
                  }
                  break;
               case ObjectiveType.BUILD_BLACKSMITH:
                  if(GlobalVariables.gameProfile.Read_Buildings_Now(BuildingType.BLACKSMITH) >= 1)
                  {
                     this.Done_Build_Blacksmith();
                  }
                  break;
               case ObjectiveType.BUILD_CASTLE:
                  if(GlobalVariables.gameProfile.Read_Buildings_Now(BuildingType.FORTRESS_BLUE) >= 1 || GlobalVariables.gameProfile.Read_Buildings_Now(BuildingType.MAGETOWER) >= 1)
                  {
                     this.Done_Build_Castle();
                  }
            }
         }
         else
         {
            if(!param2)
            {
               this.hud.PopUp_Display_FromObjective(param1);
            }
            this.hud.Tutorial_End();
            this.hud.Objective_Hide();
         }
      }
      
      public function SetObjectiveSwitchesOld(param1:int) : void
      {
         this.world.CheckSectorsAll();
         this.hud.Refresh();
      }
      
      public function SkipTutorial() : void
      {
         this.LoadObjective(ObjectiveType.KILL_LORD_VILERECK);
         this.hud.Tutorial_End();
         GlobalVariables.gameProfile.Track_Objective(ObjectiveType.KILL_LORD_VILERECK);
      }
      
      public function Killed_Malreck() : void
      {
         this.Win();
      }
      
      public function CreateKingsGuard(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Number = NaN;
         var _loc5_:Unit = null;
         var _loc6_:int = UnitType.ENEMY_KING;
         _loc2_ = 0;
         while(_loc2_ < 1)
         {
            _loc3_ = Math.random() * 50 - 25 + param1;
            _loc4_ = Math.random() * 100;
            _loc5_ = new Unit(this,_loc6_,Faction.ENEMY,_loc3_,0,_loc4_);
            this.actorsUnits.push(_loc5_);
            this.actorsMain.push(_loc5_);
            this.AddActor(_loc5_);
            _loc5_.Order_Move(_loc3_ - 1000,_loc4_,true);
            _loc2_++;
         }
         _loc6_ = UnitType.ENEMY_HORSE_KNIGHT;
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            _loc3_ = Math.random() * 50 - 25 + param1;
            _loc4_ = Math.random() * 100;
            _loc5_ = new Unit(this,_loc6_,Faction.ENEMY,_loc3_,0,_loc4_);
            this.actorsUnits.push(_loc5_);
            this.actorsMain.push(_loc5_);
            this.AddActor(_loc5_);
            _loc5_.Order_Move(_loc3_ - 1000,_loc4_,true);
            _loc2_++;
         }
         MusicBox.getInstance().PlayBoss();
      }
      
      public function CreateSectorUnits(param1:int, param2:int, param3:Array, param4:int = 4) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Number = NaN;
         var _loc9_:Unit = null;
         var _loc10_:int = 0;
         var _loc8_:int = param1 * this.world.sectionWidth;
         _loc5_ = 0;
         while(_loc5_ < param2)
         {
            _loc6_ = _loc8_ + this.world.sectionWidth / 2 + Math.random() * 100 - 50;
            _loc7_ = Math.random() * 60 + 20;
            _loc10_ = int(param3[MathUtils.getRandomInt(0,param3.length - 1)]);
            this.CreateUnit(0,_loc10_,param4,_loc6_,0,_loc7_);
            _loc5_++;
         }
      }
      
      public function CreateUnit(param1:int, param2:int, param3:int, param4:Number, param5:Number, param6:Number, param7:Array = null) : Unit
      {
         var _loc8_:Boolean = false;
         if(param1 != 0)
         {
            _loc8_ = true;
         }
         var _loc9_:Unit = new Unit(this,param2,param3,param4,param5,param6,param7,_loc8_);
         this.AddActor(_loc9_,param1);
         this.actorsMain.push(_loc9_);
         this.actorsUnits.push(_loc9_);
         return _loc9_;
      }
      
      public function CreateBuilding(param1:int, param2:int, param3:int, param4:Number, param5:Number, param6:Number, param7:Boolean = false, param8:int = -1, param9:Array = null) : Building
      {
         var _loc10_:Boolean = false;
         if(param1 != 0)
         {
            _loc10_ = true;
         }
         var _loc11_:Building = new Building(this,param2,param3,param4,param5,param6,param7,param8,param9,_loc10_);
         this.AddActor(_loc11_,param1);
         this.actorsBuildings.push(_loc11_);
         this.actorsMain.push(_loc11_);
         return _loc11_;
      }
      
      public function CreateRessource(param1:int, param2:int, param3:Number, param4:Number, param5:Number, param6:Array = null) : Ressource
      {
         var _loc7_:Ressource = new Ressource(this,param2,param3,param4,param5,param6);
         this.AddActor(_loc7_,param1);
         this.actorsMain.push(_loc7_);
         this.actorsRessources.push(_loc7_);
         return _loc7_;
      }
      
      public function render(param1:Number) : void
      {
         param1 = Math.min(1 / 30,param1);
         MusicBox.getInstance().Render(param1);
         var _loc2_:Number = getTimer();
         var _loc3_:Number = 0;
         if(!this.hud.inPopup)
         {
            if(mouseY > 110 && mouseY < 350)
            {
               if(mouseX < 75)
               {
                  _loc3_ = -1;
                  this.focusedUnit = null;
               }
               else if(mouseX > 800 - 75)
               {
                  _loc3_ = 1;
                  this.focusedUnit = null;
               }
            }
            if(this.kLeft)
            {
               _loc3_ = -1;
               this.focusedUnit = null;
            }
            else if(this.kRight)
            {
               _loc3_ = 1;
               this.focusedUnit = null;
            }
         }
         var _loc4_:Number = this.world.GetGroundElevation(this.cameraX + GlobalVars.stageWidth / 2) / 2 + 25 - this.cameraY;
         this.cameraXWanted += _loc3_ * param1 * 1200;
         if(!this.hud.inPopup)
         {
            if(this.focusedUnit != null)
            {
               this.cameraXWanted = this.focusedUnit.xPos - GlobalVars.stageWidth / 2;
            }
         }
         if(this.cameraXWanted < this.world.viewMin)
         {
            this.cameraXWanted = this.world.viewMin;
         }
         else if(this.cameraXWanted > this.world.viewMax)
         {
            this.cameraXWanted = this.world.viewMax;
         }
         this.cameraXVector += (this.cameraXWanted - this.cameraX) * param1 * 150;
         this.cameraXVector /= 1 + 30 * param1;
         this.cameraYVector += _loc4_ * param1;
         this.cameraYVector /= 1 + 10 * param1;
         this.cameraY += this.cameraYVector * param1 * 15;
         this.cameraX += param1 * this.cameraXVector;
         this.gameDisplay.x = Math.round(-this.cameraX);
         this.gameDisplay.y = Math.round(this.cameraY) + GlobalVars.stageHeight / 2;
         this.fov.y = -Math.round(this.cameraY) + GlobalVars.stageHeight / 2;
         this.pan1.SetCam(this.cameraX,this.cameraY);
         this.pan2.SetCam(this.cameraX,this.cameraY);
         this.pan3.SetCam(this.cameraX,this.cameraY);
         this.ground.SetCam(this.cameraX,this.cameraY);
         if(this.kSpace)
         {
            param1 *= 2;
         }
         this.world.Render(param1);
         if(!this.hud.inPopup)
         {
            this.achievementChecktimer += param1;
            if(this.achievementChecktimer >= 2)
            {
               this.achievementChecktimer = 0;
               Achievements.GetInstance().CheckAchievements();
            }
            this.timeTicker += param1;
            if(this.timeTicker >= 1)
            {
               --this.timeTicker;
               GlobalVariables.gameProfile.Track_TimerAdd(1);
               trace(" PLAYER STUFF: " + GlobalVariables.gameProfile.Read_PlayerStuff());
               trace(" UNITS NOW: " + GlobalVariables.gameProfile.story_units_now.toString());
               if(GlobalVariables.gameProfile.Read_PlayerStuff() == 0)
               {
                  this.Lost();
                  return;
               }
            }
            this.waves.Render(param1);
            this.control.Render(param1);
            this.RenderActors(param1);
            this.hud.Render(param1);
            if(this.md && !this.selectingSquare && !this.hud.over)
            {
               if(getTimer() - this.md_time > 50)
               {
                  this.selectingSquare = true;
               }
            }
         }
      }
      
      public function AddActor(param1:Actor, param2:int = 0) : void
      {
         this.actorsAll.push(param1);
         if(param2 == 0)
         {
            param1.AssignId(this.nextActorId);
            ++this.nextActorId;
         }
         else
         {
            param1.AssignId(param2);
         }
      }
      
      public function SortActors() : void
      {
         this.actorsUnits.sortOn("xPos",Array.NUMERIC);
         this.actorsMain.sortOn("xPos",Array.NUMERIC);
         this.actorsOnStage.sortOn("depth",Array.NUMERIC);
      }
      
      public function UpdateDisplayDepth(param1:Number) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Actor = null;
         var _loc4_:Vector.<Actor> = null;
         this.ticker += param1;
         if(this.ticker >= 0.1)
         {
            this.SortActors();
            this.ticker = 0;
            this.needToSort = false;
            _loc4_ = new Vector.<Actor>();
            _loc2_ = 0;
            while(_loc2_ < this.actorsOnStage.length)
            {
               _loc3_ = this.actorsOnStage[_loc2_];
               this.layer_actors.setChildIndex(_loc3_.display,_loc2_);
               _loc2_++;
            }
         }
      }
      
      public function UpdateUnitsAfterUpgrade() : void
      {
         var _loc1_:Unit = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.actorsUnits.length)
         {
            _loc1_ = this.actorsUnits[_loc2_];
            _loc1_.UpdateStats();
            _loc2_++;
         }
      }
      
      public function GetUnitBonusDamage(param1:int) : int
      {
         var _loc2_:int = 0;
         if(param1 == UnitType.PLAYER_SPEARMAN)
         {
            if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.SPEAR_1) == 1)
            {
               _loc2_ += GlobalVariables.stats_upgrades[UpgradeType.SPEAR_1][2];
            }
            if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.SPEAR_2) == 1)
            {
               _loc2_ += GlobalVariables.stats_upgrades[UpgradeType.SPEAR_2][2];
            }
         }
         if(param1 == UnitType.PLAYER_ARCHER || param1 == UnitType.PLAYER_SETTLER)
         {
            if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.ARROW_1) == 1)
            {
               _loc2_ += GlobalVariables.stats_upgrades[UpgradeType.ARROW_1][2];
            }
            if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.ARROW_2) == 1)
            {
               _loc2_ += GlobalVariables.stats_upgrades[UpgradeType.ARROW_2][2];
            }
         }
         if(param1 == UnitType.PLAYER_SWORDMAN || param1 == UnitType.PLAYER_HORSE_SWORDMAN || param1 == UnitType.PLAYER_KNIGHT || param1 == UnitType.PLAYER_HORSE_KNIGHT)
         {
            if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.SWORD_1) == 1)
            {
               _loc2_ += GlobalVariables.stats_upgrades[UpgradeType.SWORD_1][2];
            }
            if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.SWORD_2) == 1)
            {
               _loc2_ += GlobalVariables.stats_upgrades[UpgradeType.SWORD_2][2];
            }
         }
         return _loc2_;
      }
      
      public function RenderActors(param1:Number) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Actor = null;
         var _loc5_:Unit = null;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc11_:Unit = null;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc16_:int = 0;
         var _loc4_:Vector.<Actor> = new Vector.<Actor>();
         var _loc9_:Number = 10;
         var _loc10_:int = 6;
         var _loc12_:Number = 100;
         var _loc15_:Number = 0;
         _loc16_ = 0;
         while(_loc16_ < this.actorsUnits.length)
         {
            _loc5_ = this.actorsUnits[_loc16_];
            if(_loc5_.hp > 0)
            {
               _loc2_ = 1;
               while(_loc2_ < _loc10_)
               {
                  if(_loc16_ + _loc2_ < this.actorsUnits.length)
                  {
                     _loc11_ = this.actorsUnits[_loc16_ + _loc2_];
                     _loc6_ = _loc5_.xPos - _loc11_.xPos;
                     _loc7_ = _loc5_.zPos - _loc11_.zPos;
                     if(_loc11_.hp > 0)
                     {
                        if(Math.abs(_loc6_) <= _loc5_.size + _loc11_.size && Math.abs(_loc7_) <= _loc5_.size + _loc11_.size)
                        {
                           _loc8_ = _loc6_ * _loc6_ + _loc7_ * _loc7_;
                           if(_loc8_ == 0)
                           {
                              _loc8_ = 0.1;
                           }
                           if(_loc8_ < (_loc5_.size + _loc11_.size) * (_loc5_.size + _loc11_.size))
                           {
                              _loc15_ = 1 - _loc8_ / ((_loc5_.size + _loc11_.size) * (_loc5_.size + _loc11_.size));
                              _loc13_ = _loc6_ / _loc8_ * _loc15_ * _loc12_;
                              _loc14_ = _loc7_ / _loc8_ * _loc15_ * _loc12_;
                              _loc5_.vx += _loc13_;
                              _loc5_.vz += _loc14_;
                           }
                        }
                     }
                  }
                  if(_loc16_ - _loc2_ >= 0)
                  {
                     _loc11_ = this.actorsUnits[_loc16_ - _loc2_];
                     _loc6_ = _loc5_.xPos - _loc11_.xPos;
                     _loc7_ = _loc5_.zPos - _loc11_.zPos;
                     if(_loc11_.hp > 0)
                     {
                        if(Math.abs(_loc6_) <= _loc5_.size + _loc11_.size && Math.abs(_loc7_) <= _loc5_.size + _loc11_.size)
                        {
                           _loc8_ = _loc6_ * _loc6_ + _loc7_ * _loc7_;
                           if(_loc8_ == 0)
                           {
                              _loc8_ = 0.001;
                           }
                           if(_loc8_ < (_loc5_.size + _loc11_.size) * (_loc5_.size + _loc11_.size))
                           {
                              _loc15_ = 1 - _loc8_ / ((_loc5_.size + _loc11_.size) * (_loc5_.size + _loc11_.size));
                              _loc13_ = _loc6_ / _loc8_ * _loc15_ * _loc12_;
                              _loc14_ = _loc7_ / _loc8_ * _loc15_ * _loc12_;
                              _loc5_.vx += _loc13_;
                              _loc5_.vz += _loc14_;
                           }
                        }
                     }
                  }
                  _loc2_++;
               }
            }
            _loc16_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.actorsAll.length)
         {
            _loc3_ = this.actorsAll[_loc2_];
            if(_loc3_.alive)
            {
               if(_loc3_.onStage)
               {
                  _loc3_.UpdateDisplay();
                  IActor(_loc3_).Render(param1);
               }
               else if(this.renderId == 1 && _loc3_.xPos < this.cameraX)
               {
                  _loc3_.UpdateDisplay();
                  IActor(_loc3_).Render(param1 * 2);
               }
               else
               {
                  _loc3_.UpdateDisplay();
                  IActor(_loc3_).Render(param1 * 2);
               }
            }
            else
            {
               _loc4_.push(_loc3_);
            }
            _loc2_++;
         }
         if(this.renderId == 0)
         {
            this.renderId = 1;
         }
         else if(this.renderId == 1)
         {
            this.renderId = 0;
         }
         _loc2_ = 0;
         while(_loc2_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc2_];
            this.RemoveActor(_loc3_);
            _loc2_++;
         }
         _loc4_ = null;
         this.UpdateDisplayDepth(param1);
      }
      
      public function RemoveActor(param1:Actor) : void
      {
         if(param1.onStage)
         {
            this.RemoveFromStage(param1);
         }
         if(this.actorsUnits.indexOf(param1) != -1)
         {
            this.actorsUnits.splice(this.actorsUnits.indexOf(param1),1);
         }
         if(this.actorsRessources.indexOf(param1) != -1)
         {
            this.actorsRessources.splice(this.actorsRessources.indexOf(param1),1);
         }
         if(this.actorsMain.indexOf(param1) != -1)
         {
            this.actorsMain.splice(this.actorsMain.indexOf(param1),1);
         }
         if(this.actorsBuildings.indexOf(param1) != -1)
         {
            this.actorsBuildings.splice(this.actorsBuildings.indexOf(param1),1);
         }
         if(this.actorsAll.indexOf(param1) != -1)
         {
            this.actorsAll.splice(this.actorsAll.indexOf(param1),1);
         }
         IActor(param1).Destroy();
      }
      
      public function AddToStage(param1:Actor) : void
      {
         this.layer_actors.addChild(param1.display);
         this.actorsOnStage.push(param1);
         this.needToSort = true;
      }
      
      public function RemoveFromStage(param1:Actor) : void
      {
         this.actorsOnStage.splice(this.actorsOnStage.indexOf(param1),1);
         this.layer_actors.removeChild(param1.display);
      }
      
      public function keyPress(param1:Boolean, param2:int) : void
      {
         if(param2 == Keyboard.SPACE)
         {
            this.kSpace = param1;
         }
         if(param2 == Keyboard.RIGHT)
         {
            this.kRight = param1;
         }
         if(param2 == Keyboard.LEFT)
         {
            this.kLeft = param1;
         }
         if(param2 == Keyboard.M)
         {
            if(!param1)
            {
               GlobalVariables.gameProfile.SaveGame(this);
            }
         }
         if(!this.hud.inPopup)
         {
            this.control.KeyPressed(param2,param1);
         }
         this.hud.KeyPressed(param2,param1);
      }
      
      public function mouseUp() : void
      {
         if(!this.hud.inPopup)
         {
            this.hud.MouseUp();
         }
      }
      
      public function mouseDown() : void
      {
         if(!this.hud.inPopup)
         {
            this.hud.MouseDown();
         }
      }
      
      public function rightClick(param1:MouseEvent) : void
      {
         if(!this.hud.inPopup)
         {
            this.hud.RightClick();
         }
      }
      
      private function sortActorsMain(param1:Actor, param2:Actor) : Number
      {
         var _loc3_:Number = 0;
         if(param1.xPos < param2.xPos)
         {
            _loc3_ = -1;
         }
         else if(param1.xPos == param2.xPos)
         {
            _loc3_ = 0;
         }
         else if(param1.xPos > param2.xPos)
         {
            _loc3_ = 1;
         }
         return _loc3_;
      }
      
      private function sortActorsOnStage(param1:Actor, param2:Actor) : Number
      {
         var _loc3_:Number = 0;
         if(param1.depth < param2.depth)
         {
            _loc3_ = -1;
         }
         else if(param1.depth == param2.depth)
         {
            _loc3_ = 0;
         }
         else if(param1.depth > param2.depth)
         {
            _loc3_ = 1;
         }
         return _loc3_;
      }
      
      private function sortActorsUnits(param1:Actor, param2:Actor) : Number
      {
         var _loc3_:Number = 0;
         if(param1.xPos < param2.xPos)
         {
            _loc3_ = 1;
         }
         else if(param1.xPos == param2.xPos)
         {
            _loc3_ = 0;
         }
         else if(param1.xPos > param2.xPos)
         {
            _loc3_ = -1;
         }
         return _loc3_;
      }
      
      private function SpawnWar() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         var _loc4_:int = 0;
         var _loc5_:Unit = null;
         _loc1_ = 0;
         while(_loc1_ < 100)
         {
            _loc4_ = MathUtils.getRandomInt(UnitType.PLAYER_SWORDMAN,UnitType.PLAYER_HORSE_KNIGHT);
            _loc2_ = Math.random() * 400;
            _loc3_ = Math.random() * 100;
            this.CreateUnit(0,_loc4_,Faction.PLAYER,_loc2_,0,_loc3_);
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < 50)
         {
            _loc4_ = MathUtils.getRandomInt(UnitType.ENEMY_SPEARMAN,UnitType.ENEMY_CATAPULT);
            _loc2_ = Math.random() * 400 + 2000;
            _loc3_ = Math.random() * 100;
            _loc5_ = this.CreateUnit(0,_loc4_,Faction.ENEMY,_loc2_,0,_loc3_);
            _loc5_.Order_Move(_loc2_ - 5000,_loc3_,true);
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < 50)
         {
            _loc4_ = MathUtils.getRandomInt(UnitType.TROLL_SPEARMAN,UnitType.DARK_SPIDER);
            _loc2_ = Math.random() * 400 - 2000;
            _loc3_ = Math.random() * 100;
            _loc5_ = this.CreateUnit(0,_loc4_,Faction.DARK,_loc2_,0,_loc3_);
            _loc5_.Order_Move(_loc2_ + 2000,_loc3_,true);
            _loc1_++;
         }
      }
      
      public function CanAfforBuilding(param1:int, param2:Boolean = false) : Boolean
      {
         var _loc3_:int = int(GlobalVariables.cost_buildings[param1][0]);
         var _loc4_:int = int(GlobalVariables.cost_buildings[param1][1]);
         var _loc5_:int = int(GlobalVariables.cost_buildings[param1][2]);
         var _loc6_:int = int(GlobalVariables.cost_buildings[param1][3]);
         var _loc7_:int = int(GlobalVariables.cost_buildings[param1][4]);
         var _loc8_:Boolean = true;
         if(_loc3_ > GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_WOOD))
         {
            _loc8_ = false;
            if(param2)
            {
               this.displayMessage(0);
            }
         }
         else if(_loc4_ > GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_ROCK))
         {
            _loc8_ = false;
            if(param2)
            {
               this.displayMessage(1);
            }
         }
         else if(_loc5_ > GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_IRON))
         {
            _loc8_ = false;
            if(param2)
            {
               this.displayMessage(2);
            }
         }
         else if(_loc6_ > GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_GOLD))
         {
            _loc8_ = false;
            if(param2)
            {
               this.displayMessage(3);
            }
         }
         else if(_loc7_ > GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_FOOD))
         {
            _loc8_ = false;
            if(param2)
            {
               this.displayMessage(4);
            }
         }
         return _loc8_;
      }
      
      public function CanAfforUnit(param1:int, param2:Boolean = false) : Boolean
      {
         var _loc3_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_WOOD);
         var _loc4_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_ROCK);
         var _loc5_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_IRON);
         var _loc6_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_GOLD);
         var _loc7_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_FOOD);
         var _loc8_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POP);
         var _loc9_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POPMAX);
         var _loc10_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POPCAP);
         var _loc11_:int = int(GlobalVariables.cost_units[param1][0]);
         var _loc12_:int = int(GlobalVariables.cost_units[param1][1]);
         var _loc13_:int = int(GlobalVariables.cost_units[param1][2]);
         var _loc14_:int = int(GlobalVariables.cost_units[param1][3]);
         var _loc15_:int = int(GlobalVariables.cost_units[param1][4]);
         var _loc16_:int = int(GlobalVariables.cost_units[param1][5]);
         var _loc17_:Boolean = true;
         if(_loc11_ > _loc3_)
         {
            _loc17_ = false;
            if(param2)
            {
               this.displayMessage(0);
            }
         }
         else if(_loc12_ > _loc4_)
         {
            _loc17_ = false;
            if(param2)
            {
               this.displayMessage(1);
            }
         }
         else if(_loc13_ > _loc5_)
         {
            _loc17_ = false;
            if(param2)
            {
               this.displayMessage(2);
            }
         }
         else if(_loc14_ > _loc6_)
         {
            _loc17_ = false;
            if(param2)
            {
               this.displayMessage(3);
            }
         }
         else if(_loc15_ > _loc7_)
         {
            _loc17_ = false;
            if(param2)
            {
               this.displayMessage(4);
            }
         }
         else if(_loc8_ + _loc16_ > _loc9_ || _loc8_ + _loc16_ > _loc10_)
         {
            _loc17_ = false;
            if(param2)
            {
               this.displayMessage(5);
            }
         }
         return _loc17_;
      }
      
      public function CanAfforUpgrade(param1:int, param2:Boolean = false) : Boolean
      {
         var _loc3_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_WOOD);
         var _loc4_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_ROCK);
         var _loc5_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_IRON);
         var _loc6_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_GOLD);
         var _loc7_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_FOOD);
         var _loc8_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POP);
         var _loc9_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POPMAX);
         var _loc10_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POPCAP);
         var _loc11_:int = int(GlobalVariables.cost_upgrades[param1][0]);
         var _loc12_:int = int(GlobalVariables.cost_upgrades[param1][1]);
         var _loc13_:int = int(GlobalVariables.cost_upgrades[param1][2]);
         var _loc14_:int = int(GlobalVariables.cost_upgrades[param1][3]);
         var _loc15_:int = int(GlobalVariables.cost_upgrades[param1][4]);
         var _loc16_:int = int(GlobalVariables.cost_upgrades[param1][5]);
         var _loc17_:Boolean = true;
         if(_loc11_ > _loc3_)
         {
            _loc17_ = false;
            if(param2)
            {
               this.displayMessage(0);
            }
         }
         else if(_loc12_ > _loc4_)
         {
            _loc17_ = false;
            if(param2)
            {
               this.displayMessage(1);
            }
         }
         else if(_loc13_ > _loc5_)
         {
            _loc17_ = false;
            if(param2)
            {
               this.displayMessage(2);
            }
         }
         else if(_loc14_ > _loc6_)
         {
            _loc17_ = false;
            if(param2)
            {
               this.displayMessage(3);
            }
         }
         else if(_loc15_ > _loc7_)
         {
            _loc17_ = false;
            if(param2)
            {
               this.displayMessage(4);
            }
         }
         else if(_loc8_ + _loc16_ > _loc9_ || _loc8_ + _loc16_ > _loc10_)
         {
            _loc17_ = false;
            if(param2)
            {
               this.displayMessage(5);
            }
         }
         return _loc17_;
      }
      
      public function SpendUnit(param1:int) : void
      {
         var _loc2_:int = int(GlobalVariables.cost_units[param1][0]);
         var _loc3_:int = int(GlobalVariables.cost_units[param1][1]);
         var _loc4_:int = int(GlobalVariables.cost_units[param1][2]);
         var _loc5_:int = int(GlobalVariables.cost_units[param1][3]);
         var _loc6_:int = int(GlobalVariables.cost_units[param1][4]);
         var _loc7_:int = int(GlobalVariables.cost_units[param1][5]);
         var _loc8_:Boolean = true;
         GlobalVariables.gameProfile.Track_SpendRessource(SessionRessourceType.RESSOURCE_WOOD,_loc2_);
         GlobalVariables.gameProfile.Track_SpendRessource(SessionRessourceType.RESSOURCE_ROCK,_loc3_);
         GlobalVariables.gameProfile.Track_SpendRessource(SessionRessourceType.RESSOURCE_IRON,_loc4_);
         GlobalVariables.gameProfile.Track_SpendRessource(SessionRessourceType.RESSOURCE_GOLD,_loc5_);
         GlobalVariables.gameProfile.Track_SpendRessource(SessionRessourceType.RESSOURCE_FOOD,_loc6_);
         GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_POP,_loc7_);
      }
      
      public function SpendUpgrade(param1:int) : void
      {
         var _loc2_:int = int(GlobalVariables.cost_upgrades[param1][0]);
         var _loc3_:int = int(GlobalVariables.cost_upgrades[param1][1]);
         var _loc4_:int = int(GlobalVariables.cost_upgrades[param1][2]);
         var _loc5_:int = int(GlobalVariables.cost_upgrades[param1][3]);
         var _loc6_:int = int(GlobalVariables.cost_upgrades[param1][4]);
         var _loc7_:int = int(GlobalVariables.cost_upgrades[param1][5]);
         var _loc8_:Boolean = true;
         GlobalVariables.gameProfile.Track_SpendRessource(SessionRessourceType.RESSOURCE_WOOD,_loc2_);
         GlobalVariables.gameProfile.Track_SpendRessource(SessionRessourceType.RESSOURCE_ROCK,_loc3_);
         GlobalVariables.gameProfile.Track_SpendRessource(SessionRessourceType.RESSOURCE_IRON,_loc4_);
         GlobalVariables.gameProfile.Track_SpendRessource(SessionRessourceType.RESSOURCE_GOLD,_loc5_);
         GlobalVariables.gameProfile.Track_SpendRessource(SessionRessourceType.RESSOURCE_FOOD,_loc6_);
         GlobalVariables.gameProfile.Track_GainRessource(SessionRessourceType.RESSOURCE_POP,_loc7_);
      }
      
      public function SpendBuilding(param1:int) : void
      {
         var _loc2_:int = int(GlobalVariables.cost_buildings[param1][0]);
         var _loc3_:int = int(GlobalVariables.cost_buildings[param1][1]);
         var _loc4_:int = int(GlobalVariables.cost_buildings[param1][2]);
         var _loc5_:int = int(GlobalVariables.cost_buildings[param1][3]);
         var _loc6_:int = int(GlobalVariables.cost_buildings[param1][4]);
         var _loc7_:int = int(GlobalVariables.cost_buildings[param1][5]);
         GlobalVariables.gameProfile.Track_SpendRessource(SessionRessourceType.RESSOURCE_WOOD,_loc2_);
         GlobalVariables.gameProfile.Track_SpendRessource(SessionRessourceType.RESSOURCE_ROCK,_loc3_);
         GlobalVariables.gameProfile.Track_SpendRessource(SessionRessourceType.RESSOURCE_IRON,_loc4_);
         GlobalVariables.gameProfile.Track_SpendRessource(SessionRessourceType.RESSOURCE_GOLD,_loc5_);
         GlobalVariables.gameProfile.Track_SpendRessource(SessionRessourceType.RESSOURCE_FOOD,_loc6_);
      }
      
      private function displayMessage(param1:int) : void
      {
         var _loc2_:String = "";
         switch(param1)
         {
            case 0:
               _loc2_ = "NOT ENOUGH WOOD";
               break;
            case 1:
               _loc2_ = "NOT ENOUGH STONE";
               break;
            case 2:
               _loc2_ = "NOT ENOUGH IRON";
               break;
            case 3:
               _loc2_ = "NOT ENOUGH GOLD";
               break;
            case 4:
               _loc2_ = "NOT ENOUGH FOOD";
               break;
            case 5:
               _loc2_ = "NOT ENOUGH HOUSING";
         }
         this.hud.Alert_Display(_loc2_);
      }
      
      private function DEV_spawnFriends() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         var _loc4_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 1)
         {
            _loc4_ = UnitType.PLAYER_SETTLER;
            _loc2_ = Math.random() * 40 - 20;
            _loc3_ = 80 + Math.random() * 20;
            this.CreateUnit(0,_loc4_,Faction.PLAYER,_loc2_ - 100,0,_loc3_);
            _loc1_++;
         }
      }
      
      private function DEV_spawnEnemies() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         var _loc5_:Unit = null;
         var _loc4_:int = UnitType.ENEMY_KING;
         _loc1_ = 0;
         while(_loc1_ < 1)
         {
            _loc2_ = Math.random() * 100 + 600;
            _loc3_ = Math.random() * 100;
            _loc5_ = new Unit(this,_loc4_,Faction.ENEMY,_loc2_,0,_loc3_);
            this.actorsUnits.push(_loc5_);
            this.actorsMain.push(_loc5_);
            this.AddActor(_loc5_);
            _loc5_.Order_Move(_loc2_ - 1000,_loc3_,true);
            _loc1_++;
         }
         _loc4_ = UnitType.ENEMY_HORSE_KNIGHT;
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            _loc2_ = Math.random() * 100 + 600;
            _loc3_ = Math.random() * 100;
            _loc5_ = new Unit(this,_loc4_,Faction.ENEMY,_loc2_,0,_loc3_);
            this.actorsUnits.push(_loc5_);
            this.actorsMain.push(_loc5_);
            this.AddActor(_loc5_);
            _loc5_.Order_Move(_loc2_ - 1000,_loc3_,true);
            _loc1_++;
         }
      }
      
      public function Lost() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:Boolean = false;
         if(GlobalVariables.gameProfile.survival)
         {
            _loc2_ = GlobalVariables.gameProfile.Read_Timer();
            _loc3_ = int(GlobalVariables.gameProfile.profileData[ProfileDataType.GAME_BEST_TIME_SURVIVAL]);
            if(_loc2_ > _loc3_)
            {
               GlobalVariables.gameProfile.profileData[ProfileDataType.GAME_BEST_TIME_SURVIVAL] = _loc2_;
               _loc1_ = true;
               GlobalVariables.gameProfile.Generate_Data_String();
               SaveManager.GetInstance().Save();
            }
         }
         this.hud.EndGame_Show(false,_loc1_);
      }
      
      public function Win() : void
      {
         var _loc2_:int = 0;
         MusicBox.getInstance().BossIsDead();
         var _loc1_:int = GlobalVariables.gameProfile.Read_Timer();
         var _loc3_:Boolean = false;
         switch(GlobalVariables.gameProfile.Read_Stat(StatType.GAME_DIFFICULTY))
         {
            case GameDifficulty.EASY:
               _loc2_ = int(GlobalVariables.gameProfile.profileData[ProfileDataType.GAME_BEST_TIME_EASY]);
               if(_loc2_ == 0 || _loc1_ < _loc2_)
               {
                  _loc3_ = true;
                  GlobalVariables.gameProfile.profileData[ProfileDataType.GAME_BEST_TIME_EASY] = _loc1_;
               }
               break;
            case GameDifficulty.NORMAL:
               _loc2_ = int(GlobalVariables.gameProfile.profileData[ProfileDataType.GAME_BEST_TIME_NORMAL]);
               if(_loc2_ == 0 || _loc1_ < _loc2_)
               {
                  _loc3_ = true;
                  GlobalVariables.gameProfile.profileData[ProfileDataType.GAME_BEST_TIME_NORMAL] = _loc1_;
               }
               break;
            case GameDifficulty.HARD:
               _loc2_ = int(GlobalVariables.gameProfile.profileData[ProfileDataType.GAME_BEST_TIME_HARD]);
               if(_loc2_ == 0 || _loc1_ < _loc2_)
               {
                  _loc3_ = true;
                  GlobalVariables.gameProfile.profileData[ProfileDataType.GAME_BEST_TIME_HARD] = _loc1_;
               }
         }
         trace("previous best time: " + _loc2_);
         trace("new time: " + _loc1_);
         trace("new record: " + _loc3_);
         this.LoadObjective(ObjectiveType.UNLIMITED_MODE,false);
         GlobalVariables.gameProfile.profileData[ProfileDataType.GAME_STATUS] = GameStatus.FINISHED_ONCE;
         GlobalVariables.gameProfile.SaveGame(this);
         this.hud.EndGame_Show(true,_loc3_);
      }
      
      public function deactivate() : void
      {
      }
      
      public function activate() : void
      {
      }
      
      public function DestroyActors() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Actor = null;
         _loc1_ = 0;
         while(_loc1_ < this.actorsAll.length)
         {
            _loc2_ = this.actorsAll[_loc1_];
            if(_loc2_.onStage)
            {
               this.RemoveFromStage(_loc2_);
            }
            IActor(_loc2_).Destroy();
            _loc1_++;
         }
         this.actorsAll = new Array();
         this.actorsBuildings = new Array();
         this.actorsMain = new Array();
         this.actorsOnStage = new Array();
         this.actorsRessources = new Array();
         this.actorsUnits = new Array();
      }
      
      public function destroy() : void
      {
         GlobalVariables.world = null;
         GlobalVariables.assets_game = null;
         removeChild(this.bg);
         removeChild(this.pan3);
         removeChild(this.pan2);
         removeChild(this.pan1);
         this.gameDisplay.removeChild(this.ground);
         this.gameDisplay.removeChild(this.layer_actors);
         this.gameDisplay.removeChild(this.fov);
         this.gameDisplay.removeChild(this.world.debugDisplay);
         this.gameDisplay.removeChild(this.control.display);
         removeChild(this.gameDisplay);
         removeChild(this.hud.visual);
         this.DestroyActors();
         this.ground.Destroy();
         this.world.Destroy();
         this.pan1.Destroy();
         this.pan2.Destroy();
         this.pan3.Destroy();
         this.hud.Destroy();
         this.control.Destroy();
         this.waves.Destroy();
         this.codeTXT = null;
         this.gameDisplay = null;
         this.layer_actors = null;
         this.fov = null;
         this.ground = null;
         this.pan1 = null;
         this.pan2 = null;
         this.pan3 = null;
         this.bg = null;
      }
   }
}

