package net.louissi.GameEngine.Managers
{
   import flash.text.TextField;
   import net.louissi.GameEngine.Global.GlobalVars;
   
   public class CheatManager
   {
      
      private static var instance:CheatManager = new CheatManager();
      
      private var cheat:String;
      
      private var letters:Array;
      
      private var buffer:int = 10;
      
      private var consoleTXT:String = "";
      
      private var fpsCounter:Stats;
      
      private var console:TextField;
      
      public function CheatManager()
      {
         super();
         if(instance)
         {
            throw new Error("Singleton and can only be accessed through Singleton.getInstance()");
         }
         trace("screen manager initiated");
      }
      
      public static function getInstance() : CheatManager
      {
         return instance;
      }
      
      public function init(param1:TextField, param2:Stats) : void
      {
         this.console = param1;
         this.console.selectable = false;
         this.console.textColor = 16777215;
         this.console.background = true;
         this.console.backgroundColor = 0;
         this.console.alpha = 0.8;
         this.console.mouseEnabled = false;
         this.fpsCounter = param2;
         this.console.text = this.consoleTXT;
         this.fpsCounter.visible = false;
         this.console.visible = false;
         this.letters = new Array();
         this.cheat = "";
      }
      
      public function keyPress(param1:Boolean, param2:int) : void
      {
         var _loc3_:String = null;
         var _loc4_:* = 0;
         if(param2 >= 65 && param2 <= 90)
         {
            _loc3_ = String.fromCharCode(param2);
            this.letters.reverse();
            this.letters.push(_loc3_);
            this.letters.reverse();
            if(this.letters.length > this.buffer)
            {
               this.letters.splice(this.letters.length - 1,1);
            }
            this.cheat = "";
            for(_loc4_ = int(this.letters.length - 1); _loc4_ >= 0; _loc4_--)
            {
               this.cheat += this.letters[_loc4_];
            }
            this.checkCheats();
         }
      }
      
      private function checkCheats() : void
      {
         if(GlobalVars.debugMode)
         {
            if(this.cheat.indexOf("FPS") != -1)
            {
               this.toggleFPS();
               this.resetCheat();
            }
            if(this.cheat.indexOf("DEBUG") != -1)
            {
               this.toggleConsole();
               this.resetCheat();
            }
            if(this.cheat.indexOf("CONSOLE") != -1)
            {
               this.toggleConsole();
               this.resetCheat();
            }
         }
      }
      
      private function resetCheat() : void
      {
         this.letters = new Array();
         this.cheat = "";
      }
      
      private function toggleFPS() : void
      {
         if(this.fpsCounter.visible)
         {
            this.fpsCounter.visible = false;
         }
         else
         {
            this.fpsCounter.visible = true;
         }
      }
      
      private function toggleConsole() : void
      {
         if(this.console.visible)
         {
            this.console.visible = false;
         }
         else
         {
            this.console.visible = true;
         }
      }
      
      public function consoleTrace(param1:String) : void
      {
         this.consoleTXT += param1 + "\n";
         if(this.console)
         {
            this.console.selectable = true;
            this.console.text = this.consoleTXT;
            this.console.scrollV = this.console.maxScrollV;
         }
      }
      
      public function render(param1:Number) : void
      {
      }
   }
}

