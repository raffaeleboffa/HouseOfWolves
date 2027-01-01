package net.louissi.GameEngine.ArmorGames
{
   import flash.display.DisplayObject;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.system.Security;
   import net.louissi.GameEngine.Global.GlobalVars;
   
   public class AGI extends MovieClip
   {
      
      private var display:MovieClip;
      
      private var agi_url:String;
      
      private var achievements_url:String;
      
      private var agi:Object;
      
      private var devKey:String;
      
      private var gameKey:String;
      
      private var apiKey:String;
      
      private var achievementsAPI:*;
      
      public function AGI(param1:String, param2:String = "http://agi.armorgames.com/assets/agi/AGI.swf", param3:String = "9f6eb2a299314e772fb66b445660a4c0", param4:String = "http://agi.armorgames.com/assets/agi/AchievementsAPI.swf", param5:String = "")
      {
         super();
         this.agi_url = param2;
         this.gameKey = param1;
         this.display = this.display;
         this.devKey = param3;
         this.achievements_url = param4;
         this.apiKey = param5;
         Security.allowDomain("*");
         var _loc6_:URLRequest = new URLRequest(this.agi_url);
         var _loc7_:Loader = new Loader();
         _loc7_.contentLoaderInfo.addEventListener(Event.COMPLETE,this.handler_agi_loadComplete);
         _loc7_.load(_loc6_);
      }
      
      private function loadAchievements() : void
      {
         var _loc1_:URLRequest = null;
         var _loc2_:Loader = null;
         if(this.achievements_url != "" && this.apiKey != "")
         {
            GlobalVars.engine.consoleTrace("[ ACHIEVEMENTS ]: Loading");
            _loc1_ = new URLRequest(this.achievements_url);
            _loc2_ = new Loader();
            _loc2_.contentLoaderInfo.addEventListener(Event.COMPLETE,this.achievements_loadComplete);
            _loc2_.load(_loc1_);
         }
      }
      
      private function achievements_loadComplete(param1:Event) : void
      {
         GlobalVars.engine.consoleTrace("[ ACHIEVEMENTS ]: Loaded");
         this.achievementsAPI = param1.currentTarget.content;
         this.achievementsAPI.init({
            "apiKey":this.apiKey,
            "stage":GlobalVars.stage,
            "debug":false,
            "outputCallback":this.achievementCallback
         });
      }
      
      public function achievementCallback(param1:String) : void
      {
         GlobalVars.engine.consoleTrace("[ ACHIEVEMENTS ]: " + param1);
      }
      
      public function SubmitAchievement(param1:String) : void
      {
         if(this.achievementsAPI != null)
         {
            this.achievementsAPI.achievements.submit({"key":param1});
         }
      }
      
      public function submitPublicData(param1:String, param2:*, param3:Function) : void
      {
         this.agi.submitPublicData(param1,param2,param3);
      }
      
      public function retrievePublicData(param1:Function, param2:String) : void
      {
         this.agi.retrievePublicData(param1,param2);
      }
      
      public function showLoginStatus(param1:Number = 0, param2:Number = 0, param3:Function = null, param4:* = null) : void
      {
         this.agi.showLoginStatus(param1,param2,param3,param4);
      }
      
      public function hideLoginStatus() : void
      {
         this.agi.hideLoginStatus();
      }
      
      private function handler_agi_loadComplete(param1:Event) : void
      {
         this.agi = param1.currentTarget.content;
         addChild(this.agi as DisplayObject);
         this.agi.init(this.devKey,this.gameKey,this.errorHandler,true);
         GlobalVars.engine.consoleTrace("[AGI]: Loaded");
         this.loadAchievements();
      }
      
      private function errorHandler(param1:String) : void
      {
         GlobalVars.engine.consoleTrace("[AGI] Error: " + param1);
         trace("[AGI] Error: " + param1);
      }
      
      public function isLoggedIn() : Boolean
      {
         return this.agi.isLoggedIn();
      }
      
      public function retrieveUserData(param1:Function, param2:String = null) : void
      {
         this.agi.retrieveUserData(param1,param2);
      }
      
      public function submitUserData(param1:String, param2:*, param3:Function) : void
      {
         this.agi.submitUserData(param1,param2,param3);
      }
      
      public function submitUserDataObject(param1:Object, param2:Function = null) : void
      {
         this.agi.submitUserDataObject(param1,param2);
      }
      
      public function showScoreboardList(param1:Array = null, param2:String = null, param3:* = null) : void
      {
         this.agi.showScoreboardList(param1,param2,param3);
      }
      
      public function showScoreboardSubmit(param1:uint, param2:String = null, param3:String = null, param4:Array = null, param5:* = null) : void
      {
         this.agi.showScoreboardSubmit(param1,param2,param3,param4,param5);
      }
      
      public function showLogin(param1:Function = null, param2:* = null) : void
      {
         this.agi.showLogin(param1,param2);
      }
      
      public function getUserName() : String
      {
         return this.agi.getUserName();
      }
      
      public function getUserData() : Object
      {
         return this.agi.getUserData();
      }
      
      public function deleteUserData(param1:String, param2:Function) : void
      {
         this.agi.deleteUserData(param1,param2);
      }
   }
}

