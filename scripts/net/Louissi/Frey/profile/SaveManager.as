package net.Louissi.Frey.profile
{
   import flash.net.SharedObject;
   import net.Louissi.Frey.dataType.ProfileDataType;
   import net.Louissi.Frey.global.GlobalVariables;
   import net.louissi.GameEngine.Global.GlobalVars;
   
   public class SaveManager
   {
      
      public static const LOCAL:int = 0;
      
      public static const GLOBAL:int = 1;
      
      public static const SELECTED:int = 2;
      
      private static var _instance:SaveManager = new SaveManager();
      
      public var globalAvailable:Boolean = false;
      
      private var saveMode:int = 0;
      
      public var selectedSpot:int;
      
      private var saveName:String;
      
      private var init_completeHandler:Function;
      
      private var load_errorHandler:Function;
      
      private var load_completeHandler:Function;
      
      private var save_errorHandler:Function;
      
      private var save_completeHandler:Function;
      
      private var save_local:Vector.<GameProfile>;
      
      private var save_global:Vector.<GameProfile>;
      
      private var save_local_string:String;
      
      private var save_global_string:String;
      
      private var ready:Boolean = false;
      
      private var saving:Boolean = false;
      
      public function SaveManager()
      {
         super();
         if(_instance)
         {
            throw new Error("Singleton can only be accessed through Singleton.getInstance()");
         }
      }
      
      public static function GetInstance() : SaveManager
      {
         return _instance;
      }
      
      public function Init(param1:String, param2:Function = null) : void
      {
         if(!this.ready)
         {
            this.saveName = param1;
            this.init_completeHandler = param2;
            this.allLoaded();
         }
         else if(param2 != null)
         {
            param2();
         }
      }
      
      public function IsReady() : Boolean
      {
         return this.ready;
      }
      
      public function SelectSave(param1:int = 0, param2:int = 0) : void
      {
         this.saveMode = param1;
         this.selectedSpot = param2;
         switch(param1)
         {
            case SaveManager.LOCAL:
               GlobalVariables.gameProfile = this.save_local[param2];
               break;
            case SaveManager.GLOBAL:
               GlobalVariables.gameProfile = this.save_global[param2];
         }
      }
      
      public function GetCurrentSave() : GameProfile
      {
         var _loc1_:GameProfile = null;
         switch(this.saveMode)
         {
            case SaveManager.LOCAL:
               _loc1_ = GlobalVariables.gameProfile = this.save_local[this.selectedSpot];
               break;
            case SaveManager.GLOBAL:
               _loc1_ = GlobalVariables.gameProfile = this.save_global[this.selectedSpot];
         }
         return _loc1_;
      }
      
      public function Save(param1:Function = null, param2:Function = null) : void
      {
         var _loc3_:int = 0;
         var _loc4_:SharedObject = null;
         if(this.ready)
         {
            if(param1 != null)
            {
               this.save_completeHandler = param1;
            }
            if(this.saveMode == SaveManager.GLOBAL)
            {
               this.save_global_string = this.save_global[0].GetSaveString() + "#" + this.save_global[1].GetSaveString() + "#" + this.save_global[2].GetSaveString();
               trace("[SAVE MANAGER] Saving globally: " + this.save_global_string);
               if(param2 != null)
               {
                  this.save_errorHandler = param2;
               }
               GlobalVars.agi.submitUserData(this.saveName,this.save_global_string,this.submitToAGICallBack);
            }
            else
            {
               this.save_local_string = this.save_local[0].GetSaveString() + "#" + this.save_local[1].GetSaveString() + "#" + this.save_local[2].GetSaveString();
               trace("[SAVE MANAGER] Saving locally: " + this.save_local_string);
               _loc4_ = SharedObject.getLocal(this.saveName);
               _loc4_.data.save = this.save_local_string;
               _loc4_.flush();
               trace("[SAVE MANAGER] Saved local : " + this.save_local_string);
               if(this.save_completeHandler != null)
               {
                  this.save_completeHandler();
               }
            }
         }
         else
         {
            trace("[SAVE MANAGER] -- *ERROR* -- Save Manager is not ready");
            if(param2 != null)
            {
               param2("Save Manager is not ready");
            }
         }
      }
      
      public function Load(param1:Function = null, param2:Function = null) : void
      {
         var _loc4_:String = null;
         this.load_completeHandler = param1;
         var _loc3_:SharedObject = SharedObject.getLocal(this.saveName);
         if(_loc3_.size == 0)
         {
            this.save_local_string = "";
         }
         else
         {
            this.save_local_string = _loc3_.data.save;
         }
         this.loadFromString_Local(this.save_local_string);
         if(GlobalVars.agi.isLoggedIn())
         {
            this.globalAvailable = false;
            if(param2 != null)
            {
               this.load_errorHandler = param2;
            }
            GlobalVars.agi.retrieveUserData(this.loadFromAgiCallBack,this.saveName);
         }
         else
         {
            this.globalAvailable = false;
            if(this.load_completeHandler != null)
            {
               this.load_completeHandler();
               this.load_completeHandler = null;
            }
         }
      }
      
      private function loadFromString_Local(param1:String) : void
      {
         var _loc2_:Array = null;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         trace("[SAVE MANAGER] (local) Load profiles from string: [" + param1 + "]");
         if(param1 != "" && param1 != null)
         {
            _loc2_ = param1.split("#");
            trace("[SAVE MANAGER] (local) Loading previous profiles");
            _loc4_ = 0;
            while(_loc4_ < 3)
            {
               _loc3_ = _loc2_[_loc4_];
               this.save_local[_loc4_] = new GameProfile(_loc3_);
               _loc4_++;
            }
         }
         else
         {
            trace("[SAVE MANAGER] (local) Created New profiles");
         }
      }
      
      private function loadFromString_Global(param1:String) : void
      {
         var _loc2_:Array = null;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(param1 != "" && param1 != null)
         {
            _loc2_ = param1.split("#");
            trace("[SAVE MANAGER] (global) Loading previous profiles");
            _loc4_ = 0;
            while(_loc4_ < 3)
            {
               _loc3_ = _loc2_[_loc4_];
               this.save_global[_loc4_] = new GameProfile(_loc3_);
               _loc4_++;
            }
         }
         else
         {
            trace("[SAVE MANAGER] (global) Created New profiles");
         }
      }
      
      public function CopyToGlobal(param1:Function, param2:Function = null) : void
      {
         if(this.ready)
         {
            if(GlobalVars.agi.isLoggedIn())
            {
               this.save_global_string = this.save_local_string;
               this.saveMode = SaveManager.GLOBAL;
               this.loadFromString_Global(this.save_global_string);
               this.Save(param1,param2);
            }
            else
            {
               trace("[SAVE MANAGER] -- *ERROR* -- Save Manager is trying to copy to global while not logged in");
            }
         }
         else
         {
            trace("[SAVE MANAGER] -- *ERROR* -- Save Manager is not ready");
         }
      }
      
      public function CopyToLocal(param1:Function) : void
      {
         if(this.ready)
         {
            if(GlobalVars.agi.isLoggedIn())
            {
               this.saveMode = SaveManager.LOCAL;
               this.save_local_string = this.save_global_string;
               this.loadFromString_Local(this.save_local_string);
               this.Save(param1);
            }
            else
            {
               trace("[SAVE MANAGER] -- *ERROR* -- Save Manager is trying to copy to local while not logged in");
            }
         }
         else
         {
            trace("[SAVE MANAGER] -- *ERROR* -- Save Manager is not ready");
         }
      }
      
      public function loadFromAgiCallBack(param1:Object) : void
      {
         var _loc2_:String = null;
         if(param1.success)
         {
            if(param1.data == null)
            {
               this.save_global_string = "";
            }
            else
            {
               this.save_global_string = String(param1.data);
            }
            this.loadFromString_Global(this.save_global_string);
            this.globalAvailable = true;
            if(this.load_completeHandler != null)
            {
               this.load_completeHandler();
               this.load_errorHandler = null;
               this.load_completeHandler = null;
            }
         }
         else
         {
            this.globalAvailable = false;
            if(this.load_errorHandler != null)
            {
               this.load_errorHandler(param1.error);
               this.load_errorHandler = null;
               this.load_completeHandler = null;
            }
         }
      }
      
      public function submitToAGICallBack(param1:Object) : void
      {
         if(param1.success)
         {
            if(this.save_completeHandler != null)
            {
               this.save_completeHandler();
               this.save_completeHandler = null;
               this.save_errorHandler = null;
            }
         }
         else if(this.save_errorHandler != null)
         {
            this.save_errorHandler(param1.error);
            this.save_completeHandler = null;
            this.save_errorHandler = null;
         }
      }
      
      private function allLoaded() : void
      {
         var _loc1_:int = 0;
         if(this.init_completeHandler != null)
         {
            this.init_completeHandler();
            this.init_completeHandler = null;
         }
         this.save_local = new Vector.<GameProfile>();
         this.save_global = new Vector.<GameProfile>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            this.save_local.push(new GameProfile());
            this.save_global.push(new GameProfile());
            _loc1_++;
         }
         this.ready = true;
      }
      
      public function ResetSpot(param1:int, param2:int = 2) : void
      {
         if(param2 == SaveManager.SELECTED)
         {
            if(this.saveMode == SaveManager.LOCAL)
            {
               this.save_local[param1].Init();
            }
            else if(this.saveMode == SaveManager.GLOBAL)
            {
               this.save_global[param1].Init();
            }
         }
         else if(param2 == SaveManager.LOCAL)
         {
            this.save_local[param1].Init();
         }
         else if(param2 == SaveManager.GLOBAL)
         {
            this.save_global[param1].Init();
         }
      }
      
      public function GetName(param1:int, param2:int = 2) : String
      {
         if(param2 == SaveManager.SELECTED)
         {
            if(this.saveMode == SaveManager.LOCAL)
            {
               return this.save_local[param1].profileData[ProfileDataType.GAME_NAME];
            }
            if(this.saveMode == SaveManager.GLOBAL)
            {
               return this.save_global[param1].profileData[ProfileDataType.GAME_NAME];
            }
         }
         else
         {
            if(param2 == SaveManager.LOCAL)
            {
               return this.save_local[param1].profileData[ProfileDataType.GAME_NAME];
            }
            if(param2 == SaveManager.GLOBAL)
            {
               return this.save_global[param1].profileData[ProfileDataType.GAME_NAME];
            }
         }
         return "No data";
      }
      
      public function GetTimer(param1:int, param2:int = 2) : int
      {
         if(param2 == SaveManager.SELECTED)
         {
            if(this.saveMode == SaveManager.LOCAL)
            {
               return this.save_local[param1].Read_Timer();
            }
            if(this.saveMode == SaveManager.GLOBAL)
            {
               return this.save_global[param1].Read_Timer();
            }
         }
         else
         {
            if(param2 == SaveManager.LOCAL)
            {
               return this.save_local[param1].Read_Timer();
            }
            if(param2 == SaveManager.GLOBAL)
            {
               return this.save_global[param1].Read_Timer();
            }
         }
         return 0;
      }
      
      public function GetStatus(param1:int, param2:int = 2) : int
      {
         if(param2 == SaveManager.SELECTED)
         {
            if(this.saveMode == SaveManager.LOCAL)
            {
               return this.save_local[param1].profileData[ProfileDataType.GAME_STATUS];
            }
            if(this.saveMode == SaveManager.GLOBAL)
            {
               return this.save_global[param1].profileData[ProfileDataType.GAME_STATUS];
            }
         }
         else
         {
            if(param2 == SaveManager.LOCAL)
            {
               return this.save_local[param1].profileData[ProfileDataType.GAME_STATUS];
            }
            if(param2 == SaveManager.GLOBAL)
            {
               return this.save_global[param1].profileData[ProfileDataType.GAME_STATUS];
            }
         }
         return 0;
      }
   }
}

