package net.Louissi.Frey.global
{
   import net.louissi.GameEngine.Managers.SoundManager;
   import net.louissi.GameEngine.Managers.SoundObject;
   
   public class MusicBox
   {
      
      private static var _instance:MusicBox = new MusicBox();
      
      private var underAttack:Boolean;
      
      private var inBoss:Boolean;
      
      private var underAttackTimeout:Number;
      
      private var peacefullTracks:Array;
      
      private var peacefullIndex:int;
      
      private var attackTracks:Array;
      
      private var attackIndex:int;
      
      private var bossTracks:Array;
      
      private var bossIndex:int;
      
      private var musicAttack:SoundObject;
      
      private var musicPeace:SoundObject;
      
      private var musicBoss:SoundObject;
      
      public function MusicBox()
      {
         super();
         if(_instance)
         {
            throw new Error("Singleton can only be accessed through Singleton.getInstance()");
         }
         this.underAttackTimeout = 0;
         this.underAttack = false;
         this.inBoss = false;
         this.attackIndex = 0;
         this.attackTracks = [4];
         this.peacefullIndex = 0;
         this.peacefullTracks = [0,1,3];
         this.bossTracks = [6];
         this.bossIndex = 0;
         this.PlayPeacefull();
      }
      
      public static function getInstance() : MusicBox
      {
         return _instance;
      }
      
      public function PlayPeacefull() : void
      {
         if(this.peacefullTracks.indexOf(SoundManager.GetInstance().currentTrackId) == -1)
         {
            this.underAttackTimeout = 0;
            this.underAttack = false;
            this.inBoss = false;
            SoundManager.GetInstance().PlayMusic(this.peacefullTracks[this.peacefullIndex],0,1,this.PlayPeacefull);
            ++this.peacefullIndex;
            if(this.peacefullIndex >= this.peacefullTracks.length)
            {
               this.peacefullIndex = 0;
            }
         }
      }
      
      public function PlayBoss() : void
      {
         this.inBoss = true;
         SoundManager.GetInstance().PlayMusic(this.bossTracks[this.bossIndex],0,1,this.PlayBoss);
         ++this.bossIndex;
         if(this.bossIndex >= this.bossTracks.length)
         {
            this.bossIndex = 0;
         }
      }
      
      public function PlayAttack() : void
      {
         SoundManager.GetInstance().PlayMusic(this.attackTracks[this.attackIndex],0,1,this.PlayAttack);
         ++this.attackIndex;
         if(this.attackIndex >= this.attackTracks.length)
         {
            this.attackIndex = 0;
         }
      }
      
      public function UnderAttack() : void
      {
         if(!this.inBoss)
         {
            if(this.attackTracks.indexOf(SoundManager.GetInstance().currentTrackId) == -1)
            {
               this.PlayAttack();
            }
            this.underAttack = true;
            this.underAttackTimeout = 5;
         }
      }
      
      public function BossIsDead() : void
      {
         this.PlayPeacefull();
      }
      
      public function Render(param1:Number) : void
      {
         if(this.underAttack)
         {
            if(this.underAttackTimeout > 0)
            {
               this.underAttackTimeout -= param1;
               if(this.underAttackTimeout <= 0)
               {
                  this.underAttackTimeout = 0;
                  this.underAttack = false;
                  this.PlayPeacefull();
               }
            }
         }
      }
   }
}

