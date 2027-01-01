package net.Louissi.Frey.screens
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Cubic;
   import flash.display.FrameLabel;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.ui.Keyboard;
   import net.Louissi.Frey.dataType.GameStatus;
   import net.Louissi.Frey.dataType.ProfileDataType;
   import net.Louissi.Frey.global.GlobalVariables;
   import net.Louissi.Frey.global.Ressources;
   import net.Louissi.Frey.profile.SaveManager;
   import net.louissi.GameEngine.Global.GlobalVars;
   import net.louissi.GameEngine.Interfaces.IScreen;
   import net.louissi.GameEngine.Managers.ScreenManager;
   import net.louissi.GameEngine.Managers.SoundManager;
   import net.louissi.GameEngine.Screens.Screen;
   import net.louissi.GameEngine.Transitions.Transition_Fade;
   import net.louissi.GameEngine.Utils.MathUtils;
   
   public class GameFile extends Screen implements IScreen
   {
      
      private var inPromptNewGame:Boolean;
      
      private var newgame_mode:int;
      
      private var newgame_spot:int;
      
      private var deleting_mode:int;
      
      private var deleting_spot:int;
      
      private var transfer_to:int;
      
      public function GameFile()
      {
         super();
      }
      
      public function init() : void
      {
         loadSWF(Ressources.SAVEGAME_SWF,Ressources.SAVEGAME_PATH,this.screenLoaded);
      }
      
      public function render(param1:Number) : void
      {
      }
      
      public function keyPress(param1:Boolean, param2:int) : void
      {
         if(this.inPromptNewGame)
         {
            if(param2 == Keyboard.ENTER && param1)
            {
               this.handler_NewGameConfirm(null);
            }
            if(param2 == Keyboard.ESCAPE && param1)
            {
               this.handler_NewGameCancel(null);
            }
         }
      }
      
      public function mouseUp() : void
      {
      }
      
      public function mouseDown() : void
      {
      }
      
      public function deactivate() : void
      {
      }
      
      public function activate() : void
      {
      }
      
      public function destroy() : void
      {
         var _loc1_:MovieClip = null;
         var _loc2_:int = 0;
         TweenMax.killAll();
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = this.content["local" + (_loc2_ + 1)];
            _loc1_.type = null;
            _loc1_.spot = null;
            this.removeButton(_loc1_.btSelect,this.handler_selectSave);
            this.removeButton(_loc1_.btReset,this.handler_resetSave);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = this.content["online" + (_loc2_ + 1)];
            _loc1_.type = null;
            _loc1_.spot = null;
            this.removeButton(_loc1_.btSelect,this.handler_selectSave);
            this.removeButton(_loc1_.btReset,this.handler_resetSave);
            _loc2_++;
         }
         this.removeButton(content.deleteSave.btCancel,this.handler_deleteCancel);
         this.removeButton(content.deleteSave.btConfirm,this.handler_deleteConfirm);
         this.removeButton(content.newGame.btCancel,this.handler_NewGameCancel);
         this.removeButton(content.newGame.btConfirm,this.handler_NewGameConfirm);
         this.removeButton(content.errorMsg.btConfirm,this.handler_errorConfirm);
         this.removeButton(content.transfer.btCancel,this.handler_transferCancel);
         this.removeButton(content.transfer.btConfirm,this.handler_transferConfirm);
         this.removeButton(content.btTransferToLocal,this.handler_transferToLocal);
         this.removeButton(content.btTransferToOnline,this.handler_transferToOnline);
         this.removeButton(content.login.btLogin,this.handler_loginAsk);
      }
      
      private function screenLoaded() : void
      {
         isLoaded = true;
         this.inPromptNewGame = false;
         GlobalVariables.gameProfile = null;
         this.initMenu();
      }
      
      private function initMenu() : void
      {
         content.clickblocker.visible = false;
         content.deleteSave.visible = false;
         content.newGame.visible = false;
         content.errorMsg.visible = false;
         this.addButton(content.deleteSave.btCancel,this.handler_deleteCancel);
         this.addButton(content.deleteSave.btConfirm,this.handler_deleteConfirm);
         this.addButton(content.newGame.btCancel,this.handler_NewGameCancel);
         this.addButton(content.newGame.btConfirm,this.handler_NewGameConfirm);
         this.addButton(content.errorMsg.btConfirm,this.handler_errorConfirm);
         this.addButton(content.transfer.btCancel,this.handler_transferCancel);
         this.addButton(content.transfer.btConfirm,this.handler_transferConfirm);
         this.addButton(content.btTransferToLocal,this.handler_transferToLocal);
         this.addButton(content.btTransferToOnline,this.handler_transferToOnline);
         this.addButton(content.login.btLogin,this.handler_loginAsk);
         content.deleteSave.visible = false;
         content.transfer.visible = false;
         this.initSaveBoxes();
         SaveManager.GetInstance().Load(this.loadComplete,this.loadErrorHandler);
      }
      
      private function loadErrorHandler(param1:String) : void
      {
         this.prompt_Error("ONLINE DATA LOADING ERROR","Please try again later\n" + param1);
      }
      
      private function saveErrorHandler(param1:String) : void
      {
         this.prompt_Error("ONLINE DATA SAVING ERROR","Please try again later\n" + param1);
      }
      
      private function loadComplete() : void
      {
         trace("save loaded");
         this.updateMenu();
      }
      
      private function updateMenu() : void
      {
         if(GlobalVars.agi.isLoggedIn())
         {
            content.logged.visible = true;
            content.logged.label.text = "Logged as " + GlobalVars.agi.getUserName();
            content.login.visible = false;
            content.btTransferToLocal.visible = true;
            content.btTransferToOnline.visible = true;
         }
         else
         {
            content.logged.visible = false;
            content.login.visible = true;
            content.btTransferToLocal.visible = false;
            content.btTransferToOnline.visible = false;
         }
         this.updateSaveBoxes();
      }
      
      private function initSaveBoxes() : void
      {
         var _loc1_:MovieClip = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = this.content["local" + (_loc2_ + 1)];
            _loc1_.type = SaveManager.LOCAL;
            _loc1_.spot = _loc2_;
            this.addButton(_loc1_.btSelect,this.handler_selectSave);
            this.addButton(_loc1_.btReset,this.handler_resetSave);
            _loc1_.visible = false;
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = this.content["online" + (_loc2_ + 1)];
            _loc1_.type = SaveManager.GLOBAL;
            _loc1_.spot = _loc2_;
            this.addButton(_loc1_.btSelect,this.handler_selectSave);
            this.addButton(_loc1_.btReset,this.handler_resetSave);
            _loc1_.visible = false;
            _loc2_++;
         }
      }
      
      private function updateSaveBoxes() : void
      {
         var _loc1_:MovieClip = null;
         var _loc2_:int = 0;
         var _loc3_:Boolean = GlobalVars.agi.isLoggedIn();
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = this.content["local" + (_loc2_ + 1)];
            _loc1_.visible = true;
            switch(SaveManager.GetInstance().GetStatus(_loc2_,SaveManager.LOCAL))
            {
               case 0:
                  _loc1_.statusTXT.text = "New";
                  break;
               case 1:
                  _loc1_.statusTXT.text = "In progress";
                  break;
               case 2:
                  _loc1_.statusTXT.text = "Unlimited";
            }
            _loc1_.slotTXT.text = "File " + (_loc2_ + 1);
            _loc1_.timerTXT.text = MathUtils.getTimeString(SaveManager.GetInstance().GetTimer(_loc2_,SaveManager.LOCAL));
            _loc1_.nameTXT.text = SaveManager.GetInstance().GetName(_loc2_,SaveManager.LOCAL);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = this.content["online" + (_loc2_ + 1)];
            if(!_loc3_)
            {
               _loc1_.visible = false;
            }
            else
            {
               _loc1_.visible = true;
               switch(SaveManager.GetInstance().GetStatus(_loc2_,SaveManager.GLOBAL))
               {
                  case 0:
                     _loc1_.statusTXT.text = "New";
                     break;
                  case 1:
                     _loc1_.statusTXT.text = "Not started yet";
                     break;
                  case 2:
                     _loc1_.statusTXT.text = "In progress";
                     break;
                  case 3:
                     _loc1_.statusTXT.text = "Unlimited";
               }
               _loc1_.slotTXT.text = "File " + (_loc2_ + 1);
               _loc1_.timerTXT.text = MathUtils.getTimeString(SaveManager.GetInstance().GetTimer(_loc2_,SaveManager.GLOBAL));
               _loc1_.nameTXT.text = SaveManager.GetInstance().GetName(_loc2_,SaveManager.GLOBAL);
            }
            _loc2_++;
         }
      }
      
      private function handler_selectSave(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         var _loc2_:MovieClip = param1.currentTarget.parent.parent as MovieClip;
         var _loc3_:int = int(_loc2_.spot);
         var _loc4_:int = int(_loc2_.type);
         var _loc5_:int = SaveManager.GetInstance().GetStatus(_loc3_,_loc4_);
         trace("Loading save with status: " + _loc5_);
         if(_loc5_ == GameStatus.VIRGIN)
         {
            this.prompt_NewGame(_loc3_,_loc4_);
         }
         else
         {
            SaveManager.GetInstance().SelectSave(_loc4_,_loc3_);
            this.gotoMenu();
         }
      }
      
      private function handler_resetSave(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         var _loc2_:MovieClip = param1.currentTarget.parent.parent as MovieClip;
         var _loc3_:int = int(_loc2_.spot);
         var _loc4_:int = int(_loc2_.type);
         this.prompt_DeleteSave(_loc3_,_loc4_);
      }
      
      private function handler_deleteCancel(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         this.prompt_DeleteSave_CLOSE();
      }
      
      private function handler_deleteConfirm(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         this.prompt_DeleteSave_CLOSE();
         trace("Confirm delete spot " + this.deleting_spot);
         SaveManager.GetInstance().ResetSpot(this.deleting_spot,this.deleting_mode);
         SaveManager.GetInstance().Save(this.saveDone);
         this.updateMenu();
      }
      
      private function handler_errorConfirm(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         this.prompt_Error_CLOSE();
      }
      
      private function handler_transferToLocal(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         this.prompt_TransferSaves(SaveManager.LOCAL);
      }
      
      private function handler_transferToOnline(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         this.prompt_TransferSaves(SaveManager.GLOBAL);
      }
      
      private function handler_transferCancel(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         this.prompt_TransferSaves_CLOSE();
      }
      
      private function handler_transferConfirm(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         this.prompt_TransferSaves_CLOSE();
         if(this.transfer_to == SaveManager.GLOBAL)
         {
            SaveManager.GetInstance().CopyToGlobal(this.transferDone,this.saveErrorHandler);
         }
         else
         {
            SaveManager.GetInstance().CopyToLocal(this.transferDone);
         }
      }
      
      private function transferDone() : void
      {
         this.updateMenu();
      }
      
      private function handler_loginAsk(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         GlobalVars.agi.showLogin(this.loginCallBack);
      }
      
      private function loginCallBack(param1:Object) : void
      {
         trace("LOGIN CALLBACK");
         if(param1.success)
         {
            SaveManager.GetInstance().Load(this.loadComplete,this.loadErrorHandler);
         }
         else
         {
            this.prompt_Error("LOGIN ERROR","Please try again later\nThe AGI system is unavaiable at the moment");
         }
      }
      
      private function prompt_NewGame(param1:int, param2:int) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         this.inPromptNewGame = true;
         trace("ask for a new game");
         this.newgame_mode = param2;
         this.newgame_spot = param1;
         content.newGame.visible = true;
         content.clickblocker.visible = true;
         content.newGame.nameTXT.text = "profile name";
         content.newGame.nameTXT.restrict = "A-Za-z0-9";
         content.newGame.nameTXT.maxChars = 20;
         content.newGame.nameTXT.multiline = false;
         stage.focus = content.newGame.nameTXT;
         content.newGame.nameTXT.setSelection(0,content.newGame.nameTXT.text.length);
      }
      
      private function prompt_NewGame_CLOSE() : void
      {
         SoundManager.GetInstance().PlaySound("button");
         this.inPromptNewGame = false;
         content.newGame.visible = false;
         content.clickblocker.visible = false;
      }
      
      private function handler_NewGameConfirm(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         var _loc2_:String = content.newGame.nameTXT.text;
         if(_loc2_ != "" && _loc2_ != "profile name")
         {
            SaveManager.GetInstance().SelectSave(this.newgame_mode,this.newgame_spot);
            GlobalVariables.gameProfile = SaveManager.GetInstance().GetCurrentSave();
            GlobalVariables.gameProfile.Init();
            GlobalVariables.gameProfile.profileData[ProfileDataType.GAME_NAME] = _loc2_;
            GlobalVariables.gameProfile.profileData[ProfileDataType.GAME_STATUS] = GameStatus.VIRGIN_NAMED;
            SaveManager.GetInstance().Save();
            this.gotoMenu();
         }
      }
      
      private function handler_NewGameCancel(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         this.prompt_NewGame_CLOSE();
      }
      
      private function prompt_DeleteSave(param1:int, param2:int) : void
      {
         var _loc3_:MovieClip = null;
         trace("Ask for deletion on spot " + param1);
         SoundManager.GetInstance().PlaySound("button");
         this.deleting_spot = param1;
         this.deleting_mode = param2;
         if(param2 == SaveManager.GLOBAL)
         {
            _loc3_ = content["online" + (param1 + 1)];
         }
         else
         {
            _loc3_ = content["local" + (param1 + 1)];
         }
         content.deleteSave.x = _loc3_.x;
         content.deleteSave.y = _loc3_.y;
         content.deleteSave.visible = true;
         content.clickblocker.visible = true;
      }
      
      private function prompt_DeleteSave_CLOSE() : void
      {
         SoundManager.GetInstance().PlaySound("button");
         content.clickblocker.visible = false;
         content.deleteSave.visible = false;
      }
      
      private function prompt_Error(param1:String, param2:String) : void
      {
         var _loc3_:MovieClip = null;
         trace("ask for deletion");
         content.errorMsg.visible = true;
         content.errorMsg.titleTXT.text = param1;
         content.errorMsg.errorTXT.text = param2;
         content.clickblocker.visible = true;
      }
      
      private function prompt_Error_CLOSE() : void
      {
         var _loc1_:MovieClip = null;
         SoundManager.GetInstance().PlaySound("button");
         content.errorMsg.visible = false;
         content.clickblocker.visible = false;
         this.updateMenu();
      }
      
      private function prompt_TransferSaves(param1:int) : void
      {
         var _loc2_:MovieClip = null;
         trace("ask for transfer");
         SoundManager.GetInstance().PlaySound("button");
         this.transfer_to = param1;
         content.transfer.visible = true;
         content.clickblocker.visible = true;
      }
      
      private function prompt_TransferSaves_CLOSE() : void
      {
         SoundManager.GetInstance().PlaySound("button");
         content.clickblocker.visible = false;
         content.transfer.visible = false;
      }
      
      private function gotoMenu() : void
      {
         trace("Go to menu");
         SoundManager.GetInstance().PlaySound("button");
         ScreenManager.getInstance().loadScreen(new MainMenu() as IScreen,new Transition_Fade(0.5));
      }
      
      private function saveDone() : void
      {
         this.updateMenu();
      }
      
      private function addButton(param1:MovieClip, param2:Function) : void
      {
         param1.stop();
         if(param1.hitzone)
         {
            param1 = param1.hitzone;
         }
         param1.buttonMode = true;
         param1.addEventListener(MouseEvent.MOUSE_OVER,this.buttonOver);
         param1.addEventListener(MouseEvent.MOUSE_OUT,this.buttonOut);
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
         param1.removeEventListener(MouseEvent.MOUSE_OVER,this.buttonOver);
         param1.removeEventListener(MouseEvent.MOUSE_OUT,this.buttonOut);
         param1.removeEventListener(MouseEvent.CLICK,param2);
      }
      
      private function buttonOver(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = null;
         if(param1.currentTarget.name == "hitzone")
         {
            _loc2_ = MovieClip(param1.currentTarget).parent as MovieClip;
         }
         else
         {
            _loc2_ = MovieClip(param1.currentTarget);
         }
         if(this.hasLabel(_loc2_,"over"))
         {
            _loc2_.gotoAndStop("over");
         }
         TweenMax.to(_loc2_,0.4,{
            "colorMatrixFilter":{
               "contrast":1.3,
               "brightness":1.6
            },
            "ease":Cubic.easeOut
         });
      }
      
      private function buttonOut(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = null;
         if(param1.currentTarget.name == "hitzone")
         {
            _loc2_ = MovieClip(param1.currentTarget).parent as MovieClip;
         }
         else
         {
            _loc2_ = MovieClip(param1.currentTarget);
         }
         if(this.hasLabel(_loc2_,"out"))
         {
            _loc2_.gotoAndStop("out");
         }
         TweenMax.to(_loc2_,0.4,{
            "colorMatrixFilter":{},
            "ease":Cubic.easeOut
         });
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
   }
}

