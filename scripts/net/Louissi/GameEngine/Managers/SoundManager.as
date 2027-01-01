package net.louissi.GameEngine.Managers
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   public class SoundManager extends Sprite
   {
      
      public static var _instance:SoundManager;
      
      private var soundsDict:Dictionary;
      
      private var musicsDict:Dictionary;
      
      private var sounds:Array;
      
      private var musics:Array;
      
      private var activeSounds:Vector.<SoundObject>;
      
      private var activeMusics:Vector.<SoundObject>;
      
      private var delta:Number;
      
      public var volume_sounds:Number;
      
      public var volume_music:Number;
      
      public var muted_sound:Boolean;
      
      public var muted_music:Boolean;
      
      private var previousTime:Number;
      
      private var currentTrack:SoundObject;
      
      public var currentTrackId:int;
      
      private var fadingTrack:SoundObject;
      
      private var trackCompleteHandler:Function;
      
      public function SoundManager()
      {
         super();
         this.soundsDict = new Dictionary(true);
         this.sounds = new Array();
         this.musicsDict = new Dictionary(true);
         this.musics = new Array();
         this.delta = 0;
         this.volume_music = 1;
         this.volume_sounds = 1;
         this.muted_music = false;
         this.muted_sound = false;
         this.previousTime = 0;
         this.currentTrackId = -1;
         this.activeSounds = new Vector.<SoundObject>();
         this.activeMusics = new Vector.<SoundObject>();
         this.addEventListener(Event.ENTER_FRAME,this.enterFrame_Handler);
      }
      
      public static function GetInstance() : SoundManager
      {
         if(SoundManager._instance == null)
         {
            SoundManager._instance = new SoundManager();
         }
         return SoundManager._instance;
      }
      
      public function AddSound(param1:Class, param2:String) : void
      {
         if(this.sounds.indexOf(param2) == -1)
         {
            this.soundsDict[param2] = param1;
            this.sounds.push(param2);
            return;
         }
         throw new Error("Sound name " + param2 + " is already used");
      }
      
      public function AddMusic(param1:Class, param2:int) : void
      {
         if(this.musics.indexOf(String("track" + param2)) == -1)
         {
            this.musicsDict[String("track" + param2)] = param1;
            this.musics.push(String("track" + param2));
            trace("SOUND MANAGER: Adding music: " + String("track" + param2));
            return;
         }
         throw new Error("Sound track" + param2 + " is already used");
      }
      
      public function PlaySound(param1:String, param2:Number = 1, param3:Number = 0) : SoundObject
      {
         var _loc4_:SoundObject = new SoundObject(this.soundsDict[param1] as Class,param2,param3);
         this.activeSounds.push(_loc4_);
         return _loc4_;
      }
      
      public function PlayMusic(param1:int, param2:int = 0, param3:Number = 1, param4:Function = null, param5:Boolean = false) : SoundObject
      {
         this.trackCompleteHandler = param4;
         if(this.currentTrackId == param1 && !param5)
         {
            trace("SOUND MANAGER Already playing track " + param1);
         }
         else
         {
            if(this.currentTrack != null)
            {
               if(this.fadingTrack != null)
               {
                  this.fadingTrack.Destroy();
                  this.fadingTrack = null;
               }
               this.fadingTrack = this.currentTrack;
               this.fadingTrack.FadeOut(0.5);
               this.currentTrack = null;
            }
            this.currentTrack = new SoundObject(this.musicsDict["track" + param1] as Class,param3,0,0,param2,false,1,this.trackComplete,true);
            this.currentTrackId = param1;
            trace("SOUND MANAGER Playing track " + param1);
         }
         return this.currentTrack;
      }
      
      private function trackComplete() : void
      {
         this.currentTrack.Kill();
         if(this.trackCompleteHandler != null)
         {
            this.trackCompleteHandler();
            this.trackCompleteHandler = null;
         }
      }
      
      public function MuteSounds() : void
      {
         var _loc1_:int = 0;
         var _loc2_:SoundObject = null;
         this.muted_sound = true;
         _loc1_ = 0;
         while(_loc1_ < this.activeSounds.length)
         {
            _loc2_ = this.activeSounds[_loc1_];
            if(_loc2_.IsAlive())
            {
               _loc2_.Mute();
            }
            _loc1_++;
         }
      }
      
      public function UnMuteSounds() : void
      {
         var _loc1_:int = 0;
         var _loc2_:SoundObject = null;
         this.muted_sound = false;
         _loc1_ = 0;
         while(_loc1_ < this.activeSounds.length)
         {
            _loc2_ = this.activeSounds[_loc1_];
            if(_loc2_.IsAlive())
            {
               _loc2_.UnMute();
            }
            _loc1_++;
         }
      }
      
      public function MuteMusic() : void
      {
         this.muted_music = true;
         if(this.currentTrack)
         {
            if(this.currentTrack.IsAlive())
            {
               this.currentTrack.Mute();
            }
         }
         if(this.fadingTrack)
         {
            if(this.fadingTrack.IsAlive())
            {
               this.fadingTrack.Mute();
            }
         }
      }
      
      public function UnMuteMusic() : void
      {
         this.muted_music = false;
         if(this.currentTrack)
         {
            if(this.currentTrack.IsAlive())
            {
               this.currentTrack.UnMute();
            }
         }
         if(this.fadingTrack)
         {
            if(this.fadingTrack.IsAlive())
            {
               this.fadingTrack.UnMute();
            }
         }
      }
      
      public function SetSoundsVolume(param1:Number) : void
      {
         var _loc2_:int = 0;
         var _loc3_:SoundObject = null;
         this.volume_sounds = param1;
         _loc2_ = 0;
         while(_loc2_ < this.activeSounds.length)
         {
            _loc3_ = this.activeSounds[_loc2_];
            if(_loc3_.IsAlive())
            {
               _loc3_.UpdateTransform();
            }
            _loc2_++;
         }
      }
      
      public function SetMusicVolume(param1:Number) : void
      {
         this.volume_music = param1;
         if(this.currentTrack)
         {
            if(this.currentTrack.IsAlive())
            {
               this.currentTrack.UpdateTransform();
            }
         }
         if(this.fadingTrack)
         {
            if(this.fadingTrack.IsAlive())
            {
               this.fadingTrack.UpdateTransform();
            }
         }
      }
      
      private function enterFrame_Handler(param1:Event) : void
      {
         var _loc2_:int = 0;
         var _loc3_:SoundObject = null;
         this.delta = (getTimer() - this.previousTime) / 1000;
         this.previousTime = getTimer();
         var _loc4_:Vector.<SoundObject> = new Vector.<SoundObject>();
         _loc2_ = 0;
         while(_loc2_ < this.activeSounds.length)
         {
            _loc3_ = this.activeSounds[_loc2_];
            if(_loc3_.IsAlive())
            {
               _loc3_.Render(this.delta);
            }
            else
            {
               _loc3_.Destroy();
               _loc4_.push(_loc3_);
            }
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc2_];
            this.activeSounds.splice(this.activeSounds.indexOf(_loc3_),1);
            _loc2_++;
         }
         if(this.currentTrack)
         {
            if(this.currentTrack.IsAlive())
            {
               this.currentTrack.Render(this.delta);
            }
            else
            {
               this.currentTrack.Destroy();
               this.currentTrack = null;
            }
         }
         if(this.fadingTrack)
         {
            if(this.fadingTrack.IsAlive())
            {
               this.fadingTrack.Render(this.delta);
            }
            else
            {
               this.fadingTrack.Destroy();
               this.fadingTrack = null;
            }
         }
         _loc4_ = null;
      }
   }
}

