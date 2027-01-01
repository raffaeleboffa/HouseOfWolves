package net.Louissi.Frey.game.hud
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Cubic;
   import com.greensock.easing.Elastic;
   import flash.display.FrameLabel;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.ui.Keyboard;
   import net.Louissi.Frey.achievements.Achievements;
   import net.Louissi.Frey.dataType.AchievementsType;
   import net.Louissi.Frey.dataType.BuildingType;
   import net.Louissi.Frey.dataType.Faction;
   import net.Louissi.Frey.dataType.ObjectiveType;
   import net.Louissi.Frey.dataType.PopupType;
   import net.Louissi.Frey.dataType.ProfileDataType;
   import net.Louissi.Frey.dataType.RessourceType;
   import net.Louissi.Frey.dataType.ScoreType;
   import net.Louissi.Frey.dataType.SessionRessourceType;
   import net.Louissi.Frey.dataType.StatType;
   import net.Louissi.Frey.dataType.UnitType;
   import net.Louissi.Frey.dataType.UpgradeType;
   import net.Louissi.Frey.game.actors.Building;
   import net.Louissi.Frey.game.actors.Ressource;
   import net.Louissi.Frey.game.actors.Unit;
   import net.Louissi.Frey.global.GlobalVariables;
   import net.Louissi.Frey.profile.SaveManager;
   import net.Louissi.Frey.screens.GameScreen;
   import net.Louissi.Frey.screens.MainMenu;
   import net.louissi.GameEngine.Global.GlobalVars;
   import net.louissi.GameEngine.Interfaces.IScreen;
   import net.louissi.GameEngine.Managers.ScreenManager;
   import net.louissi.GameEngine.Managers.SoundManager;
   import net.louissi.GameEngine.Transitions.Transition_Checkers;
   import net.louissi.GameEngine.Utils.MathUtils;
   
   public class Hud
   {
      
      public static const BTN_WALK:int = 0;
      
      public static const BTN_WALK_ATTACK:int = 1;
      
      public static const BTN_GUARD:int = 2;
      
      public static const BTN_STOP:int = 3;
      
      public static const BTN_BUILD:int = 4;
      
      public static const BTN_BACK:int = 5;
      
      public static const BTN_BUILD_1:int = 6;
      
      public static const BTN_BUILD_2:int = 7;
      
      public static const BTN_BUILD_3:int = 8;
      
      public static const BTN_BUILD_4:int = 9;
      
      public static const BTN_BUILD_5:int = 10;
      
      public static const BTN_BUILD_6:int = 11;
      
      public static const BTN_BUILD_7:int = 12;
      
      public static const BTN_BUILD_8:int = 13;
      
      public static const BTN_BUILD_9:int = 14;
      
      public static const BTN_BUILD_10:int = 15;
      
      public static const BTN_BUILD_11:int = 16;
      
      public static const BTN_BUILD_12:int = 17;
      
      public static const BTN_BUILD_13:int = 18;
      
      public static const BTN_BUILD_14:int = 19;
      
      public static const BTN_BUILD_15:int = 20;
      
      public static const BTN_BUILD_16:int = 21;
      
      public static const BTN_RECRUIT_SETTLER:int = 22;
      
      public static const BTN_RECRUIT_SPEARMAN:int = 23;
      
      public static const BTN_RECRUIT_ARCHER:int = 24;
      
      public static const BTN_RECRUIT_SWORDMAN:int = 25;
      
      public static const BTN_RECRUIT_HORSE_SWORDMAN:int = 26;
      
      public static const BTN_RECRUIT_WIZARD:int = 27;
      
      public static const BTN_RECRUIT_KNIGHT:int = 28;
      
      public static const BTN_RECRUIT_HORSE_KNIGHT:int = 29;
      
      public static const BTN_RECRUIT_CATAPULT:int = 30;
      
      public static const BTN_UPGRADE_SPEAR1:int = 31;
      
      public static const BTN_UPGRADE_SPEAR2:int = 32;
      
      public static const BTN_UPGRADE_ARROW1:int = 33;
      
      public static const BTN_UPGRADE_ARROW2:int = 34;
      
      public static const BTN_UPGRADE_SWORD1:int = 35;
      
      public static const BTN_UPGRADE_SWORD2:int = 36;
      
      public static const BTN_UPGRADE_ARMOR1:int = 37;
      
      public static const BTN_UPGRADE_ARMOR2:int = 38;
      
      public static const BTN_UPGRADE_BOW1:int = 39;
      
      public static const BTN_UPGRADE_BOW2:int = 40;
      
      public static const BTN_UPGRADE_CATAPULT:int = 41;
      
      public static const BTN_UPGRADE_HORSE:int = 42;
      
      public static const BTN_UPGRADE_KNIGHT:int = 43;
      
      public static const BTN_UPGRADE_WIZARD:int = 44;
      
      public static const BTN_TUT_LOCKED:int = 45;
      
      public static const TASK_NONE:int = 0;
      
      public static const TASK_WOOD:int = 1;
      
      public static const TASK_ROCK:int = 2;
      
      public static const TASK_IRON:int = 3;
      
      public static const TASK_GOLD:int = 4;
      
      public static const TASK_FOOD:int = 5;
      
      public static const TASK_BUILD:int = 6;
      
      public var workers:Array;
      
      public var workers_index:Array;
      
      public var visual:MovieClip;
      
      public var over:Boolean;
      
      public var overButton:Boolean;
      
      public var overButtonSpot:int;
      
      public var overButtonSettler:Boolean;
      
      public var overButtonSettlerSpot:int;
      
      public var overWaveRight:Boolean;
      
      public var overWaveLeft:Boolean;
      
      public var inPopup:Boolean;
      
      public var inMenu:Boolean;
      
      private var game:GameScreen;
      
      private var kShift:Boolean;
      
      private var kClosePopup:Boolean;
      
      private var currentPopUp:int;
      
      private var popUpTimer:Number;
      
      private var buttons_shortcuts:Array;
      
      private var buttons_type:Array;
      
      private var buttons_captions:Array;
      
      private var buttons_locked:Array;
      
      private var maxButtons:int;
      
      private var selectedUnits:Vector.<Unit>;
      
      private var selectedBuilding:Building;
      
      private var selectedRessource:Ressource;
      
      private var hasBuilders:Boolean;
      
      public var showingBuildingPrice:int;
      
      public var showingUnitPrice:int;
      
      public var showingUpgradePrice:int;
      
      public var showingCard:Boolean;
      
      public var showingCardUnit:int;
      
      public var showingCardBuilding:int;
      
      public var showingCardUpgrade:int;
      
      public var showingCardUnitPrice:int;
      
      public var showingCardBuildingPrice:int;
      
      public var showingCardUpgradePrice:int;
      
      public var showingWaveRight:Boolean;
      
      public var showingWaveLeft:Boolean;
      
      private var showPriceTimer:Number;
      
      private var healthTimer:Number;
      
      private var nextPopUps:Array;
      
      private var timerTimer:Number;
      
      private var waveDescW:int;
      
      private var waveDescH:int;
      
      private var displayedObjectiveId:int;
      
      private var indicatorsTimer:Number;
      
      public function Hud(param1:GameScreen)
      {
         var _loc2_:MovieClip = null;
         var _loc3_:int = 0;
         super();
         this.game = param1;
         this.kShift = false;
         this.kClosePopup = false;
         this.maxButtons = 12;
         this.over = false;
         this.overButton = false;
         this.overButtonSettler = false;
         this.overButtonSpot = -1;
         this.overButtonSettlerSpot = -1;
         this.overWaveLeft = false;
         this.overWaveRight = false;
         this.showingWaveLeft = false;
         this.showingWaveRight = false;
         this.workers_index = [0,0,0,0,0,0,0];
         this.showPriceTimer = 0;
         this.showingBuildingPrice = -1;
         this.showingUnitPrice = -1;
         this.showingUpgradePrice = -1;
         this.showingCardUnit = -1;
         this.showingCardBuilding = -1;
         this.showingCardUpgrade = -1;
         this.showingCardUnitPrice = -1;
         this.showingCardBuildingPrice = -1;
         this.showingCardUpgradePrice = -1;
         this.visual = new (GlobalVariables.assets_sprites.loaderInfo.applicationDomain.getDefinition("hud"))() as MovieClip;
         this.buttons_type = new Array(this.maxButtons);
         this.buttons_shortcuts = new Array(this.maxButtons);
         this.buttons_captions = new Array(this.maxButtons);
         this.buttons_locked = new Array(this.maxButtons);
         this.selectedUnits = new Vector.<Unit>();
         this.hasBuilders = false;
         this.healthTimer = 0.05;
         this.inPopup = false;
         this.inMenu = false;
         this.currentPopUp = -1;
         this.nextPopUps = new Array();
         this.popUpTimer = 0;
         this.timerTimer = 0;
         this.waveDescW = 0;
         this.waveDescH = 0;
         this.displayedObjectiveId = -1;
         this.indicatorsTimer = 0;
         this.visual.selection.overlay.alpha = 0;
         this.visual.selection.overlay.addEventListener(MouseEvent.MOUSE_OVER,this.button_Shield_Over);
         this.visual.selection.overlay.addEventListener(MouseEvent.MOUSE_OUT,this.button_Shield_Out);
         this.visual.selection.overlay.addEventListener(MouseEvent.CLICK,this.button_Shield_Click);
         this.visual.message.alpha = 0;
         this.visual.message.messageTXT.text = "";
         this.visual.message.scaleX = 1.2;
         this.visual.message.scaleY = 1.2;
         this.visual.message.mouseEnabled = false;
         this.visual.message.mouseChildren = false;
         this.visual.popup.content.gotoAndStop(1);
         this.visual.popup.visible = false;
         this.visual.popup.btNext.buttonMode = true;
         this.addButton(this.visual.popup.btNext,this.button_PopUpClose_Clicked);
         this.addButton(this.visual.popup.btSkip,this.button_PopUp_Skip_Clicked);
         this.visual.res0.icon.gotoAndStop(1);
         this.visual.res1.icon.gotoAndStop(2);
         this.visual.res2.icon.gotoAndStop(3);
         this.visual.res3.icon.gotoAndStop(4);
         this.visual.res4.icon.gotoAndStop(5);
         this.visual.res5.icon.gotoAndStop(6);
         this.visual.res0.green.alpha = 0;
         this.visual.res0.red.alpha = 0;
         this.visual.res1.green.alpha = 0;
         this.visual.res1.red.alpha = 0;
         this.visual.res2.green.alpha = 0;
         this.visual.res2.red.alpha = 0;
         this.visual.res3.green.alpha = 0;
         this.visual.res3.red.alpha = 0;
         this.visual.res4.green.alpha = 0;
         this.visual.res4.red.alpha = 0;
         this.visual.res5.green.alpha = 0;
         this.visual.res5.red.alpha = 0;
         this.visual.card.mouseEnabled = false;
         this.visual.card.mouseChildren = false;
         this.visual.card.icon.gotoAndStop(1);
         this.visual.card.res0.icon.gotoAndStop(1);
         this.visual.card.res1.icon.gotoAndStop(2);
         this.visual.card.res2.icon.gotoAndStop(3);
         this.visual.card.res3.icon.gotoAndStop(4);
         this.visual.card.res4.icon.gotoAndStop(5);
         this.visual.card.res5.icon.gotoAndStop(6);
         this.visual.card.res0.green.visible = false;
         this.visual.card.res0.red.visible = false;
         this.visual.card.res1.green.visible = false;
         this.visual.card.res1.red.visible = false;
         this.visual.card.res2.green.visible = false;
         this.visual.card.res2.red.visible = false;
         this.visual.card.res3.green.visible = false;
         this.visual.card.res3.red.visible = false;
         this.visual.card.res4.green.visible = false;
         this.visual.card.res4.red.visible = false;
         this.visual.card.res5.green.visible = false;
         this.visual.card.res5.red.visible = false;
         this.visual.settlers.icons.mouseEnabled = false;
         this.visual.settlers.icons.mouseChildren = false;
         this.visual.settlers.bg.mouseEnabled = false;
         this.visual.settlers.bg.mouseChildren = false;
         _loc3_ = 0;
         while(_loc3_ < 7)
         {
            this.visual.settlers["txt" + _loc3_].mouseEnabled = false;
            _loc2_ = this.visual.settlers["bt" + _loc3_];
            _loc2_.spot = _loc3_;
            _loc2_.hitzone.addEventListener(MouseEvent.MOUSE_OVER,this.button_Settler_Over);
            _loc2_.hitzone.addEventListener(MouseEvent.MOUSE_OUT,this.button_Settler_Out);
            _loc3_++;
         }
         this.visual.endGame.visible = false;
         this.visual.endGame.bg.alpha = 0;
         this.visual.endGame.bg2.alpha = 0;
         this.visual.endGame.win.visible = false;
         this.visual.endGame.win.alpha = 0;
         this.visual.endGame.win.scaleX = 1.2;
         this.visual.endGame.win.scaleY = 1.2;
         this.visual.endGame.lost.visible = false;
         this.visual.endGame.lost.alpha = 0;
         this.visual.endGame.lost.scaleX = 1.2;
         this.visual.endGame.lost.scaleY = 1.2;
         this.addButton(this.visual.endGame.lost.btQuit,this.button_EndGame_Quit_Clicked);
         this.addButton(this.visual.endGame.lost.btLoad,this.button_EndGame_Lost_Load_Clicked);
         this.addButton(this.visual.endGame.lost.btMoreGames,this.button_EndGame_MoreGames_Clicked);
         this.addButton(this.visual.endGame.win.btMoreGames,this.button_EndGame_MoreGames_Clicked);
         this.addButton(this.visual.endGame.win.btSubmit,this.button_EndGame_Win_Submit_Clicked);
         this.addButton(this.visual.endGame.win.btView,this.button_EndGame_Win_ViewScores_Clicked);
         this.addButton(this.visual.endGame.win.btContinue,this.button_EndGame_Continue_Clicked);
         this.addButton(this.visual.endGame.win.btQuit,this.button_EndGame_Win_SaveAndQuit_Clicked);
         this.addButton(this.visual.endGame.survival.btQuit,this.button_EndGame_Quit_Clicked);
         this.addButton(this.visual.endGame.survival.btRetry,this.button_EndGame_Survival_Retry_Clicked);
         this.addButton(this.visual.endGame.survival.btMoreGames,this.button_EndGame_MoreGames_Clicked);
         this.addButton(this.visual.endGame.survival.btView,this.button_EndGame_Survival_ViewScores_Clicked);
         this.addButton(this.visual.endGame.survival.btSubmit,this.button_EndGame_Survival_Submit_Clicked);
         this.visual.pauseMenu.visible = false;
         this.visual.pauseMenu.menu.visible = false;
         this.visual.pauseMenu.bg.visible = false;
         this.visual.pauseMenu.bg.alpha = 0;
         this.visual.pauseMenu.quit.visible = false;
         this.visual.pauseMenu.menu.sliderS.bar.scaleX = GlobalVariables.gameProfile.profileData[ProfileDataType.OPTION_VOLUME_FX] / 100;
         this.visual.pauseMenu.menu.sliderM.bar.scaleX = GlobalVariables.gameProfile.profileData[ProfileDataType.OPTION_VOLUME_MUSIC] / 100;
         SoundManager.GetInstance().SetMusicVolume(GlobalVariables.gameProfile.profileData[ProfileDataType.OPTION_VOLUME_MUSIC] / 100);
         SoundManager.GetInstance().SetSoundsVolume(GlobalVariables.gameProfile.profileData[ProfileDataType.OPTION_VOLUME_FX] / 100);
         this.addButton(this.visual.pauseMenu.menu.sliderM,this.button_slider_music);
         this.addButton(this.visual.pauseMenu.menu.sliderS,this.button_slider_sound);
         this.addButton(this.visual.btMenu,this.button_Menu_Clicked);
         this.addButton(this.visual.pauseMenu.menu.btResume,this.button_PauseMenu_Resume_Clicked);
         this.addButton(this.visual.pauseMenu.menu.btAchievements,this.button_PauseMenu_Achievements_Clicked);
         this.addButton(this.visual.pauseMenu.menu.btQuit,this.button_PauseMenu_Quit_Clicked);
         this.addButton(this.visual.pauseMenu.menu.btSave,this.button_PauseMenu_Save_Clicked);
         this.addButton(this.visual.pauseMenu.menu.btTimes,this.button_PauseMenu_Times_Clicked);
         this.addButton(this.visual.pauseMenu.quit.btResume,this.button_PauseMenu_Stay_Clicked);
         this.addButton(this.visual.pauseMenu.quit.btQuit,this.button_PauseMenu_QuitConfirm_Clicked);
         if(GlobalVariables.gameProfile.survival)
         {
            this.visual.pauseMenu.menu.btSave.visible = false;
         }
         this.addButton(this.visual.objective,this.button_Objective_Clicked);
         this.addButton(this.visual.minimap,this.button_Minimap_Clicked);
         this.visual.attackLeft.bg.scaleX = -1;
         this.addButton(this.visual.attackRight,this.button_AttackRight_Clicked);
         this.addButton(this.visual.attackLeft,this.button_AttackLeft_Clicked);
         this.addButton(this.visual.btSkip,this.button_Tutorial_Skip_Clicked);
         if(SaveManager.GetInstance().GetStatus(SaveManager.GetInstance().selectedSpot) > 1)
         {
            this.visual.btSkip.visible = false;
         }
         this.visual.waveRight.visible = false;
         this.visual.waveRight.progress.gotoAndStop(1);
         this.visual.waveLeft.visible = false;
         this.visual.waveLeft.progress.gotoAndStop(1);
         this.visual.waveDesc.mouseEnabled = false;
         this.visual.waveDesc.mouseChildren = false;
         this.visual.waveRight.hitzone.addEventListener(MouseEvent.MOUSE_OVER,this.button_WaveRight_Over);
         this.visual.waveRight.hitzone.addEventListener(MouseEvent.MOUSE_OUT,this.button_WaveRight_Out);
         this.visual.waveLeft.hitzone.addEventListener(MouseEvent.MOUSE_OVER,this.button_WaveLeft_Over);
         this.visual.waveLeft.hitzone.addEventListener(MouseEvent.MOUSE_OUT,this.button_WaveLeft_Out);
         this.visual.incomingRight.stop();
         this.visual.incomingLeft.stop();
         this.visual.card.visible = false;
         this.visual.card.icon.gotoAndStop(1);
         this.Selection_Clear();
         this.ActionBar_Clear();
         this.UpdateRessources();
      }
      
      public function Destroy() : void
      {
         var _loc1_:MovieClip = null;
         var _loc2_:int = 0;
         this.Selection_Clear();
         this.ActionBar_Clear();
         this.game = null;
         this.workers_index = [];
         this.buttons_type = new Array(this.maxButtons);
         this.buttons_shortcuts = new Array(this.maxButtons);
         this.buttons_captions = new Array(this.maxButtons);
         this.buttons_locked = new Array(this.maxButtons);
         this.selectedUnits = new Vector.<Unit>();
         this.nextPopUps = new Array();
         this.visual.selection.overlay.removeEventListener(MouseEvent.MOUSE_OVER,this.button_Shield_Over);
         this.visual.selection.overlay.removeEventListener(MouseEvent.MOUSE_OUT,this.button_Shield_Out);
         this.visual.selection.overlay.removeEventListener(MouseEvent.CLICK,this.button_Shield_Click);
         this.removeButton(this.visual.popup.btNext,this.button_PopUpClose_Clicked);
         this.removeButton(this.visual.popup.btSkip,this.button_PopUp_Skip_Clicked);
         _loc2_ = 0;
         while(_loc2_ < 7)
         {
            this.visual.settlers["txt" + _loc2_].mouseEnabled = false;
            _loc1_ = this.visual.settlers["bt" + _loc2_];
            _loc1_.spot = _loc2_;
            _loc1_.hitzone.removeEventListener(MouseEvent.MOUSE_OVER,this.button_Settler_Over);
            _loc1_.hitzone.removeEventListener(MouseEvent.MOUSE_OUT,this.button_Settler_Out);
            _loc2_++;
         }
         this.removeButton(this.visual.endGame.lost.btQuit,this.button_EndGame_Quit_Clicked);
         this.removeButton(this.visual.endGame.lost.btLoad,this.button_EndGame_Lost_Load_Clicked);
         this.removeButton(this.visual.endGame.lost.btMoreGames,this.button_EndGame_MoreGames_Clicked);
         this.removeButton(this.visual.endGame.win.btMoreGames,this.button_EndGame_MoreGames_Clicked);
         this.removeButton(this.visual.endGame.win.btSubmit,this.button_EndGame_Win_Submit_Clicked);
         this.removeButton(this.visual.endGame.win.btView,this.button_EndGame_Win_ViewScores_Clicked);
         this.removeButton(this.visual.endGame.win.btContinue,this.button_EndGame_Continue_Clicked);
         this.removeButton(this.visual.endGame.win.btQuit,this.button_EndGame_Win_SaveAndQuit_Clicked);
         this.removeButton(this.visual.endGame.survival.btQuit,this.button_EndGame_Quit_Clicked);
         this.removeButton(this.visual.endGame.survival.btRetry,this.button_EndGame_Survival_Retry_Clicked);
         this.removeButton(this.visual.endGame.survival.btMoreGames,this.button_EndGame_MoreGames_Clicked);
         this.removeButton(this.visual.endGame.survival.btView,this.button_EndGame_Survival_ViewScores_Clicked);
         this.removeButton(this.visual.endGame.survival.btSubmit,this.button_EndGame_Survival_Submit_Clicked);
         this.removeButton(this.visual.btMenu,this.button_Menu_Clicked);
         this.removeButton(this.visual.pauseMenu.menu.btResume,this.button_PauseMenu_Resume_Clicked);
         this.removeButton(this.visual.pauseMenu.menu.btAchievements,this.button_PauseMenu_Achievements_Clicked);
         this.removeButton(this.visual.pauseMenu.menu.btQuit,this.button_PauseMenu_Quit_Clicked);
         this.removeButton(this.visual.pauseMenu.menu.btSave,this.button_PauseMenu_Save_Clicked);
         this.removeButton(this.visual.pauseMenu.menu.btTimes,this.button_PauseMenu_Times_Clicked);
         this.removeButton(this.visual.pauseMenu.quit.btResume,this.button_PauseMenu_Stay_Clicked);
         this.removeButton(this.visual.pauseMenu.quit.btQuit,this.button_PauseMenu_QuitConfirm_Clicked);
         if(GlobalVariables.gameProfile.survival)
         {
            this.visual.pauseMenu.menu.btSave.visible = false;
         }
         this.removeButton(this.visual.objective,this.button_Objective_Clicked);
         this.removeButton(this.visual.minimap,this.button_Minimap_Clicked);
         this.removeButton(this.visual.attackRight,this.button_AttackRight_Clicked);
         this.removeButton(this.visual.attackLeft,this.button_AttackLeft_Clicked);
         this.removeButton(this.visual.btSkip,this.button_Tutorial_Skip_Clicked);
         this.visual.waveRight.hitzone.removeEventListener(MouseEvent.MOUSE_OVER,this.button_WaveRight_Over);
         this.visual.waveRight.hitzone.removeEventListener(MouseEvent.MOUSE_OUT,this.button_WaveRight_Out);
         this.visual.waveLeft.hitzone.removeEventListener(MouseEvent.MOUSE_OVER,this.button_WaveLeft_Over);
         this.visual.waveLeft.hitzone.removeEventListener(MouseEvent.MOUSE_OUT,this.button_WaveLeft_Out);
         this.visual = null;
      }
      
      public function Refresh() : void
      {
         if(!this.game.control.inAttackPrompt && !this.game.control.inWalkPrompt && !this.game.control.inBuildingPrompt)
         {
            if(this.selectedUnits != null)
            {
               this.Selected_Units(this.selectedUnits);
            }
            if(this.selectedRessource != null)
            {
               this.Selected_Ressource(this.selectedRessource);
            }
            if(this.selectedBuilding != null)
            {
               this.Selected_Building(this.selectedBuilding);
            }
         }
         this.ActionBar_Refresh();
      }
      
      public function ActionBar_Refresh() : void
      {
         var _loc1_:int = 0;
         trace("refreshing hud buttons");
         _loc1_ = 0;
         while(_loc1_ < this.maxButtons)
         {
            if(this.buttons_type[_loc1_] != -1)
            {
               this.actionBar_SetButton(_loc1_,this.buttons_type[_loc1_],this.buttons_shortcuts[_loc1_],this.buttons_captions[_loc1_],this.overButtonSpot);
            }
            _loc1_++;
         }
      }
      
      public function Pause_Display() : void
      {
         this.inPopup = true;
         this.visual.pauseMenu.visible = true;
         this.visual.pauseMenu.bg.visible = true;
         this.visual.pauseMenu.menu.visible = true;
         this.visual.pauseMenu.quit.visible = false;
         this.visual.pauseMenu.menu.scaleX = 1.2;
         this.visual.pauseMenu.menu.scaleY = 1.2;
         TweenMax.to(this.visual.pauseMenu.menu,0.2,{
            "scaleX":1,
            "scaleY":1
         });
         TweenMax.to(this.visual.pauseMenu.bg,0.2,{"alpha":1});
      }
      
      public function Pause_PromptQuit() : void
      {
         this.inPopup = true;
         this.visual.pauseMenu.visible = true;
         this.visual.pauseMenu.bg.visible = true;
         this.visual.pauseMenu.menu.visible = false;
         this.visual.pauseMenu.quit.visible = true;
         this.visual.pauseMenu.quit.scaleX = 1.2;
         this.visual.pauseMenu.quit.scaleY = 1.2;
         TweenMax.to(this.visual.pauseMenu.menu,0.2,{
            "scaleX":1,
            "scaleY":1
         });
         TweenMax.to(this.visual.pauseMenu.bg,0.2,{"alpha":1});
      }
      
      public function Pause_Close() : void
      {
         this.inPopup = false;
         this.visual.pauseMenu.bg.visible = false;
         this.visual.pauseMenu.menu.visible = false;
         this.visual.pauseMenu.quit.visible = false;
         this.visual.pauseMenu.bg.alpha = 0;
      }
      
      public function Waves_Started_Right() : void
      {
         TweenMax.killTweensOf(this.visual.waveRight);
         this.visual.waveRight.visible = true;
         this.visual.waveRight.scaleX = 1.2;
         this.visual.waveRight.scaleY = 1.2;
         TweenMax.to(this.visual.waveRight,1,{
            "scaleX":1,
            "scaleY":1
         });
         this.visual.waveRight.progress.gotoAndStop(1);
      }
      
      public function Waves_Started_Left() : void
      {
         TweenMax.killTweensOf(this.visual.waveLeft);
         this.visual.waveLeft.visible = true;
         this.visual.waveLeft.scaleX = 1.2;
         this.visual.waveLeft.scaleY = 1.2;
         TweenMax.to(this.visual.waveLeft,1,{
            "scaleX":1,
            "scaleY":1
         });
         this.visual.waveLeft.progress.gotoAndStop(1);
      }
      
      public function Waves_Spawned_Right() : void
      {
         this.visual.waveRight.visible = false;
         this.visual.incomingRight.play();
         this.visual.waveRight.progress.gotoAndStop(100);
         this.showingWaveRight = false;
      }
      
      public function Waves_Spawned_Left() : void
      {
         this.visual.waveLeft.visible = false;
         this.visual.incomingLeft.play();
         this.visual.waveLeft.progress.gotoAndStop(100);
         this.showingWaveLeft = false;
      }
      
      public function Waves_Report_Right(param1:Number, param2:Number) : void
      {
         var _loc3_:int = Math.ceil(param1 / param2 * 100);
         this.visual.waveRight.progress.gotoAndStop(_loc3_);
      }
      
      public function Waves_Report_Left(param1:Number, param2:Number) : void
      {
         var _loc3_:int = Math.ceil(param1 / param2 * 100);
         this.visual.waveLeft.progress.gotoAndStop(_loc3_);
      }
      
      public function Tutorial_End() : void
      {
         this.PopUp_Hide();
         this.visual.btSkip.visible = false;
      }
      
      public function EndGame_Show(param1:Boolean, param2:Boolean) : void
      {
         this.visual.endGame.visible = true;
         this.inPopup = true;
         if(param1)
         {
            this.visual.endGame.bg2.alpha = 0;
            this.visual.endGame.bg2.visible = true;
            this.visual.endGame.bg.visible = false;
            this.visual.endGame.win.alpha = 1;
            this.visual.endGame.lost.visible = false;
            this.visual.endGame.survival.visible = false;
            this.visual.endGame.win.visible = true;
            this.visual.endGame.win.scaleX = 1.2;
            this.visual.endGame.win.scaleY = 1.2;
            this.visual.endGame.win.timeTXT.text = MathUtils.getTimeString(GlobalVariables.gameProfile.Read_Timer());
            this.visual.endGame.win.newbest.visible = param2;
            TweenMax.to(this.visual.endGame.win,1,{
               "scaleX":1,
               "scaleY":1,
               "ease":Elastic.easeOut
            });
            TweenMax.to(this.visual.endGame.bg2,1,{"alpha":1});
         }
         else if(GlobalVariables.gameProfile.survival)
         {
            this.visual.endGame.bg.alpha = 0;
            this.visual.endGame.bg.visible = true;
            this.visual.endGame.bg2.visible = false;
            this.visual.endGame.survival.alpha = 1;
            this.visual.endGame.lost.visible = false;
            this.visual.endGame.survival.visible = true;
            this.visual.endGame.win.visible = false;
            this.visual.endGame.survival.scaleX = 1.2;
            this.visual.endGame.survival.scaleY = 1.2;
            this.visual.endGame.survival.timeTXT.text = MathUtils.getTimeString(GlobalVariables.gameProfile.Read_Timer());
            this.visual.endGame.survival.newbest.visible = param2;
            TweenMax.to(this.visual.endGame.survival,1,{
               "scaleX":1,
               "scaleY":1,
               "ease":Elastic.easeOut
            });
            TweenMax.to(this.visual.endGame.bg,1,{"alpha":1});
         }
         else
         {
            this.visual.endGame.bg.alpha = 0;
            this.visual.endGame.bg.visible = true;
            this.visual.endGame.bg2.visible = false;
            this.visual.endGame.lost.alpha = 1;
            this.visual.endGame.win.visible = false;
            this.visual.endGame.survival.visible = false;
            this.visual.endGame.lost.visible = true;
            this.visual.endGame.lost.scaleX = 1.2;
            this.visual.endGame.lost.scaleY = 1.2;
            TweenMax.to(this.visual.endGame.lost,1,{
               "scaleX":1,
               "scaleY":1,
               "ease":Elastic.easeOut
            });
            TweenMax.to(this.visual.endGame.bg,1,{"alpha":1});
         }
      }
      
      public function PopUp_Display_FromObjective(param1:int) : void
      {
         switch(param1)
         {
            case ObjectiveType.INTRO:
               this.PopUp_Queue(PopupType.WELCOME);
               break;
            case ObjectiveType.SELECT_SETTLER:
               this.PopUp_Queue(PopupType.SELECTING_UNITS);
               break;
            case ObjectiveType.MOVE_SETTLER:
               this.PopUp_Queue(PopupType.MOVING_UNITS);
               break;
            case ObjectiveType.REPAIR_TOWER:
               this.PopUp_Queue(PopupType.REPAIRING);
               break;
            case ObjectiveType.BUILD_HUT:
               this.PopUp_Queue(PopupType.BUILDING);
               break;
            case ObjectiveType.GATHER_5_WOOD:
               this.PopUp_Queue(PopupType.RESSOURCES);
               break;
            case ObjectiveType.RECRUIT_5_SETTLERS:
               this.PopUp_Queue(PopupType.RECRUITING);
               break;
            case ObjectiveType.GATHER_25_FOOD:
               this.PopUp_Queue(PopupType.FOOD);
               break;
            case ObjectiveType.SLAY_3_DARK:
               this.PopUp_Queue(PopupType.DARK_CREATURES);
               break;
            case ObjectiveType.BUILD_BARRACK:
               this.PopUp_Queue(PopupType.BARRACKS_ARCHERY);
               break;
            case ObjectiveType.SLAY_3_ENEMY_TROOPS:
               this.PopUp_Queue(PopupType.WAVES);
               break;
            case ObjectiveType.DESTROY_2_ENEMY_BUILDINGS:
               this.PopUp_Queue(PopupType.LORD_VILERECK_STORY);
               break;
            case ObjectiveType.BUILD_BLACKSMITH:
               this.PopUp_Queue(PopupType.UPGRADES);
               break;
            case ObjectiveType.BUILD_CASTLE:
               this.PopUp_Queue(PopupType.SPECIAL_UNITS);
               break;
            case ObjectiveType.KILL_LORD_VILERECK:
               this.PopUp_Queue(PopupType.CONCLUSION);
               break;
            case ObjectiveType.UNLIMITED_MODE:
               this.PopUp_Queue(PopupType.UNLIMITED);
               break;
            case ObjectiveType.SURVIVAL:
               this.PopUp_Queue(PopupType.SURVIVAL);
         }
      }
      
      public function PopUp_Queue(param1:int) : void
      {
         GlobalVariables.gameProfile.Track_Viewed_Popup(param1);
         this.nextPopUps.push(param1);
      }
      
      public function PopUp_Display(param1:int) : void
      {
         this.kClosePopup = false;
         this.inPopup = true;
         this.currentPopUp = param1;
         this.visual.popup.content.gotoAndStop(param1 + 1);
         this.visual.popup.content.alpha = 0.5;
         this.visual.popup.content.scaleX = 1.1;
         this.visual.popup.content.scaleY = 1.1;
         this.visual.popup.visible = true;
         this.visual.popup.bg.alpha = 0;
         this.visual.popup.btNext.y = 405;
         this.visual.popup.btSkip.y = 405;
         TweenMax.to(this.visual.popup.bg,0.3,{
            "alpha":0.7,
            "ease":Cubic.easeInOut
         });
         TweenMax.to(this.visual.popup.content,0.5,{
            "scaleX":1,
            "scaleY":1,
            "alpha":1,
            "ease":Cubic.easeOut
         });
         TweenMax.to(this.visual.popup.btNext,1,{
            "delay":0.1,
            "y":405,
            "ease":Cubic.easeOut
         });
         if(this.currentPopUp < PopupType.CONCLUSION)
         {
            TweenMax.to(this.visual.popup.btSkip,1,{
               "delay":0.1,
               "y":405,
               "ease":Cubic.easeOut
            });
            this.visual.popup.btSkip.visible = true;
         }
         else
         {
            this.visual.popup.btSkip.visible = false;
         }
      }
      
      public function PopUp_Hide() : void
      {
         this.inPopup = false;
         this.currentPopUp = -1;
         this.visual.popup.visible = false;
      }
      
      public function Objective_Display(param1:int) : void
      {
         this.displayedObjectiveId = param1;
         this.visual.objective.icon.gotoAndStop(param1 + 1);
         this.Objective_UpdateTitle();
      }
      
      public function Objective_UpdateTitle() : void
      {
         var _loc1_:int = 0;
         this.visual.objective.labelTXT.text = ObjectiveType.LABELS[this.displayedObjectiveId];
         if(this.displayedObjectiveId == ObjectiveType.RECRUIT_5_SETTLERS)
         {
            this.visual.objective.labelTXT.text += " (" + GlobalVariables.gameProfile.Read_Units_Recruited(UnitType.PLAYER_SETTLER) + "/5)";
         }
         else if(this.displayedObjectiveId == ObjectiveType.DESTROY_2_ENEMY_BUILDINGS)
         {
            _loc1_ = GlobalVariables.gameProfile.Read_Enemy_Buildings_Destroyed();
            this.visual.objective.labelTXT.text += " (" + _loc1_ + "/3)";
         }
         else if(this.displayedObjectiveId == ObjectiveType.GATHER_25_FOOD)
         {
            this.visual.objective.labelTXT.text += " (" + GlobalVariables.gameProfile.Read_Ressource_Gained(SessionRessourceType.RESSOURCE_FOOD) + "/25)";
         }
         else if(this.displayedObjectiveId == ObjectiveType.GATHER_5_WOOD)
         {
            this.visual.objective.labelTXT.text += " (" + GlobalVariables.gameProfile.Read_Ressource_Gained(SessionRessourceType.RESSOURCE_WOOD) + "/14)";
         }
         else if(this.displayedObjectiveId == ObjectiveType.SLAY_3_DARK)
         {
            _loc1_ = GlobalVariables.gameProfile.Read_Dark_Units_Killed();
            this.visual.objective.labelTXT.text += " (" + _loc1_ + "/3)";
         }
         else if(this.displayedObjectiveId == ObjectiveType.SLAY_3_ENEMY_TROOPS)
         {
            _loc1_ = GlobalVariables.gameProfile.Read_Enemy_Units_Killed();
            this.visual.objective.labelTXT.text += " (" + _loc1_ + "/3)";
         }
      }
      
      public function Objective_Hide() : void
      {
         this.displayedObjectiveId = -1;
         this.visual.objective.visible = false;
      }
      
      public function Alert_Display(param1:String) : void
      {
         TweenMax.killTweensOf(this.visual.message);
         TweenMax.killDelayedCallsTo(this.visual.message);
         this.visual.message.alpha = 1;
         this.visual.message.messageTXT.text = param1;
         this.visual.message.scaleX = 1.3;
         this.visual.message.scaleY = 1.3;
         TweenMax.to(this.visual.message,0.9,{
            "scaleX":1,
            "scaleY":1,
            "ease":Elastic.easeOut
         });
         TweenMax.to(this.visual.message,0.2,{
            "delay":1,
            "scaleX":0,
            "scaleY":0,
            "ease":Cubic.easeIn
         });
      }
      
      public function Workers_Update() : void
      {
         var _loc2_:Unit = null;
         var _loc3_:int = 0;
         this.workers = [[],[],[],[],[],[],[]];
         var _loc1_:int = 0;
         _loc3_ = 0;
         for(; _loc3_ < this.game.actorsUnits.length; _loc3_++)
         {
            _loc2_ = this.game.actorsUnits[_loc3_] as Unit;
            if(_loc2_.faction != Faction.PLAYER)
            {
               continue;
            }
            if(_loc2_.unitType != UnitType.PLAYER_SETTLER)
            {
               continue;
            }
            _loc1_++;
            switch(_loc2_.state)
            {
               case Unit.STATE_CHOP:
                  if(_loc2_.targetRessource != null)
                  {
                     if(_loc2_.targetRessource.ressourceType == RessourceType.WOOD)
                     {
                        this.workers[TASK_WOOD].push(_loc2_);
                     }
                     else if(_loc2_.targetRessource.ressourceType == RessourceType.ROCK)
                     {
                        this.workers[TASK_ROCK].push(_loc2_);
                     }
                     else if(_loc2_.targetRessource.ressourceType == RessourceType.IRON)
                     {
                        this.workers[TASK_IRON].push(_loc2_);
                     }
                     else if(_loc2_.targetRessource.ressourceType == RessourceType.GOLD)
                     {
                        this.workers[TASK_GOLD].push(_loc2_);
                     }
                     else if(_loc2_.targetRessource.ressourceType == RessourceType.DEER || _loc2_.targetRessource.ressourceType == RessourceType.CHICKEN || _loc2_.targetRessource.ressourceType == RessourceType.PIG)
                     {
                        this.workers[TASK_FOOD].push(_loc2_);
                     }
                  }
                  break;
               case Unit.STATE_RETURN_RESSOURCE:
                  if(_loc2_.targetRessource != null)
                  {
                     if(_loc2_.targetRessource.ressourceType == RessourceType.WOOD)
                     {
                        this.workers[TASK_WOOD].push(_loc2_);
                     }
                     else if(_loc2_.targetRessource.ressourceType == RessourceType.ROCK)
                     {
                        this.workers[TASK_ROCK].push(_loc2_);
                     }
                     else if(_loc2_.targetRessource.ressourceType == RessourceType.IRON)
                     {
                        this.workers[TASK_IRON].push(_loc2_);
                     }
                     else if(_loc2_.targetRessource.ressourceType == RessourceType.GOLD)
                     {
                        this.workers[TASK_GOLD].push(_loc2_);
                     }
                     else if(_loc2_.targetRessource.ressourceType == RessourceType.DEER || _loc2_.targetRessource.ressourceType == RessourceType.CHICKEN || _loc2_.targetRessource.ressourceType == RessourceType.PIG)
                     {
                        this.workers[TASK_FOOD].push(_loc2_);
                     }
                  }
                  break;
               case Unit.STATE_ATTACK_UNIT:
                  if(_loc2_.targetUnit != null)
                  {
                     if(_loc2_.targetUnit.faction == Faction.CRITTER)
                     {
                        this.workers[TASK_FOOD].push(_loc2_);
                     }
                     else
                     {
                        this.workers[TASK_NONE].push(_loc2_);
                     }
                  }
                  else
                  {
                     this.workers[TASK_NONE].push(_loc2_);
                  }
                  break;
               case Unit.STATE_IDLE:
               case Unit.STATE_MOVETO:
               case Unit.STATE_ATTACK_BUILDING:
                  this.workers[TASK_NONE].push(_loc2_);
                  break;
               case Unit.STATE_BUILD_BUILDING:
                  this.workers[TASK_BUILD].push(_loc2_);
            }
         }
         _loc3_ = 0;
         while(_loc3_ <= 6)
         {
            this.visual.settlers["txt" + _loc3_].text = this.workers[_loc3_].length;
            _loc3_++;
         }
         if(this.workers[TASK_WOOD].length >= 25)
         {
            if(GlobalVariables.gameProfile.Read_Achievement(AchievementsType.OWN_15_SETTLERS_WOOD) == 0)
            {
               GlobalVariables.gameProfile.Track_Achievement(AchievementsType.OWN_15_SETTLERS_WOOD,1);
               Achievements.GetInstance().PopAchievement(AchievementsType.OWN_15_SETTLERS_WOOD);
               GlobalVars.agi.SubmitAchievement("dry");
            }
         }
      }
      
      public function KeyPressed(param1:int, param2:Boolean) : void
      {
         var _loc3_:int = 0;
         switch(param1)
         {
            case Keyboard.SHIFT:
               this.kShift = param2;
               break;
            case Keyboard.SPACE:
               if(this.inPopup)
               {
                  this.kClosePopup = param2;
               }
               else
               {
                  this.kClosePopup = false;
               }
         }
         if(this.kClosePopup && this.inPopup)
         {
            this.button_PopUpClose_Clicked(null);
         }
         if(!this.inPopup && param2)
         {
            _loc3_ = this.buttons_shortcuts.indexOf(param1);
            if(_loc3_ != -1)
            {
               this.button_ActionBar_Clicked(_loc3_,true);
            }
         }
      }
      
      public function MouseUp() : void
      {
         this.game.control.MouseUp();
         if(this.overButtonSpot != -1)
         {
            this.button_ActionBar_Clicked(this.overButtonSpot);
         }
         else if(this.overButtonSettlerSpot != -1)
         {
            this.button_Settler_Clicked(this.overButtonSettlerSpot);
         }
      }
      
      public function MouseDown() : void
      {
         if(!this.over || !this.overButton)
         {
            this.game.control.MouseDown();
         }
      }
      
      public function RightClick() : void
      {
         if(!this.over)
         {
            this.game.control.RightClick();
         }
      }
      
      public function Render(param1:Number) : void
      {
         var _loc3_:int = 0;
         if(this.nextPopUps.length > 0)
         {
            this.popUpTimer += param1;
            if(this.popUpTimer >= 0.5)
            {
               this.popUpTimer = 0;
               _loc3_ = this.nextPopUps.shift();
               this.PopUp_Display(_loc3_);
            }
         }
         if(this.showingCard)
         {
            this.visual.card.x = Math.max(180,GlobalVars.stage.mouseX);
            this.visual.card.y = GlobalVars.stage.mouseY - 50 - this.visual.card.bg.height;
         }
         this.healthTimer += param1;
         if(this.selectedUnits != null)
         {
            if(this.healthTimer >= 0.2)
            {
               this.healthTimer = 0;
               if(this.selectedUnits.length == 1)
               {
                  this.visual.selection.hb.bar.scaleX = this.selectedUnits[0].hp / this.selectedUnits[0].hpMax;
                  this.visual.selection.hb.hpTXT.text = Math.round(this.selectedUnits[0].hp) + "/" + Math.round(this.selectedUnits[0].hpMax);
               }
               else if(this.selectedBuilding != null)
               {
                  this.visual.selection.hb.bar.scaleX = this.selectedBuilding.hp / this.selectedBuilding.hpMax;
                  this.visual.selection.hb.hpTXT.text = Math.round(this.selectedBuilding.hp) + "/" + Math.round(this.selectedBuilding.hpMax);
               }
               else if(this.selectedRessource != null)
               {
                  this.visual.selection.hb2.bar.scaleX = this.selectedRessource.qt / this.selectedRessource.qtMax;
                  this.visual.selection.hb2.hpTXT.text = this.selectedRessource.qt + "/" + this.selectedRessource.qtMax;
               }
            }
         }
         this.timerTimer += param1;
         if(this.timerTimer >= 1)
         {
            --this.timerTimer;
            this.visual.timerTXT.text = MathUtils.getTimeString(GlobalVariables.gameProfile.Read_Timer());
         }
         var _loc2_:int = Math.round(-(this.game.cameraX + GlobalVars.stageWidth / 2) * this.game.world.minimapRatio);
         this.visual.minimap.sectors.x = _loc2_;
         this.visual.minimap.units.x = _loc2_;
         this.visual.minimap.buildings.x = _loc2_;
         if(this.overWaveLeft && !this.showingWaveLeft)
         {
            this.showingWaveLeft = true;
            this.visual.waveDesc.visible = true;
            this.visual.waveDesc.descTXT.text = this.game.waves.GetDescLeft();
            this.waveDescW = Math.max(116,this.visual.waveDesc.descTXT.textWidth + 12);
            this.waveDescH = this.visual.waveDesc.descTXT.textHeight + 50;
            this.visual.waveDesc.bg.height = this.waveDescH;
            this.visual.waveDesc.bg.width = this.waveDescW;
            this.visual.waveDesc.timer.y = this.waveDescH;
            this.visual.waveDesc.timer.x = this.waveDescW / 2;
         }
         if(this.overWaveRight && !this.showingWaveRight)
         {
            this.showingWaveRight = true;
            this.visual.waveDesc.visible = true;
            this.visual.waveDesc.descTXT.text = this.game.waves.GetDescRight();
            this.waveDescW = Math.max(116,this.visual.waveDesc.descTXT.textWidth + 12);
            this.waveDescH = this.visual.waveDesc.descTXT.textHeight + 50;
            this.visual.waveDesc.bg.height = this.waveDescH;
            this.visual.waveDesc.bg.width = this.waveDescW;
            this.visual.waveDesc.timer.y = this.waveDescH;
            this.visual.waveDesc.timer.x = this.waveDescW / 2;
         }
         if(!this.overWaveRight)
         {
            this.showingWaveRight = false;
         }
         if(!this.overWaveLeft)
         {
            this.showingWaveLeft = false;
         }
         if(!this.showingWaveLeft && !this.showingWaveRight)
         {
            this.visual.waveDesc.visible = false;
         }
         if(this.showingWaveLeft)
         {
            this.visual.waveDesc.timer.timeTXT.text = MathUtils.getTimeString(this.game.waves.timerLeftTotal - this.game.waves.timerLeft);
            this.visual.waveDesc.x = GlobalVars.stage.mouseX + 10;
            this.visual.waveDesc.y = GlobalVars.stage.mouseY + 10;
         }
         else if(this.showingWaveRight)
         {
            this.visual.waveDesc.timer.timeTXT.text = MathUtils.getTimeString(this.game.waves.timerRightTotal - this.game.waves.timerRight);
            this.visual.waveDesc.x = GlobalVars.stage.mouseX - this.waveDescW - 10;
            this.visual.waveDesc.y = GlobalVars.stage.mouseY + 10;
         }
         this.indicatorsTimer += param1;
         if(this.indicatorsTimer >= 0.5)
         {
            this.game.world.CheckAttacks();
            if(this.game.world.attackLeft && !this.visual.attackLeft.visible)
            {
               this.visual.attackLeft.visible = true;
               this.visual.attackLeft.scaleX = 1.2;
               this.visual.attackLeft.scaleY = 1.2;
               TweenMax.to(this.visual.attackLeft,0.3,{
                  "scaleX":1,
                  "scaleY":1
               });
               SoundManager.GetInstance().PlaySound("announcer_attack" + MathUtils.getRandomInt(1,3));
            }
            else if(!this.game.world.attackLeft && Boolean(this.visual.attackLeft.visible))
            {
               this.visual.attackLeft.visible = false;
            }
            if(this.game.world.attackRight && !this.visual.attackRight.visible)
            {
               this.visual.attackRight.visible = true;
               this.visual.attackRight.scaleX = 1.2;
               this.visual.attackRight.scaleY = 1.2;
               TweenMax.to(this.visual.attackRight,0.3,{
                  "scaleX":1,
                  "scaleY":1
               });
               SoundManager.GetInstance().PlaySound("announcer_attack" + MathUtils.getRandomInt(1,3));
            }
            else if(!this.game.world.attackRight && Boolean(this.visual.attackRight.visible))
            {
               this.visual.attackRight.visible = false;
            }
            this.indicatorsTimer = 0;
         }
         this.over = false;
         if(this.visual.mouseY > 360 || this.visual.mouseY < 30)
         {
            this.over = true;
         }
         if(this.overButton)
         {
            this.over = true;
         }
         if(this.game.control.inBuildingPrompt && this.showingBuildingPrice != -1)
         {
            this.showPriceTimer += param1;
            if(this.showPriceTimer >= 0.5)
            {
               this.Price_Show_Building(this.showingBuildingPrice);
               this.showPriceTimer = 0;
            }
         }
      }
      
      public function UpdateRessources() : void
      {
         var _loc1_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_WOOD);
         var _loc2_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_ROCK);
         var _loc3_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_IRON);
         var _loc4_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_GOLD);
         var _loc5_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_FOOD);
         var _loc6_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POP);
         var _loc7_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POPMAX);
         var _loc8_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POPCAP);
         this.visual.res0.txt.text = _loc1_;
         this.visual.res1.txt.text = _loc2_;
         this.visual.res2.txt.text = _loc3_;
         this.visual.res3.txt.text = _loc4_;
         this.visual.res4.txt.text = _loc5_;
         if(_loc7_ <= _loc8_)
         {
            this.visual.res5.txt.text = _loc6_ + "/" + _loc7_;
         }
         else
         {
            this.visual.res5.txt.text = _loc6_ + "/" + _loc8_;
         }
         if(this.overButtonSpot != -1)
         {
            if(this.showingUnitPrice != -1)
            {
               this.Price_Show_Unit(this.showingUnitPrice);
            }
            if(this.showingBuildingPrice != -1)
            {
               this.Price_Show_Building(this.showingBuildingPrice);
            }
            if(this.showingUpgradePrice != -1)
            {
               this.Price_Show_Upgrade(this.showingUpgradePrice);
            }
            if(this.showingCardUnitPrice != -1 || this.showingCardBuildingPrice != -1 || this.showingCardUpgradePrice != -1)
            {
               this.InfoCard_Display_Price(this.showingCardUnitPrice,this.showingCardBuildingPrice,this.showingCardUpgradePrice);
            }
         }
      }
      
      public function Price_Clear() : void
      {
         this.resNone(0);
         this.resNone(1);
         this.resNone(2);
         this.resNone(3);
         this.resNone(4);
         this.resNone(5);
         this.showingBuildingPrice = -1;
         this.showingUnitPrice = -1;
         this.showingUpgradePrice = -1;
      }
      
      public function Price_Show_Unit(param1:int) : void
      {
         this.showingUnitPrice = param1;
         var _loc2_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_WOOD);
         var _loc3_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_ROCK);
         var _loc4_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_IRON);
         var _loc5_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_GOLD);
         var _loc6_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_FOOD);
         var _loc7_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POP);
         var _loc8_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POPMAX);
         var _loc9_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POPCAP);
         var _loc10_:int = int(GlobalVariables.cost_units[param1][0]);
         var _loc11_:int = int(GlobalVariables.cost_units[param1][1]);
         var _loc12_:int = int(GlobalVariables.cost_units[param1][2]);
         var _loc13_:int = int(GlobalVariables.cost_units[param1][3]);
         var _loc14_:int = int(GlobalVariables.cost_units[param1][4]);
         var _loc15_:int = int(GlobalVariables.cost_units[param1][5]);
         if(_loc10_ != 0)
         {
            if(_loc2_ >= _loc10_)
            {
               this.resGreen(0,_loc10_);
            }
            else
            {
               this.resRed(0,_loc10_);
            }
         }
         else
         {
            this.resNone(0);
         }
         if(_loc11_ != 0)
         {
            if(_loc3_ >= _loc11_)
            {
               this.resGreen(1,_loc11_);
            }
            else
            {
               this.resRed(1,_loc11_);
            }
         }
         else
         {
            this.resNone(1);
         }
         if(_loc12_ != 0)
         {
            if(_loc4_ >= _loc12_)
            {
               this.resGreen(2,_loc12_);
            }
            else
            {
               this.resRed(2,_loc12_);
            }
         }
         else
         {
            this.resNone(2);
         }
         if(_loc13_ != 0)
         {
            if(_loc5_ >= _loc13_)
            {
               this.resGreen(3,_loc13_);
            }
            else
            {
               this.resRed(3,_loc13_);
            }
         }
         else
         {
            this.resNone(3);
         }
         if(_loc14_ != 0)
         {
            if(_loc6_ >= _loc14_)
            {
               this.resGreen(4,_loc14_);
            }
            else
            {
               this.resRed(4,_loc14_);
            }
         }
         else
         {
            this.resNone(4);
         }
         if(_loc15_ != 0)
         {
            if(_loc7_ + _loc15_ <= _loc8_ && _loc7_ + _loc15_ <= _loc9_)
            {
               this.resGreen(5,_loc15_);
            }
            else
            {
               this.resRed(5,_loc15_);
            }
         }
         else
         {
            this.resNone(5);
         }
      }
      
      public function Price_Show_Upgrade(param1:int) : void
      {
         this.showingUpgradePrice = param1;
         var _loc2_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_WOOD);
         var _loc3_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_ROCK);
         var _loc4_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_IRON);
         var _loc5_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_GOLD);
         var _loc6_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_FOOD);
         var _loc7_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POP);
         var _loc8_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POPMAX);
         var _loc9_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POPCAP);
         var _loc10_:int = int(GlobalVariables.cost_upgrades[param1][0]);
         var _loc11_:int = int(GlobalVariables.cost_upgrades[param1][1]);
         var _loc12_:int = int(GlobalVariables.cost_upgrades[param1][2]);
         var _loc13_:int = int(GlobalVariables.cost_upgrades[param1][3]);
         var _loc14_:int = int(GlobalVariables.cost_upgrades[param1][4]);
         var _loc15_:int = int(GlobalVariables.cost_upgrades[param1][5]);
         if(_loc10_ != 0)
         {
            if(_loc2_ >= _loc10_)
            {
               this.resGreen(0,_loc10_);
            }
            else
            {
               this.resRed(0,_loc10_);
            }
         }
         else
         {
            this.resNone(0);
         }
         if(_loc11_ != 0)
         {
            if(_loc3_ >= _loc11_)
            {
               this.resGreen(1,_loc11_);
            }
            else
            {
               this.resRed(1,_loc11_);
            }
         }
         else
         {
            this.resNone(1);
         }
         if(_loc12_ != 0)
         {
            if(_loc4_ >= _loc12_)
            {
               this.resGreen(2,_loc12_);
            }
            else
            {
               this.resRed(2,_loc12_);
            }
         }
         else
         {
            this.resNone(2);
         }
         if(_loc13_ != 0)
         {
            if(_loc5_ >= _loc13_)
            {
               this.resGreen(3,_loc13_);
            }
            else
            {
               this.resRed(3,_loc13_);
            }
         }
         else
         {
            this.resNone(3);
         }
         if(_loc14_ != 0)
         {
            if(_loc6_ >= _loc14_)
            {
               this.resGreen(4,_loc14_);
            }
            else
            {
               this.resRed(4,_loc14_);
            }
         }
         else
         {
            this.resNone(4);
         }
         if(_loc15_ != 0)
         {
            if(_loc7_ + _loc15_ <= _loc8_ && _loc7_ + _loc15_ <= _loc9_)
            {
               this.resGreen(5,_loc15_);
            }
            else
            {
               this.resRed(5,_loc15_);
            }
         }
         else
         {
            this.resNone(5);
         }
      }
      
      public function Price_Show_Building(param1:int) : void
      {
         var _loc16_:int = 0;
         this.showingBuildingPrice = param1;
         var _loc2_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_WOOD);
         var _loc3_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_ROCK);
         var _loc4_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_IRON);
         var _loc5_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_GOLD);
         var _loc6_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_FOOD);
         var _loc7_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POP);
         var _loc8_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POPMAX);
         var _loc9_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POPCAP);
         var _loc10_:int = int(GlobalVariables.cost_buildings[param1][0]);
         var _loc11_:int = int(GlobalVariables.cost_buildings[param1][1]);
         var _loc12_:int = int(GlobalVariables.cost_buildings[param1][2]);
         var _loc13_:int = int(GlobalVariables.cost_buildings[param1][3]);
         var _loc14_:int = int(GlobalVariables.cost_buildings[param1][4]);
         var _loc15_:int = int(GlobalVariables.cost_buildings[param1][5]);
         if(_loc10_ != 0)
         {
            if(_loc2_ >= _loc10_)
            {
               this.resGreen(0,_loc10_);
            }
            else
            {
               this.resRed(0,_loc10_);
            }
         }
         else
         {
            this.resNone(0);
         }
         if(_loc11_ != 0)
         {
            if(_loc3_ >= _loc11_)
            {
               this.resGreen(1,_loc11_);
            }
            else
            {
               this.resRed(1,_loc11_);
            }
         }
         else
         {
            this.resNone(1);
         }
         if(_loc12_ != 0)
         {
            if(_loc4_ >= _loc12_)
            {
               this.resGreen(2,_loc12_);
            }
            else
            {
               this.resRed(2,_loc12_);
            }
         }
         else
         {
            this.resNone(2);
         }
         if(_loc13_ != 0)
         {
            if(_loc5_ >= _loc13_)
            {
               this.resGreen(3,_loc13_);
            }
            else
            {
               this.resRed(3,_loc13_);
            }
         }
         else
         {
            this.resNone(3);
         }
         if(_loc14_ != 0)
         {
            if(_loc6_ >= _loc14_)
            {
               this.resGreen(4,_loc14_);
            }
            else
            {
               this.resRed(4,_loc14_);
            }
         }
         else
         {
            this.resNone(4);
         }
         if(_loc15_ < 0)
         {
            _loc16_ = 0;
            if(_loc8_ < _loc9_)
            {
               if(_loc8_ + _loc15_ > _loc9_)
               {
                  _loc16_ = _loc9_ - _loc8_;
               }
               else
               {
                  _loc16_ = _loc15_;
               }
            }
            this.resGreen(5,Math.abs(_loc15_),"+");
         }
         else
         {
            this.resNone(5);
         }
      }
      
      public function InfoCard_Display(param1:int = -1, param2:int = -1, param3:int = -1, param4:Boolean = false) : void
      {
         var _loc13_:int = 0;
         var _loc5_:Boolean = false;
         var _loc6_:String = "";
         var _loc7_:String = "";
         var _loc8_:String = "";
         var _loc9_:String = "";
         var _loc10_:int = 0;
         var _loc11_:int = 35;
         var _loc12_:int = 70;
         this.visual.card.visible = true;
         this.showingCard = true;
         this.showingCardUnit = param1;
         this.showingCardBuilding = param2;
         this.showingCardUpgrade = param3;
         if(param1 != -1)
         {
            _loc5_ = GlobalVariables.gameProfile.IsUnitLocked(param1);
         }
         else if(param2 != -1)
         {
            _loc5_ = GlobalVariables.gameProfile.IsBuildingLocked(param2);
         }
         if(param1 != -1)
         {
            _loc9_ = GlobalVariables.stats_units[param1][7];
            _loc12_ = 120;
            if(!_loc5_)
            {
               _loc6_ = GlobalVariables.stats_units[param1][8];
            }
            else
            {
               _loc6_ = GlobalVariables.stats_units[param1][9];
            }
            _loc8_ = String(GlobalVariables.stats_units[param1][0]);
            _loc7_ = String(GlobalVariables.stats_units[param1][1]);
            _loc13_ = this.game.GetUnitBonusDamage(param1);
            if(_loc13_ != 0)
            {
               _loc7_ += "+" + _loc13_;
            }
         }
         else if(param2 != -1)
         {
            _loc12_ = 100;
            _loc9_ = GlobalVariables.stats_buildings[param2][0];
            if(!_loc5_)
            {
               _loc6_ = GlobalVariables.stats_buildings[param2][6];
            }
            else
            {
               _loc6_ = GlobalVariables.stats_buildings[param2][7];
            }
            _loc8_ = String(GlobalVariables.stats_buildings[param2][1]);
         }
         else if(param3 != -1)
         {
            _loc12_ = 80;
            _loc9_ = GlobalVariables.stats_upgrades[param3][0];
            _loc6_ = GlobalVariables.stats_upgrades[param3][1];
         }
         this.visual.card.nameTXT.text = _loc9_;
         this.visual.card.descTXT.text = _loc6_;
         _loc11_ += this.visual.card.descTXT.textHeight;
         if(_loc11_ < _loc12_)
         {
            _loc11_ = _loc12_;
         }
         this.visual.card.bg.height = _loc11_;
         if(_loc8_ != "")
         {
            this.visual.card.hp.visible = true;
            this.visual.card.hp.labelTXT.text = _loc8_;
         }
         else
         {
            this.visual.card.hp.visible = false;
         }
         if(_loc7_ != "")
         {
            this.visual.card.damage.visible = true;
            this.visual.card.damage.labelTXT.text = _loc7_;
         }
         else
         {
            this.visual.card.damage.visible = false;
         }
         if(!_loc5_ && !param4)
         {
            this.InfoCard_Display_Price(param1,param2,param3);
         }
         else
         {
            this.InfoCard_Price_Clear();
         }
         if(!_loc5_)
         {
            if(param1 != -1)
            {
               _loc10_ = param1 + 1;
            }
            else if(param2 != -1)
            {
               _loc10_ = param2 + 10;
            }
            else if(param3 != -1)
            {
               _loc10_ = param3 + 24;
            }
         }
         else
         {
            _loc10_ = 39;
         }
         this.visual.card.icon.gotoAndStop(_loc10_);
      }
      
      public function InfoCard_Hide() : void
      {
         this.InfoCard_Price_Clear();
         this.showingCardUnit = -1;
         this.showingCardBuilding = -1;
         this.showingCardUpgrade = -1;
         this.showingCard = false;
         this.visual.card.visible = false;
      }
      
      public function InfoCard_Display_Price(param1:int = -1, param2:int = -1, param3:int = -1) : void
      {
         this.InfoCard_Price_Clear();
         this.showingCardUnitPrice = param1;
         this.showingCardBuildingPrice = param2;
         this.showingCardUpgradePrice = param3;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_WOOD);
         var _loc12_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_ROCK);
         var _loc13_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_IRON);
         var _loc14_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_GOLD);
         var _loc15_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_FOOD);
         var _loc16_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POP);
         var _loc17_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POPMAX);
         var _loc18_:int = GlobalVariables.gameProfile.Read_Ressource_Now(SessionRessourceType.RESSOURCE_POPCAP);
         if(param1 != -1)
         {
            _loc5_ = int(GlobalVariables.cost_units[param1][0]);
            _loc6_ = int(GlobalVariables.cost_units[param1][1]);
            _loc7_ = int(GlobalVariables.cost_units[param1][2]);
            _loc8_ = int(GlobalVariables.cost_units[param1][3]);
            _loc9_ = int(GlobalVariables.cost_units[param1][4]);
            _loc10_ = int(GlobalVariables.cost_units[param1][5]);
         }
         else if(param2 != -1)
         {
            _loc5_ = int(GlobalVariables.cost_buildings[param2][0]);
            _loc6_ = int(GlobalVariables.cost_buildings[param2][1]);
            _loc7_ = int(GlobalVariables.cost_buildings[param2][2]);
            _loc8_ = int(GlobalVariables.cost_buildings[param2][3]);
            _loc9_ = int(GlobalVariables.cost_buildings[param2][4]);
            _loc10_ = int(GlobalVariables.cost_buildings[param2][5]);
         }
         else if(param3 != -1)
         {
            _loc5_ = int(GlobalVariables.cost_upgrades[param3][0]);
            _loc6_ = int(GlobalVariables.cost_upgrades[param3][1]);
            _loc7_ = int(GlobalVariables.cost_upgrades[param3][2]);
            _loc8_ = int(GlobalVariables.cost_upgrades[param3][3]);
            _loc9_ = int(GlobalVariables.cost_upgrades[param3][4]);
            _loc10_ = int(GlobalVariables.cost_upgrades[param3][5]);
         }
         if(_loc5_ != 0)
         {
            this.InfoCard_Set_Ressource(_loc4_,0,_loc11_ >= _loc5_,String(_loc5_));
            _loc4_++;
         }
         if(_loc6_ != 0)
         {
            this.InfoCard_Set_Ressource(_loc4_,1,_loc12_ >= _loc6_,String(_loc6_));
            _loc4_++;
         }
         if(_loc7_ != 0)
         {
            this.InfoCard_Set_Ressource(_loc4_,2,_loc13_ >= _loc7_,String(_loc7_));
            _loc4_++;
         }
         if(_loc8_ != 0)
         {
            this.InfoCard_Set_Ressource(_loc4_,3,_loc14_ >= _loc8_,String(_loc8_));
            _loc4_++;
         }
         if(_loc9_ != 0)
         {
            this.InfoCard_Set_Ressource(_loc4_,4,_loc15_ >= _loc9_,String(_loc9_));
            _loc4_++;
         }
         if(_loc10_ != 0)
         {
            if(param2 != -1)
            {
               this.InfoCard_Set_Ressource(_loc4_,5,true,"+" + String(-_loc10_));
            }
            else
            {
               this.InfoCard_Set_Ressource(_loc4_,5,_loc16_ + _loc10_ <= _loc17_,String(_loc10_));
            }
            _loc4_++;
         }
      }
      
      public function InfoCard_Set_Ressource(param1:int, param2:int, param3:Boolean, param4:String) : void
      {
         var _loc5_:MovieClip = this.visual.card["res" + param1];
         _loc5_.red.txt.text = param4;
         _loc5_.green.txt.text = param4;
         _loc5_.red.visible = !param3;
         _loc5_.green.visible = param3;
         _loc5_.icon.gotoAndStop(param2 + 1);
         _loc5_.visible = true;
      }
      
      public function InfoCard_Price_Clear() : void
      {
         var _loc1_:int = 0;
         var _loc2_:MovieClip = null;
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            _loc2_ = this.visual.card["res" + _loc1_];
            _loc2_.red.txt.text = "";
            _loc2_.green.txt.text = "";
            _loc2_.red.visible = false;
            _loc2_.green.visible = false;
            _loc2_.icon.gotoAndStop(1);
            _loc2_.visible = false;
            _loc1_++;
         }
         this.showingCardUnitPrice = -1;
         this.showingCardBuildingPrice = -1;
         this.showingCardUpgradePrice = -1;
      }
      
      public function Selection_Clear() : void
      {
         this.hasBuilders = false;
         this.selectedUnits = null;
         this.selectedBuilding = null;
         this.selectedRessource = null;
         this.visual.selection.icon_unit.gotoAndStop(1);
         this.visual.selection.icon_building.gotoAndStop(1);
         this.visual.selection.icon_ressource.gotoAndStop(1);
         this.visual.selection.overlay.buttonMode = false;
         this.visual.selection.overlay.visible = false;
         this.visual.selection.title.visible = false;
         this.visual.selection.hb.visible = false;
         this.visual.selection.damage.visible = false;
         this.visual.selection.hb2.visible = false;
         this.visual.selection.icon_unit.visible = false;
         this.visual.selection.icon_building.visible = false;
         this.visual.selection.icon_ressource.visible = false;
         this.visual.selection.bg.center.visible = true;
         this.visual.selection.visible = true;
         this.ActionBar_Clear();
      }
      
      public function ActionBar_Clear() : void
      {
         var _loc1_:MovieClip = null;
         var _loc2_:int = 0;
         this.Price_Clear();
         this.InfoCard_Hide();
         trace("clearing buttons");
         this.overButton = false;
         this.overButtonSpot = -1;
         _loc2_ = 0;
         while(_loc2_ < this.maxButtons)
         {
            this.buttons_shortcuts[_loc2_] = -1;
            this.buttons_type[_loc2_] = -1;
            this.buttons_captions[_loc2_] = "";
            this.buttons_locked[_loc2_] = false;
            _loc1_ = this.visual.selection["bt" + (_loc2_ + 1)];
            _loc1_.visible = false;
            _loc1_.icon.gotoAndStop(1);
            TweenMax.to(_loc1_.caption,0.2,{"colorTransform":{
               "exposure":0,
               "brightness":0
            }});
            TweenMax.to(_loc1_,0.2,{"colorTransform":{
               "exposure":1,
               "brightness":1
            }});
            if(_loc1_.isActive)
            {
               _loc1_.hitzone.removeEventListener(MouseEvent.MOUSE_OVER,this.button_ActionBar_Over);
               _loc1_.hitzone.removeEventListener(MouseEvent.MOUSE_OUT,this.button_ActionBar_Out);
            }
            _loc1_.isActive = false;
            _loc2_++;
         }
      }
      
      public function Selected_Units(param1:Vector.<Unit>) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Unit = null;
         var _loc6_:String = null;
         this.Selection_Clear();
         this.ActionBar_Clear();
         trace("selected units");
         this.hasBuilders = false;
         this.selectedUnits = param1;
         if(this.selectedUnits.length == 1)
         {
            _loc6_ = GlobalVariables.stats_units[this.selectedUnits[0].unitType][7];
            this.visual.selection.title.titleTXT.text = _loc6_;
            this.visual.selection.title.visible = true;
            this.visual.selection.hb.visible = true;
            this.visual.selection.damage.visible = true;
            this.visual.selection.hb.bar.scaleX = this.selectedUnits[0].hp / this.selectedUnits[0].hpMax;
            this.visual.selection.hb.hpTXT.text = Math.round(this.selectedUnits[0].hp) + "/" + Math.round(this.selectedUnits[0].hpMax);
            this.visual.selection.damage.labelTXT.text = this.selectedUnits[0].damage;
            if(this.selectedUnits[0].bonusDamage != 0)
            {
               this.visual.selection.damage.labelTXT.text += "+" + this.selectedUnits[0].bonusDamage;
            }
         }
         else
         {
            this.visual.selection.title.titleTXT.text = "SQUAD";
            this.visual.selection.title.visible = false;
            this.visual.selection.hb.visible = false;
            this.visual.selection.damage.visible = false;
         }
         this.visual.selection.overlay.visible = true;
         this.visual.selection.overlay.buttonMode = true;
         this.visual.selection.bg.center.visible = false;
         this.visual.selection.icon_unit.faction.gotoAndStop(param1[0].faction + 1);
         var _loc2_:Array = new Array();
         var _loc5_:int = -1;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc4_ = param1[_loc3_];
            if(_loc2_.indexOf(_loc4_.unitType) == -1)
            {
               _loc2_.push(_loc4_.unitType);
            }
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_] > _loc5_)
            {
               _loc5_ = int(_loc2_[_loc3_]);
            }
            _loc3_++;
         }
         this.visual.selection.visible = true;
         this.visual.selection.icon_unit.visible = true;
         this.visual.selection.icon_unit.gotoAndStop(_loc5_ + 1);
         if(param1[0].faction == Faction.PLAYER)
         {
            if(_loc2_.length == 1 && _loc2_[0] == UnitType.PLAYER_SETTLER)
            {
               this.hasBuilders = true;
               this.actionBar_Unit_Settler(-1);
            }
            else
            {
               this.actionBar_Unit_Normal(-1);
            }
         }
      }
      
      public function Selected_Building(param1:Building) : void
      {
         this.Selection_Clear();
         this.ActionBar_Clear();
         trace("selected units");
         this.hasBuilders = false;
         this.selectedBuilding = param1;
         var _loc2_:String = GlobalVariables.stats_buildings[this.selectedBuilding.buildingType][0];
         this.visual.selection.title.titleTXT.text = _loc2_;
         this.visual.selection.title.visible = true;
         this.visual.selection.hb.visible = true;
         this.visual.selection.hb.bar.scaleX = this.selectedBuilding.hp / this.selectedBuilding.hpMax;
         this.visual.selection.hb.hpTXT.text = Math.round(this.selectedBuilding.hp) + "/" + Math.round(this.selectedBuilding.hpMax);
         this.visual.selection.overlay.visible = true;
         this.visual.selection.overlay.buttonMode = true;
         this.visual.selection.bg.center.visible = false;
         this.visual.selection.icon_building.faction.gotoAndStop(param1.faction + 1);
         this.visual.selection.visible = true;
         this.visual.selection.icon_building.visible = true;
         this.visual.selection.icon_building.gotoAndStop(param1.buildingType + 1);
         if(!param1.underConstruction && param1.hp > 0)
         {
            switch(param1.buildingType)
            {
               case BuildingType.HUT:
                  this.actionBar_Hut(-1);
                  break;
               case BuildingType.BARRACK:
                  this.actionBar_Barrack(-1);
                  break;
               case BuildingType.BLACKSMITH:
                  this.actionBar_BlackSmith(-1);
                  break;
               case BuildingType.ARCHERY:
                  this.actionBar_Archery(-1);
                  break;
               case BuildingType.MAGETOWER:
                  this.actionBar_WizardHut(-1);
                  break;
               case BuildingType.FORTRESS_BLUE:
                  this.actionBar_Fortress(-1);
            }
         }
      }
      
      public function Selected_Ressource(param1:Ressource) : void
      {
         this.Selection_Clear();
         this.ActionBar_Clear();
         trace("selected units");
         this.hasBuilders = false;
         this.selectedRessource = param1;
         var _loc2_:String = GlobalVariables.stats_ressources[this.selectedRessource.ressourceType][0];
         this.visual.selection.title.titleTXT.text = _loc2_;
         this.visual.selection.title.visible = true;
         this.visual.selection.hb2.visible = true;
         this.visual.selection.hb2.bar.scaleX = this.selectedRessource.qt / this.selectedRessource.qtMax;
         this.visual.selection.hb2.hpTXT.text = this.selectedRessource.qt + "/" + this.selectedRessource.qtMax;
         this.visual.selection.overlay.visible = true;
         this.visual.selection.overlay.buttonMode = true;
         this.visual.selection.bg.center.visible = false;
         this.visual.selection.visible = true;
         this.visual.selection.icon_ressource.visible = true;
         this.visual.selection.icon_ressource.gotoAndStop(this.selectedRessource.ressourceType + 1);
      }
      
      private function resRed(param1:int, param2:int) : void
      {
         this.visual["res" + param1].red.txt.text = param2;
         TweenMax.to(this.visual["res" + param1].red,0.1,{"alpha":1});
         TweenMax.to(this.visual["res" + param1].green,0.1,{"alpha":0});
      }
      
      private function resGreen(param1:int, param2:int, param3:String = "") : void
      {
         this.visual["res" + param1].green.txt.text = param3 + "" + param2;
         TweenMax.to(this.visual["res" + param1].green,0.1,{"alpha":1});
         TweenMax.to(this.visual["res" + param1].red,0.1,{"alpha":0});
      }
      
      private function resNone(param1:int) : void
      {
         TweenMax.to(this.visual["res" + param1].red,0.1,{"alpha":0});
         TweenMax.to(this.visual["res" + param1].green,0.1,{"alpha":0});
      }
      
      private function button_WaveRight_Over(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = MovieClip(param1.currentTarget).parent as MovieClip;
         TweenMax.to(_loc2_,0.2,{"colorTransform":{
            "exposure":1.2,
            "brightness":1.2
         }});
         this.overWaveRight = true;
      }
      
      private function button_WaveRight_Out(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = MovieClip(param1.currentTarget).parent as MovieClip;
         TweenMax.to(_loc2_,0.2,{"colorTransform":{
            "exposure":1,
            "brightness":1
         }});
         this.overWaveRight = false;
      }
      
      private function button_WaveLeft_Over(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = MovieClip(param1.currentTarget).parent as MovieClip;
         TweenMax.to(_loc2_,0.2,{"colorTransform":{
            "exposure":1.2,
            "brightness":1.2
         }});
         this.overWaveLeft = true;
      }
      
      private function button_WaveLeft_Out(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = MovieClip(param1.currentTarget).parent as MovieClip;
         TweenMax.to(_loc2_,0.2,{"colorTransform":{
            "exposure":1,
            "brightness":1
         }});
         this.overWaveLeft = false;
      }
      
      private function prompt_Build(param1:int, param2:int) : void
      {
         this.game.control.StartBuildingPrompt(param1);
         this.ActionBar_Clear();
         this.actionBar_Prompt(param2);
         this.Price_Show_Building(param1);
      }
      
      private function prompt_Recruit(param1:int) : void
      {
         var _loc2_:Unit = null;
         if(this.game.CanAfforUnit(param1,true))
         {
            _loc2_ = this.game.CreateUnit(0,param1,Faction.PLAYER,this.selectedBuilding.xPos - 7,0,this.selectedBuilding.zPos + 15 + Math.random());
            _loc2_.Order_Move(this.selectedBuilding.goto.xPos,this.selectedBuilding.goto.zPos);
            this.game.SpendUnit(param1);
            this.UpdateRessources();
            if(GlobalVariables.gameProfile.Read_Objective() == ObjectiveType.RECRUIT_5_SETTLERS && param1 == UnitType.PLAYER_SETTLER)
            {
               this.Objective_UpdateTitle();
               if(GlobalVariables.gameProfile.Read_Units_Recruited(UnitType.PLAYER_SETTLER) >= 5)
               {
                  this.game.ObjectiveComplete(ObjectiveType.RECRUIT_5_SETTLERS);
               }
            }
         }
      }
      
      private function prompt_Research(param1:int, param2:int) : void
      {
         if(this.game.CanAfforUpgrade(param1,true))
         {
            GlobalVariables.gameProfile.Track_UpgradeDone(param1);
            this.game.SpendUpgrade(param1);
            this.UpdateRessources();
            this.game.UpdateUnitsAfterUpgrade();
            this.actionBar_BlackSmith(param2);
         }
      }
      
      public function ActionBar_Build(param1:int) : void
      {
         this.ActionBar_Clear();
         this.actionBar_SetButton(0,BTN_BACK,Keyboard.Q,"Back",param1);
         this.actionBar_SetButton(1,BTN_BUILD_1,Keyboard.W,"Build " + GlobalVariables.stats_buildings[BuildingType.HUT][0],param1);
         this.actionBar_SetButton(2,BTN_BUILD_2,Keyboard.E,"Build " + GlobalVariables.stats_buildings[BuildingType.FARM_CHICKENS][0],param1);
         this.actionBar_SetButton(3,BTN_BUILD_3,Keyboard.R,"Build " + GlobalVariables.stats_buildings[BuildingType.FARM_PIGS][0],param1);
         this.actionBar_SetButton(4,BTN_BUILD_4,Keyboard.T,"Build " + GlobalVariables.stats_buildings[BuildingType.BARRACK][0],param1);
         this.actionBar_SetButton(5,BTN_BUILD_5,Keyboard.Y,"Build " + GlobalVariables.stats_buildings[BuildingType.ARCHERY][0],param1);
         this.actionBar_SetButton(6,BTN_BUILD_6,Keyboard.A,"Build " + GlobalVariables.stats_buildings[BuildingType.BLACKSMITH][0],param1);
         this.actionBar_SetButton(7,BTN_BUILD_7,Keyboard.S,"Build " + GlobalVariables.stats_buildings[BuildingType.MAGETOWER][0],param1);
         this.actionBar_SetButton(8,BTN_BUILD_8,Keyboard.D,"Build " + GlobalVariables.stats_buildings[BuildingType.WATCHTOWER_BLUE][0],param1);
         this.actionBar_SetButton(9,BTN_BUILD_12,Keyboard.F,"Build " + GlobalVariables.stats_buildings[BuildingType.TOWER_BLUE][0],param1);
         this.actionBar_SetButton(10,BTN_BUILD_14,Keyboard.G,"Build " + GlobalVariables.stats_buildings[BuildingType.FORTRESS_BLUE][0],param1);
      }
      
      private function actionBar_Hut(param1:int) : void
      {
         this.ActionBar_Clear();
         this.actionBar_SetButton(0,BTN_RECRUIT_SETTLER,Keyboard.Q,"Recruit " + GlobalVariables.stats_units[UnitType.PLAYER_SETTLER][7],param1);
         this.actionBar_SetButton(1,BTN_RECRUIT_SPEARMAN,Keyboard.W,"Recruit " + GlobalVariables.stats_units[UnitType.PLAYER_SPEARMAN][7],param1);
      }
      
      private function actionBar_Barrack(param1:int) : void
      {
         this.ActionBar_Clear();
         this.actionBar_SetButton(0,BTN_RECRUIT_SPEARMAN,Keyboard.Q,"Recruit " + GlobalVariables.stats_units[UnitType.PLAYER_SPEARMAN][7],param1);
         this.actionBar_SetButton(1,BTN_RECRUIT_SWORDMAN,Keyboard.W,"Recruit " + GlobalVariables.stats_units[UnitType.PLAYER_SWORDMAN][7],param1);
         this.actionBar_SetButton(2,BTN_RECRUIT_HORSE_SWORDMAN,Keyboard.E,"Recruit " + GlobalVariables.stats_units[UnitType.PLAYER_HORSE_SWORDMAN][7],param1);
      }
      
      private function actionBar_BlackSmith(param1:int) : void
      {
         this.ActionBar_Clear();
         if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.SPEAR_1) == 0)
         {
            this.actionBar_SetButton(0,BTN_UPGRADE_SPEAR1,Keyboard.Q,"Research " + GlobalVariables.stats_upgrades[UpgradeType.SPEAR_1][0],param1);
         }
         else if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.SPEAR_2) == 0)
         {
            this.actionBar_SetButton(0,BTN_UPGRADE_SPEAR2,Keyboard.Q,"Research " + GlobalVariables.stats_upgrades[UpgradeType.SPEAR_2][0],param1);
         }
         if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.ARROW_1) == 0)
         {
            this.actionBar_SetButton(1,BTN_UPGRADE_ARROW1,Keyboard.W,"Research " + GlobalVariables.stats_upgrades[UpgradeType.ARROW_1][0],param1);
         }
         else if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.ARROW_2) == 0)
         {
            this.actionBar_SetButton(1,BTN_UPGRADE_ARROW2,Keyboard.W,"Research " + GlobalVariables.stats_upgrades[UpgradeType.ARROW_2][0],param1);
         }
         if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.SWORD_1) == 0)
         {
            this.actionBar_SetButton(2,BTN_UPGRADE_SWORD1,Keyboard.E,"Research " + GlobalVariables.stats_upgrades[UpgradeType.SWORD_1][0],param1);
         }
         else if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.SWORD_2) == 0)
         {
            this.actionBar_SetButton(2,BTN_UPGRADE_SWORD2,Keyboard.E,"Research " + GlobalVariables.stats_upgrades[UpgradeType.SWORD_2][0],param1);
         }
         if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.ARMOR_1) == 0)
         {
            this.actionBar_SetButton(3,BTN_UPGRADE_ARMOR1,Keyboard.R,"Research " + GlobalVariables.stats_upgrades[UpgradeType.ARMOR_1][0],param1);
         }
         else if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.ARMOR_2) == 0)
         {
            this.actionBar_SetButton(3,BTN_UPGRADE_ARMOR2,Keyboard.R,"Research " + GlobalVariables.stats_upgrades[UpgradeType.ARMOR_2][0],param1);
         }
         if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.BOW_1) == 0)
         {
            this.actionBar_SetButton(4,BTN_UPGRADE_BOW1,Keyboard.T,"Research " + GlobalVariables.stats_upgrades[UpgradeType.BOW_1][0],param1);
         }
         else if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.BOW_2) == 0)
         {
            this.actionBar_SetButton(4,BTN_UPGRADE_BOW2,Keyboard.T,"Research " + GlobalVariables.stats_upgrades[UpgradeType.BOW_2][0],param1);
         }
         if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.CATAPULT) == 0)
         {
            this.actionBar_SetButton(5,BTN_UPGRADE_CATAPULT,Keyboard.Y,"Research " + GlobalVariables.stats_upgrades[UpgradeType.CATAPULT][0],param1);
         }
         if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.HORSE) == 0)
         {
            this.actionBar_SetButton(6,BTN_UPGRADE_HORSE,Keyboard.U,"Research " + GlobalVariables.stats_upgrades[UpgradeType.HORSE][0],param1);
         }
         if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.KNIGHT) == 0)
         {
            this.actionBar_SetButton(7,BTN_UPGRADE_KNIGHT,Keyboard.I,"Research " + GlobalVariables.stats_upgrades[UpgradeType.KNIGHT][0],param1);
         }
         if(GlobalVariables.gameProfile.Read_Upgrade(UpgradeType.WIZARD) == 0)
         {
            this.actionBar_SetButton(8,BTN_UPGRADE_WIZARD,Keyboard.O,"Research " + GlobalVariables.stats_upgrades[UpgradeType.WIZARD][0],param1);
         }
      }
      
      private function actionBar_WizardHut(param1:int) : void
      {
         this.ActionBar_Clear();
         this.actionBar_SetButton(0,BTN_RECRUIT_WIZARD,Keyboard.Q,"Recruit " + GlobalVariables.stats_units[UnitType.PLAYER_WIZARD][7],param1);
      }
      
      private function actionBar_Archery(param1:int) : void
      {
         this.ActionBar_Clear();
         this.actionBar_SetButton(0,BTN_RECRUIT_ARCHER,Keyboard.Q,"Recruit " + GlobalVariables.stats_units[UnitType.PLAYER_ARCHER][7],param1);
      }
      
      private function actionBar_Fortress(param1:int) : void
      {
         this.ActionBar_Clear();
         this.actionBar_SetButton(0,BTN_RECRUIT_SPEARMAN,Keyboard.Q,"Recruit " + GlobalVariables.stats_units[UnitType.PLAYER_SPEARMAN][7],param1);
         this.actionBar_SetButton(1,BTN_RECRUIT_ARCHER,Keyboard.W,"Recruit " + GlobalVariables.stats_units[UnitType.PLAYER_ARCHER][7],param1);
         this.actionBar_SetButton(2,BTN_RECRUIT_SWORDMAN,Keyboard.E,"Recruit " + GlobalVariables.stats_units[UnitType.PLAYER_SWORDMAN][7],param1);
         this.actionBar_SetButton(3,BTN_RECRUIT_HORSE_SWORDMAN,Keyboard.R,"Recruit " + GlobalVariables.stats_units[UnitType.PLAYER_HORSE_SWORDMAN][7],param1);
         this.actionBar_SetButton(4,BTN_RECRUIT_KNIGHT,Keyboard.T,"Recruit " + GlobalVariables.stats_units[UnitType.PLAYER_KNIGHT][7],param1);
         this.actionBar_SetButton(5,BTN_RECRUIT_HORSE_KNIGHT,Keyboard.Y,"Recruit " + GlobalVariables.stats_units[UnitType.PLAYER_HORSE_KNIGHT][7],param1);
         this.actionBar_SetButton(6,BTN_RECRUIT_CATAPULT,Keyboard.U,"Recruit " + GlobalVariables.stats_units[UnitType.PLAYER_CATAPULT][7],param1);
      }
      
      private function actionBar_Prompt(param1:int) : void
      {
         this.ActionBar_Clear();
         this.actionBar_SetButton(0,BTN_BACK,Keyboard.B,"Back",param1);
      }
      
      private function actionBar_Unit_Normal(param1:int) : void
      {
         this.ActionBar_Clear();
         this.actionBar_SetButton(0,BTN_WALK,Keyboard.W,"Walk",param1);
         this.actionBar_SetButton(1,BTN_WALK_ATTACK,Keyboard.A,"Attack",param1);
         this.actionBar_SetButton(2,BTN_STOP,Keyboard.S,"Stop",param1);
      }
      
      private function actionBar_Unit_Settler(param1:int) : void
      {
         this.ActionBar_Clear();
         this.actionBar_SetButton(0,BTN_WALK,Keyboard.W,"Walk",param1);
         this.actionBar_SetButton(1,BTN_WALK_ATTACK,Keyboard.A,"Attack",param1);
         this.actionBar_SetButton(2,BTN_STOP,Keyboard.S,"Stop",param1);
         this.actionBar_SetButton(3,BTN_BUILD,Keyboard.B,"Build",param1);
      }
      
      private function button_PopUpClose_Clicked(param1:MouseEvent) : void
      {
         if(this.currentPopUp == PopupType.WELCOME)
         {
            this.game.ObjectiveComplete(ObjectiveType.INTRO);
         }
         this.PopUp_Hide();
      }
      
      private function button_Objective_Clicked(param1:MouseEvent) : void
      {
         this.PopUp_Display_FromObjective(this.displayedObjectiveId);
      }
      
      private function button_Minimap_Clicked(param1:MouseEvent) : void
      {
         var _loc2_:Number = Number(this.visual.minimap.units.mouseX);
         var _loc3_:Number = _loc2_ / this.game.world.minimapRatio - GlobalVars.stageWidth / 2;
         if(_loc3_ < this.game.world.viewMin)
         {
            _loc3_ = this.game.world.viewMin;
         }
         if(_loc3_ > this.game.world.viewMax)
         {
            _loc3_ = this.game.world.viewMax;
         }
         this.game.cameraXWanted = _loc3_;
      }
      
      private function button_AttackLeft_Clicked(param1:MouseEvent) : void
      {
         if(this.game.world.attackLeft)
         {
            this.game.CamTo(this.game.world.attackLeftCoord);
         }
      }
      
      private function button_AttackRight_Clicked(param1:MouseEvent) : void
      {
         if(this.game.world.attackRight)
         {
            this.game.CamTo(this.game.world.attackRightCoord);
         }
      }
      
      private function button_EndGame_Quit_Clicked(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         ScreenManager.getInstance().loadScreen(new MainMenu() as IScreen,new Transition_Checkers(0.8,16,10,0.5));
      }
      
      private function button_EndGame_MoreGames_Clicked(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         navigateToURL(new URLRequest("http://armorgames.com"),"_blank");
      }
      
      private function button_EndGame_Survival_Retry_Clicked(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         GlobalVariables.gameProfile.NewSurvival();
         ScreenManager.getInstance().loadScreen(new GameScreen() as IScreen,new Transition_Checkers(0.8,16,10,0.5));
      }
      
      private function button_EndGame_Lost_Load_Clicked(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         trace("[ HUD ENDGAME ] PRESSED LOAD LAST SAVE");
         SaveManager.GetInstance().Load(this.loadComplete);
      }
      
      private function loadComplete() : void
      {
         trace("[ HUD ENDGAME ] SAVE LOADED");
         trace("[ HUD ENDGAME ] Loading gamescreen");
         GlobalVariables.gameProfile = SaveManager.GetInstance().GetCurrentSave();
         ScreenManager.getInstance().loadScreen(new GameScreen() as IScreen,new Transition_Checkers(0.8,16,10,0.5));
      }
      
      private function button_slider_music(param1:MouseEvent) : void
      {
         var _loc2_:Number = Math.max(0,Math.min(1,this.visual.pauseMenu.menu.sliderM.mouseX / 200));
         GlobalVariables.gameProfile.profileData[ProfileDataType.OPTION_VOLUME_MUSIC] = Math.round(_loc2_ * 100);
         this.visual.pauseMenu.menu.sliderS.bar.scaleX = GlobalVariables.gameProfile.profileData[ProfileDataType.OPTION_VOLUME_FX] / 100;
         this.visual.pauseMenu.menu.sliderM.bar.scaleX = GlobalVariables.gameProfile.profileData[ProfileDataType.OPTION_VOLUME_MUSIC] / 100;
         SoundManager.GetInstance().SetMusicVolume(_loc2_);
      }
      
      private function button_slider_sound(param1:MouseEvent) : void
      {
         var _loc2_:Number = Math.max(0,Math.min(1,this.visual.pauseMenu.menu.sliderS.mouseX / 200));
         GlobalVariables.gameProfile.profileData[ProfileDataType.OPTION_VOLUME_FX] = Math.round(_loc2_ * 100);
         this.visual.pauseMenu.menu.sliderS.bar.scaleX = GlobalVariables.gameProfile.profileData[ProfileDataType.OPTION_VOLUME_FX] / 100;
         this.visual.pauseMenu.menu.sliderM.bar.scaleX = GlobalVariables.gameProfile.profileData[ProfileDataType.OPTION_VOLUME_MUSIC] / 100;
         SoundManager.GetInstance().SetSoundsVolume(_loc2_);
      }
      
      private function button_EndGame_Survival_Submit_Clicked(param1:MouseEvent) : void
      {
         var easyType:Object;
         var normalType:Object;
         var hardType:Object;
         var survivalType:Object;
         var scoreTypes:Array;
         var timeFormat:Function = null;
         var e:MouseEvent = param1;
         timeFormat = function(param1:int):String
         {
            return MathUtils.getTimeString(param1);
         };
         SoundManager.GetInstance().PlaySound("button");
         easyType = new Object();
         easyType.type = ScoreType.STORY_EASY;
         easyType.format = "custom";
         easyType.customFormatCallback = timeFormat;
         easyType.descending = false;
         normalType = new Object();
         normalType.type = ScoreType.STORY_NORMAL;
         normalType.format = "custom";
         normalType.customFormatCallback = timeFormat;
         normalType.descending = false;
         hardType = new Object();
         hardType.type = ScoreType.STORY_HARD;
         hardType.format = "custom";
         hardType.customFormatCallback = timeFormat;
         hardType.descending = false;
         survivalType = new Object();
         survivalType.type = ScoreType.SURVIVAL;
         survivalType.format = "custom";
         survivalType.customFormatCallback = timeFormat;
         survivalType.descending = true;
         scoreTypes = [easyType,normalType,hardType,survivalType];
         GlobalVars.agi.showScoreboardSubmit(GlobalVariables.gameProfile.Read_Timer(),null,scoreTypes[3].type,scoreTypes);
      }
      
      private function button_EndGame_Win_Submit_Clicked(param1:MouseEvent) : void
      {
         var easyType:Object;
         var normalType:Object;
         var hardType:Object;
         var survivalType:Object;
         var scoreTypes:Array;
         var timeFormat:Function = null;
         var e:MouseEvent = param1;
         timeFormat = function(param1:int):String
         {
            return MathUtils.getTimeString(param1);
         };
         SoundManager.GetInstance().PlaySound("button");
         easyType = new Object();
         easyType.type = ScoreType.STORY_EASY;
         easyType.format = "custom";
         easyType.customFormatCallback = timeFormat;
         easyType.descending = false;
         normalType = new Object();
         normalType.type = ScoreType.STORY_NORMAL;
         normalType.format = "custom";
         normalType.customFormatCallback = timeFormat;
         normalType.descending = false;
         hardType = new Object();
         hardType.type = ScoreType.STORY_HARD;
         hardType.format = "custom";
         hardType.customFormatCallback = timeFormat;
         hardType.descending = false;
         survivalType = new Object();
         survivalType.type = ScoreType.SURVIVAL;
         survivalType.format = "custom";
         survivalType.customFormatCallback = timeFormat;
         survivalType.descending = true;
         scoreTypes = [easyType,normalType,hardType,survivalType];
         GlobalVars.agi.showScoreboardSubmit(GlobalVariables.gameProfile.Read_Timer(),null,scoreTypes[GlobalVariables.gameProfile.Read_Stat(StatType.GAME_DIFFICULTY)].type,scoreTypes);
      }
      
      private function button_Menu_Clicked(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         this.Pause_Display();
      }
      
      private function button_PauseMenu_Resume_Clicked(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         this.Pause_Close();
      }
      
      private function button_PauseMenu_Achievements_Clicked(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         Achievements.GetInstance().Show();
      }
      
      private function button_PauseMenu_QuitConfirm_Clicked(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         ScreenManager.getInstance().loadScreen(new MainMenu() as IScreen,new Transition_Checkers(0.8,40,25,0.5));
      }
      
      private function button_PauseMenu_Quit_Clicked(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         this.Pause_PromptQuit();
      }
      
      private function button_PauseMenu_Stay_Clicked(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         this.Pause_Display();
      }
      
      private function button_PauseMenu_Save_Clicked(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         GlobalVariables.gameProfile.SaveGame(this.game);
         this.Pause_Close();
         this.Alert_Display("Game Saved");
      }
      
      private function button_PauseMenu_Times_Clicked(param1:MouseEvent) : void
      {
         var easyType:Object;
         var normalType:Object;
         var hardType:Object;
         var survivalType:Object;
         var scoreTypes:Array;
         var timeFormat:Function = null;
         var e:MouseEvent = param1;
         timeFormat = function(param1:int):String
         {
            return MathUtils.getTimeString(param1);
         };
         SoundManager.GetInstance().PlaySound("button");
         easyType = new Object();
         easyType.type = ScoreType.STORY_EASY;
         easyType.format = "custom";
         easyType.customFormatCallback = timeFormat;
         easyType.descending = false;
         normalType = new Object();
         normalType.type = ScoreType.STORY_NORMAL;
         normalType.format = "custom";
         normalType.customFormatCallback = timeFormat;
         normalType.descending = false;
         hardType = new Object();
         hardType.type = ScoreType.STORY_HARD;
         hardType.format = "custom";
         hardType.customFormatCallback = timeFormat;
         hardType.descending = false;
         survivalType = new Object();
         survivalType.type = ScoreType.SURVIVAL;
         survivalType.format = "custom";
         survivalType.customFormatCallback = timeFormat;
         survivalType.descending = true;
         scoreTypes = [easyType,normalType,hardType,survivalType];
         GlobalVars.agi.showScoreboardList(scoreTypes,scoreTypes[GlobalVariables.gameProfile.Read_Stat(StatType.GAME_DIFFICULTY)].type);
      }
      
      private function button_EndGame_Win_ViewScores_Clicked(param1:MouseEvent) : void
      {
         var easyType:Object;
         var normalType:Object;
         var hardType:Object;
         var survivalType:Object;
         var scoreTypes:Array;
         var timeFormat:Function = null;
         var e:MouseEvent = param1;
         timeFormat = function(param1:int):String
         {
            return MathUtils.getTimeString(param1);
         };
         SoundManager.GetInstance().PlaySound("button");
         easyType = new Object();
         easyType.type = ScoreType.STORY_EASY;
         easyType.format = "custom";
         easyType.customFormatCallback = timeFormat;
         easyType.descending = false;
         normalType = new Object();
         normalType.type = ScoreType.STORY_NORMAL;
         normalType.format = "custom";
         normalType.customFormatCallback = timeFormat;
         normalType.descending = false;
         hardType = new Object();
         hardType.type = ScoreType.STORY_HARD;
         hardType.format = "custom";
         hardType.customFormatCallback = timeFormat;
         hardType.descending = false;
         survivalType = new Object();
         survivalType.type = ScoreType.SURVIVAL;
         survivalType.format = "custom";
         survivalType.customFormatCallback = timeFormat;
         survivalType.descending = true;
         scoreTypes = [easyType,normalType,hardType,survivalType];
         GlobalVars.agi.showScoreboardList(scoreTypes,scoreTypes[GlobalVariables.gameProfile.Read_Stat(StatType.GAME_DIFFICULTY)].type);
      }
      
      private function button_EndGame_Survival_ViewScores_Clicked(param1:MouseEvent) : void
      {
         var easyType:Object;
         var normalType:Object;
         var hardType:Object;
         var survivalType:Object;
         var scoreTypes:Array;
         var timeFormat:Function = null;
         var e:MouseEvent = param1;
         timeFormat = function(param1:int):String
         {
            return MathUtils.getTimeString(param1);
         };
         SoundManager.GetInstance().PlaySound("button");
         easyType = new Object();
         easyType.type = ScoreType.STORY_EASY;
         easyType.format = "custom";
         easyType.customFormatCallback = timeFormat;
         easyType.descending = false;
         normalType = new Object();
         normalType.type = ScoreType.STORY_NORMAL;
         normalType.format = "custom";
         normalType.customFormatCallback = timeFormat;
         normalType.descending = false;
         hardType = new Object();
         hardType.type = ScoreType.STORY_HARD;
         hardType.format = "custom";
         hardType.customFormatCallback = timeFormat;
         hardType.descending = false;
         survivalType = new Object();
         survivalType.type = ScoreType.SURVIVAL;
         survivalType.format = "custom";
         survivalType.customFormatCallback = timeFormat;
         survivalType.descending = true;
         scoreTypes = [easyType,normalType,hardType,survivalType];
         GlobalVars.agi.showScoreboardList(scoreTypes,scoreTypes[3].type);
      }
      
      private function button_EndGame_Continue_Clicked(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         this.inPopup = false;
         this.visual.endGame.visible = false;
      }
      
      private function button_EndGame_Win_SaveAndQuit_Clicked(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         SaveManager.GetInstance().Save();
         ScreenManager.getInstance().loadScreen(new MainMenu() as IScreen,new Transition_Checkers(0.8,16,10,0.5));
      }
      
      private function button_Tutorial_Skip_Clicked(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         this.game.SkipTutorial();
      }
      
      private function actionBar_SetButton(param1:int, param2:int, param3:int = -1, param4:String = "", param5:int = -1) : void
      {
         var _loc10_:Boolean = false;
         var _loc12_:String = null;
         trace("setting button");
         var _loc6_:Boolean = false;
         if(param2 >= BTN_RECRUIT_SETTLER && param2 <= BTN_RECRUIT_CATAPULT && GlobalVariables.gameProfile.Read_Stat(StatType.SWITCH_RECRUIT_OFF) == 1)
         {
            _loc6_ = true;
         }
         if(param2 >= BTN_RECRUIT_SPEARMAN && param2 <= BTN_RECRUIT_CATAPULT && GlobalVariables.gameProfile.Read_Stat(StatType.SWITCH_RECRUIT_SETTLER_ONLY) == 1)
         {
            _loc6_ = true;
         }
         if(param2 == BTN_BUILD && GlobalVariables.gameProfile.Read_Stat(StatType.SWITCH_BUILD) == 0)
         {
            _loc6_ = true;
         }
         if(_loc6_)
         {
            param2 = BTN_TUT_LOCKED;
            param3 = -1;
            param4 = "LOCKED";
         }
         var _loc7_:int = -1;
         var _loc8_:int = -1;
         var _loc9_:int = -1;
         switch(param2)
         {
            case BTN_RECRUIT_SETTLER:
               _loc7_ = UnitType.PLAYER_SETTLER;
               break;
            case BTN_RECRUIT_SPEARMAN:
               _loc7_ = UnitType.PLAYER_SPEARMAN;
               break;
            case BTN_RECRUIT_ARCHER:
               _loc7_ = UnitType.PLAYER_ARCHER;
               break;
            case BTN_RECRUIT_SWORDMAN:
               _loc7_ = UnitType.PLAYER_SWORDMAN;
               break;
            case BTN_RECRUIT_HORSE_SWORDMAN:
               _loc7_ = UnitType.PLAYER_HORSE_SWORDMAN;
               break;
            case BTN_RECRUIT_WIZARD:
               _loc7_ = UnitType.PLAYER_WIZARD;
               break;
            case BTN_RECRUIT_KNIGHT:
               _loc7_ = UnitType.PLAYER_KNIGHT;
               break;
            case BTN_RECRUIT_HORSE_KNIGHT:
               _loc7_ = UnitType.PLAYER_HORSE_KNIGHT;
               break;
            case BTN_RECRUIT_CATAPULT:
               _loc7_ = UnitType.PLAYER_CATAPULT;
               break;
            case BTN_BUILD_1:
               _loc8_ = BuildingType.HUT;
               break;
            case BTN_BUILD_2:
               _loc8_ = BuildingType.FARM_CHICKENS;
               break;
            case BTN_BUILD_3:
               _loc8_ = BuildingType.FARM_PIGS;
               break;
            case BTN_BUILD_4:
               _loc8_ = BuildingType.BARRACK;
               break;
            case BTN_BUILD_5:
               _loc8_ = BuildingType.ARCHERY;
               break;
            case BTN_BUILD_6:
               _loc8_ = BuildingType.BLACKSMITH;
               break;
            case BTN_BUILD_7:
               _loc8_ = BuildingType.MAGETOWER;
               break;
            case BTN_BUILD_8:
               _loc8_ = BuildingType.WATCHTOWER_BLUE;
               break;
            case BTN_BUILD_12:
               _loc8_ = BuildingType.TOWER_BLUE;
               break;
            case BTN_BUILD_14:
               _loc8_ = BuildingType.FORTRESS_BLUE;
               break;
            case BTN_UPGRADE_SPEAR1:
               _loc9_ = UpgradeType.SPEAR_1;
               break;
            case BTN_UPGRADE_SPEAR2:
               _loc9_ = UpgradeType.SPEAR_2;
               break;
            case BTN_UPGRADE_ARROW1:
               _loc9_ = UpgradeType.ARROW_1;
               break;
            case BTN_UPGRADE_ARROW2:
               _loc9_ = UpgradeType.ARROW_2;
               break;
            case BTN_UPGRADE_SWORD1:
               _loc9_ = UpgradeType.SWORD_1;
               break;
            case BTN_UPGRADE_SWORD2:
               _loc9_ = UpgradeType.SWORD_2;
               break;
            case BTN_UPGRADE_ARMOR1:
               _loc9_ = UpgradeType.ARMOR_1;
               break;
            case BTN_UPGRADE_ARMOR2:
               _loc9_ = UpgradeType.ARMOR_2;
               break;
            case BTN_UPGRADE_BOW1:
               _loc9_ = UpgradeType.BOW_1;
               break;
            case BTN_UPGRADE_BOW2:
               _loc9_ = UpgradeType.BOW_2;
               break;
            case BTN_UPGRADE_CATAPULT:
               _loc9_ = UpgradeType.CATAPULT;
               break;
            case BTN_UPGRADE_HORSE:
               _loc9_ = UpgradeType.HORSE;
               break;
            case BTN_UPGRADE_KNIGHT:
               _loc9_ = UpgradeType.KNIGHT;
               break;
            case BTN_UPGRADE_WIZARD:
               _loc9_ = UpgradeType.WIZARD;
         }
         if(_loc7_ != -1)
         {
            _loc10_ = GlobalVariables.gameProfile.IsUnitLocked(_loc7_);
         }
         else if(_loc8_ != -1)
         {
            _loc10_ = GlobalVariables.gameProfile.IsBuildingLocked(_loc8_);
         }
         this.buttons_shortcuts[param1] = param3;
         this.buttons_type[param1] = param2;
         this.buttons_captions[param1] = param4;
         this.buttons_locked[param1] = _loc10_;
         var _loc11_:MovieClip = this.visual.selection["bt" + (param1 + 1)];
         if(!_loc10_)
         {
            _loc11_.icon.gotoAndStop(param2 + 1);
         }
         else
         {
            _loc11_.icon.gotoAndStop(BTN_TUT_LOCKED + 1);
         }
         _loc11_.isActive = true;
         _loc11_.visible = true;
         _loc11_.spot = param1;
         _loc11_.mouseEnabled = false;
         _loc11_.caption.mouseEnabled = false;
         _loc11_.caption.mouseChildren = false;
         _loc11_.caption.alpha = 0;
         _loc11_.caption.scaleX = 0;
         _loc11_.caption.scaleY = 0;
         _loc11_.hitzone.addEventListener(MouseEvent.MOUSE_OVER,this.button_ActionBar_Over);
         _loc11_.hitzone.addEventListener(MouseEvent.MOUSE_OUT,this.button_ActionBar_Out);
         _loc11_.hitzone.buttonMode = true;
         if(param3 != -1 && !_loc10_)
         {
            _loc12_ = String.fromCharCode(param3);
            _loc11_.capTXT.text = _loc12_;
         }
         else
         {
            _loc11_.capTXT.text = "";
         }
         if(param1 == param5)
         {
            this.button_ActionBar_Over(null,param1);
         }
      }
      
      private function button_Settler_Clicked(param1:int) : void
      {
         var _loc2_:Vector.<Unit> = null;
         SoundManager.GetInstance().PlaySound("button");
         this.Workers_Update();
         if(this.workers[param1].length > 0)
         {
            if(this.workers_index[param1] >= this.workers[param1].length)
            {
               this.workers_index[param1] = 0;
            }
            this.focus_Unit(this.workers[param1][this.workers_index[param1]]);
            _loc2_ = new Vector.<Unit>();
            _loc2_.push(this.workers[param1][this.workers_index[param1]]);
            this.game.control.ClearUnitSelection();
            this.game.control.ClearBuildingSelection();
            this.game.control.ClearRessourceSelection();
            this.game.control.SelectUnits(_loc2_);
            ++this.workers_index[param1];
         }
      }
      
      private function button_ActionBar_Clicked(param1:int, param2:Boolean = false) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         var _loc3_:Boolean = Boolean(this.buttons_locked[param1]);
         if(_loc3_)
         {
            return;
         }
         trace("button " + param1 + " clicked");
         var _loc4_:int = int(this.buttons_type[param1]);
         trace("button " + param1 + " clicked");
         var _loc5_:int = param1;
         if(param2)
         {
            _loc5_ = -1;
         }
         switch(_loc4_)
         {
            case BTN_BUILD:
               this.ActionBar_Build(param1);
               break;
            case BTN_BACK:
               if(this.game.control.inBuildingPrompt)
               {
                  this.game.control.CancelBuildingPrompt();
                  this.ActionBar_Clear();
                  this.actionBar_Unit_Settler(param1);
               }
               else if(this.game.control.inWalkPrompt)
               {
                  this.game.control.CancelWalkPrompt();
                  if(this.selectedUnits.length > 0)
                  {
                     if(this.hasBuilders)
                     {
                        this.ActionBar_Clear();
                        this.actionBar_Unit_Settler(_loc5_);
                     }
                     else
                     {
                        this.ActionBar_Clear();
                        this.actionBar_Unit_Normal(_loc5_);
                     }
                  }
               }
               else if(this.game.control.inAttackPrompt)
               {
                  this.game.control.CancelAttackPrompt();
                  if(this.selectedUnits.length > 0)
                  {
                     if(this.hasBuilders)
                     {
                        this.ActionBar_Clear();
                        this.actionBar_Unit_Settler(_loc5_);
                     }
                     else
                     {
                        this.ActionBar_Clear();
                        this.actionBar_Unit_Normal(_loc5_);
                     }
                  }
               }
               else if(this.selectedUnits.length > 0)
               {
                  if(this.hasBuilders)
                  {
                     this.ActionBar_Clear();
                     this.actionBar_Unit_Settler(_loc5_);
                  }
                  else
                  {
                     this.ActionBar_Clear();
                     this.actionBar_Unit_Normal(_loc5_);
                  }
               }
               break;
            case BTN_WALK_ATTACK:
               this.ActionBar_Clear();
               this.game.control.StartAttackPrompt();
               this.actionBar_Prompt(_loc5_);
               break;
            case BTN_WALK:
               this.ActionBar_Clear();
               this.game.control.StartWalkPrompt();
               this.actionBar_Prompt(_loc5_);
               break;
            case BTN_STOP:
               this.game.control.OrderTroops_Stop();
               break;
            case BTN_GUARD:
               this.game.control.OrderTroops_Guard();
               break;
            case BTN_WALK:
               this.ActionBar_Clear();
               this.game.control.StartWalkPrompt();
               this.actionBar_Prompt(_loc5_);
               break;
            case BTN_BUILD_1:
               this.prompt_Build(0,_loc5_);
               break;
            case BTN_BUILD_2:
               this.prompt_Build(1,_loc5_);
               break;
            case BTN_BUILD_3:
               this.prompt_Build(2,_loc5_);
               break;
            case BTN_BUILD_4:
               this.prompt_Build(3,_loc5_);
               break;
            case BTN_BUILD_5:
               this.prompt_Build(4,_loc5_);
               break;
            case BTN_BUILD_6:
               this.prompt_Build(5,_loc5_);
               break;
            case BTN_BUILD_7:
               this.prompt_Build(6,_loc5_);
               break;
            case BTN_BUILD_8:
               this.prompt_Build(7,_loc5_);
               break;
            case BTN_BUILD_9:
               this.prompt_Build(8,_loc5_);
               break;
            case BTN_BUILD_10:
               this.prompt_Build(9,_loc5_);
               break;
            case BTN_BUILD_11:
               this.prompt_Build(10,_loc5_);
               break;
            case BTN_BUILD_12:
               this.prompt_Build(11,_loc5_);
               break;
            case BTN_BUILD_13:
               this.prompt_Build(12,_loc5_);
               break;
            case BTN_BUILD_14:
               this.prompt_Build(13,_loc5_);
               break;
            case BTN_BUILD_15:
               this.prompt_Build(14,_loc5_);
               break;
            case BTN_BUILD_16:
               this.prompt_Build(15,_loc5_);
               break;
            case BTN_RECRUIT_SETTLER:
               this.prompt_Recruit(UnitType.PLAYER_SETTLER);
               break;
            case BTN_RECRUIT_SPEARMAN:
               this.prompt_Recruit(UnitType.PLAYER_SPEARMAN);
               break;
            case BTN_RECRUIT_ARCHER:
               this.prompt_Recruit(UnitType.PLAYER_ARCHER);
               break;
            case BTN_RECRUIT_SWORDMAN:
               this.prompt_Recruit(UnitType.PLAYER_SWORDMAN);
               break;
            case BTN_RECRUIT_HORSE_SWORDMAN:
               this.prompt_Recruit(UnitType.PLAYER_HORSE_SWORDMAN);
               break;
            case BTN_RECRUIT_WIZARD:
               this.prompt_Recruit(UnitType.PLAYER_WIZARD);
               break;
            case BTN_RECRUIT_KNIGHT:
               this.prompt_Recruit(UnitType.PLAYER_KNIGHT);
               break;
            case BTN_RECRUIT_HORSE_KNIGHT:
               this.prompt_Recruit(UnitType.PLAYER_HORSE_KNIGHT);
               break;
            case BTN_RECRUIT_CATAPULT:
               this.prompt_Recruit(UnitType.PLAYER_CATAPULT);
               break;
            case BTN_UPGRADE_SPEAR1:
               this.prompt_Research(UpgradeType.SPEAR_1,_loc5_);
               break;
            case BTN_UPGRADE_SPEAR2:
               this.prompt_Research(UpgradeType.SPEAR_2,_loc5_);
               break;
            case BTN_UPGRADE_ARROW1:
               this.prompt_Research(UpgradeType.ARROW_1,_loc5_);
               break;
            case BTN_UPGRADE_ARROW2:
               this.prompt_Research(UpgradeType.ARROW_2,_loc5_);
               break;
            case BTN_UPGRADE_SWORD1:
               this.prompt_Research(UpgradeType.SWORD_1,_loc5_);
               break;
            case BTN_UPGRADE_SWORD2:
               this.prompt_Research(UpgradeType.SWORD_2,_loc5_);
               break;
            case BTN_UPGRADE_ARMOR1:
               this.prompt_Research(UpgradeType.ARMOR_1,_loc5_);
               break;
            case BTN_UPGRADE_ARMOR2:
               this.prompt_Research(UpgradeType.ARMOR_2,_loc5_);
               break;
            case BTN_UPGRADE_BOW1:
               this.prompt_Research(UpgradeType.BOW_1,_loc5_);
               break;
            case BTN_UPGRADE_BOW2:
               this.prompt_Research(UpgradeType.BOW_2,_loc5_);
               break;
            case BTN_UPGRADE_CATAPULT:
               this.prompt_Research(UpgradeType.CATAPULT,_loc5_);
               break;
            case BTN_UPGRADE_HORSE:
               this.prompt_Research(UpgradeType.HORSE,_loc5_);
               break;
            case BTN_UPGRADE_KNIGHT:
               this.prompt_Research(UpgradeType.KNIGHT,_loc5_);
               break;
            case BTN_UPGRADE_WIZARD:
               this.prompt_Research(UpgradeType.WIZARD,_loc5_);
         }
      }
      
      private function button_Shield_Over(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         TweenMax.to(_loc2_,0.3,{"alpha":1});
      }
      
      private function button_Shield_Out(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         TweenMax.to(_loc2_,0.3,{"alpha":0});
      }
      
      private function button_Shield_Click(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         if(this.selectedUnits.length > 0)
         {
            this.focus_Unit(this.selectedUnits[0]);
         }
         if(this.selectedBuilding != null)
         {
            this.focus_Building(this.selectedBuilding);
         }
      }
      
      private function button_PopUp_Skip_Clicked(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         this.game.SkipTutorial();
      }
      
      private function button_ActionBar_Over(param1:MouseEvent, param2:int = -1) : void
      {
         var _loc3_:MovieClip = null;
         var _loc9_:Boolean = false;
         if(param2 == -1)
         {
            _loc3_ = MovieClip(param1.currentTarget).parent as MovieClip;
         }
         else
         {
            _loc3_ = this.visual.selection["bt" + (param2 + 1)];
         }
         this.overButton = true;
         if(param2 == -1)
         {
            this.overButtonSpot = _loc3_.spot;
         }
         else
         {
            this.overButtonSpot = param2;
         }
         var _loc4_:String = this.buttons_captions[this.overButtonSpot];
         if(_loc4_ != "")
         {
            TweenMax.to(_loc3_.caption,0.3,{"colorTransform":{
               "exposure":1,
               "brightness":1
            }});
            TweenMax.to(_loc3_.caption,0.3,{
               "alpha":1,
               "scaleX":1,
               "scaleY":1,
               "ease":Cubic.easeOut
            });
            _loc3_.caption.captionTXT.text = _loc4_.toUpperCase();
            _loc3_.caption.bg.width = _loc3_.caption.captionTXT.textWidth + 20;
         }
         else
         {
            _loc3_.caption.alpha = 0;
            _loc3_.caption.scaleX = 0;
            _loc3_.caption.scaleY = 0;
         }
         var _loc5_:int = int(this.buttons_type[this.overButtonSpot]);
         var _loc6_:int = -1;
         var _loc7_:int = -1;
         var _loc8_:int = -1;
         switch(_loc5_)
         {
            case BTN_RECRUIT_SETTLER:
               _loc6_ = UnitType.PLAYER_SETTLER;
               break;
            case BTN_RECRUIT_SPEARMAN:
               _loc6_ = UnitType.PLAYER_SPEARMAN;
               break;
            case BTN_RECRUIT_ARCHER:
               _loc6_ = UnitType.PLAYER_ARCHER;
               break;
            case BTN_RECRUIT_SWORDMAN:
               _loc6_ = UnitType.PLAYER_SWORDMAN;
               break;
            case BTN_RECRUIT_HORSE_SWORDMAN:
               _loc6_ = UnitType.PLAYER_HORSE_SWORDMAN;
               break;
            case BTN_RECRUIT_WIZARD:
               _loc6_ = UnitType.PLAYER_WIZARD;
               break;
            case BTN_RECRUIT_KNIGHT:
               _loc6_ = UnitType.PLAYER_KNIGHT;
               break;
            case BTN_RECRUIT_HORSE_KNIGHT:
               _loc6_ = UnitType.PLAYER_HORSE_KNIGHT;
               break;
            case BTN_RECRUIT_CATAPULT:
               _loc6_ = UnitType.PLAYER_CATAPULT;
               break;
            case BTN_BUILD_1:
               _loc7_ = BuildingType.HUT;
               break;
            case BTN_BUILD_2:
               _loc7_ = BuildingType.FARM_CHICKENS;
               break;
            case BTN_BUILD_3:
               _loc7_ = BuildingType.FARM_PIGS;
               break;
            case BTN_BUILD_4:
               _loc7_ = BuildingType.BARRACK;
               break;
            case BTN_BUILD_5:
               _loc7_ = BuildingType.ARCHERY;
               break;
            case BTN_BUILD_6:
               _loc7_ = BuildingType.BLACKSMITH;
               break;
            case BTN_BUILD_7:
               _loc7_ = BuildingType.MAGETOWER;
               break;
            case BTN_BUILD_8:
               _loc7_ = BuildingType.WATCHTOWER_BLUE;
               break;
            case BTN_BUILD_12:
               _loc7_ = BuildingType.TOWER_BLUE;
               break;
            case BTN_BUILD_14:
               _loc7_ = BuildingType.FORTRESS_BLUE;
               break;
            case BTN_UPGRADE_SPEAR1:
               _loc8_ = UpgradeType.SPEAR_1;
               break;
            case BTN_UPGRADE_SPEAR2:
               _loc8_ = UpgradeType.SPEAR_2;
               break;
            case BTN_UPGRADE_ARROW1:
               _loc8_ = UpgradeType.ARROW_1;
               break;
            case BTN_UPGRADE_ARROW2:
               _loc8_ = UpgradeType.ARROW_2;
               break;
            case BTN_UPGRADE_SWORD1:
               _loc8_ = UpgradeType.SWORD_1;
               break;
            case BTN_UPGRADE_SWORD2:
               _loc8_ = UpgradeType.SWORD_2;
               break;
            case BTN_UPGRADE_ARMOR1:
               _loc8_ = UpgradeType.ARMOR_1;
               break;
            case BTN_UPGRADE_ARMOR2:
               _loc8_ = UpgradeType.ARMOR_2;
               break;
            case BTN_UPGRADE_BOW1:
               _loc8_ = UpgradeType.BOW_1;
               break;
            case BTN_UPGRADE_BOW2:
               _loc8_ = UpgradeType.BOW_2;
               break;
            case BTN_UPGRADE_CATAPULT:
               _loc8_ = UpgradeType.CATAPULT;
               break;
            case BTN_UPGRADE_HORSE:
               _loc8_ = UpgradeType.HORSE;
               break;
            case BTN_UPGRADE_KNIGHT:
               _loc8_ = UpgradeType.KNIGHT;
               break;
            case BTN_UPGRADE_WIZARD:
               _loc8_ = UpgradeType.WIZARD;
         }
         if(_loc6_ != -1)
         {
            _loc9_ = GlobalVariables.gameProfile.IsUnitLocked(_loc6_);
            if(!_loc9_)
            {
               this.Price_Show_Unit(_loc6_);
            }
         }
         else if(_loc7_ != -1)
         {
            this.Price_Show_Building(_loc7_);
         }
         else if(_loc8_ != -1)
         {
            this.Price_Show_Upgrade(_loc8_);
         }
         if(_loc6_ != -1 || _loc7_ != -1 || _loc8_ != -1)
         {
            this.InfoCard_Display(_loc6_,_loc7_,_loc8_);
         }
         TweenMax.to(_loc3_,0.2,{"colorTransform":{
            "exposure":1.2,
            "brightness":1.2
         }});
      }
      
      private function button_ActionBar_Out(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this.buttons_type[this.overButtonSpot]);
         switch(_loc2_)
         {
            case BTN_RECRUIT_SETTLER:
            case BTN_RECRUIT_SPEARMAN:
            case BTN_RECRUIT_ARCHER:
            case BTN_RECRUIT_SWORDMAN:
            case BTN_RECRUIT_HORSE_SWORDMAN:
            case BTN_BUILD_1:
            case BTN_BUILD_2:
            case BTN_BUILD_3:
            case BTN_BUILD_4:
            case BTN_BUILD_5:
            case BTN_BUILD_6:
            case BTN_BUILD_7:
            case BTN_BUILD_8:
            case BTN_BUILD_9:
            case BTN_BUILD_10:
            case BTN_BUILD_11:
            case BTN_BUILD_12:
            case BTN_BUILD_13:
            case BTN_BUILD_14:
            case BTN_BUILD_15:
            case BTN_BUILD_16:
               this.Price_Clear();
         }
         if(this.showingCard)
         {
            this.InfoCard_Hide();
         }
         var _loc3_:MovieClip = MovieClip(param1.currentTarget).parent as MovieClip;
         TweenMax.to(_loc3_,0.2,{"colorTransform":{
            "exposure":1,
            "brightness":1
         }});
         TweenMax.to(_loc3_.caption,0.2,{
            "colorTransform":{
               "exposure":0,
               "brightness":0
            },
            "scaleX":0.5,
            "scaleY":0.5,
            "alpha":0
         });
         this.overButton = false;
         this.overButtonSpot = -1;
      }
      
      private function button_Settler_Over(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = MovieClip(param1.currentTarget).parent as MovieClip;
         var _loc3_:int = int(_loc2_.spot);
         if(_loc2_.name == "hitzone")
         {
            _loc2_ = _loc2_.parent as MovieClip;
         }
         this.overButtonSettler = true;
         this.overButtonSettlerSpot = _loc3_;
         TweenMax.to(_loc2_,0.3,{"alpha":1});
      }
      
      private function button_Settler_Out(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = MovieClip(param1.currentTarget).parent as MovieClip;
         if(_loc2_.name == "hitzone")
         {
            _loc2_ = _loc2_.parent as MovieClip;
         }
         this.overButtonSettler = false;
         this.overButtonSettlerSpot = -1;
         TweenMax.to(_loc2_,0.3,{"alpha":0});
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
      
      private function focus_Unit(param1:Unit) : void
      {
         this.game.CamFocusUnit(param1);
      }
      
      private function focus_Building(param1:Building) : void
      {
         this.game.CamToBuilding(param1);
      }
   }
}

