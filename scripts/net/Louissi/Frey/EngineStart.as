package net.Louissi.Frey
{
   import flash.system.Security;
   import net.Louissi.Frey.screens.Preloader;
   import net.louissi.GameEngine.Engines.Engine;
   
   [SWF(width="800",height="480",backgroundColor="#000000",frameRate="60")]
   public class EngineStart extends Engine
   {
      
      private const MAIN_CLASS:String = "Frey";
      
      private const STAGE_WIDTH:int = 800;
      
      private const STAGE_HEIGHT:int = 460;
      
      private const FPS:int = 60;
      
      private const IS_LOADING_EMBEDDED:Boolean = true;
      
      private const ALLOWED_DOMAINS:Array = ["interactive-pixels.net","louissi.com","armorgames.com","cache.armorgames.com","games.armorgames.com","cache2.armorgames.com","preview.armorgames.com","cdn.armorgames.com","gamemedia.armorgames.com"];
      
      private const ALLOW_LOCAL:Boolean = true;
      
      private const OUTGOING_LINKS:Boolean = true;
      
      private const AGI_URL:String = "http://agi.armorgames.com/assets/agi/AGI.swf";
      
      private const AGI_GAMEKEY:String = "house-of-wolves";
      
      private const AGI_DEVKEY:String = "9f6eb2a299314e772fb66b445660a4c0";
      
      private const API_KEY:String = "2242499D-BB98-4351-809D-AED6C8867274";
      
      private const API_URL:String = "http://agi.armorgames.com/assets/agi/AchievementsAPI.swf";
      
      private const MENU:Array = [["Game by Louissi","http://louissi.com"],["Produced by ArmorGames","http://http://armorgames.com/"]];
      
      private const DEBUG:Boolean = false;
      
      public function EngineStart()
      {
         Security.allowDomain("*");
         super(this.MAIN_CLASS,Preloader,this.STAGE_WIDTH,this.STAGE_HEIGHT,this.MENU,this.DEBUG,this.IS_LOADING_EMBEDDED,this.ALLOWED_DOMAINS,this.ALLOW_LOCAL,this.OUTGOING_LINKS,this.AGI_GAMEKEY,this.AGI_URL,this.AGI_DEVKEY,this.API_URL,this.API_KEY);
         stop();
      }
   }
}

