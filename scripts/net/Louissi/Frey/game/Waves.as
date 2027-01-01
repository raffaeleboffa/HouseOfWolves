package net.Louissi.Frey.game
{
   import net.Louissi.Frey.dataType.Faction;
   import net.Louissi.Frey.dataType.GameDifficulty;
   import net.Louissi.Frey.dataType.StatType;
   import net.Louissi.Frey.dataType.UnitType;
   import net.Louissi.Frey.game.actors.Unit;
   import net.Louissi.Frey.global.GlobalVariables;
   import net.Louissi.Frey.screens.GameScreen;
   import net.louissi.GameEngine.Global.GlobalVars;
   import net.louissi.GameEngine.Managers.SoundManager;
   import net.louissi.GameEngine.Utils.MathUtils;
   
   public class Waves
   {
      
      private var game:GameScreen;
      
      private var gameMode:int;
      
      public var activeLeft:Boolean;
      
      public var activeRight:Boolean;
      
      public var timerRight:Number;
      
      public var timerRightTotal:Number;
      
      public var timerLeft:Number;
      
      public var timerLeftTotal:Number;
      
      private var packZ:int = 6;
      
      public var waveLeft:Array;
      
      public var waveRight:Array;
      
      public var groupsLeft:Array;
      
      public var groupsRight:Array;
      
      private var descRight:String;
      
      private var descLeft:String;
      
      private var paused:Boolean;
      
      private var checkTimer:Number;
      
      private var packsLeft:Array = [[3,UnitType.DARK_SPIDER],[3,UnitType.TROLL_ARCHER],[2,UnitType.TROLL_SPEARMAN],[1,UnitType.TROLL_SWORDMAN],[6,UnitType.TROLL_SPEARMAN],[6,UnitType.TROLL_ARCHER],[1,UnitType.DARK_MOTHER_SPIDER],[2,UnitType.TROLL_SWORDMAN],[4,UnitType.TROLL_SPEARMAN],[6,UnitType.DARK_SPIDER],[8,UnitType.TROLL_SPEARMAN],[4,UnitType.TROLL_SWORDMAN],[2,UnitType.DARK_MOTHER_SPIDER],[12,UnitType.DARK_SPIDER],[3,UnitType.DARK_MOTHER_SPIDER]];
      
      private var packsRight:Array = [[3,UnitType.ENEMY_SPEARMAN],[3,UnitType.ENEMY_ARCHER],[2,UnitType.ENEMY_SWORDMAN],[6,UnitType.ENEMY_SPEARMAN],[6,UnitType.ENEMY_ARCHER],[1,UnitType.ENEMY_BERZERK],[4,UnitType.ENEMY_SWORDMAN],[1,UnitType.ENEMY_KNIGHT],[1,UnitType.ENEMY_WIZARD],[6,UnitType.ENEMY_ARCHER],[2,UnitType.ENEMY_BERZERK],[2,UnitType.ENEMY_KNIGHT],[1,UnitType.ENEMY_HORSE_KNIGHT],[8,UnitType.ENEMY_SPEARMAN],[3,UnitType.ENEMY_WIZARD],[8,UnitType.ENEMY_SWORDMAN],[3,UnitType.ENEMY_BERZERK],[4,UnitType.ENEMY_KNIGHT],[4,UnitType.ENEMY_HORSE_KNIGHT],[6,UnitType.ENEMY_WIZARD],[12,UnitType.ENEMY_SPEARMAN],[6,UnitType.ENEMY_ARCHER],[6,UnitType.ENEMY_KNIGHT],[12,UnitType.ENEMY_SWORDMAN],[4,UnitType.ENEMY_BERZERK],[8,UnitType.ENEMY_HORSE_KNIGHT],[8,UnitType.ENEMY_WIZARD]];
      
      public function Waves(param1:GameScreen, param2:Boolean)
      {
         super();
         this.game = param1;
         this.timerLeft = 0;
         this.timerRight = 0;
         this.activeLeft = false;
         this.activeRight = false;
         this.groupsLeft = new Array();
         this.groupsRight = new Array();
         this.checkTimer = 0;
         this.NewRound();
      }
      
      public function Destroy() : void
      {
         this.groupsLeft = null;
         this.groupsRight = null;
      }
      
      public function Render(param1:Number) : void
      {
         this.checkTimer += param1;
         if(this.checkTimer >= 0.5)
         {
            this.checkTimer = 0;
            if(GlobalVariables.gameProfile.Read_Stat(StatType.SWITCH_WAVES) == 0)
            {
               this.paused = true;
            }
            else
            {
               this.paused = false;
            }
         }
         if(!this.paused)
         {
            if(this.activeLeft)
            {
               this.timerLeft += param1;
               this.game.hud.Waves_Report_Left(this.timerLeft,this.timerLeftTotal);
               if(this.timerLeft >= this.timerLeftTotal)
               {
                  this.SpawnWaveLeft();
               }
            }
            if(this.activeRight)
            {
               this.timerRight += param1;
               this.game.hud.Waves_Report_Right(this.timerRight,this.timerRightTotal);
               if(this.timerRight >= this.timerRightTotal)
               {
                  this.SpawnWaveRight();
               }
            }
         }
      }
      
      public function GetDescRight() : String
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         this.descRight = "";
         if(this.activeRight)
         {
            _loc1_ = 0;
            while(_loc1_ < this.groupsRight.length)
            {
               if(_loc1_ != 0)
               {
                  this.descRight += "\n";
               }
               _loc2_ = int(this.groupsRight[_loc1_]);
               _loc3_ = int(this.packsRight[_loc2_][0]);
               _loc4_ = int(this.packsRight[_loc2_][1]);
               this.descRight += _loc3_ + "x " + GlobalVariables.stats_units[_loc4_][7];
               _loc1_++;
            }
            return this.descRight;
         }
         return "No wave info";
      }
      
      public function GetDescLeft() : String
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         this.descLeft = "";
         if(this.activeLeft)
         {
            _loc1_ = 0;
            while(_loc1_ < this.groupsLeft.length)
            {
               if(_loc1_ != 0)
               {
                  this.descLeft += "\n";
               }
               _loc2_ = int(this.groupsLeft[_loc1_]);
               _loc3_ = int(this.packsLeft[_loc2_][0]);
               _loc4_ = int(this.packsLeft[_loc2_][1]);
               this.descLeft += _loc3_ + "x " + GlobalVariables.stats_units[_loc4_][7];
               _loc1_++;
            }
            return this.descLeft;
         }
         return "No wave info";
      }
      
      public function NewWaveRight(param1:Number, param2:Number, param3:int) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         this.groupsRight = new Array();
         this.waveRight = new Array();
         this.timerRight = 0;
         this.timerRightTotal = param2;
         this.descRight = "";
         var _loc6_:int = Math.ceil(Math.min(0,param1 * (this.packsRight.length - 1) * 0.3));
         var _loc7_:int = Math.ceil(Math.max(3,param1 * (this.packsRight.length - 1)));
         _loc4_ = 0;
         while(_loc4_ < param3)
         {
            this.groupsRight.push(MathUtils.getRandomInt(_loc6_,_loc7_));
            _loc4_++;
         }
         this.activeRight = true;
         this.game.hud.Waves_Started_Right();
      }
      
      public function NewWaveLeft(param1:Number, param2:Number, param3:int) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         this.groupsLeft = new Array();
         this.waveLeft = new Array();
         this.timerLeft = 0;
         this.timerLeftTotal = param2;
         this.descLeft = "";
         var _loc6_:int = Math.ceil(Math.min(0,param1 * (this.packsLeft.length - 1) * 0.3));
         var _loc7_:int = Math.ceil(Math.max(3,param1 * (this.packsLeft.length - 1)));
         _loc4_ = 0;
         while(_loc4_ < param3)
         {
            this.groupsLeft.push(MathUtils.getRandomInt(_loc6_,_loc7_));
            _loc4_++;
         }
         this.activeLeft = true;
         this.game.hud.Waves_Started_Left();
      }
      
      public function SpawnWaveLeft() : void
      {
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc18_:int = 0;
         var _loc19_:int = 0;
         var _loc20_:Number = NaN;
         var _loc21_:Unit = null;
         SoundManager.GetInstance().PlaySound("event_wave");
         var _loc1_:int = 12;
         var _loc2_:int = 20;
         var _loc3_:int = 6;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = -1;
         var _loc11_:int = 0;
         var _loc12_:int = 70;
         var _loc13_:int = this.game.world.viewMin - 100;
         var _loc14_:int = 0;
         var _loc17_:int = Faction.ENEMY;
         _loc15_ = 0;
         while(_loc15_ < this.groupsLeft.length)
         {
            _loc5_ = 0;
            _loc10_ = int(this.packsLeft[this.groupsLeft[_loc15_]][1]);
            _loc7_ = int(this.packsLeft[this.groupsLeft[_loc15_]][0]);
            _loc4_ = Math.min(_loc3_,_loc7_);
            _loc6_ = 0;
            _loc8_ = _loc4_ * _loc1_;
            _loc14_ = (100 - _loc8_) / 2;
            _loc18_ = 0;
            while(_loc18_ < _loc7_)
            {
               _loc20_ = _loc14_ + _loc5_ * _loc1_;
               _loc19_ = _loc13_ - _loc6_ * _loc2_;
               _loc21_ = this.game.CreateUnit(0,_loc10_,_loc17_,_loc19_,0,_loc20_);
               _loc21_.Order_Move(this.game.world.viewMax + GlobalVars.stageWidth,_loc20_,true);
               if(++_loc5_ >= _loc4_)
               {
                  _loc5_ = 0;
                  _loc6_++;
               }
               _loc18_++;
            }
            _loc9_ = _loc6_ * _loc2_;
            _loc13_ -= _loc9_ + _loc12_;
            _loc15_++;
         }
         this.waveLeft = new Array();
         this.activeLeft = false;
         this.timerLeft = 0;
         this.game.hud.Waves_Spawned_Left();
      }
      
      public function SpawnWaveRight() : void
      {
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc18_:int = 0;
         var _loc19_:int = 0;
         var _loc20_:Number = NaN;
         var _loc21_:Unit = null;
         SoundManager.GetInstance().PlaySound("event_wave");
         SoundManager.GetInstance().PlaySound("announcer_wave" + MathUtils.getRandomInt(1,3));
         var _loc1_:int = 12;
         var _loc2_:int = 20;
         var _loc3_:int = 6;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = -1;
         var _loc11_:int = 0;
         var _loc12_:int = 70;
         var _loc13_:int = this.game.world.viewMax + GlobalVars.stageWidth;
         var _loc14_:int = 0;
         var _loc17_:int = Faction.ENEMY;
         _loc15_ = 0;
         while(_loc15_ < this.groupsRight.length)
         {
            _loc5_ = 0;
            _loc10_ = int(this.packsRight[this.groupsRight[_loc15_]][1]);
            _loc7_ = int(this.packsRight[this.groupsRight[_loc15_]][0]);
            _loc4_ = Math.min(_loc3_,_loc7_);
            _loc6_ = 0;
            _loc8_ = _loc4_ * _loc1_;
            _loc14_ = (100 - _loc8_) / 2;
            _loc18_ = 0;
            while(_loc18_ < _loc7_)
            {
               _loc20_ = _loc14_ + _loc5_ * _loc1_;
               _loc19_ = _loc13_ + _loc6_ * _loc2_;
               _loc21_ = this.game.CreateUnit(0,_loc10_,_loc17_,_loc19_,0,_loc20_);
               _loc21_.Order_Move(this.game.world.viewMin,_loc20_,true);
               if(++_loc5_ >= _loc4_)
               {
                  _loc5_ = 0;
                  _loc6_++;
               }
               _loc18_++;
            }
            _loc9_ = _loc6_ * _loc2_;
            _loc13_ += _loc9_ + _loc12_;
            _loc15_++;
         }
         this.waveRight = new Array();
         this.activeRight = false;
         this.timerRight = 0;
         this.game.hud.Waves_Spawned_Right();
         this.NewRound();
      }
      
      private function NewRound() : void
      {
         var _loc4_:Number = NaN;
         var _loc1_:Number = 0;
         var _loc2_:int = 0;
         var _loc3_:Number = 0;
         if(GlobalVariables.gameProfile.survival)
         {
            _loc4_ = GlobalVariables.gameProfile.Read_Timer() / 60 / 2.5;
            _loc3_ = Math.max(45,Math.min(180,180 - Math.round(_loc4_) * 30));
            _loc2_ = Math.min(20,1 + Math.round(_loc4_ * 2));
            _loc1_ = Math.min(1,_loc4_ / 6);
            this.NewWaveRight(_loc1_,_loc3_,_loc2_);
         }
         else if(GlobalVariables.gameProfile.Read_Difficulty() == GameDifficulty.EASY)
         {
            _loc4_ = this.game.world.viewMax / (100 * this.game.world.sectionWidth);
            _loc1_ = Math.min(1,_loc4_);
            _loc3_ = Math.min(600,300 + Math.round(_loc4_ * 10) * 30);
            _loc2_ = Math.min(5,1 + Math.round(_loc4_ * 4));
            this.NewWaveRight(_loc1_,_loc3_,_loc2_);
         }
         else if(GlobalVariables.gameProfile.Read_Difficulty() == GameDifficulty.NORMAL)
         {
            _loc4_ = this.game.world.viewMax / (75 * this.game.world.sectionWidth);
            _loc1_ = Math.min(1,_loc4_);
            _loc3_ = Math.min(420,240 + Math.round(_loc4_ * 10) * 18);
            _loc2_ = Math.min(7,1 + Math.round(_loc4_ * 5));
            this.NewWaveRight(_loc1_,_loc3_,_loc2_);
         }
         else
         {
            _loc4_ = this.game.world.viewMax / (50 * this.game.world.sectionWidth);
            _loc1_ = Math.min(1,_loc4_);
            _loc3_ = Math.min(300,200 + Math.round(_loc4_ * 10) * 10);
            _loc2_ = Math.min(10,1 + Math.round(_loc4_ * 7));
            this.NewWaveRight(_loc1_,_loc3_,_loc2_);
            this.NewWaveLeft(_loc1_,_loc3_,_loc2_);
         }
      }
   }
}

