package net.Louissi.Frey.achievements
{
   import com.greensock.TweenMax;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import net.Louissi.Frey.global.GlobalVariables;
   import net.louissi.GameEngine.Managers.SoundManager;
   
   public class AchievementEvent extends Sprite
   {
      
      private var visual:MovieClip;
      
      public var alive:Boolean;
      
      public function AchievementEvent(param1:int)
      {
         super();
         this.alive = true;
         this.visual = new (GlobalVariables.assets_sprites.loaderInfo.applicationDomain.getDefinition("achievement_event") as Class)() as MovieClip;
         addChild(this.visual);
         this.visual.x = 400;
         this.visual.y = 70;
         this.visual.mouseEnabled = false;
         this.visual.mouseChildren = false;
         this.visual.icon.lock.visible = false;
         this.visual.icon.gotoAndStop(param1 + 1);
         this.visual.titleTXT.text = Achievements.GetInstance().labels[param1][0];
         this.visual.descTXT.text = Achievements.GetInstance().labels[param1][1];
         this.visual.scaleX = 1.2;
         this.visual.scaleY = 1.2;
         TweenMax.to(this.visual,0.2,{
            "scaleX":1,
            "scaleY":1
         });
         TweenMax.to(this.visual,0.2,{
            "scaleX":0,
            "scaleY":0,
            "delay":2,
            "onComplete":this.tweenComplete
         });
         SoundManager.GetInstance().PlaySound("event_achievement");
      }
      
      private function tweenComplete() : void
      {
         removeChild(this.visual);
         this.alive = false;
         this.visual = null;
         Achievements.GetInstance().CollectGarbage();
      }
   }
}

