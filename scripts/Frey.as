package
{
   import flash.display.Sprite;
   import net.Louissi.Frey.global.Analytics;
   import net.Louissi.Frey.screens.Caching;
   import net.louissi.GameEngine.Global.GlobalVars;
   import net.louissi.GameEngine.Managers.ScreenManager;
   
   public class Frey extends Sprite
   {
      
      public function Frey()
      {
         super();
         GlobalVars.nextScreen = Caching;
         ScreenManager.getInstance().waitTrans = false;
         Analytics.init(GlobalVars.stage,"HouseOfWolves");
      }
   }
}

