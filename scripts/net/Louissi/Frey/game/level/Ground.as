package net.Louissi.Frey.game.level
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import net.Louissi.Frey.global.Ressources;
   import net.Louissi.Frey.utils.TrigLUT;
   import net.louissi.GameEngine.Global.GlobalVars;
   
   public class Ground extends Sprite
   {
      
      public var sectionWidth:int = 32;
      
      public var sectionHeight:int = 256;
      
      public var nbSections:int = 0;
      
      public var cameraX:int = 0;
      
      public var cameraY:int = 0;
      
      private var sections:Vector.<GroundSection>;
      
      public var groundBitmapData:BitmapData;
      
      public var sinLut:TrigLUT;
      
      public function Ground()
      {
         var _loc2_:int = 0;
         var _loc3_:GroundSection = null;
         super();
         var _loc1_:Bitmap = new Ressources.GROUND_BITMAP() as Bitmap;
         this.groundBitmapData = _loc1_.bitmapData;
         this.sections = new Vector.<GroundSection>();
         this.nbSections = Math.ceil(GlobalVars.stageWidth / this.sectionWidth) + 1;
         _loc2_ = 0;
         while(_loc2_ < this.nbSections)
         {
            _loc3_ = new GroundSection(this,_loc2_);
            this.sections.push(_loc3_);
            addChild(_loc3_);
            _loc2_++;
         }
         trace("sections: " + this.nbSections);
      }
      
      public function DrawAll() : void
      {
         var _loc1_:int = 0;
         var _loc2_:GroundSection = null;
         _loc1_ = 0;
         while(_loc1_ < this.sections.length)
         {
            _loc2_ = this.sections[_loc1_];
            _loc2_.Draw(true);
            _loc1_++;
         }
      }
      
      public function SetCam(param1:Number, param2:Number) : void
      {
         var _loc3_:int = 0;
         var _loc4_:GroundSection = null;
         this.cameraX = Math.round(param1);
         this.cameraY = Math.round(param2);
         _loc3_ = 0;
         while(_loc3_ < this.sections.length)
         {
            _loc4_ = this.sections[_loc3_];
            _loc4_.Draw();
            _loc3_++;
         }
      }
      
      public function Destroy() : void
      {
         var _loc1_:int = 0;
         var _loc2_:GroundSection = null;
         _loc1_ = 0;
         while(_loc1_ < this.sections.length)
         {
            _loc2_ = this.sections[_loc1_];
            removeChild(_loc2_);
            _loc2_.Destroy();
            _loc1_++;
         }
         this.sections = null;
         this.groundBitmapData = null;
      }
   }
}

