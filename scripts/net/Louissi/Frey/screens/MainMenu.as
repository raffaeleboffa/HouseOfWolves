package net.Louissi.Frey.screens
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Cubic;
   import flash.display.FrameLabel;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import net.Louissi.Frey.achievements.Achievements;
   import net.Louissi.Frey.dataType.GameDifficulty;
   import net.Louissi.Frey.dataType.ProfileDataType;
   import net.Louissi.Frey.dataType.ScoreType;
   import net.Louissi.Frey.dataType.StatType;
   import net.Louissi.Frey.global.GlobalVariables;
   import net.Louissi.Frey.global.Ressources;
   import net.Louissi.Frey.profile.SaveManager;
   import net.louissi.GameEngine.Global.GlobalVars;
   import net.louissi.GameEngine.Interfaces.IScreen;
   import net.louissi.GameEngine.Managers.ScreenManager;
   import net.louissi.GameEngine.Managers.SoundManager;
   import net.louissi.GameEngine.Screens.Screen;
   import net.louissi.GameEngine.Transitions.Transition_Checkers;
   import net.louissi.GameEngine.Transitions.Transition_Fade;
   import net.louissi.GameEngine.Utils.MathUtils;
   
   public class MainMenu extends Screen implements IScreen
   {
      
      public function MainMenu()
      {
         super();
      }
      
      public function init() : void
      {
         loadSWF(Ressources.MAINMENU_SWF,Ressources.MAINMENU_PATH,this.screenLoaded);
      }
      
      private function screenLoaded() : void
      {
         isLoaded = true;
         SoundManager.GetInstance().SetMusicVolume(GlobalVariables.gameProfile.profileData[ProfileDataType.OPTION_VOLUME_MUSIC] / 100);
         SoundManager.GetInstance().SetSoundsVolume(GlobalVariables.gameProfile.profileData[ProfileDataType.OPTION_VOLUME_FX] / 100);
         this.addButton(content.btNewGame,this.btNewGame_Clicked);
         this.addButton(content.btContinue,this.btContinue_Clicked);
         this.addButton(content.btSave,this.btSave_Clicked);
         this.addButton(content.btAchievements,this.btAchievements_Clicked);
         this.addButton(content.btSurvival,this.btSurvival_Clicked);
         this.addButton(content.btStats,this.btStats_Clicked);
         this.addButton(content.btLouissi,this.btLouissi_Clicked);
         this.addButton(content.btArmorGames,this.btArmorGames_Clicked);
         this.addButton(content.btMoreGames,this.btArmorGames_Clicked);
         this.addButton(content.btScores,this.btScores_Clicked);
         this.addButton(content.btCredits,this.prompt_Credits);
         this.addButton(content.credits.btConfirm,this.prompt_Credits_CLOSE);
         this.addButton(content.credits.btCredits1,this.btCredits1);
         this.addButton(content.credits.btCredits2,this.btCredits2);
         this.addButton(content.credits.btCredits3,this.btCredits3);
         this.addButton(content.credits.btCredits4,this.btCredits4);
         this.addButton(content.credits.btCredits5,this.btCredits5);
         this.addButton(content.credits.btCredits6,this.btCredits6);
         this.addButton(content.credits.btCredits7,this.btCredits7);
         this.addButton(content.credits.btCredits8,this.btCredits8);
         this.addButton(content.credits.btCredits9,this.btCredits9);
         if(GlobalVariables.gameProfile.Read_Timer() == 0)
         {
            content.btContinue.visible = false;
         }
         content.clickblocker.visible = false;
         content.overwrite.visible = false;
         content.difficulty.visible = false;
         content.credits.visible = false;
         this.addButton(content.overwrite.btCancel,this.handler_NewGameCancel);
         this.addButton(content.overwrite.btConfirm,this.handler_NewGameConfirm);
         this.addButton(content.difficulty.btCancel,this.handler_NewGameCancel);
         this.addButton(content.difficulty.btEasy,this.handler_NewGameEasy);
         this.addButton(content.difficulty.btNormal,this.handler_NewGameNormal);
         this.addButton(content.difficulty.btHard,this.handler_NewGameHard);
         content.fileTXT.text = "Profile: " + SaveManager.GetInstance().GetName(SaveManager.GetInstance().selectedSpot);
         Achievements.GetInstance().CheckAchievements(true);
      }
      
      private function btNewGame_Clicked(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         if(GlobalVariables.gameProfile.Read_Timer() <= 0)
         {
            this.prompt_difficulty();
         }
         else
         {
            this.prompt_NewGame();
         }
      }
      
      private function btScores_Clicked(param1:MouseEvent) : void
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
      
      private function btAchievements_Clicked(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         Achievements.GetInstance().Show();
      }
      
      private function btStats_Clicked(param1:MouseEvent) : void
      {
      }
      
      private function btSurvival_Clicked(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         GlobalVariables.gameProfile.NewSurvival();
         this.gotoGame();
      }
      
      private function btArmorGames_Clicked(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         navigateToURL(new URLRequest("http://armorgames.com"),"_blank");
      }
      
      private function btLouissi_Clicked(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         navigateToURL(new URLRequest("http://louissi.com"),"_blank");
      }
      
      private function btContinue_Clicked(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         GlobalVariables.gameProfile.survival = false;
         this.gotoGame();
      }
      
      private function btSave_Clicked(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         ScreenManager.getInstance().loadScreen(new GameFile() as IScreen,new Transition_Fade(0.5));
      }
      
      private function btCredits1(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         navigateToURL(new URLRequest("http://armorgames.com"),"_blank");
      }
      
      private function btCredits2(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         navigateToURL(new URLRequest("http://louissi.com"),"_blank");
      }
      
      private function btCredits3(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         navigateToURL(new URLRequest("http://www.youtube.com/user/ricepiratenewgrounds"),"_blank");
      }
      
      private function btCredits4(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         navigateToURL(new URLRequest("http://www.jonbabb.com"),"_blank");
      }
      
      private function btCredits5(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         navigateToURL(new URLRequest("www.johnrawman.com"),"_blank");
      }
      
      private function btCredits6(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         navigateToURL(new URLRequest("http://www.newgrounds.com/audio/listen/527826"),"_blank");
      }
      
      private function btCredits7(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         navigateToURL(new URLRequest("https://soundcloud.com/jabun"),"_blank");
      }
      
      private function btCredits8(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         navigateToURL(new URLRequest("http://www.newgrounds.com/audio/listen/502233"),"_blank");
      }
      
      private function btCredits9(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         navigateToURL(new URLRequest("http://worldbeyondproject.blogspot.ru/"),"_blank");
      }
      
      private function prompt_NewGame() : void
      {
         SoundManager.GetInstance().PlaySound("button");
         content.overwrite.visible = true;
         content.clickblocker.visible = true;
      }
      
      private function prompt_NewGame_CLOSE() : void
      {
         SoundManager.GetInstance().PlaySound("button");
         content.overwrite.visible = false;
         content.clickblocker.visible = false;
         content.difficulty.visible = false;
      }
      
      private function prompt_Credits(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         content.credits.visible = true;
         content.clickblocker.visible = true;
      }
      
      private function prompt_Credits_CLOSE(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         content.credits.visible = false;
         content.clickblocker.visible = false;
         content.difficulty.visible = false;
      }
      
      private function handler_NewGameConfirm(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         this.prompt_difficulty();
      }
      
      private function prompt_difficulty() : void
      {
         content.difficulty.visible = true;
         content.overwrite.visible = false;
         content.clickblocker.visible = true;
      }
      
      private function handler_NewGameEasy(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         this.newGame(GameDifficulty.EASY);
      }
      
      private function handler_NewGameNormal(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         this.newGame(GameDifficulty.NORMAL);
      }
      
      private function handler_NewGameHard(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         this.newGame(GameDifficulty.HARD);
      }
      
      private function handler_NewGameCancel(param1:MouseEvent) : void
      {
         SoundManager.GetInstance().PlaySound("button");
         this.prompt_NewGame_CLOSE();
      }
      
      private function newGame(param1:int) : void
      {
         GlobalVariables.gameProfile.NewStory(param1);
         this.gotoGame();
      }
      
      private function gotoGame() : void
      {
         ScreenManager.getInstance().loadScreen(new GameScreen() as IScreen,new Transition_Checkers(0.8,16,10,0.5));
      }
      
      public function render(param1:Number) : void
      {
      }
      
      public function keyPress(param1:Boolean, param2:int) : void
      {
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

