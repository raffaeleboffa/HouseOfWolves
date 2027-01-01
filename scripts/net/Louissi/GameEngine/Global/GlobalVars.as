package net.louissi.GameEngine.Global
{
   import flash.display.MovieClip;
   import flash.display.Stage;
   import net.louissi.GameEngine.ArmorGames.AGI;
   import net.louissi.GameEngine.ArmorGames.Overlay;
   import net.louissi.GameEngine.Engines.Engine;
   
   public class GlobalVars
   {
      
      public static var stageWidth:Number;
      
      public static var stageHeight:Number;
      
      public static var debugMode:Boolean;
      
      public static var stage:Stage;
      
      public static var fps:int;
      
      public static var firstScreen:Class;
      
      public static var nextScreen:Class;
      
      public static var engine:Engine;
      
      public static var overlay:Overlay;
      
      public static var agi:AGI;
      
      public static var overlayClip:MovieClip;
      
      public static var timeScale:Number = 1;
      
      public function GlobalVars()
      {
         super();
      }
   }
}

