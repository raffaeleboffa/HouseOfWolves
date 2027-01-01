package net.Louissi.Frey.game.level
{
   import flash.display.Sprite;
   import net.Louissi.Frey.dataType.GameDifficulty;
   import net.Louissi.Frey.dataType.StatType;
   import net.Louissi.Frey.global.GlobalVariables;
   import net.Louissi.Frey.screens.GameScreen;
   import net.Louissi.Frey.utils.TrigLUT;
   import net.louissi.GameEngine.Global.GlobalVars;
   
   public class World
   {
      
      private var cosLUT:TrigLUT;
      
      private var currentSector:WorldSection;
      
      private var currentSectorId:int;
      
      public var sectors:Vector.<WorldSection>;
      
      public var sectorIdsList:Vector.<int>;
      
      public var debugDisplay:Sprite;
      
      public var viewMin:int;
      
      public var viewMax:int;
      
      private const distInit:int = 5;
      
      public var sectionWidth:int = 224;
      
      public var game:GameScreen;
      
      public var finalId:int;
      
      public var minimapRatio:Number = 0.1;
      
      public var attackLeft:Boolean = false;
      
      public var attackRight:Boolean = false;
      
      public var attackLeftCoord:int;
      
      public var attackRightCoord:int;
      
      public function World(param1:GameScreen)
      {
         super();
         this.cosLUT = new TrigLUT(4,Math.cos);
         this.debugDisplay = new Sprite();
         this.viewMax = -GlobalVars.stageWidth / 2;
         this.viewMin = -GlobalVars.stageWidth / 2;
         this.sectors = new Vector.<WorldSection>();
         this.sectorIdsList = new Vector.<int>();
         switch(GlobalVariables.gameProfile.Read_Stat(StatType.GAME_DIFFICULTY))
         {
            case GameDifficulty.EASY:
               this.finalId = 25;
               break;
            case GameDifficulty.NORMAL:
               this.finalId = 33;
               break;
            case GameDifficulty.HARD:
               this.finalId = 40;
         }
         this.currentSectorId = -300000;
         this.game = param1;
      }
      
      public function Destroy() : void
      {
         var _loc1_:int = 0;
         var _loc2_:WorldSection = null;
         _loc1_ = 0;
         while(_loc1_ < this.sectors.length)
         {
            this.sectors[_loc1_].Destroy();
            _loc1_++;
         }
         this.sectors = new Vector.<WorldSection>();
         this.cosLUT = null;
      }
      
      public function UpdateViewLimits(param1:int) : void
      {
         var _loc2_:int = param1 * this.sectionWidth;
         var _loc3_:int = param1 * this.sectionWidth - GlobalVars.stageWidth + this.sectionWidth;
         if(this.viewMin > _loc2_)
         {
            this.viewMin = _loc2_;
         }
         else if(_loc3_ > this.viewMax)
         {
            this.viewMax = _loc3_;
         }
      }
      
      public function Render(param1:Number) : void
      {
         this.RenderSectors(param1);
         this.checkSectors(param1);
      }
      
      public function CheckAttacks() : void
      {
         var _loc4_:int = 0;
         var _loc5_:WorldSection = null;
         var _loc6_:int = 0;
         this.attackLeft = false;
         this.attackRight = false;
         this.attackLeftCoord = this.game.cameraX + GlobalVars.stageWidth / 2;
         this.attackRightCoord = this.game.cameraX + GlobalVars.stageWidth / 2;
         var _loc1_:int = Math.floor((this.game.cameraX + GlobalVars.stageWidth / 2) / this.sectionWidth);
         var _loc2_:int = _loc1_ - 2;
         var _loc3_:int = _loc1_ + 2;
         _loc4_ = 0;
         while(_loc4_ < this.sectors.length)
         {
            _loc5_ = this.sectors[_loc4_];
            _loc6_ = _loc5_.id * this.sectionWidth + this.sectionWidth / 2;
            if(_loc5_.id < _loc2_ && _loc5_.underAttack)
            {
               this.attackLeft = true;
               if(_loc6_ > this.attackLeftCoord)
               {
                  this.attackLeftCoord = _loc6_;
               }
            }
            else if(_loc5_.id > _loc3_ && _loc5_.underAttack)
            {
               this.attackRight = true;
               if(_loc6_ < this.attackRightCoord)
               {
                  this.attackRightCoord = _loc6_;
               }
            }
            _loc4_++;
         }
      }
      
      public function LoadSector(param1:int, param2:Boolean, param3:int, param4:int, param5:Boolean, param6:int, param7:int, param8:int, param9:Boolean, param10:int, param11:int, param12:int) : void
      {
         var _loc13_:WorldSection = this.InitSector(param1,true);
         _loc13_.Load(param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
      
      private function checkSectors(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = Math.floor(this.game.cameraX / this.sectionWidth);
         if(_loc2_ < 0)
         {
            if(Math.abs(_loc2_) > GlobalVariables.gameProfile.Read_Stat(StatType.SWITCH_LIMIT_LEFT))
            {
               return;
            }
         }
         if(_loc2_ > 0)
         {
            if(_loc2_ > GlobalVariables.gameProfile.Read_Stat(StatType.SWITCH_LIMIT_RIGHT))
            {
               return;
            }
         }
         if(this.currentSectorId != _loc2_)
         {
            this.currentSectorId = _loc2_;
            this.InitSector(_loc2_);
            _loc3_ = 1;
            while(_loc3_ <= this.distInit)
            {
               this.InitSector(_loc2_ + _loc3_);
               this.InitSector(_loc2_ - _loc3_);
               _loc3_++;
            }
         }
      }
      
      public function CheckSectorsAll() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = Math.floor(this.game.cameraX / this.sectionWidth);
         if(_loc1_ < 0)
         {
            if(Math.abs(_loc1_) > GlobalVariables.gameProfile.Read_Stat(StatType.SWITCH_LIMIT_LEFT))
            {
               _loc1_ = -GlobalVariables.gameProfile.Read_Stat(StatType.SWITCH_LIMIT_LEFT);
            }
         }
         if(_loc1_ > 0)
         {
            if(_loc1_ > GlobalVariables.gameProfile.Read_Stat(StatType.SWITCH_LIMIT_RIGHT))
            {
               _loc1_ = GlobalVariables.gameProfile.Read_Stat(StatType.SWITCH_LIMIT_RIGHT);
            }
         }
         this.currentSectorId = _loc1_;
         this.InitSector(_loc1_);
         _loc2_ = 1;
         while(_loc2_ <= this.distInit)
         {
            this.InitSector(_loc1_ + _loc2_);
            this.InitSector(_loc1_ - _loc2_);
            _loc2_++;
         }
      }
      
      public function UpdateFOVs() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this.sectors.length)
         {
            this.sectors[_loc1_].CheckFov(true);
            _loc1_++;
         }
      }
      
      public function RenderSectors(param1:Number) : void
      {
         var _loc2_:WorldSection = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this.sectors.length)
         {
            _loc2_ = this.sectors[_loc3_];
            _loc2_.Render(param1);
            _loc3_++;
         }
      }
      
      public function UpdateSectorsMinimap() : void
      {
         var _loc1_:WorldSection = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.sectors.length)
         {
            _loc1_ = this.sectors[_loc2_];
            if(_loc1_.minimapSector != null)
            {
               _loc1_.minimapSector.Udpate();
            }
            _loc2_++;
         }
      }
      
      public function InitSector(param1:int, param2:Boolean = false) : WorldSection
      {
         var _loc4_:WorldSection = null;
         var _loc3_:int = this.sectorIdsList.indexOf(param1);
         if(_loc3_ == -1)
         {
            _loc4_ = new WorldSection(this,param1,param2);
            this.sectorIdsList.push(param1);
            this.sectors.push(_loc4_);
            _loc4_.StickToMinimap();
            this.UpdateSectorsMinimap();
         }
         return _loc4_;
      }
      
      public function GetGroundElevation(param1:Number) : Number
      {
         var _loc5_:WorldSection = null;
         var _loc6_:WorldSection = null;
         var _loc7_:int = 0;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc2_:int = Math.floor(param1 / this.sectionWidth);
         var _loc3_:Boolean = Math.floor((param1 + this.sectionWidth / 2) / this.sectionWidth) != _loc2_;
         var _loc4_:int = this.sectorIdsList.indexOf(_loc2_);
         if(_loc4_ != -1)
         {
            _loc5_ = this.sectors[_loc4_];
            if(_loc3_)
            {
               _loc7_ = this.sectorIdsList.indexOf(_loc2_ + 1);
               if(_loc7_ != -1)
               {
                  _loc6_ = this.sectors[_loc7_];
                  _loc8_ = (param1 - (_loc2_ * this.sectionWidth + this.sectionWidth / 2)) / this.sectionWidth;
                  if(_loc8_ < 0.25)
                  {
                     return _loc5_.elevation;
                  }
                  if(_loc8_ > 0.75)
                  {
                     return _loc6_.elevation;
                  }
                  _loc9_ = 1 - (Math.cos((_loc8_ - 0.25) * 2 * Math.PI) / 2 + 0.5);
                  _loc10_ = _loc6_.elevation - _loc5_.elevation;
                  return _loc5_.elevation + _loc9_ * _loc10_;
               }
               return _loc5_.elevation;
            }
            _loc7_ = this.sectorIdsList.indexOf(_loc2_ - 1);
            if(_loc7_ != -1)
            {
               _loc6_ = this.sectors[_loc7_];
               _loc8_ = (_loc2_ * this.sectionWidth + this.sectionWidth / 2 - param1) / this.sectionWidth;
               if(_loc8_ < 0.25)
               {
                  return _loc5_.elevation;
               }
               if(_loc8_ > 0.75)
               {
                  return _loc6_.elevation;
               }
               _loc9_ = 1 - (Math.cos((_loc8_ - 0.25) * 2 * Math.PI) / 2 + 0.5);
               _loc10_ = _loc6_.elevation - _loc5_.elevation;
               return _loc5_.elevation + _loc9_ * _loc10_;
            }
            return _loc5_.elevation;
         }
         return 0;
      }
   }
}

