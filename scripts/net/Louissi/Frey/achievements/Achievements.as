package net.Louissi.Frey.achievements
{
   import com.greensock.TweenMax;
   import flash.display.FrameLabel;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.Louissi.Frey.dataType.AchievementsType;
   import net.Louissi.Frey.dataType.BuildingType;
   import net.Louissi.Frey.dataType.SessionRessourceType;
   import net.Louissi.Frey.dataType.UnitType;
   import net.Louissi.Frey.global.GlobalVariables;
   import net.Louissi.Frey.profile.SaveManager;
   import net.louissi.GameEngine.Global.GlobalVars;
   
   public class Achievements
   {
      
      private static var _instance:Achievements = new Achievements();
      
      private var visual:MovieClip;
      
      private var achievementEvents:Vector.<AchievementEvent>;
      
      public var overButton:Boolean;
      
      private var inWindow:Boolean;
      
      public var labels:Array = [["First Blood","First enemy killed"],["Pest Control","30 Spiders killed"],["To hell and back","100 Enemy troops killed"],["Warlust","500 Enemy troops killed"],["Ritual","10 Chamans killed"],["Community","10 Units recruited"],["Raining Death","100 Archers recruited"],["Siege Expert","20 Catapults recruited"],["The more the merrier","150 Spearmen recruited"],["Healer","200 Heal spell cast"],["Hero","10 Princesses saved"],["Savior","Open 10 Cages"],["Village","Reach a population of 50"],["Town","Reach a population of 100"],["Empire","Reach a population of 150"],["The Watch","Own 10 Towers or Watchtowers"],["Legacy","Own 3 Fortresses"],["Dry Cut","Have 25 Settlers cutting wood at the same time"],["Economist","Own 50 Settlers at once"],["Crushing Power","Own 25 mounted knights"]];
      
      public var keys:Array = ["first","pest","hell","warlust","ritual","community","raining","siege","more","healer","hero","savior","village","town","empire","watch","legacy","dry","economist","crushing"];
      
      public function Achievements()
      {
         super();
         if(_instance)
         {
            throw new Error("Singleton can only be accessed through Singleton.getInstance()");
         }
      }
      
      public static function GetInstance() : Achievements
      {
         return _instance;
      }
      
      public function Init() : void
      {
         var _loc1_:int = 0;
         var _loc2_:MovieClip = null;
         this.visual = new (GlobalVariables.assets_sprites.loaderInfo.applicationDomain.getDefinition("achievements") as Class)() as MovieClip;
         this.achievementEvents = new Vector.<AchievementEvent>();
         GlobalVars.stage.addChild(this.visual);
         this.addButton(this.visual.window.btClose,this.btClose_Clicked);
         _loc1_ = 0;
         while(_loc1_ < 20)
         {
            _loc2_ = this.visual.window["ac" + _loc1_];
            _loc2_.spot = _loc1_;
            _loc2_.gotoAndStop(_loc1_ + 1);
            _loc2_.hitzone.addEventListener(MouseEvent.MOUSE_OVER,this.acOver);
            _loc2_.hitzone.addEventListener(MouseEvent.MOUSE_OUT,this.acOut);
            _loc1_++;
         }
         this.visual.window.visible = false;
         this.visual.bg.alpha = 0;
         this.visual.bg.visible = false;
         this.inWindow = false;
      }
      
      public function CheckAchievements(param1:Boolean = false) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:Boolean = false;
         var _loc6_:Array = null;
         var _loc5_:Boolean = false;
         _loc2_ = 0;
         while(_loc2_ < AchievementsType.TOTAL)
         {
            _loc3_ = this.GetProgress(_loc2_);
            _loc4_ = false;
            if(_loc3_[0] / _loc3_[1] >= 1 || GlobalVariables.gameProfile.Read_Achievement(_loc2_) == 1)
            {
               _loc4_ = true;
            }
            if(_loc4_)
            {
               if(GlobalVariables.gameProfile.Read_Achievement(_loc2_) != 1 || param1)
               {
                  _loc6_ = ["community","dry","town","hero","hell","crushing"];
                  if(_loc6_.indexOf(String(this.keys[_loc2_])) != -1)
                  {
                     trace("[ ACHIEVEMENTS MANAGER ] Send achievement " + this.keys[_loc2_] + " to achievements API");
                     GlobalVars.agi.SubmitAchievement(this.keys[_loc2_]);
                  }
               }
               if(GlobalVariables.gameProfile.Read_Achievement(_loc2_) != 1)
               {
                  this.PopAchievement(_loc2_);
                  GlobalVariables.gameProfile.Track_Achievement(_loc2_,1);
                  _loc5_ = true;
               }
               this.visual.window["ac" + _loc2_].lock.visible = false;
            }
            else
            {
               this.visual.window["ac" + _loc2_].lock.visible = true;
            }
            _loc2_++;
         }
         if(_loc5_ && GlobalVariables.gameProfile.survival)
         {
            SaveManager.GetInstance().Save();
         }
      }
      
      public function Show() : void
      {
         this.CheckAchievements();
         this.inWindow = true;
         this.visual.window.scaleX = 1.1;
         this.visual.window.scaleY = 1.1;
         this.visual.window.visible = true;
         this.visual.bg.alpha = 0;
         this.visual.bg.visible = true;
         TweenMax.to(this.visual.window,0.4,{
            "scaleX":1,
            "scaleY":1
         });
         TweenMax.to(this.visual.bg,0.4,{"alpha":1});
      }
      
      public function Hide() : void
      {
         this.inWindow = false;
         this.visual.window.visible = false;
         this.visual.bg.alpha = 0;
         this.visual.bg.visible = false;
      }
      
      public function ShowDesc(param1:int) : void
      {
         var _loc3_:Array = null;
         this.visual.window.titleTXT.text = this.labels[param1][0];
         this.visual.window.descTXT.text = this.labels[param1][1];
         var _loc2_:Boolean = true;
         if(param1 == AchievementsType.OWN_15_SETTLERS_WOOD || param1 == AchievementsType.KILL_1_ENEMY)
         {
            _loc2_ = false;
         }
         if(_loc2_)
         {
            _loc3_ = this.GetProgress(param1);
            this.visual.window.descTXT.text += " (" + _loc3_[0] + "/" + _loc3_[1] + ")";
         }
      }
      
      public function HideDesc() : void
      {
         this.visual.window.descTXT.text = "";
         this.visual.window.titleTXT.text = "";
      }
      
      public function PopAchievement(param1:int) : void
      {
         var _loc2_:AchievementEvent = new AchievementEvent(param1);
         this.visual.addChild(_loc2_);
         this.achievementEvents.push(_loc2_);
      }
      
      public function CollectGarbage() : void
      {
         var _loc1_:int = 0;
         var _loc2_:AchievementEvent = null;
         var _loc3_:Vector.<AchievementEvent> = new Vector.<AchievementEvent>();
         _loc1_ = 0;
         while(_loc1_ < this.achievementEvents.length)
         {
            _loc2_ = this.achievementEvents[_loc1_];
            if(!_loc2_.alive)
            {
               _loc3_.push(_loc2_);
            }
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc1_];
            this.visual.removeChild(_loc2_);
            this.achievementEvents.splice(this.achievementEvents.indexOf(_loc2_),1);
            _loc1_++;
         }
         _loc2_ = null;
         _loc3_ = null;
      }
      
      private function btClose_Clicked(param1:MouseEvent) : void
      {
         this.Hide();
      }
      
      private function button_Normal_Over(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = MovieClip(param1.currentTarget).parent as MovieClip;
         if(_loc2_.name == "hitzone")
         {
            _loc2_ = _loc2_.parent as MovieClip;
         }
         this.overButton = true;
         TweenMax.to(_loc2_,0.3,{"colorTransform":{
            "exposure":1.1,
            "brightness":1.1
         }});
      }
      
      private function button_Normal_Out(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = MovieClip(param1.currentTarget).parent as MovieClip;
         if(_loc2_.name == "hitzone")
         {
            _loc2_ = _loc2_.parent as MovieClip;
         }
         this.overButton = false;
         TweenMax.to(_loc2_,0.2,{"colorTransform":{
            "exposure":1,
            "brightness":1
         }});
      }
      
      private function addButton(param1:MovieClip, param2:Function) : void
      {
         param1.stop();
         if(param1.hitzone)
         {
            param1 = param1.hitzone;
         }
         param1.buttonMode = true;
         param1.addEventListener(MouseEvent.MOUSE_OVER,this.button_Normal_Over);
         param1.addEventListener(MouseEvent.MOUSE_OUT,this.button_Normal_Out);
         param1.addEventListener(MouseEvent.CLICK,param2);
      }
      
      private function removeButton(param1:MovieClip, param2:Function) : void
      {
         param1.stop();
         if(param1.hitzone)
         {
            param1 = param1.hitzone;
         }
         param1.buttonMode = false;
         param1.removeEventListener(MouseEvent.MOUSE_OVER,this.button_Normal_Over);
         param1.removeEventListener(MouseEvent.MOUSE_OUT,this.button_Normal_Out);
         param1.removeEventListener(MouseEvent.CLICK,param2);
      }
      
      private function hasLabel(param1:MovieClip, param2:String) : Boolean
      {
         var _loc3_:FrameLabel = null;
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < param1.currentLabels.length)
         {
            _loc3_ = param1.currentLabels[_loc4_];
            if(_loc3_.name == param2)
            {
               return true;
            }
            _loc4_++;
         }
         return false;
      }
      
      public function GetProgress(param1:int) : Array
      {
         var _loc2_:Number = 1;
         var _loc3_:Number = 0;
         switch(param1)
         {
            case AchievementsType.BREAK_10_CAGES:
               _loc2_ = 10;
               _loc3_ = GlobalVariables.gameProfile.Read_Building_Destroyed(BuildingType.CAGE);
               break;
            case AchievementsType.SAVE_10_PRINCESSES:
               _loc2_ = 10;
               _loc3_ = GlobalVariables.gameProfile.Read_Princesses();
               break;
            case AchievementsType.HEAL_200_UNITS:
               _loc2_ = 200;
               _loc3_ = GlobalVariables.gameProfile.Read_Heals();
               break;
            case AchievementsType.KILL_10_CHAMAN:
               _loc2_ = 10;
               _loc3_ = GlobalVariables.gameProfile.Read_Unit_Killed_Archive(UnitType.TROLL_CHAMAN);
               break;
            case AchievementsType.KILL_1_ENEMY:
               _loc2_ = 1;
               _loc3_ = GlobalVariables.gameProfile.Read_Enemy_Units_Killed_Archive();
               break;
            case AchievementsType.KILL_100_ENEMY:
               _loc2_ = 100;
               _loc3_ = GlobalVariables.gameProfile.Read_Enemy_Units_Killed_Archive();
               break;
            case AchievementsType.KILL_500_ENEMY:
               _loc2_ = 500;
               _loc3_ = GlobalVariables.gameProfile.Read_Enemy_Units_Killed_Archive();
               break;
            case AchievementsType.KILL_30_SPIDERS:
               _loc2_ = 30;
               _loc3_ = GlobalVariables.gameProfile.Read_Unit_Killed_Archive(UnitType.DARK_SPIDER) + GlobalVariables.gameProfile.Read_Unit_Killed_Archive(UnitType.DARK_MOTHER_SPIDER);
               break;
            case AchievementsType.OWN_10_TOWERS:
               _loc2_ = 10;
               _loc3_ = GlobalVariables.gameProfile.Read_Buildings_Now(BuildingType.TOWER_BLUE) + GlobalVariables.gameProfile.Read_Buildings_Now(BuildingType.WATCHTOWER_BLUE);
               break;
            case AchievementsType.OWN_3_FORTRESSES:
               _loc2_ = 3;
               _loc3_ = GlobalVariables.gameProfile.Read_Buildings_Now(BuildingType.FORTRESS_BLUE);
               break;
            case AchievementsType.OWN_15_SETTLERS_WOOD:
               _loc2_ = 1;
               _loc3_ = 0;
               break;
            case AchievementsType.OWN_25_MOUNTED_KNIGHTS:
               _loc2_ = 25;
               _loc3_ = GlobalVariables.gameProfile.Read_Units_Now(UnitType.PLAYER_HORSE_KNIGHT);
               break;
            case AchievementsType.OWN_50_SETTLERS:
               _loc2_ = 50;
               _loc3_ = GlobalVariables.gameProfile.Read_Units_Now(UnitType.PLAYER_SETTLER);
               break;
            case AchievementsType.POP_50:
               _loc2_ = 50;
               _loc3_ = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POP);
               break;
            case AchievementsType.POP_100:
               _loc2_ = 100;
               _loc3_ = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POP);
               break;
            case AchievementsType.POP_200:
               _loc2_ = 150;
               _loc3_ = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POP);
               break;
            case AchievementsType.RECRUIT_100_ARCHERS:
               _loc2_ = 100;
               _loc3_ = GlobalVariables.gameProfile.Read_Units_Recruited_Archive(UnitType.PLAYER_ARCHER);
               break;
            case AchievementsType.RECRUIT_10_UNITS:
               _loc2_ = 10;
               _loc3_ = 0;
               _loc3_ += GlobalVariables.gameProfile.Read_Units_Recruited_Archive(UnitType.PLAYER_SETTLER);
               _loc3_ += GlobalVariables.gameProfile.Read_Units_Recruited_Archive(UnitType.PLAYER_ARCHER);
               _loc3_ += GlobalVariables.gameProfile.Read_Units_Recruited_Archive(UnitType.PLAYER_SPEARMAN);
               _loc3_ += GlobalVariables.gameProfile.Read_Units_Recruited_Archive(UnitType.PLAYER_HORSE_KNIGHT);
               _loc3_ += GlobalVariables.gameProfile.Read_Units_Recruited_Archive(UnitType.PLAYER_HORSE_SWORDMAN);
               _loc3_ += GlobalVariables.gameProfile.Read_Units_Recruited_Archive(UnitType.PLAYER_SWORDMAN);
               _loc3_ += GlobalVariables.gameProfile.Read_Units_Recruited_Archive(UnitType.PLAYER_WIZARD);
               _loc3_ += GlobalVariables.gameProfile.Read_Units_Recruited_Archive(UnitType.PLAYER_CATAPULT);
               break;
            case AchievementsType.RECRUIT_150_SPEARMEN:
               _loc2_ = 150;
               _loc3_ = GlobalVariables.gameProfile.Read_Units_Recruited_Archive(UnitType.PLAYER_SPEARMAN);
               break;
            case AchievementsType.RECRUIT_20_CATAPULTS:
               _loc2_ = 20;
               _loc3_ = GlobalVariables.gameProfile.Read_Units_Recruited_Archive(UnitType.PLAYER_CATAPULT);
         }
         return [_loc3_,_loc2_];
      }
      
      private function acOver(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = MovieClip(param1.currentTarget).parent as MovieClip;
         if(_loc2_.name == "hitzone")
         {
            _loc2_ = _loc2_.parent as MovieClip;
         }
         this.ShowDesc(_loc2_.spot);
         this.overButton = true;
         TweenMax.to(_loc2_,0.3,{"colorTransform":{
            "exposure":1.2,
            "brightness":1.2
         }});
      }
      
      private function acOut(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = MovieClip(param1.currentTarget).parent as MovieClip;
         if(_loc2_.name == "hitzone")
         {
            _loc2_ = _loc2_.parent as MovieClip;
         }
         this.HideDesc();
         this.overButton = false;
         TweenMax.to(_loc2_,0.2,{"colorTransform":{
            "exposure":1,
            "brightness":1
         }});
      }
   }
}

