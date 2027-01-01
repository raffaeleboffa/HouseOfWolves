package net.louissi.GameEngine.Engines
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.display.StageQuality;
   import flash.events.ContextMenuEvent;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.net.LocalConnection;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.system.Security;
   import flash.text.TextField;
   import flash.ui.ContextMenu;
   import flash.ui.ContextMenuItem;
   import flash.utils.getDefinitionByName;
   import flash.utils.getTimer;
   import net.louissi.GameEngine.ArmorGames.AGI;
   import net.louissi.GameEngine.ArmorGames.Overlay;
   import net.louissi.GameEngine.Global.GlobalVars;
   import net.louissi.GameEngine.Managers.CheatManager;
   import net.louissi.GameEngine.Managers.RessourceManager;
   import net.louissi.GameEngine.Managers.ScreenManager;
   import net.louissi.GameEngine.Managers.Stats;
   import net.louissi.GameEngine.Transitions.Transition_Fade;
   
   public class Engine extends MovieClip
   {
      
      private const ONE_SECOND:int = 1000;
      
      private var mainClass:Object;
      
      private var outGoingLinks:Boolean;
      
      private var screenManager:ScreenManager;
      
      private var overlay:Overlay;
      
      private var mainClassName:String;
      
      private var firstScreen:Class;
      
      private var preloaderClass:Class;
      
      private var paused:Boolean;
      
      private var lastTime:int;
      
      private var fpsCount:int;
      
      private var fpsTime:int;
      
      private var fps:int;
      
      private var kongregate:Boolean;
      
      private var text:TextField;
      
      private var rightClickMenu:Array;
      
      private var isLoadingEmbedded:Boolean;
      
      private var debugMode:Boolean;
      
      private var stageHeight:int;
      
      private var stageWidth:int;
      
      private var agi:AGI;
      
      private var agi_gameKey:String;
      
      private var agi_devKey:String;
      
      private var agi_url:String;
      
      private var achievements_url:String;
      
      private var achievements_apiKey:String;
      
      private var console:TextField;
      
      private var fpsCounter:Stats;
      
      private var sideMask:Sprite;
      
      private var overlayClip:MovieClip;
      
      public function Engine(param1:String, param2:Class, param3:Number, param4:Number, param5:Array, param6:Boolean = false, param7:Boolean = false, param8:Array = null, param9:Boolean = true, param10:Boolean = true, param11:String = "none", param12:String = "http://agi.armorgames.com/assets/agi/AGI.swf", param13:String = "9f6eb2a299314e772fb66b445660a4c0", param14:String = "http://agi.armorgames.com/assets/agi/AchievementsAPI.swf", param15:String = "")
      {
         var _loc21_:String = null;
         super();
         stop();
         Security.allowDomain("*");
         Security.allowInsecureDomain("*");
         Security.allowDomain(param12);
         this.mainClassName = param1;
         this.preloaderClass = param2;
         this.rightClickMenu = param5;
         this.outGoingLinks = param10;
         this.isLoadingEmbedded = param7;
         this.debugMode = param6;
         this.stageHeight = param4;
         this.stageWidth = param3;
         this.agi_devKey = param13;
         this.agi_gameKey = param11;
         this.agi_url = param12;
         this.achievements_apiKey = param15;
         this.achievements_url = param14;
         var _loc16_:Boolean = false;
         var _loc17_:Boolean = true;
         if(param8 == null)
         {
            _loc16_ = false;
         }
         else
         {
            _loc16_ = true;
         }
         var _loc18_:Boolean = false;
         var _loc19_:Boolean = false;
         var _loc20_:LocalConnection = new LocalConnection();
         this.initVars();
         _loc21_ = loaderInfo.loaderURL;
         this.consoleTrace("[DOMAIN]: The game is running from:" + _loc21_);
         var _loc22_:RegExp = new RegExp("^http(|s)://");
         if(!_loc22_.test(_loc21_))
         {
            _loc19_ = true;
            this.consoleTrace("[DOMAIN]: The game is running locally");
            if(!param9)
            {
               this.consoleTrace("[DOMAIN]: Cannot run locally");
               _loc18_ = true;
               _loc17_ = false;
            }
         }
         else
         {
            _loc19_ = false;
         }
         if(!_loc19_ && _loc16_)
         {
            if(!this.isSiteLock(_loc21_,param8))
            {
               this.consoleTrace("[DOMAIN]: The domain check was successful!");
            }
            else
            {
               _loc17_ = false;
               this.consoleTrace("[DOMAIN]: The domain check aborted the game start");
            }
         }
         else
         {
            this.consoleTrace("[DOMAIN]: No domain check was performed");
         }
         if(_loc17_)
         {
            this.consoleTrace("[ENGINE]: Initializing the engine");
            addEventListener(Event.ADDED_TO_STAGE,this.addedToStagehandler);
         }
         else if(_loc18_)
         {
            this.consoleTrace("[DOMAIN]: Show local lock");
            this.overlay.showLocalLock();
         }
         else
         {
            this.consoleTrace("[DOMAIN]: Show domain lock");
            this.overlay.showDomainLock();
         }
      }
      
      private function isSiteLock(param1:String, param2:Array) : Boolean
      {
         var _loc6_:int = 0;
         var _loc3_:Boolean = true;
         var _loc4_:Array = param1.split("://");
         var _loc5_:Array = _loc4_[1].split("/");
         _loc6_ = 0;
         while(_loc6_ < param2.length)
         {
            if(param2[_loc6_] == _loc5_[0])
            {
               _loc3_ = false;
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      private function initVars() : void
      {
         RessourceManager.getInstance().isLoadingEmbedded = this.isLoadingEmbedded;
         GlobalVars.stage = stage;
         GlobalVars.engine = this;
         GlobalVars.stageWidth = this.stageWidth;
         GlobalVars.stageHeight = this.stageHeight;
         GlobalVars.debugMode = this.debugMode;
         stage.addEventListener(KeyboardEvent.KEY_DOWN,this.keyDownHandler);
         stage.addEventListener(KeyboardEvent.KEY_UP,this.keyUpHandler);
         this.loadContextMenu();
         this.createDebug();
         this.sideMask = new Sprite();
         this.sideMask.graphics.beginFill(0,1);
         this.sideMask.graphics.drawRect(-1200,-1200,this.stageWidth + 2400,this.stageHeight + 2400);
         this.sideMask.graphics.drawRect(0,0,this.stageWidth,this.stageHeight);
         this.sideMask.graphics.endFill();
         addChild(this.sideMask);
         this.createOverlay();
      }
      
      private function createOverlay() : void
      {
         this.overlay = new Overlay();
         addChild(this.overlay);
         GlobalVars.overlay = this.overlay;
      }
      
      public function consoleTrace(param1:String) : void
      {
         CheatManager.getInstance().consoleTrace(param1);
      }
      
      private function createDebug() : void
      {
         this.console = new TextField();
         this.console.width = GlobalVars.stageWidth - 40;
         this.console.height = GlobalVars.stageHeight - 160;
         this.console.x = 20;
         this.console.y = 20;
         this.fpsCounter = new Stats();
         this.fpsCounter.y = GlobalVars.stageHeight - 120;
         this.fpsCounter.x = 20;
         addChild(this.fpsCounter);
         addChild(this.console);
         CheatManager.getInstance().init(this.console,this.fpsCounter);
      }
      
      private function createContextMenu() : void
      {
         var _loc1_:ContextMenuItem = null;
         var _loc2_:ContextMenu = null;
         _loc2_ = new ContextMenu();
         _loc2_.hideBuiltInItems();
         _loc1_ = new ContextMenuItem("Quality:",true);
         _loc2_.customItems.push(_loc1_);
         _loc1_ = new ContextMenuItem("HIGH",true);
         _loc1_.addEventListener(ContextMenuEvent.MENU_ITEM_SELECT,this.highquality_menuItemSelectHandler);
         _loc2_.customItems.push(_loc1_);
         _loc1_ = new ContextMenuItem("MEDIUM");
         _loc1_.addEventListener(ContextMenuEvent.MENU_ITEM_SELECT,this.mediumquality_menuItemSelectHandler);
         _loc2_.customItems.push(_loc1_);
         _loc1_ = new ContextMenuItem("LOW");
         _loc1_.addEventListener(ContextMenuEvent.MENU_ITEM_SELECT,this.lowquality_menuItemSelectHandler);
         _loc2_.customItems.push(_loc1_);
         _loc1_ = new ContextMenuItem("Game by Louissi",true);
         _loc1_.addEventListener(ContextMenuEvent.MENU_ITEM_SELECT,this.louissi_menuItemSelectHandler);
         _loc2_.customItems.push(_loc1_);
         _loc1_ = new ContextMenuItem("Produced by ArmorGames",true);
         _loc1_.addEventListener(ContextMenuEvent.MENU_ITEM_SELECT,this.maxgames_menuItemSelectHandler);
         _loc2_.customItems.push(_loc1_);
         contextMenu = _loc2_;
      }
      
      private function loadContextMenu() : void
      {
         var _loc1_:ContextMenuItem = null;
         var _loc2_:ContextMenu = null;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         _loc2_ = new ContextMenu();
         _loc2_.hideBuiltInItems();
         _loc1_ = new ContextMenuItem("Quality:",true);
         _loc2_.customItems.push(_loc1_);
         _loc1_ = new ContextMenuItem("HIGH",true);
         _loc1_.addEventListener(ContextMenuEvent.MENU_ITEM_SELECT,this.highquality_menuItemSelectHandler);
         _loc2_.customItems.push(_loc1_);
         _loc1_ = new ContextMenuItem("MEDIUM");
         _loc1_.addEventListener(ContextMenuEvent.MENU_ITEM_SELECT,this.mediumquality_menuItemSelectHandler);
         _loc2_.customItems.push(_loc1_);
         _loc1_ = new ContextMenuItem("LOW");
         _loc1_.addEventListener(ContextMenuEvent.MENU_ITEM_SELECT,this.lowquality_menuItemSelectHandler);
         _loc2_.customItems.push(_loc1_);
         _loc3_ = 0;
         while(_loc3_ < this.rightClickMenu.length)
         {
            _loc4_ = this.rightClickMenu[_loc3_][0];
            _loc1_ = new ContextMenuItem(_loc4_,true);
            _loc1_.addEventListener(ContextMenuEvent.MENU_ITEM_SELECT,this.link_menuItemSelectHandler);
            _loc2_.customItems.push(_loc1_);
            _loc3_++;
         }
         contextMenu = _loc2_;
      }
      
      private function highquality_menuItemSelectHandler(param1:ContextMenuEvent) : void
      {
         stage.quality = StageQuality.HIGH;
      }
      
      private function mediumquality_menuItemSelectHandler(param1:ContextMenuEvent) : void
      {
         stage.quality = StageQuality.MEDIUM;
      }
      
      private function lowquality_menuItemSelectHandler(param1:ContextMenuEvent) : void
      {
         stage.quality = StageQuality.LOW;
      }
      
      private function louissi_menuItemSelectHandler(param1:ContextMenuEvent) : void
      {
         var _loc2_:URLRequest = null;
         if(this.outGoingLinks)
         {
            _loc2_ = new URLRequest("http://armorgames.com/user/Louissi");
            navigateToURL(_loc2_);
         }
      }
      
      private function link_menuItemSelectHandler(param1:ContextMenuEvent) : void
      {
         var _loc2_:ContextMenuItem = null;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:URLRequest = null;
         if(this.outGoingLinks)
         {
            _loc2_ = param1.currentTarget as ContextMenuItem;
            _loc3_ = _loc2_.caption;
            _loc4_ = 0;
            while(_loc4_ < this.rightClickMenu.length)
            {
               if(_loc3_ == this.rightClickMenu[_loc4_][0])
               {
                  _loc5_ = _loc4_;
                  break;
               }
               _loc4_++;
            }
            _loc6_ = this.rightClickMenu[_loc5_][1];
            _loc7_ = new URLRequest(_loc6_);
            navigateToURL(_loc7_,"_blank");
         }
      }
      
      private function maxgames_menuItemSelectHandler(param1:ContextMenuEvent) : void
      {
         var _loc2_:URLRequest = null;
         if(this.outGoingLinks)
         {
            _loc2_ = new URLRequest("http://armorgames.com/");
            navigateToURL(_loc2_);
         }
      }
      
      private function addedToStagehandler(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.addedToStagehandler);
         this.checkLoaded();
      }
      
      private function checkLoaded() : void
      {
         if(!this.screenManager && stage != null)
         {
            this.screenManager = ScreenManager.getInstance();
            addChildAt(this.screenManager,0);
            this.overlayClip = new MovieClip();
            addChildAt(this.overlayClip,2);
            GlobalVars.overlayClip = this.overlayClip;
            this.agi = new AGI(this.agi_gameKey,this.agi_url,this.agi_devKey,this.achievements_url,this.achievements_apiKey);
            addChildAt(this.agi,1);
            GlobalVars.agi = this.agi;
            ScreenManager.getInstance().loadScreen(new this.preloaderClass(),new Transition_Fade(1));
            stage.focus = this;
            stage.tabChildren = false;
            this.tabChildren = false;
            this.tabEnabled = false;
            stage.addEventListener(Event.ENTER_FRAME,this.calculate_enterFrameHandler);
            stage.addEventListener(Event.ENTER_FRAME,this.enterFrameHandler);
            stage.addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDownHandler);
            stage.addEventListener(MouseEvent.MOUSE_UP,this.mouseUpHandler);
            stage.addEventListener(Event.DEACTIVATE,this.deactivateHandler);
            stage.addEventListener(Event.ACTIVATE,this.activateHandler);
            stage.addEventListener(Event.ACTIVATE,this.activateHandler);
         }
      }
      
      private function calculate_enterFrameHandler(param1:Event) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         var _loc4_:int = 0;
         _loc2_ = getTimer();
         _loc3_ = (_loc2_ - this.lastTime) / this.ONE_SECOND;
         this.lastTime = _loc2_;
         if(this.screenManager != null)
         {
            this.screenManager.render(_loc3_ * GlobalVars.timeScale);
         }
      }
      
      private function enterFrameHandler(param1:Event) : void
      {
         var _loc2_:Class = null;
         if(framesLoaded == totalFrames)
         {
            trace("going to next frame");
            nextFrame();
            _loc2_ = Class(getDefinitionByName(this.mainClassName));
            if(_loc2_)
            {
               this.mainClass = new _loc2_();
            }
            stage.removeEventListener(Event.ENTER_FRAME,this.enterFrameHandler);
         }
      }
      
      private function keyDownHandler(param1:KeyboardEvent) : void
      {
         if(this.screenManager)
         {
            this.screenManager.keyPress(true,param1.keyCode);
         }
         CheatManager.getInstance().keyPress(true,param1.keyCode);
      }
      
      private function keyUpHandler(param1:KeyboardEvent) : void
      {
         if(this.screenManager)
         {
            this.screenManager.keyPress(false,param1.keyCode);
         }
      }
      
      private function mouseDownHandler(param1:Event) : void
      {
         this.screenManager.mouseDown();
      }
      
      private function mouseUpHandler(param1:Event) : void
      {
         this.screenManager.mouseUp();
      }
      
      private function deactivateHandler(param1:Event) : void
      {
         this.screenManager.deactivate();
      }
      
      private function activateHandler(param1:Event) : void
      {
         this.screenManager.activate();
      }
   }
}

