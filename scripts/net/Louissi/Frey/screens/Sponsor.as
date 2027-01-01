package net.Louissi.Frey.screens
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import net.Louissi.Frey.global.Ressources;
   import net.louissi.GameEngine.Global.GlobalVars;
   import net.louissi.GameEngine.Interfaces.IScreen;
   import net.louissi.GameEngine.Managers.ButtonManager;
   import net.louissi.GameEngine.Managers.ScreenManager;
   import net.louissi.GameEngine.Screens.Screen;
   import net.louissi.GameEngine.Transitions.Transition_Fade;
   
   public class Sponsor extends Screen implements IScreen
   {
      
      public function Sponsor()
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
         loadSWF(Ressources.SPONSOR_SWF,Ressources.SPONSOR_PATH,this.completeHandler);
      }
      
      public function completeHandler() : void
      {
         isLoaded = true;
         GlobalVars.stage.frameRate = 45;
         content.btnLink.addEventListener(MouseEvent.CLICK,this.btnLinkClick_Handler);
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
         navigateToURL(new URLRequest("http://armorgames.com"),"_blank");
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
         ScreenManager.getInstance().loadScreen(new Author() as IScreen,new Transition_Fade(0.1));
      }
   }
}

