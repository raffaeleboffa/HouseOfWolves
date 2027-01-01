package net.Louissi.Frey.game.level
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.PixelSnapping;
   import flash.display.Sprite;
   import flash.geom.Matrix;
   import net.Louissi.Frey.global.AnimationDictionary;
   import net.Louissi.Frey.global.GlobalVariables;
   
   public class GroundSection extends Sprite
   {
      
      public var id:int;
      
      private var ground:Ground;
      
      private var currX:int;
      
      private var bitmap:Bitmap;
      
      private var bitmapData:BitmapData;
      
      private var visual:Sprite;
      
      private var w:int;
      
      private var h:int;
      
      public function GroundSection(param1:Ground, param2:int)
      {
         super();
         this.ground = param1;
         this.id = param2;
         this.w = param1.sectionWidth;
         this.h = param1.sectionHeight;
         this.currX = param2 * this.w;
         this.bitmapData = AnimationDictionary.getInstance().getGroundSlice(param2);
         this.bitmap = new Bitmap(this.bitmapData,"always",true);
         this.bitmap.smoothing = true;
         this.bitmap.pixelSnapping = PixelSnapping.ALWAYS;
         addChild(this.bitmap);
         mouseChildren = false;
         mouseEnabled = false;
         this.Draw(true);
      }
      
      public function Draw(param1:Boolean = false) : void
      {
         var _loc4_:int = 0;
         var _loc5_:Matrix = null;
         var _loc6_:Number = NaN;
         var _loc7_:int = 0;
         var _loc2_:int = this.ground.nbSections * this.ground.sectionWidth;
         var _loc3_:Boolean = false;
         if(this.currX - this.ground.cameraX >= _loc2_ - this.w)
         {
            this.currX -= _loc2_;
            _loc3_ = true;
         }
         if(this.currX - this.ground.cameraX < -this.w)
         {
            this.currX += _loc2_;
            _loc3_ = true;
         }
         if(_loc3_ || param1)
         {
            _loc5_ = new Matrix();
            _loc6_ = (GlobalVariables.world.GetGroundElevation(this.currX) - GlobalVariables.world.GetGroundElevation(this.currX + this.w)) / this.w;
            _loc4_ = this.currX % 1024;
            if(_loc4_ < 0)
            {
               _loc4_ += 1024;
            }
            _loc7_ = Math.floor(_loc4_ / 32);
            this.bitmap.bitmapData = AnimationDictionary.getInstance().getGroundSlice(_loc7_);
            _loc5_.b = _loc6_;
            this.transform.matrix = _loc5_;
            x = this.currX;
            y = -GlobalVariables.world.GetGroundElevation(this.currX) - 30;
         }
      }
      
      public function Destroy() : void
      {
         removeChild(this.bitmap);
         this.bitmap = null;
         this.bitmapData = null;
         this.ground = null;
      }
   }
}

