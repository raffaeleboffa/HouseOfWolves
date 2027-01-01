package net.louissi.GameEngine.Managers
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import net.louissi.GameEngine.Global.GlobalVars;
   import net.louissi.GameEngine.Screens.Screen;
   import net.louissi.GameEngine.Transitions.Transition;
   
   public class TransitionsManager extends Sprite
   {
      
      public var screenShot:BitmapData;
      
      public var bit:Bitmap;
      
      private var nextScreen:Screen;
      
      private var transition:MovieClip;
      
      private var isWaiting:Boolean;
      
      public var clickBlocker:MovieClip;
      
      public function TransitionsManager()
      {
         super();
         this.clickBlocker = new MovieClip();
         this.clickBlocker.graphics.beginFill(0,0);
         this.clickBlocker.graphics.drawRect(0,0,GlobalVars.stageWidth,GlobalVars.stageHeight);
         this.clickBlocker.graphics.endFill();
         this.clickBlocker.buttonMode = true;
         this.clickBlocker.visible = false;
         this.clickBlocker.useHandCursor = false;
         addChild(this.clickBlocker);
         this.screenShot = new BitmapData(GlobalVars.stageWidth,GlobalVars.stageHeight,true,0);
      }
      
      public function initTransition(param1:Screen, param2:Transition) : void
      {
         this.isWaiting = true;
         this.clickBlocker.visible = true;
         this.screenShot.draw(Screen(param1));
         this.transition = param2;
         this.transition.setBitmap(this.screenShot);
         addChildAt(this.transition,0);
      }
      
      public function startTransition() : void
      {
         this.isWaiting = false;
      }
      
      public function endOfTransition() : void
      {
         ScreenManager.getInstance().endOfTransition();
         this.transition.destroy();
         removeChild(this.transition);
         this.clickBlocker.visible = false;
         this.transition = null;
      }
      
      public function render(param1:Number) : void
      {
         if(this.transition != null && !this.isWaiting)
         {
            if(!this.transition.isComplete)
            {
               this.transition.render(param1);
            }
            else
            {
               this.endOfTransition();
            }
         }
      }
   }
}

