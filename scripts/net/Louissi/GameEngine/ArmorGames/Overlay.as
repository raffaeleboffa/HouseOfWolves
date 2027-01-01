package net.louissi.GameEngine.ArmorGames
{
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import net.louissi.GameEngine.Global.GlobalVars;
   import net.louissi.GameEngine.Managers.SoundManager;
   
   public class Overlay extends MovieClip
   {
      
      public static var OVERLAY_SWF:Class = Overlay_OVERLAY_SWF;
      
      private var loader:Loader;
      
      private var musicMuted:Boolean;
      
      private var soundMuted:Boolean;
      
      private var display:MovieClip;
      
      private var domainLock:MovieClip;
      
      private var localLock:MovieClip;
      
      public function Overlay()
      {
         super();
         this.init();
      }
      
      public function init() : void
      {
         var _loc1_:MovieClip = null;
         this.domainLock = new MovieClip();
         this.localLock = new MovieClip();
         this.domainLock.visible = false;
         this.localLock.visible = false;
         _loc1_ = new OVERLAY_SWF();
         this.loader = _loc1_.getChildAt(0) as Loader;
         this.loader.contentLoaderInfo.addEventListener(Event.COMPLETE,this.barLoaded);
      }
      
      public function render(param1:Number) : void
      {
      }
      
      public function btnSoundClick(param1:MouseEvent) : void
      {
         if(this.soundMuted)
         {
            this.display.controls.btnSound.status.gotoAndStop(1);
            this.soundMuted = false;
            SoundManager.GetInstance().UnMuteSounds();
         }
         else
         {
            this.display.controls.btnSound.status.gotoAndStop(2);
            this.soundMuted = true;
            SoundManager.GetInstance().MuteSounds();
         }
      }
      
      public function btnMusicClick(param1:MouseEvent) : void
      {
         if(this.musicMuted)
         {
            this.display.controls.btnMusic.status.gotoAndStop(1);
            this.musicMuted = false;
            SoundManager.GetInstance().UnMuteMusic();
         }
         else
         {
            this.display.controls.btnMusic.status.gotoAndStop(2);
            this.musicMuted = true;
            SoundManager.GetInstance().MuteMusic();
         }
      }
      
      private function barLoaded(param1:Event) : void
      {
         var _loc2_:MovieClip = this.loader.content as MovieClip;
         this.display = new (_loc2_.loaderInfo.applicationDomain.getDefinition("bar") as Class)() as MovieClip;
         var _loc3_:MovieClip = new (_loc2_.loaderInfo.applicationDomain.getDefinition("protected") as Class)() as MovieClip;
         var _loc4_:MovieClip = new (_loc2_.loaderInfo.applicationDomain.getDefinition("local") as Class)() as MovieClip;
         this.domainLock.x = GlobalVars.stageWidth / 2;
         this.domainLock.y = GlobalVars.stageHeight / 2;
         this.localLock.x = GlobalVars.stageWidth / 2;
         this.localLock.y = GlobalVars.stageHeight / 2;
         this.domainLock.addChild(_loc3_);
         this.localLock.addChild(_loc4_);
         this.display.controls.x = GlobalVars.stageWidth;
         this.display.y = GlobalVars.stageHeight;
         addChild(this.display);
         addChild(this.localLock);
         addChild(this.domainLock);
         this.allLoaded();
      }
      
      private function allLoaded() : void
      {
         this.display.controls.btnSound.status.gotoAndStop(1);
         this.display.controls.btnMusic.status.gotoAndStop(1);
         this.soundMuted = false;
         this.musicMuted = false;
         this.display.controls.btnSound.buttonMode = true;
         this.display.controls.btnSound.addEventListener(MouseEvent.CLICK,this.btnSoundClick);
         this.display.controls.btnMusic.buttonMode = true;
         this.display.controls.btnMusic.addEventListener(MouseEvent.CLICK,this.btnMusicClick);
      }
      
      public function showDomainLock() : void
      {
         this.domainLock.visible = true;
         this.domainLock.graphics.beginFill(0,0);
         this.domainLock.graphics.lineStyle(1,0,0);
         this.domainLock.graphics.drawRect(-GlobalVars.stageWidth / 2,-GlobalVars.stageHeight / 2,GlobalVars.stageWidth,GlobalVars.stageHeight);
         this.domainLock.graphics.endFill();
         this.domainLock.addEventListener(MouseEvent.CLICK,this.domainLockClicked);
         this.domainLock.buttonMode = true;
      }
      
      private function domainLockClicked(param1:MouseEvent) : void
      {
         navigateToURL(new URLRequest("http://armorgames.com"),"_blank");
      }
      
      public function showLocalLock() : void
      {
         this.localLock.visible = true;
      }
   }
}

