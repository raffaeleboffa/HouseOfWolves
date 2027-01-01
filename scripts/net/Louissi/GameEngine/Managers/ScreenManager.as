package net.louissi.GameEngine.Managers
{
   import flash.display.Sprite;
   import net.louissi.GameEngine.Engines.Engine;
   import net.louissi.GameEngine.Interfaces.IScreen;
   import net.louissi.GameEngine.Screens.Screen;
   import net.louissi.GameEngine.Transitions.Transition;
   
   public class ScreenManager extends Sprite
   {
      
      private static var instance:ScreenManager = new ScreenManager();
      
      public var engine:Engine;
      
      private var transitionManager:TransitionsManager;
      
      public var currentScreen:IScreen;
      
      public var nextScreen:IScreen;
      
      public var nextTransition:Transition;
      
      public var loadNextScreen:Boolean = false;
      
      private var isLoading:Boolean;
      
      private var isInTransition:Boolean;
      
      public var waitTrans:Boolean = false;
      
      private var paused:Boolean = false;
      
      public function ScreenManager()
      {
         super();
         if(instance)
         {
            throw new Error("Singleton and can only be accessed through Singleton.getInstance()");
         }
         trace("screen manager initiated");
         this.transitionManager = new TransitionsManager();
         this.isLoading = false;
         this.isInTransition = false;
         addChild(this.transitionManager);
      }
      
      public static function getInstance() : ScreenManager
      {
         return instance;
      }
      
      public function loadScreen(param1:IScreen, param2:Transition) : void
      {
         if(!this.isLoading)
         {
            this.paused = true;
            this.nextScreen = param1;
            this.nextTransition = param2;
            this.loadNextScreen = true;
         }
      }
      
      public function changeScreen() : void
      {
         this.paused = true;
         if(this.currentScreen != null)
         {
            this.transitionManager.initTransition(Screen(this.currentScreen),this.nextTransition);
            removeChild(Screen(this.currentScreen));
            this.currentScreen.destroy();
            this.currentScreen = null;
         }
         this.currentScreen = this.nextScreen;
         this.currentScreen.init();
         this.isLoading = true;
         this.loadNextScreen = false;
         this.nextScreen = null;
         this.nextTransition = null;
      }
      
      public function screenLoaded() : void
      {
         this.isLoading = false;
         addChildAt(Screen(this.currentScreen),0);
         this.transitionManager.startTransition();
         this.isInTransition = true;
         this.paused = false;
      }
      
      public function endOfTransition() : void
      {
         this.isInTransition = false;
      }
      
      public function mouseDown() : void
      {
         if(Screen(this.currentScreen).isLoaded)
         {
            this.currentScreen.mouseDown();
         }
      }
      
      public function keyPress(param1:Boolean, param2:int) : void
      {
         if(Screen(this.currentScreen).isLoaded)
         {
            this.currentScreen.keyPress(param1,param2);
         }
      }
      
      public function mouseUp() : void
      {
         if(Screen(this.currentScreen).isLoaded)
         {
            this.currentScreen.mouseUp();
         }
      }
      
      public function deactivate() : void
      {
         if(this.currentScreen != null)
         {
            if(Screen(this.currentScreen).isLoaded)
            {
               this.currentScreen.deactivate();
            }
         }
      }
      
      public function activate() : void
      {
         if(this.currentScreen != null)
         {
            if(Screen(this.currentScreen).isLoaded)
            {
               this.currentScreen.activate();
            }
         }
      }
      
      public function render(param1:Number) : void
      {
         this.transitionManager.render(param1);
         if(this.isLoading)
         {
            if(Screen(this.currentScreen).isLoaded)
            {
               this.screenLoaded();
            }
         }
         else if(this.currentScreen != null)
         {
            if(Screen(this.currentScreen).isLoaded == true)
            {
               if(this.waitTrans == true && this.isInTransition == false && this.paused == false)
               {
                  this.currentScreen.render(param1);
               }
               else if(this.waitTrans == false && this.paused == false)
               {
                  this.currentScreen.render(param1);
               }
            }
         }
         if(this.loadNextScreen)
         {
            this.changeScreen();
         }
      }
   }
}

