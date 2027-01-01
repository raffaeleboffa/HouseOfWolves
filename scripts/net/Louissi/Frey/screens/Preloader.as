package net.Louissi.Frey.screens
{
   import com.greensock.TweenMax;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.system.Security;
   import net.louissi.GameEngine.Global.GlobalVars;
   import net.louissi.GameEngine.Interfaces.IScreen;
   import net.louissi.GameEngine.Managers.ScreenManager;
   import net.louissi.GameEngine.Screens.Screen;
   import net.louissi.GameEngine.Transitions.Transition_Fade;
   
   public class Preloader extends Screen implements IScreen
   {
      
      public static var PRELOADER_SWF:Class = Preloader_PRELOADER_SWF;
      
      public static var PRELOADER_PATH:String = "assets/swf/screens/Preloader.swf";
      
      private var abs:*;
      
      private var loaded:Boolean;
      
      public function Preloader()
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
         loadSWF(PRELOADER_SWF,PRELOADER_PATH,this.screenLoaded);
      }
      
      public function render(param1:Number) : void
      {
         var _loc2_:int = Math.ceil(stage.loaderInfo.bytesLoaded / stage.loaderInfo.bytesTotal * 100);
         var _loc3_:int = Math.ceil(stage.loaderInfo.bytesLoaded / 1024);
         var _loc4_:int = Math.ceil(stage.loaderInfo.bytesTotal / 1024);
         content.preloader.bar.scaleX = stage.loaderInfo.bytesLoaded / stage.loaderInfo.bytesTotal;
         if(Boolean(stage.loaderInfo.bytesLoaded == stage.loaderInfo.bytesTotal) && Boolean(GlobalVars.nextScreen) && !this.loaded)
         {
            this.quit();
            this.loaded = true;
         }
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
      
      public function destroy() : void
      {
      }
      
      private function quit() : void
      {
         if(this.abs)
         {
            this.abs.hide();
         }
         ScreenManager.getInstance().waitTrans = true;
         ScreenManager.getInstance().loadScreen(new GlobalVars.nextScreen() as IScreen,new Transition_Fade(0.01));
      }
      
      private function screenLoaded() : void
      {
         this.loaded = false;
         isLoaded = true;
         content.preloader.bar.scaleX = 0;
      }
      
      private function btSponsor_clicked(param1:MouseEvent) : void
      {
         navigateToURL(new URLRequest("http://armorgames.com/"),"_blank");
      }
      
      private function btAuthor_clicked(param1:MouseEvent) : void
      {
         navigateToURL(new URLRequest("http://armorgames.com/user/Louissi"),"_blank");
      }
      
      private function initBroadCast() : void
      {
         var _loc1_:String = "http://agi.armorgames.com/assets/agi/ABS.swf";
         Security.allowDomain(_loc1_);
         var _loc2_:URLRequest = new URLRequest(_loc1_);
         var _loc3_:Loader = new Loader();
         _loc3_.contentLoaderInfo.addEventListener(Event.COMPLETE,this.ABS_loadComplete);
         _loc3_.load(_loc2_);
      }
      
      private function ABS_loadComplete(param1:Event) : void
      {
         this.abs = param1.currentTarget.content;
         content.broadcast.addChild(this.abs);
         this.abs.show();
      }
      
      private function addButton(param1:MovieClip, param2:Function) : void
      {
         param1.buttonMode = true;
         param1.mouseChildren = false;
         param1.addEventListener(MouseEvent.MOUSE_OVER,this.btnOver);
         param1.addEventListener(MouseEvent.MOUSE_OUT,this.btnOut);
         param1.addEventListener(MouseEvent.MOUSE_UP,this.btnOver);
         param1.addEventListener(MouseEvent.MOUSE_DOWN,this.btnDown);
         param1.addEventListener(MouseEvent.CLICK,param2);
      }
      
      private function removeButton(param1:MovieClip, param2:Function) : void
      {
         param1.removeEventListener(MouseEvent.MOUSE_OVER,this.btnOver);
         param1.removeEventListener(MouseEvent.MOUSE_OUT,this.btnOut);
         param1.removeEventListener(MouseEvent.MOUSE_UP,this.btnOver);
         param1.removeEventListener(MouseEvent.MOUSE_DOWN,this.btnDown);
         param1.removeEventListener(MouseEvent.CLICK,param2);
      }
      
      private function btnOver(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         TweenMax.to(_loc2_,0.2,{
            "scaleX":1.05,
            "scaleY":1.05
         });
      }
      
      private function btnOut(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         TweenMax.to(_loc2_,0.2,{
            "scaleX":1,
            "scaleY":1
         });
      }
      
      private function btnDown(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
      }
   }
}

