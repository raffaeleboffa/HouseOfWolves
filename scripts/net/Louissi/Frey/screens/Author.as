package net.Louissi.Frey.screens
{
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import net.Louissi.Frey.global.Ressources;
   import net.louissi.GameEngine.Global.GlobalVars;
   import net.louissi.GameEngine.Interfaces.IScreen;
   import net.louissi.GameEngine.Managers.ButtonManager;
   import net.louissi.GameEngine.Managers.ScreenManager;
   import net.louissi.GameEngine.Screens.Screen;
   import net.louissi.GameEngine.Transitions.Transition_Fade;
   
   public class Author extends Screen implements IScreen
   {
      
      public function Author()
      {
         super();
      }
      
      public function activate() : void
      {
      }
      
      public function deactivate() : void
      {
      }
      
      public function init() : void
      {
         loadSWF(Ressources.AUTHOR_SWF,Ressources.AUTHOR_PATH,this.completeHandler);
      }
      
      public function completeHandler() : void
      {
         GlobalVars.stage.frameRate = 45;
         isLoaded = true;
         ButtonManager.getInstance().loadButtons(this);
      }
      
      public function render(param1:Number) : void
      {
         if(content.done)
         {
            content.done = false;
            this.animDone();
         }
      }
      
      public function keyPress(param1:Boolean, param2:int) : void
      {
      }
      
      public function mouseUp() : void
      {
      }
      
      public function btnLinkClick_Handler(param1:Event) : void
      {
         navigateToURL(new URLRequest("http://louissi.com"),"_blank");
      }
      
      public function btnSkipClick_Handler(param1:Event) : void
      {
         content.done = true;
      }
      
      public function mouseDown() : void
      {
      }
      
      public function destroy() : void
      {
         ButtonManager.getInstance().clear();
      }
      
      public function animDone() : void
      {
         ScreenManager.getInstance().loadScreen(new GameFile() as IScreen,new Transition_Fade(0.2));
      }
   }
}

