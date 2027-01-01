package net.Louissi.Frey.game.level
{
   import flash.display.MovieClip;
   import net.Louissi.Frey.global.GlobalVariables;
   import net.louissi.GameEngine.Global.GlobalVars;
   
   public class Pan extends MovieClip
   {
      
      private var display_left:MovieClip;
      
      private var display_middle:MovieClip;
      
      private var display_right:MovieClip;
      
      private var ratio:Number;
      
      public function Pan(param1:String, param2:Number)
      {
         super();
         this.ratio = param2;
         this.mouseEnabled = false;
         this.mouseChildren = false;
         y = GlobalVars.stageHeight;
         this.display_left = new (GlobalVariables.assets_sprites.loaderInfo.applicationDomain.getDefinition(param1) as Class)() as MovieClip;
         this.display_right = new (GlobalVariables.assets_sprites.loaderInfo.applicationDomain.getDefinition(param1) as Class)() as MovieClip;
         this.display_left.cacheAsBitmap = true;
         this.display_right.cacheAsBitmap = true;
         this.display_left.mouseChildren = false;
         this.display_right.mouseChildren = false;
         this.display_left.mouseEnabled = false;
         this.display_right.mouseEnabled = false;
         addChild(this.display_left);
         addChild(this.display_right);
      }
      
      public function Destroy() : void
      {
         this.mouseEnabled = false;
         this.mouseChildren = false;
         removeChild(this.display_left);
         removeChild(this.display_right);
         this.display_left = null;
         this.display_right = null;
      }
      
      public function SetCam(param1:Number, param2:Number) : void
      {
         for(var _loc3_:Number = param1 * this.ratio; _loc3_ < param1 - 1024; _loc3_ += 1024)
         {
         }
         while(_loc3_ > param1)
         {
            _loc3_ -= 1024;
         }
         this.display_left.x = Math.round(-param1 + _loc3_);
         this.display_right.x = Math.round(-param1 + _loc3_ + 1024);
         this.display_left.y = Math.round(param2 * (1 - this.ratio) / 2) - GlobalVars.stageHeight / 2;
         this.display_right.y = Math.round(param2 * (1 - this.ratio) / 2) - GlobalVars.stageHeight / 2;
      }
   }
}

