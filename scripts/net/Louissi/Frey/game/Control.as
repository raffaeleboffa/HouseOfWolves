package net.Louissi.Frey.game
{
   import flash.display.Sprite;
   import flash.ui.Keyboard;
   import flash.ui.Mouse;
   import flash.utils.getTimer;
   import net.Louissi.Frey.dataType.BuildingType;
   import net.Louissi.Frey.dataType.FX;
   import net.Louissi.Frey.dataType.Faction;
   import net.Louissi.Frey.dataType.RessourceType;
   import net.Louissi.Frey.dataType.UnitType;
   import net.Louissi.Frey.game.actors.ActorType;
   import net.Louissi.Frey.game.actors.Building;
   import net.Louissi.Frey.game.actors.BuildingPrompt;
   import net.Louissi.Frey.game.actors.Marker;
   import net.Louissi.Frey.game.actors.Ressource;
   import net.Louissi.Frey.game.actors.SimpleFx;
   import net.Louissi.Frey.game.actors.Unit;
   import net.Louissi.Frey.game.actors.base.Actor;
   import net.Louissi.Frey.screens.GameScreen;
   import net.Louissi.Frey.utils.SoundUtils;
   import net.louissi.GameEngine.Global.GlobalVars;
   import net.louissi.GameEngine.Utils.MathUtils;
   
   public class Control
   {
      
      private var game:GameScreen;
      
      private var buildingPromptType:int;
      
      private var timer_md:int;
      
      private var markers:Vector.<Marker>;
      
      private var marker_ids:Vector.<int>;
      
      private var lastClickTimer:int;
      
      private var rectX:Number;
      
      private var rectY:Number;
      
      public var kShift:Boolean;
      
      public var kCtrl:Boolean;
      
      public var display:Sprite;
      
      public var inBuildingPrompt:Boolean;
      
      public var inAttackPrompt:Boolean;
      
      public var inWalkPrompt:Boolean;
      
      private var currentCursor:String;
      
      private var buildingPromptActor:BuildingPrompt;
      
      private var selectedBuilders:Boolean;
      
      private var currentGroup:int;
      
      private var selectedUnits:Vector.<Unit>;
      
      private var selectedLoaded:Boolean;
      
      private var selectedUnitsTypes:Vector.<int>;
      
      private var selectedBuilding:Building;
      
      private var selectedRessource:Ressource;
      
      private var targets:Vector.<Unit>;
      
      public var md:Boolean;
      
      private var doubleClickTime:int = 30;
      
      public var mouse_xPos:int;
      
      public var mouse_zPos:int;
      
      private var overUnit:Unit;
      
      private var overBuilding:Building;
      
      private var overRessource:Ressource;
      
      private var overAction:String;
      
      private var checkOverTimer:Number;
      
      public var minActionX:int;
      
      public var maxActionX:int;
      
      public function Control(param1:GameScreen)
      {
         super();
         this.game = param1;
         this.selectedUnits = new Vector.<Unit>();
         this.selectedUnitsTypes = new Vector.<int>();
         this.selectedRessource = null;
         this.selectedBuilding = null;
         this.markers = new Vector.<Marker>();
         this.marker_ids = new Vector.<int>();
         this.md = false;
         this.display = new Sprite();
         this.inBuildingPrompt = false;
         this.selectedLoaded = false;
         this.selectedBuilders = false;
         this.currentCursor = "normal";
         this.overAction = "";
         this.checkOverTimer = 0;
         this.lastClickTimer = 0;
         this.kShift = false;
         this.kCtrl = false;
         this.currentGroup = -1;
         this.minActionX = -100;
         this.maxActionX = 100;
      }
      
      public function Destroy() : void
      {
         this.game = null;
         this.selectedUnits = null;
         this.selectedUnitsTypes = null;
         this.selectedRessource = null;
         this.selectedBuilding = null;
         this.markers = null;
         this.marker_ids = null;
         this.display = null;
      }
      
      public function Render(param1:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         this.minActionX = this.game.world.viewMin + 200;
         this.maxActionX = this.game.world.viewMax + GlobalVars.stageWidth - 150;
         this.mouse_xPos = this.display.mouseX;
         this.mouse_xPos = Math.max(this.minActionX,Math.min(this.maxActionX,this.display.mouseX));
         this.mouse_zPos = Math.max(0,Math.min(100,(this.game.world.GetGroundElevation(this.display.mouseX) + this.display.mouseY) * 1.5));
         this.checkOverTimer += param1;
         if(this.overUnit != null)
         {
            if(this.overUnit.hp <= 0 || !this.overUnit.alive)
            {
               this.overUnit.mouseOver = false;
               this.overUnit = null;
            }
         }
         if(this.overRessource != null)
         {
            if(this.overRessource.qt <= 0 || !this.overRessource.alive)
            {
               this.overRessource.mouseOver = false;
               this.overRessource = null;
            }
         }
         if(this.overBuilding != null)
         {
            if(this.overBuilding.hp <= 0 || !this.overBuilding.alive)
            {
               this.overBuilding.mouseOver = false;
               this.overBuilding = null;
            }
         }
         if(this.inBuildingPrompt)
         {
            this.buildingPromptActor.xPos = this.mouse_xPos;
         }
         else if(this.md)
         {
            _loc3_ = this.display.mouseX - this.rectX;
            _loc4_ = this.display.mouseY - this.rectY;
            this.display.graphics.clear();
            this.display.graphics.lineStyle(1,65280,1,true);
            this.display.graphics.drawRect(this.rectX,this.rectY,_loc3_,_loc4_);
         }
         if(!this.inBuildingPrompt)
         {
            if(this.checkOverTimer > 0.01)
            {
               this.checkOverTimer = 0;
               this.UpdateMouseActors();
            }
         }
         else
         {
            this.ClearMouseActors();
         }
         var _loc2_:String = "normal";
         if(this.game.hud.overButton || this.game.hud.overButtonSettler || this.game.hud.overWaveRight || this.game.hud.overWaveLeft)
         {
            _loc2_ = "hand";
         }
         else if(this.inAttackPrompt)
         {
            _loc2_ = "attack";
         }
         else if(this.inWalkPrompt)
         {
            _loc2_ = "move";
         }
         else if(this.overAction != "")
         {
            switch(this.overAction)
            {
               case "hunt":
                  _loc2_ = "action_hunt";
                  break;
               case "chop":
                  _loc2_ = "action_chop";
                  break;
               case "mine":
                  _loc2_ = "action_mine";
                  break;
               case "butcher":
                  _loc2_ = "action_butcher";
                  break;
               case "attack":
                  _loc2_ = "action_attack";
                  break;
               case "build":
                  _loc2_ = "action_build";
            }
         }
         if(_loc2_ != this.currentCursor)
         {
            this.currentCursor = _loc2_;
            Mouse.cursor = _loc2_;
         }
      }
      
      public function ClearMouseActors() : void
      {
         if(this.overUnit != null)
         {
            this.overUnit.mouseOver = false;
            this.overUnit = null;
         }
         if(this.overBuilding != null)
         {
            this.overBuilding.mouseOver = false;
            this.overBuilding = null;
         }
         if(this.overRessource != null)
         {
            this.overRessource.mouseOver = false;
            this.overRessource = null;
         }
         this.overAction = "";
      }
      
      public function UpdateMouseActors() : void
      {
         this.ClearMouseActors();
         this.overUnit = this.GetCursorActor(ActorType.UNIT) as Unit;
         if(this.overUnit == null)
         {
            this.overBuilding = this.GetCursorActor(ActorType.BUILDING) as Building;
            if(this.overBuilding == null)
            {
               this.overRessource = this.GetCursorActor(ActorType.RESSOURCE) as Ressource;
               if(this.overRessource != null)
               {
                  this.overRessource.mouseOver = true;
               }
            }
            else
            {
               this.overBuilding.mouseOver = true;
            }
         }
         else
         {
            this.overUnit.mouseOver = true;
         }
         if(this.selectedUnits.length > 0)
         {
            if(this.overBuilding != null)
            {
               if(this.overBuilding.faction == Faction.ENEMY)
               {
                  this.overAction = "attack";
               }
               else if(this.overBuilding.faction == Faction.DARK)
               {
                  this.overAction = "attack";
               }
            }
            if(this.selectedBuilders && this.overRessource != null)
            {
               if(this.overRessource.ressourceType == RessourceType.WOOD)
               {
                  this.overAction = "chop";
               }
               else if(this.overRessource.ressourceType == RessourceType.ROCK)
               {
                  this.overAction = "mine";
               }
               else if(this.overRessource.ressourceType == RessourceType.IRON)
               {
                  this.overAction = "mine";
               }
               else if(this.overRessource.ressourceType == RessourceType.GOLD)
               {
                  this.overAction = "mine";
               }
               else if(this.overRessource.ressourceType == RessourceType.PIG)
               {
                  this.overAction = "butcher";
               }
               else if(this.overRessource.ressourceType == RessourceType.DEER)
               {
                  this.overAction = "butcher";
               }
               else if(this.overRessource.ressourceType == RessourceType.CHICKEN)
               {
                  this.overAction = "butcher";
               }
            }
            else if(this.selectedBuilders && this.overBuilding != null)
            {
               if(this.overBuilding.buildingType == BuildingType.HUT && this.selectedLoaded)
               {
                  this.overAction = "return";
               }
               if(this.overBuilding.faction == Faction.PLAYER && this.selectedBuilders)
               {
                  this.overAction = "build";
               }
            }
            else if(this.selectedUnits[0].faction == Faction.PLAYER && this.overUnit != null)
            {
               if(this.selectedBuilders && this.overUnit.faction == Faction.CRITTER)
               {
                  this.overAction = "hunt";
               }
               if(this.overUnit.faction == Faction.ENEMY)
               {
                  this.overAction = "attack";
               }
               if(this.overUnit.faction == Faction.DARK)
               {
                  this.overAction = "attack";
               }
            }
         }
      }
      
      public function StartBuildingPrompt(param1:int) : void
      {
         this.inBuildingPrompt = true;
         this.buildingPromptType = param1;
         this.buildingPromptActor = new BuildingPrompt(this.game,param1);
         this.game.AddActor(this.buildingPromptActor);
      }
      
      public function StartWalkPrompt() : void
      {
         this.inWalkPrompt = true;
      }
      
      public function StartAttackPrompt() : void
      {
         this.inAttackPrompt = true;
      }
      
      public function CancelBuildingPrompt() : void
      {
         this.inBuildingPrompt = false;
         this.buildingPromptActor.alive = false;
         this.buildingPromptActor = null;
         this.game.hud.ActionBar_Build(0);
         this.game.hud.Price_Clear();
      }
      
      public function CancelWalkPrompt() : void
      {
         this.inWalkPrompt = false;
         this.game.hud.Selected_Units(this.selectedUnits);
      }
      
      public function CancelAttackPrompt() : void
      {
         this.inAttackPrompt = false;
         this.game.hud.Selected_Units(this.selectedUnits);
      }
      
      public function ConfirmBuildingPrompt() : void
      {
         var _loc1_:Array = null;
         var _loc2_:Building = null;
         var _loc3_:int = 0;
         var _loc4_:Unit = null;
         if(this.buildingPromptActor != null)
         {
            if(this.buildingPromptActor.canBuild && this.game.CanAfforBuilding(this.buildingPromptType,true))
            {
               this.inBuildingPrompt = false;
               this.buildingPromptActor.alive = false;
               this.buildingPromptActor = null;
               if(this.buildingPromptType == BuildingType.WATCHTOWER_BLUE)
               {
                  _loc1_ = [Building.UNIT_ARCHER];
               }
               else if(this.buildingPromptType == BuildingType.TOWER_BLUE)
               {
                  _loc1_ = [Building.UNIT_ARCHER,Building.UNIT_ARCHER];
               }
               else if(this.buildingPromptType == BuildingType.FORTRESS_BLUE)
               {
                  _loc1_ = [Building.UNIT_ARCHER,Building.UNIT_ARCHER,Building.UNIT_ARCHER];
               }
               _loc2_ = this.game.CreateBuilding(0,this.buildingPromptType,Faction.PLAYER,this.mouse_xPos,0,0,false,-1,_loc1_);
               _loc3_ = 0;
               while(_loc3_ < this.selectedUnits.length)
               {
                  _loc4_ = this.selectedUnits[_loc3_];
                  _loc4_.Order_Build(_loc2_);
                  _loc3_++;
               }
               this.game.SpendBuilding(this.buildingPromptType);
               this.game.hud.UpdateRessources();
               this.game.hud.Price_Clear();
               this.game.hud.ActionBar_Build(-1);
               this.UpdateMarkers();
            }
         }
         else
         {
            this.inBuildingPrompt = false;
            this.buildingPromptActor.alive = false;
            this.buildingPromptActor = null;
         }
      }
      
      public function ConfirmWalkPrompt() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Unit = null;
         this.inWalkPrompt = false;
         _loc1_ = 0;
         while(_loc1_ < this.selectedUnits.length)
         {
            _loc2_ = this.selectedUnits[_loc1_];
            _loc2_.Order_Move(this.mouse_xPos,this.mouse_zPos,false);
            _loc1_++;
         }
         if(this.selectedUnits.length > 0)
         {
            this.drawMove();
            SoundUtils.Unit_Action(this.selectedUnits[0].xSound,_loc2_.unitType,false);
         }
         this.game.hud.Selected_Units(this.selectedUnits);
         this.UpdateMarkers();
      }
      
      public function ConfirmAttackPrompt() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Unit = null;
         trace("confirm attack prompt");
         this.inAttackPrompt = false;
         _loc1_ = 0;
         while(_loc1_ < this.selectedUnits.length)
         {
            _loc2_ = this.selectedUnits[_loc1_];
            _loc2_.Order_Move(this.mouse_xPos,this.mouse_zPos,true);
            _loc1_++;
         }
         if(this.selectedUnits.length > 0)
         {
            this.drawAttack();
            SoundUtils.Unit_Action(this.selectedUnits[0].xSound,_loc2_.unitType,true);
         }
         this.game.hud.Selected_Units(this.selectedUnits);
         this.UpdateMarkers();
      }
      
      public function KeyPressed(param1:int, param2:Boolean) : void
      {
         switch(param1)
         {
            case Keyboard.SHIFT:
               this.kShift = param2;
               break;
            case Keyboard.CONTROL:
               this.kCtrl = param2;
               break;
            case Keyboard.NUMBER_1:
               if(param2)
               {
                  if(this.kCtrl)
                  {
                     this.setControlGroup(0);
                  }
                  else
                  {
                     this.getControlGroup(0);
                  }
               }
               break;
            case Keyboard.NUMBER_2:
               if(param2)
               {
                  if(this.kCtrl)
                  {
                     this.setControlGroup(1);
                  }
                  else
                  {
                     this.getControlGroup(1);
                  }
               }
               break;
            case Keyboard.NUMBER_3:
               if(param2)
               {
                  if(this.kCtrl)
                  {
                     this.setControlGroup(2);
                  }
                  else
                  {
                     this.getControlGroup(2);
                  }
               }
               break;
            case Keyboard.NUMBER_4:
               if(param2)
               {
                  if(this.kCtrl)
                  {
                     this.setControlGroup(3);
                  }
                  else
                  {
                     this.getControlGroup(3);
                  }
               }
               break;
            case Keyboard.NUMBER_5:
               if(param2)
               {
                  if(this.kCtrl)
                  {
                     this.setControlGroup(4);
                  }
                  else
                  {
                     this.getControlGroup(4);
                  }
               }
               break;
            case Keyboard.NUMBER_6:
               if(param2)
               {
                  if(this.kCtrl)
                  {
                     this.setControlGroup(5);
                  }
                  else
                  {
                     this.getControlGroup(5);
                  }
               }
               break;
            case Keyboard.NUMBER_7:
               if(param2)
               {
                  if(this.kCtrl)
                  {
                     this.setControlGroup(6);
                  }
                  else
                  {
                     this.getControlGroup(6);
                  }
               }
               break;
            case Keyboard.NUMBER_8:
               if(param2)
               {
                  if(this.kCtrl)
                  {
                     this.setControlGroup(7);
                  }
                  else
                  {
                     this.getControlGroup(7);
                  }
               }
               break;
            case Keyboard.NUMBER_9:
               if(param2)
               {
                  if(this.kCtrl)
                  {
                     this.setControlGroup(8);
                  }
                  else
                  {
                     this.getControlGroup(8);
                  }
               }
               break;
            case Keyboard.NUMBER_0:
               if(param2)
               {
                  if(this.kCtrl)
                  {
                     this.setControlGroup(9);
                  }
                  else
                  {
                     this.getControlGroup(9);
                  }
               }
         }
      }
      
      private function setControlGroup(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Building = null;
         var _loc4_:Unit = null;
         this.clearControlGroup(param1);
         _loc2_ = 0;
         while(_loc2_ < this.game.actorsBuildings.length)
         {
            _loc3_ = this.game.actorsBuildings[_loc2_];
            if(_loc3_.selected)
            {
               _loc3_.SetControlGroup(param1);
            }
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.game.actorsUnits.length)
         {
            _loc4_ = this.game.actorsUnits[_loc2_];
            if(_loc4_.selected && _loc4_.faction == Faction.PLAYER)
            {
               _loc4_.SetControlGroup(param1);
            }
            _loc2_++;
         }
      }
      
      private function getControlGroup(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Building = null;
         var _loc4_:Unit = null;
         var _loc5_:Vector.<Unit> = null;
         this.game.hud.Selection_Clear();
         this.ClearUnitSelection();
         this.ClearBuildingSelection();
         _loc2_ = 0;
         while(_loc2_ < this.game.actorsBuildings.length)
         {
            _loc3_ = this.game.actorsBuildings[_loc2_];
            if(_loc3_.controlGroup == param1)
            {
               this.selectedBuilding = _loc3_;
               _loc3_.Select();
               this.game.hud.Selected_Building(_loc3_);
               if(this.currentGroup == param1)
               {
                  this.game.CamToBuilding(this.selectedBuilding);
               }
               this.currentGroup = param1;
               return;
            }
            _loc2_++;
         }
         _loc5_ = new Vector.<Unit>();
         _loc2_ = 0;
         while(_loc2_ < this.game.actorsUnits.length)
         {
            _loc4_ = this.game.actorsUnits[_loc2_];
            if(_loc4_.controlGroup == param1)
            {
               _loc5_.push(_loc4_);
            }
            _loc2_++;
         }
         if(_loc5_.length > 0)
         {
            if(this.currentGroup == param1)
            {
               this.game.CamFocusUnit(_loc5_[MathUtils.getRandomInt(0,_loc5_.length - 1)]);
            }
            this.currentGroup = param1;
            this.SelectUnits(_loc5_);
         }
      }
      
      private function clearControlGroup(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Building = null;
         var _loc4_:Unit = null;
         _loc2_ = 0;
         while(_loc2_ < this.game.actorsBuildings.length)
         {
            _loc3_ = this.game.actorsBuildings[_loc2_];
            if(_loc3_.controlGroup == param1)
            {
               _loc3_.SetControlGroup(-1);
            }
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.game.actorsUnits.length)
         {
            _loc4_ = this.game.actorsUnits[_loc2_];
            if(_loc4_.controlGroup == param1)
            {
               _loc4_.SetControlGroup(-1);
            }
            _loc2_++;
         }
      }
      
      public function MouseDown() : void
      {
         if(!this.game.hud.over)
         {
            this.md = true;
            this.rectX = this.display.mouseX;
            this.rectY = this.display.mouseY;
         }
      }
      
      public function MouseUp() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Unit = null;
         var _loc7_:Ressource = null;
         var _loc8_:Building = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:Vector.<Unit> = null;
         var _loc13_:Vector.<Unit> = null;
         var _loc14_:Vector.<Unit> = null;
         var _loc15_:Vector.<Unit> = null;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc18_:int = 0;
         var _loc19_:int = 0;
         var _loc20_:int = 0;
         var _loc21_:Unit = null;
         var _loc22_:Building = null;
         var _loc23_:Ressource = null;
         this.display.graphics.clear();
         if(this.md)
         {
            this.md = false;
            this.currentGroup = -1;
            _loc1_ = getTimer() - this.lastClickTimer;
            this.lastClickTimer = getTimer();
            if(_loc1_ < 200 && this.selectedUnits.length > 0 && this.overUnit != null)
            {
               trace("double click");
               this.selectAll(this.overUnit);
               return;
            }
            if(!this.game.hud.over && !this.game.hud.overButton)
            {
               if(this.inBuildingPrompt)
               {
                  this.ConfirmBuildingPrompt();
                  return;
               }
               if(this.inAttackPrompt)
               {
                  this.ConfirmAttackPrompt();
                  return;
               }
               if(this.inWalkPrompt)
               {
                  this.ConfirmWalkPrompt();
                  return;
               }
            }
            if(!this.game.hud.overButton)
            {
               this.ClearUnitSelection();
               this.ClearRessourceSelection();
               this.ClearBuildingSelection();
               this.ClearMarkers();
               this.game.hud.Selection_Clear();
               this.game.CamFocusUnitOff();
               _loc2_ = this.display.mouseX;
               _loc3_ = this.display.mouseY;
               _loc4_ = _loc2_ - this.rectX;
               _loc5_ = _loc3_ - this.rectY;
               _loc12_ = new Vector.<Unit>();
               _loc13_ = new Vector.<Unit>();
               _loc14_ = new Vector.<Unit>();
               _loc15_ = new Vector.<Unit>();
               if(_loc4_ < 0)
               {
                  _loc16_ = _loc2_;
                  _loc17_ = this.rectX;
               }
               else
               {
                  _loc16_ = this.rectX;
                  _loc17_ = _loc2_;
               }
               if(_loc5_ > 0)
               {
                  _loc18_ = _loc3_;
                  _loc19_ = this.rectY;
               }
               else
               {
                  _loc18_ = this.rectY;
                  _loc19_ = _loc3_;
               }
               _loc9_ = 0;
               for(; _loc9_ < this.game.actorsUnits.length; _loc9_++)
               {
                  _loc6_ = this.game.actorsUnits[_loc9_];
                  if(!(_loc6_.alive && _loc6_.hp > 0))
                  {
                     continue;
                  }
                  _loc11_ = _loc6_.xPos - _loc16_;
                  _loc10_ = _loc18_ - _loc6_.displayY;
                  if(!(_loc11_ <= Math.abs(_loc4_) && _loc10_ <= Math.abs(_loc5_) && _loc11_ >= 0 && _loc10_ >= 0))
                  {
                     continue;
                  }
                  switch(_loc6_.faction)
                  {
                     case Faction.PLAYER:
                        _loc12_.push(_loc6_);
                        break;
                     case Faction.ENEMY:
                        _loc13_.push(_loc6_);
                        break;
                     case Faction.DARK:
                        _loc14_.push(_loc6_);
                        break;
                     case Faction.CRITTER:
                        _loc15_.push(_loc6_);
                  }
               }
               if(_loc12_.length == 0 && _loc13_.length == 0 && _loc14_.length == 0 && _loc15_.length == 0)
               {
                  _loc21_ = this.overUnit;
                  if(_loc21_ != null)
                  {
                     switch(_loc21_.faction)
                     {
                        case Faction.PLAYER:
                           _loc12_.push(_loc21_);
                           break;
                        case Faction.ENEMY:
                           _loc13_.push(_loc21_);
                           break;
                        case Faction.NEUTRAL:
                           _loc14_.push(_loc21_);
                           break;
                        case Faction.CRITTER:
                           _loc15_.push(_loc21_);
                     }
                  }
               }
               if(_loc12_.length > 0)
               {
                  if(this.selectedUnits.length > 0)
                  {
                     if(this.selectedUnits[0].faction == _loc12_[0].faction && this.kShift)
                     {
                        _loc9_ = 0;
                        while(_loc9_ < _loc12_.length)
                        {
                           if(this.selectedUnits.indexOf(_loc12_[_loc9_]) == -1)
                           {
                              this.selectedUnits.push(_loc12_[_loc9_]);
                           }
                           _loc9_++;
                        }
                     }
                     else
                     {
                        this.selectedUnits = _loc12_;
                     }
                  }
                  else
                  {
                     this.selectedUnits = _loc12_;
                  }
               }
               else if(_loc13_.length > 0)
               {
                  this.selectedUnits = _loc13_;
               }
               else if(_loc14_.length > 0)
               {
                  this.selectedUnits = _loc14_;
               }
               else if(_loc15_.length > 0)
               {
                  this.selectedUnits = _loc15_;
               }
               else
               {
                  this.selectedUnits = new Vector.<Unit>();
               }
               this.selectedBuilders = false;
               _loc20_ = 0;
               if(this.selectedUnits.length > 0)
               {
                  this.SelectUnits(this.selectedUnits);
                  return;
               }
               _loc22_ = this.GetCursorActor(ActorType.BUILDING) as Building;
               if(_loc22_ != null)
               {
                  this.selectedBuilding = _loc22_;
                  this.selectedBuilding.Select();
                  this.game.hud.Selected_Building(this.selectedBuilding);
                  return;
               }
               _loc23_ = this.GetCursorActor(ActorType.RESSOURCE) as Ressource;
               if(_loc23_ != null)
               {
                  this.selectedRessource = _loc23_;
                  this.selectedRessource.Select();
                  this.game.hud.Selected_Ressource(this.selectedRessource);
                  return;
               }
            }
         }
      }
      
      public function ClearUnitSelection() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Unit = null;
         if(this.selectedUnits != null)
         {
            _loc1_ = 0;
            while(_loc1_ < this.selectedUnits.length)
            {
               _loc2_ = this.selectedUnits[_loc1_];
               _loc2_.Deselect();
               _loc1_++;
            }
         }
      }
      
      public function ClearRessourceSelection() : void
      {
         if(this.selectedRessource != null)
         {
            this.selectedRessource.Deselect();
            this.selectedRessource = null;
         }
      }
      
      public function ClearBuildingSelection() : void
      {
         if(this.selectedBuilding != null)
         {
            this.selectedBuilding.Deselect();
            this.selectedBuilding = null;
         }
      }
      
      public function SelectUnits(param1:Vector.<Unit>) : void
      {
         var _loc2_:Unit = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         this.selectedUnitsTypes = new Vector.<int>();
         this.selectedLoaded = false;
         this.selectedUnits = param1;
         if(this.selectedUnits[0].faction == Faction.PLAYER)
         {
            _loc3_ = 0;
            while(_loc3_ < this.selectedUnits.length)
            {
               if(this.selectedUnitsTypes.indexOf(this.selectedUnits[_loc3_].unitType) == -1)
               {
                  this.selectedUnitsTypes.push(this.selectedUnits[_loc3_].unitType);
               }
               _loc3_++;
            }
         }
         _loc3_ = 0;
         while(_loc3_ < this.selectedUnits.length)
         {
            _loc2_ = this.selectedUnits[_loc3_];
            _loc2_.Select();
            if(_loc2_.isCarrying)
            {
               this.selectedLoaded = true;
            }
            _loc3_++;
         }
         if(this.selectedUnits != null)
         {
            if(this.selectedUnits.length != 0)
            {
               SoundUtils.Unit_Select(this.selectedUnits[0].xSound,_loc2_.unitType);
            }
         }
         if(this.selectedUnitsTypes.length == 1 && this.selectedUnitsTypes[0] == UnitType.PLAYER_SETTLER)
         {
            this.selectedBuilders = true;
         }
         this.UpdateMarkers();
         this.game.hud.Selected_Units(this.selectedUnits);
      }
      
      public function GetCursorActor(param1:int) : Actor
      {
         var _loc2_:Actor = null;
         var _loc3_:Actor = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:Number = NaN;
         var _loc4_:int = this.game.layer_actors.mouseX;
         var _loc5_:int = this.game.layer_actors.mouseY;
         var _loc6_:Array = this.game.actorsOnStage;
         var _loc9_:int = 500;
         _loc10_ = 0;
         while(_loc10_ < _loc6_.length)
         {
            _loc2_ = _loc6_[_loc10_];
            if(_loc2_.type == param1)
            {
               _loc7_ = _loc2_.displayX - _loc4_;
               _loc8_ = _loc2_.displayY - _loc5_;
               switch(param1)
               {
                  case ActorType.UNIT:
                     _loc11_ = Unit(_loc2_).size;
                     _loc12_ = Unit(_loc2_).h;
                     _loc13_ = Unit(_loc2_).hp;
                     break;
                  case ActorType.BUILDING:
                     _loc11_ = Building(_loc2_).size;
                     _loc12_ = Building(_loc2_).h;
                     _loc13_ = Building(_loc2_).hp;
                     break;
                  case ActorType.RESSOURCE:
                     _loc11_ = Ressource(_loc2_).size;
                     _loc12_ = Ressource(_loc2_).h;
                     _loc13_ = Ressource(_loc2_).qt;
               }
               if(Math.abs(_loc7_) < _loc11_ + 4 && _loc8_ > 0 && _loc8_ < _loc12_ && _loc13_ > 0)
               {
                  if(!_loc3_)
                  {
                     _loc3_ = _loc2_;
                  }
                  else if(_loc2_.depth > _loc3_.depth)
                  {
                     _loc3_ = _loc2_;
                  }
               }
            }
            _loc10_++;
         }
         return _loc3_;
      }
      
      public function UpdateMarkers() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Unit = null;
         var _loc3_:Unit = null;
         var _loc7_:Ressource = null;
         var _loc8_:Building = null;
         var _loc9_:Marker = null;
         this.ClearMarkers();
         var _loc4_:Array = new Array();
         var _loc5_:Vector.<Ressource> = new Vector.<Ressource>();
         var _loc6_:Vector.<Building> = new Vector.<Building>();
         _loc1_ = 0;
         while(_loc1_ < this.selectedUnits.length)
         {
            _loc2_ = this.selectedUnits[_loc1_];
            _loc7_ = _loc2_.targetRessource;
            _loc3_ = _loc2_.targetUnit;
            _loc8_ = _loc2_.targetBuilding;
            if(_loc7_ != null && (_loc2_.state == Unit.STATE_CHOP || _loc2_.state == Unit.STATE_RETURN_RESSOURCE))
            {
               this.createMarker(_loc7_,_loc2_);
            }
            if(_loc8_ != null && (_loc2_.state == Unit.STATE_BUILD_BUILDING || _loc2_.state == Unit.STATE_ATTACK_BUILDING || _loc2_.state == Unit.STATE_RETURN_RESSOURCE))
            {
               this.createMarker(_loc8_,_loc2_);
            }
            if(_loc8_ != null && (_loc2_.state == Unit.STATE_BUILD_BUILDING || _loc2_.state == Unit.STATE_ATTACK_BUILDING || _loc2_.state == Unit.STATE_RETURN_RESSOURCE))
            {
               this.createMarker(_loc8_,_loc2_);
            }
            if(_loc3_ != null && _loc2_.state == Unit.STATE_ATTACK_UNIT)
            {
               this.createMarker(_loc3_,_loc2_);
            }
            _loc1_++;
         }
      }
      
      public function ClearMarkers() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Marker = null;
         _loc1_ = 0;
         while(_loc1_ < this.markers.length)
         {
            _loc2_ = this.markers[_loc1_];
            _loc2_.target.marked = false;
            _loc2_.alive = false;
            _loc1_++;
         }
         this.marker_ids = new Vector.<int>();
         this.markers = new Vector.<Marker>();
      }
      
      private function createMarker(param1:Actor, param2:Unit) : void
      {
         var _loc3_:Marker = null;
         var _loc4_:int = 0;
         if(this.marker_ids.indexOf(param1.id) == -1)
         {
            param1.marked = true;
            _loc3_ = new Marker(this.game,param1,param2);
            this.marker_ids.push(param1.id);
            this.game.AddActor(_loc3_);
            this.markers.push(_loc3_);
         }
      }
      
      private function selectAll(param1:Unit) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Unit = null;
         var _loc4_:Vector.<Unit> = new Vector.<Unit>();
         _loc2_ = 0;
         while(_loc2_ < this.game.actorsOnStage.length)
         {
            if(this.game.actorsOnStage[_loc2_] is Unit)
            {
               _loc3_ = this.game.actorsOnStage[_loc2_] as Unit;
               if(_loc3_.alive && _loc3_.hp > 0 && _loc3_.unitType == param1.unitType && _loc3_.faction == param1.faction)
               {
                  _loc4_.push(_loc3_);
               }
            }
            _loc2_++;
         }
         if(this.kShift)
         {
            _loc2_ = 0;
            while(_loc2_ < this.selectedUnits.length)
            {
               _loc4_.push(this.selectedUnits[_loc2_]);
               _loc2_++;
            }
         }
         if(_loc4_.length > 0)
         {
            this.SelectUnits(_loc4_);
         }
      }
      
      private function drawMove() : void
      {
         this.game.AddActor(new SimpleFx(this.game,FX.MOVE_NORMAL,this.mouse_xPos,0,this.mouse_zPos));
      }
      
      private function drawAttack() : void
      {
         this.game.AddActor(new SimpleFx(this.game,FX.MOVE_ATTACK,this.mouse_xPos,0,this.mouse_zPos));
      }
      
      public function RightClick() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Unit = null;
         if(this.inBuildingPrompt)
         {
            this.CancelBuildingPrompt();
            this.game.hud.Selected_Units(this.selectedUnits);
         }
         else if(this.inWalkPrompt)
         {
            this.CancelWalkPrompt();
            this.game.hud.Selected_Units(this.selectedUnits);
         }
         else if(this.inAttackPrompt)
         {
            this.CancelAttackPrompt();
            this.game.hud.Selected_Units(this.selectedUnits);
         }
         else if(this.selectedBuilding != null && this.selectedBuilding.hasWaypoint)
         {
            this.selectedBuilding.SetWaypoint(this.mouse_xPos,this.mouse_zPos);
         }
         else if(this.selectedUnits.length > 0)
         {
            if(this.overBuilding != null)
            {
               if(this.selectedBuilders && this.overBuilding.faction == Faction.PLAYER)
               {
                  _loc1_ = 0;
                  while(_loc1_ < this.selectedUnits.length)
                  {
                     _loc2_ = this.selectedUnits[_loc1_];
                     if(_loc2_.alive)
                     {
                        _loc2_.Order_Build(this.overBuilding);
                     }
                     _loc1_++;
                  }
                  SoundUtils.Unit_Action(this.selectedUnits[0].xSound,_loc2_.unitType,false);
                  return;
               }
               if(this.overBuilding.faction == Faction.ENEMY)
               {
                  _loc1_ = 0;
                  while(_loc1_ < this.selectedUnits.length)
                  {
                     _loc2_ = this.selectedUnits[_loc1_];
                     if(_loc2_.alive)
                     {
                        _loc2_.Order_AttackBuilding(this.overBuilding);
                     }
                     _loc1_++;
                  }
                  SoundUtils.Unit_Action(this.selectedUnits[0].xSound,_loc2_.unitType,true);
                  return;
               }
            }
            if(this.selectedUnits[0].faction == Faction.PLAYER)
            {
               if(this.overUnit != null)
               {
                  if(this.overUnit.faction == Faction.CRITTER && this.selectedBuilders)
                  {
                     _loc1_ = 0;
                     while(_loc1_ < this.selectedUnits.length)
                     {
                        _loc2_ = this.selectedUnits[_loc1_];
                        if(_loc2_.alive)
                        {
                           _loc2_.Order_Hunt(this.overUnit);
                        }
                        _loc1_++;
                     }
                     SoundUtils.Unit_Action(this.selectedUnits[0].xSound,_loc2_.unitType,false);
                     return;
                  }
                  if(this.overUnit.faction == Faction.ENEMY || this.overUnit.faction == Faction.DARK)
                  {
                     _loc1_ = 0;
                     while(_loc1_ < this.selectedUnits.length)
                     {
                        _loc2_ = this.selectedUnits[_loc1_];
                        if(_loc2_.alive)
                        {
                           _loc2_.Order_AttackUnit(this.overUnit);
                        }
                        _loc1_++;
                     }
                     SoundUtils.Unit_Action(this.selectedUnits[0].xSound,_loc2_.unitType,true);
                     return;
                  }
               }
            }
            if(this.overRessource != null && this.selectedBuilders)
            {
               _loc1_ = 0;
               while(_loc1_ < this.selectedUnits.length)
               {
                  _loc2_ = this.selectedUnits[_loc1_];
                  if(_loc2_.alive)
                  {
                     _loc2_.Order_Gather(this.overRessource);
                  }
                  _loc1_++;
               }
               SoundUtils.Unit_Action(this.selectedUnits[0].xSound,_loc2_.unitType,false);
               return;
            }
            if(this.selectedUnits.length > 0)
            {
               if(this.selectedUnits[0].faction == Faction.PLAYER)
               {
                  _loc1_ = 0;
                  while(_loc1_ < this.selectedUnits.length)
                  {
                     _loc2_ = this.selectedUnits[_loc1_];
                     if(_loc2_.alive)
                     {
                        _loc2_.Order_Move(this.mouse_xPos,this.mouse_zPos,this.kShift);
                     }
                     _loc1_++;
                  }
                  if(this.kShift)
                  {
                     if(this.selectedUnits != null)
                     {
                        if(this.selectedUnits.length != 0)
                        {
                           SoundUtils.Unit_Action(this.selectedUnits[0].xSound,_loc2_.unitType,true);
                        }
                     }
                     this.drawAttack();
                  }
                  else
                  {
                     if(this.selectedUnits != null)
                     {
                        if(this.selectedUnits.length != 0)
                        {
                           SoundUtils.Unit_Action(this.selectedUnits[0].xSound,_loc2_.unitType,false);
                        }
                     }
                     this.drawMove();
                  }
                  return;
               }
            }
         }
         this.UpdateMarkers();
      }
      
      public function OrderTroops_Stop() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Unit = null;
         if(this.selectedUnits.length > 0)
         {
            if(this.selectedUnits[0].faction == Faction.PLAYER)
            {
               _loc1_ = 0;
               while(_loc1_ < this.selectedUnits.length)
               {
                  _loc2_ = this.selectedUnits[_loc1_];
                  if(_loc2_.alive)
                  {
                     _loc2_.Order_Stop();
                  }
                  _loc1_++;
               }
               return;
            }
            SoundUtils.Unit_Action(this.selectedUnits[0].xSound,_loc2_.unitType,false);
         }
      }
      
      public function OrderTroops_Guard() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Unit = null;
         if(this.selectedUnits.length > 0)
         {
            if(this.selectedUnits[0].faction == Faction.PLAYER)
            {
               _loc1_ = 0;
               while(_loc1_ < this.selectedUnits.length)
               {
                  _loc2_ = this.selectedUnits[_loc1_];
                  if(_loc2_.alive)
                  {
                     _loc2_.Order_Guard();
                  }
                  _loc1_++;
               }
               return;
            }
            SoundUtils.Unit_Action(this.selectedUnits[0].xSound,_loc2_.unitType,false);
         }
      }
      
      public function RemoveUnitFromSelection(param1:Unit) : void
      {
         if(this.selectedUnits.indexOf(param1) != -1)
         {
            param1.Deselect();
            this.selectedUnits.splice(this.selectedUnits.indexOf(param1),1);
         }
      }
   }
}

