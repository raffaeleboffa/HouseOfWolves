package net.louissi.GameEngine.Managers
{
   import flash.events.Event;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   
   public class SoundObject
   {
      
      private var paused:Boolean;
      
      private var pausedPosition:Number;
      
      private var fadeTime:Number;
      
      private var fadeTimer:Number;
      
      private var fadingIn:Boolean;
      
      private var fadingOut:Boolean;
      
      private var fade:Number;
      
      private var finishHandler:Function;
      
      private var muted:Boolean;
      
      private var volumeMax:Number;
      
      private var volume:Number;
      
      private var pan:Number;
      
      private var loops:int;
      
      private var soundObj:Sound;
      
      private var soundChanel:SoundChannel;
      
      private var soundTransform:SoundTransform;
      
      private var isMusic:Boolean;
      
      private var alive:Boolean;
      
      public function SoundObject(param1:Class, param2:Number = 1, param3:Number = 0, param4:Number = 0, param5:int = 0, param6:Boolean = false, param7:Number = 1, param8:Function = null, param9:Boolean = false)
      {
         var _loc10_:Number = NaN;
         super();
         this.alive = true;
         this.paused = false;
         this.loops = param5;
         this.volume = param2;
         this.volumeMax = param2;
         this.pan = param3;
         this.fadingIn = param6;
         this.fadeTime = param7;
         this.fadeTimer = 0;
         this.fade = 0;
         this.fadingOut = false;
         this.isMusic = param9;
         this.finishHandler = param8;
         if(param6)
         {
            this.fade = 0;
         }
         else
         {
            this.fade = 1;
         }
         if(param1 != null)
         {
            this.soundObj = new param1() as Sound;
            _loc10_ = 0;
            if(param9)
            {
               this.muted = SoundManager.GetInstance().muted_music;
               _loc10_ = SoundManager.GetInstance().volume_music;
            }
            else
            {
               this.muted = SoundManager.GetInstance().muted_sound;
               _loc10_ = SoundManager.GetInstance().volume_sounds;
            }
            if(this.muted)
            {
               this.soundTransform = new SoundTransform(0,param3);
            }
            else
            {
               this.soundTransform = new SoundTransform(this.volume * _loc10_ * this.fade,param3);
            }
            this.soundChanel = new SoundChannel();
            this.soundChanel = this.soundObj.play(param4,param5,this.soundTransform);
            if(this.soundChanel)
            {
               this.soundChanel.addEventListener(Event.SOUND_COMPLETE,this.soundComplete);
            }
            else
            {
               this.alive = false;
            }
            return;
         }
         this.alive = false;
         throw new Error("Class not existing, a sound was not in the dictionary");
      }
      
      public function Mute() : void
      {
         this.muted = true;
         this.UpdateTransform();
      }
      
      public function UnMute() : void
      {
         this.muted = false;
         this.UpdateTransform();
      }
      
      public function IsMuted() : Boolean
      {
         return this.muted;
      }
      
      public function IsAlive() : Boolean
      {
         return this.alive;
      }
      
      public function SetVolume(param1:Number = 1) : void
      {
         this.volume = param1;
         this.UpdateTransform();
      }
      
      public function GetVolume() : Number
      {
         return this.volume;
      }
      
      public function SetPan(param1:Number = 0) : void
      {
         this.pan = param1;
         this.UpdateTransform();
      }
      
      public function SetLoops(param1:int = 0) : void
      {
         this.loops = param1;
      }
      
      public function Kill() : void
      {
         this.alive = false;
      }
      
      public function FadeOut(param1:Number = 1) : void
      {
         this.fadeTime = param1;
         this.fadeTimer = this.fadeTime;
         this.fadingOut = true;
      }
      
      public function Render(param1:Number) : void
      {
         if(this.alive)
         {
            if(this.fadingIn == true)
            {
               this.fadeTimer += param1;
               this.fade = this.fadeTimer / this.fadeTime;
               if(this.fade > 1)
               {
                  this.fade = 1;
                  this.fadingIn = false;
               }
               this.UpdateTransform();
            }
            else if(this.fadingOut == true)
            {
               this.fadeTimer -= param1;
               this.fade = this.fadeTimer / this.fadeTime;
               if(this.fade < 0)
               {
                  this.fade = 0;
                  this.fadingOut = false;
                  this.Kill();
               }
               else
               {
                  this.UpdateTransform();
               }
            }
         }
      }
      
      public function Destroy() : void
      {
         if(this.finishHandler != null)
         {
            this.finishHandler = null;
         }
         if(this.soundChanel)
         {
            this.soundChanel.removeEventListener(Event.SOUND_COMPLETE,this.soundComplete);
            this.soundChanel.stop();
         }
         this.soundObj = null;
         this.soundTransform = null;
         this.soundChanel = null;
      }
      
      public function Pause() : void
      {
         if(!this.paused)
         {
            this.soundChanel.removeEventListener(Event.SOUND_COMPLETE,this.soundComplete);
            this.pausedPosition = this.soundChanel.position;
            this.paused = true;
            this.soundChanel.stop();
         }
      }
      
      public function Resume() : void
      {
         if(this.paused)
         {
            this.paused = false;
            this.UpdateTransform();
            this.soundChanel = this.soundObj.play(this.pausedPosition,this.loops,this.soundTransform);
            if(this.soundChanel)
            {
               this.soundChanel.addEventListener(Event.SOUND_COMPLETE,this.soundComplete);
            }
            else
            {
               this.Kill();
            }
         }
      }
      
      private function soundComplete(param1:Event) : void
      {
         this.soundChanel.removeEventListener(Event.SOUND_COMPLETE,this.soundComplete);
         if(this.finishHandler != null)
         {
            this.finishHandler();
         }
         if(this.loops > 0)
         {
            this.UpdateTransform();
            this.soundChanel = this.soundObj.play(0,this.loops,this.soundTransform);
            --this.loops;
            if(this.soundChanel != null)
            {
               this.soundChanel.addEventListener(Event.SOUND_COMPLETE,this.soundComplete);
            }
            else
            {
               this.Kill();
            }
         }
         else
         {
            this.Kill();
         }
      }
      
      public function UpdateTransform() : void
      {
         var _loc1_:Number = NaN;
         if(this.isMusic)
         {
            _loc1_ = SoundManager.GetInstance().volume_music;
            this.muted = SoundManager.GetInstance().muted_music;
         }
         else
         {
            _loc1_ = SoundManager.GetInstance().volume_sounds;
            this.muted = SoundManager.GetInstance().muted_sound;
         }
         if(this.muted)
         {
            this.soundTransform = new SoundTransform(0);
            this.soundChanel.soundTransform = this.soundTransform;
         }
         else
         {
            this.soundTransform = new SoundTransform(this.volume * _loc1_ * this.fade,this.pan);
            this.soundChanel.soundTransform = this.soundTransform;
         }
      }
   }
}

