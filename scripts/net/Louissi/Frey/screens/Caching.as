package net.Louissi.Frey.screens
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.ui.Mouse;
   import flash.ui.MouseCursorData;
   import net.Louissi.Frey.achievements.Achievements;
   import net.Louissi.Frey.global.Analytics;
   import net.Louissi.Frey.global.AnimationDictionary;
   import net.Louissi.Frey.global.GlobalVariables;
   import net.Louissi.Frey.global.MusicBox;
   import net.Louissi.Frey.global.Ressources;
   import net.Louissi.Frey.global.Sounds;
   import net.Louissi.Frey.profile.SaveManager;
   import net.louissi.GameEngine.Global.GlobalVars;
   import net.louissi.GameEngine.Interfaces.IScreen;
   import net.louissi.GameEngine.Managers.RessourceManager;
   import net.louissi.GameEngine.Managers.ScreenManager;
   import net.louissi.GameEngine.Managers.SoundManager;
   import net.louissi.GameEngine.Screens.Screen;
   import net.louissi.GameEngine.Transitions.Transition_Fade;
   
   public class Caching extends Screen implements IScreen
   {
      
      public function Caching()
      {
         super();
      }
      
      public function init() : void
      {
         loadSWF(Ressources.CACHING_SWF,Ressources.CACHING_PATH,this.screenLoaded);
      }
      
      private function screenLoaded() : void
      {
         Analytics.trackDomain(GlobalVars.stage);
         isLoaded = true;
         content.preloader.bar.scaleX = 0.01;
         GlobalVars.stage.frameRate = 120;
         this.setUpCursor(new Ressources.CursorImageNormal() as Bitmap,"normal",new Point(0,0));
         this.setUpCursor(new Ressources.CursorImageWalk() as Bitmap,"move",new Point(0,0));
         this.setUpCursor(new Ressources.CursorImageAttack() as Bitmap,"attack",new Point(0,0));
         this.setUpCursor(new Ressources.CursorImageHand() as Bitmap,"hand",new Point(2,2));
         this.setUpCursor(new Ressources.CursorImageAction_Attack() as Bitmap,"action_attack",new Point(0,0));
         this.setUpCursor(new Ressources.CursorImageAction_Chop() as Bitmap,"action_chop",new Point(0,0));
         this.setUpCursor(new Ressources.CursorImageAction_Mine() as Bitmap,"action_mine",new Point(0,0));
         this.setUpCursor(new Ressources.CursorImageAction_Hunt() as Bitmap,"action_hunt",new Point(0,0));
         this.setUpCursor(new Ressources.CursorImageAction_Return() as Bitmap,"action_return",new Point(0,0));
         this.setUpCursor(new Ressources.CursorImageAction_Butcher() as Bitmap,"action_butcher",new Point(0,0));
         this.setUpCursor(new Ressources.CursorImageAction_Build() as Bitmap,"action_build",new Point(0,0));
         Mouse.cursor = "normal";
         SaveManager.GetInstance().Init("WolfClanRevenge_dev3",this.saveInited);
      }
      
      private function setUpCursor(param1:Bitmap, param2:String, param3:Point) : void
      {
         var _loc4_:MouseCursorData = new MouseCursorData();
         var _loc5_:Vector.<BitmapData> = new Vector.<BitmapData>();
         _loc5_[0] = param1.bitmapData;
         _loc4_.hotSpot = param3;
         _loc4_.data = _loc5_;
         Mouse.registerCursor(param2,_loc4_);
      }
      
      private function saveInited() : void
      {
         trace("[CACHING SCREEN] Save manager inited");
         trace("[CACHING SCREEN] Starting caching");
         this.cache();
      }
      
      private function cache() : void
      {
         trace("[CACHING SCREEN] sprites loading");
         RessourceManager.getInstance().loadSWF(Ressources.SPRITES_SWF,Ressources.SPRITES_PATH,this.spritesLoaded);
      }
      
      private function spritesLoaded(param1:MovieClip) : void
      {
         this.setSounds();
         trace("[CACHING SCREEN] sprites loaded");
         GlobalVariables.assets_sprites = param1;
         AnimationDictionary.getInstance().CacheAnimations(this.cacheProgress,this.cacheComplete);
      }
      
      private function setSounds() : void
      {
         SoundManager.GetInstance().SetSoundsVolume(0.7);
         SoundManager.GetInstance().AddSound(Sounds.event_lose,"event_lose");
         SoundManager.GetInstance().AddSound(Sounds.event_wave,"event_wave");
         SoundManager.GetInstance().AddSound(Sounds.event_recruit,"event_recruit");
         SoundManager.GetInstance().AddSound(Sounds.event_upgrade,"event_achievement");
         SoundManager.GetInstance().AddSound(Sounds.attack_arrow1,"attack_arrow1");
         SoundManager.GetInstance().AddSound(Sounds.attack_arrow2,"attack_arrow2");
         SoundManager.GetInstance().AddSound(Sounds.attack_blunt3,"attack_blunt3");
         SoundManager.GetInstance().AddSound(Sounds.attack_magic1,"attack_magic1");
         SoundManager.GetInstance().AddSound(Sounds.attack_magic2,"attack_magic2");
         SoundManager.GetInstance().AddSound(Sounds.attack_magic3,"attack_magic3");
         SoundManager.GetInstance().AddSound(Sounds.attack_sword1,"attack_sword1");
         SoundManager.GetInstance().AddSound(Sounds.attack_sword2,"attack_sword2");
         SoundManager.GetInstance().AddSound(Sounds.attack_sword3,"attack_sword3");
         SoundManager.GetInstance().AddSound(Sounds.attack_sword4,"attack_sword4");
         SoundManager.GetInstance().AddSound(Sounds.attack_sword5,"attack_sword5");
         SoundManager.GetInstance().AddSound(Sounds.building_build,"building_build");
         SoundManager.GetInstance().AddSound(Sounds.building_fall,"building_fall");
         SoundManager.GetInstance().AddSound(Sounds.troll_archer_die1,"troll_archer_die1");
         SoundManager.GetInstance().AddSound(Sounds.troll_archer_die2,"troll_archer_die2");
         SoundManager.GetInstance().AddSound(Sounds.troll_archer_hurt1,"troll_archer_hurt1");
         SoundManager.GetInstance().AddSound(Sounds.troll_archer_hurt2,"troll_archer_hurt2");
         SoundManager.GetInstance().AddSound(Sounds.troll_archer_select1,"troll_archer_select1");
         SoundManager.GetInstance().AddSound(Sounds.troll_archer_select2,"troll_archer_select2");
         SoundManager.GetInstance().AddSound(Sounds.troll_footmen_die1,"troll_footmen_die1");
         SoundManager.GetInstance().AddSound(Sounds.troll_footmen_die2,"troll_footmen_die2");
         SoundManager.GetInstance().AddSound(Sounds.troll_footmen_hurt1,"troll_footmen_hurt1");
         SoundManager.GetInstance().AddSound(Sounds.troll_footmen_hurt2,"troll_footmen_hurt2");
         SoundManager.GetInstance().AddSound(Sounds.troll_footmen_select1,"troll_footmen_select1");
         SoundManager.GetInstance().AddSound(Sounds.troll_footmen_select2,"troll_footmen_select2");
         SoundManager.GetInstance().AddSound(Sounds.troll_chaman_die1,"troll_chaman_die1");
         SoundManager.GetInstance().AddSound(Sounds.troll_chaman_die2,"troll_chaman_die2");
         SoundManager.GetInstance().AddSound(Sounds.troll_chaman_hurt1,"troll_chaman_hurt1");
         SoundManager.GetInstance().AddSound(Sounds.troll_chaman_hurt2,"troll_chaman_hurt2");
         SoundManager.GetInstance().AddSound(Sounds.troll_chaman_select1,"troll_chaman_select1");
         SoundManager.GetInstance().AddSound(Sounds.troll_chaman_select2,"troll_chaman_select2");
         SoundManager.GetInstance().AddSound(Sounds.enemy_spider_die1,"enemy_spider_die1");
         SoundManager.GetInstance().AddSound(Sounds.enemy_spider_die2,"enemy_spider_die2");
         SoundManager.GetInstance().AddSound(Sounds.enemy_spider_hurt1,"enemy_spider_hurt1");
         SoundManager.GetInstance().AddSound(Sounds.enemy_spider_hurt2,"enemy_spider_hurt2");
         SoundManager.GetInstance().AddSound(Sounds.enemy_spider_select1,"enemy_spider_select1");
         SoundManager.GetInstance().AddSound(Sounds.enemy_spider_select2,"enemy_spider_select2");
         SoundManager.GetInstance().AddSound(Sounds.enemy_berzerk_die1,"enemy_berzerk_die1");
         SoundManager.GetInstance().AddSound(Sounds.enemy_berzerk_die2,"enemy_berzerk_die2");
         SoundManager.GetInstance().AddSound(Sounds.enemy_berzerk_hurt1,"enemy_berzerk_hurt1");
         SoundManager.GetInstance().AddSound(Sounds.enemy_berzerk_hurt2,"enemy_berzerk_hurt2");
         SoundManager.GetInstance().AddSound(Sounds.enemy_berzerk_select1,"enemy_berzerk_select1");
         SoundManager.GetInstance().AddSound(Sounds.enemy_berzerk_select2,"enemy_berzerk_select2");
         SoundManager.GetInstance().AddSound(Sounds.enemy_berzerk_special,"enemy_berzerk_special");
         SoundManager.GetInstance().AddSound(Sounds.enemy_berzerk_specialHit,"enemy_berzerk_specialHit");
         SoundManager.GetInstance().AddSound(Sounds.enemy_footmen_die1,"enemy_footmen_die1");
         SoundManager.GetInstance().AddSound(Sounds.enemy_footmen_die2,"enemy_footmen_die2");
         SoundManager.GetInstance().AddSound(Sounds.enemy_footmen_die3,"enemy_footmen_die3");
         SoundManager.GetInstance().AddSound(Sounds.enemy_footmen_hurt1,"enemy_footmen_hurt1");
         SoundManager.GetInstance().AddSound(Sounds.enemy_footmen_hurt2,"enemy_footmen_hurt2");
         SoundManager.GetInstance().AddSound(Sounds.enemy_footmen_select1,"enemy_footmen_select1");
         SoundManager.GetInstance().AddSound(Sounds.enemy_footmen_select2,"enemy_footmen_select2");
         SoundManager.GetInstance().AddSound(Sounds.enemy_knight_die1,"enemy_knight_die1");
         SoundManager.GetInstance().AddSound(Sounds.enemy_knight_die2,"enemy_knight_die2");
         SoundManager.GetInstance().AddSound(Sounds.enemy_knight_die3,"enemy_knight_die3");
         SoundManager.GetInstance().AddSound(Sounds.enemy_knight_hurt1,"enemy_knight_hurt1");
         SoundManager.GetInstance().AddSound(Sounds.enemy_knight_hurt2,"enemy_knight_hurt2");
         SoundManager.GetInstance().AddSound(Sounds.enemy_knight_select1,"enemy_knight_select1");
         SoundManager.GetInstance().AddSound(Sounds.enemy_knight_select2,"enemy_knight_select2");
         SoundManager.GetInstance().AddSound(Sounds.enemy_knight_special1,"enemy_knight_special1");
         SoundManager.GetInstance().AddSound(Sounds.enemy_knight_special2,"enemy_knight_special2");
         SoundManager.GetInstance().AddSound(Sounds.enemy_wizard_die1,"enemy_wizard_die1");
         SoundManager.GetInstance().AddSound(Sounds.enemy_wizard_die2,"enemy_wizard_die2");
         SoundManager.GetInstance().AddSound(Sounds.enemy_wizard_die3,"enemy_wizard_die3");
         SoundManager.GetInstance().AddSound(Sounds.enemy_wizard_hurt1,"enemy_wizard_hurt1");
         SoundManager.GetInstance().AddSound(Sounds.enemy_wizard_hurt2,"enemy_wizard_hurt2");
         SoundManager.GetInstance().AddSound(Sounds.enemy_wizard_select1,"enemy_wizard_select1");
         SoundManager.GetInstance().AddSound(Sounds.enemy_wizard_select2,"enemy_wizard_select2");
         SoundManager.GetInstance().AddSound(Sounds.enemy_wizard_special1,"enemy_wizard_special1");
         SoundManager.GetInstance().AddSound(Sounds.enemy_wizard_special2,"enemy_wizard_special2");
         SoundManager.GetInstance().AddSound(Sounds.player_settler_build,"player_settler_build");
         SoundManager.GetInstance().AddSound(Sounds.player_settler_food,"player_settler_food");
         SoundManager.GetInstance().AddSound(Sounds.player_settler_mine,"player_settler_mine");
         SoundManager.GetInstance().AddSound(Sounds.player_settler_wood,"player_settler_wood");
         SoundManager.GetInstance().AddSound(Sounds.player_archer_action1,"player_archer_action1");
         SoundManager.GetInstance().AddSound(Sounds.player_archer_action2,"player_archer_action2");
         SoundManager.GetInstance().AddSound(Sounds.player_archer_actionAttack1,"player_archer_actionAttack1");
         SoundManager.GetInstance().AddSound(Sounds.player_archer_actionAttack2,"player_archer_actionAttack2");
         SoundManager.GetInstance().AddSound(Sounds.player_archer_die1,"player_archer_die1");
         SoundManager.GetInstance().AddSound(Sounds.player_archer_die2,"player_archer_die2");
         SoundManager.GetInstance().AddSound(Sounds.player_archer_die3,"player_archer_die3");
         SoundManager.GetInstance().AddSound(Sounds.player_archer_hurt1,"player_archer_hurt1");
         SoundManager.GetInstance().AddSound(Sounds.player_archer_hurt2,"player_archer_hurt2");
         SoundManager.GetInstance().AddSound(Sounds.player_archer_select1,"player_archer_select1");
         SoundManager.GetInstance().AddSound(Sounds.player_archer_select2,"player_archer_select2");
         SoundManager.GetInstance().AddSound(Sounds.player_catapult_action1,"player_catapult_action1");
         SoundManager.GetInstance().AddSound(Sounds.player_catapult_action2,"player_catapult_action2");
         SoundManager.GetInstance().AddSound(Sounds.player_catapult_actionAttack1,"player_catapult_actionAttack1");
         SoundManager.GetInstance().AddSound(Sounds.player_catapult_actionAttack2,"player_catapult_actionAttack2");
         SoundManager.GetInstance().AddSound(Sounds.player_catapult_die1,"player_catapult_die1");
         SoundManager.GetInstance().AddSound(Sounds.player_catapult_die2,"player_catapult_die2");
         SoundManager.GetInstance().AddSound(Sounds.player_catapult_die3,"player_catapult_die3");
         SoundManager.GetInstance().AddSound(Sounds.player_catapult_hurt1,"player_catapult_hurt1");
         SoundManager.GetInstance().AddSound(Sounds.player_catapult_hurt2,"player_catapult_hurt2");
         SoundManager.GetInstance().AddSound(Sounds.player_catapult_select1,"player_catapult_select1");
         SoundManager.GetInstance().AddSound(Sounds.player_catapult_select2,"player_catapult_select2");
         SoundManager.GetInstance().AddSound(Sounds.player_footmen_action1,"player_footmen_action1");
         SoundManager.GetInstance().AddSound(Sounds.player_footmen_action2,"player_footmen_action2");
         SoundManager.GetInstance().AddSound(Sounds.player_footmen_actionAttack1,"player_footmen_actionAttack1");
         SoundManager.GetInstance().AddSound(Sounds.player_footmen_actionAttack2,"player_footmen_actionAttack2");
         SoundManager.GetInstance().AddSound(Sounds.player_footmen_die1,"player_footmen_die1");
         SoundManager.GetInstance().AddSound(Sounds.player_footmen_die2,"player_footmen_die2");
         SoundManager.GetInstance().AddSound(Sounds.player_footmen_die3,"player_footmen_die3");
         SoundManager.GetInstance().AddSound(Sounds.player_footmen_hurt1,"player_footmen_hurt1");
         SoundManager.GetInstance().AddSound(Sounds.player_footmen_hurt2,"player_footmen_hurt2");
         SoundManager.GetInstance().AddSound(Sounds.player_footmen_select1,"player_footmen_select1");
         SoundManager.GetInstance().AddSound(Sounds.player_footmen_select2,"player_footmen_select2");
         SoundManager.GetInstance().AddSound(Sounds.player_knight_action1,"player_knight_action1");
         SoundManager.GetInstance().AddSound(Sounds.player_knight_action2,"player_knight_action2");
         SoundManager.GetInstance().AddSound(Sounds.player_knight_actionAttack1,"player_knight_actionAttack1");
         SoundManager.GetInstance().AddSound(Sounds.player_knight_actionAttack2,"player_knight_actionAttack2");
         SoundManager.GetInstance().AddSound(Sounds.player_knight_die1,"player_knight_die1");
         SoundManager.GetInstance().AddSound(Sounds.player_knight_die2,"player_knight_die2");
         SoundManager.GetInstance().AddSound(Sounds.player_knight_die3,"player_knight_die3");
         SoundManager.GetInstance().AddSound(Sounds.player_knight_hurt1,"player_knight_hurt1");
         SoundManager.GetInstance().AddSound(Sounds.player_knight_hurt2,"player_knight_hurt2");
         SoundManager.GetInstance().AddSound(Sounds.player_knight_select1,"player_knight_select1");
         SoundManager.GetInstance().AddSound(Sounds.player_knight_select2,"player_knight_select2");
         SoundManager.GetInstance().AddSound(Sounds.player_knight_special1,"player_knight_special1");
         SoundManager.GetInstance().AddSound(Sounds.player_knight_special2,"player_knight_special2");
         SoundManager.GetInstance().AddSound(Sounds.player_wizard_action1,"player_wizard_action1");
         SoundManager.GetInstance().AddSound(Sounds.player_wizard_action2,"player_wizard_action2");
         SoundManager.GetInstance().AddSound(Sounds.player_wizard_actionAttack1,"player_wizard_actionAttack1");
         SoundManager.GetInstance().AddSound(Sounds.player_wizard_actionAttack2,"player_wizard_actionAttack2");
         SoundManager.GetInstance().AddSound(Sounds.player_wizard_die1,"player_wizard_die1");
         SoundManager.GetInstance().AddSound(Sounds.player_wizard_die2,"player_wizard_die2");
         SoundManager.GetInstance().AddSound(Sounds.player_wizard_die3,"player_wizard_die3");
         SoundManager.GetInstance().AddSound(Sounds.player_wizard_hurt1,"player_wizard_hurt1");
         SoundManager.GetInstance().AddSound(Sounds.player_wizard_hurt2,"player_wizard_hurt2");
         SoundManager.GetInstance().AddSound(Sounds.player_wizard_select1,"player_wizard_select1");
         SoundManager.GetInstance().AddSound(Sounds.player_wizard_select2,"player_wizard_select2");
         SoundManager.GetInstance().AddSound(Sounds.player_wizard_special1,"player_wizard_special1");
         SoundManager.GetInstance().AddSound(Sounds.player_wizard_special2,"player_wizard_special2");
         SoundManager.GetInstance().AddSound(Sounds.animal_chicken_die1,"animal_chicken_die1");
         SoundManager.GetInstance().AddSound(Sounds.animal_chicken_die2,"animal_chicken_die2");
         SoundManager.GetInstance().AddSound(Sounds.animal_chicken_die3,"animal_chicken_die3");
         SoundManager.GetInstance().AddSound(Sounds.animal_pig_die,"animal_pig_die");
         SoundManager.GetInstance().AddSound(Sounds.animal_deer_die,"animal_deer_die");
         SoundManager.GetInstance().AddSound(Sounds.button,"button");
         SoundManager.GetInstance().AddSound(Sounds.announcer_attack1,"announcer_attack1");
         SoundManager.GetInstance().AddSound(Sounds.announcer_attack2,"announcer_attack2");
         SoundManager.GetInstance().AddSound(Sounds.announcer_attack3,"announcer_attack3");
         SoundManager.GetInstance().AddSound(Sounds.announcer_wave1,"announcer_wave1");
         SoundManager.GetInstance().AddSound(Sounds.announcer_wave2,"announcer_wave2");
         SoundManager.GetInstance().AddSound(Sounds.announcer_wave3,"announcer_wave3");
         SoundManager.GetInstance().AddSound(Sounds.announcer_building1,"announcer_building1");
         SoundManager.GetInstance().AddSound(Sounds.announcer_building2,"announcer_building2");
         SoundManager.GetInstance().AddMusic(Sounds.music_peace1,0);
         SoundManager.GetInstance().AddMusic(Sounds.music_peace2,1);
         SoundManager.GetInstance().AddMusic(Sounds.music_peace3,2);
         SoundManager.GetInstance().AddMusic(Sounds.music_peace4,3);
         SoundManager.GetInstance().AddMusic(Sounds.music_battle1,4);
         SoundManager.GetInstance().AddMusic(Sounds.music_battle2,5);
         SoundManager.GetInstance().AddMusic(Sounds.music_boss,6);
         MusicBox.getInstance().PlayPeacefull();
      }
      
      private function cacheProgress(param1:Number) : void
      {
         content.preloader.bar.scaleX = param1;
      }
      
      private function cacheComplete() : void
      {
         Achievements.GetInstance().Init();
         this.gotoGame();
      }
      
      private function gotoGame() : void
      {
         ScreenManager.getInstance().waitTrans = false;
         ScreenManager.getInstance().loadScreen(new Sponsor() as IScreen,new Transition_Fade(1));
      }
      
      public function render(param1:Number) : void
      {
         AnimationDictionary.getInstance().Render();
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
   }
}

