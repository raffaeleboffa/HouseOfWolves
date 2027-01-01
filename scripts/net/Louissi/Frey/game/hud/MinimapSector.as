package net.Louissi.Frey.game.hud
{
   import flash.display.Sprite;
   import net.Louissi.Frey.dataType.StatType;
   import net.Louissi.Frey.game.level.WorldSection;
   import net.Louissi.Frey.global.GlobalVariables;
   import net.Louissi.Frey.screens.GameScreen;
   
   public class MinimapSector extends Sprite
   {
      
      private var game:GameScreen;
      
      private var hud:Hud;
      
      private var sector:WorldSection;
      
      private var minX:Number;
      
      private var minXr:Number;
      
      private var maxX:Number;
      
      private var maxXr:Number;
      
      private var midX:Number;
      
      private var midXr:Number;
      
      private var ratio:Number;
      
      private var w:Number;
      
      private var wr:Number;
      
      public function MinimapSector(param1:GameScreen, param2:WorldSection)
      {
         super();
         this.sector = param2;
         this.game = param1;
         this.mouseChildren = false;
         this.mouseEnabled = false;
         this.ratio = param1.world.minimapRatio;
         this.w = param1.world.sectionWidth * this.ratio;
         this.wr = param1.world.sectionWidth;
         this.minX = param2.id * this.w;
         this.minXr = param2.id * param1.world.sectionWidth;
         this.midX = this.minX + this.w / 2;
         this.midXr = this.minXr + param1.world.sectionWidth / 2;
         this.maxX = param2.id * this.w + this.w + 1;
         this.maxXr = param2.id * param1.world.sectionWidth + param1.world.sectionWidth;
         cacheAsBitmap = true;
         param1.hud.visual.minimap.sectors.addChild(this);
         this.Udpate();
      }
      
      public function Udpate() : void
      {
         this.graphics.clear();
         if(this.sector.id < 0)
         {
            if(Math.abs(this.sector.id) > GlobalVariables.gameProfile.Read_Stat(StatType.SWITCH_LIMIT_LEFT))
            {
               return;
            }
         }
         if(this.sector.id > 0)
         {
            if(this.sector.id > GlobalVariables.gameProfile.Read_Stat(StatType.SWITCH_LIMIT_RIGHT))
            {
               return;
            }
         }
         var _loc1_:int = 3;
         var _loc2_:int = 7;
         var _loc3_:int = 20;
         this.graphics.beginFill(7452896,1);
         this.graphics.drawRect(this.minX,0,this.maxX - this.minX,-50);
         this.graphics.endFill();
         this.graphics.beginFill(9340277,1);
         this.graphics.moveTo(this.minX,-_loc1_ - this.game.world.GetGroundElevation(this.minXr) * this.ratio);
         this.graphics.lineTo(this.minX + this.w / 5,-_loc1_ - this.game.world.GetGroundElevation(this.minXr + this.wr / 5) * this.ratio);
         this.graphics.lineTo(this.minX + this.w / 5 * 2,-_loc1_ - this.game.world.GetGroundElevation(this.minXr + this.wr / 5 * 2) * this.ratio);
         this.graphics.lineTo(this.minX + this.w / 5 * 3,-_loc1_ - this.game.world.GetGroundElevation(this.minXr + this.wr / 5 * 3) * this.ratio);
         this.graphics.lineTo(this.minX + this.w / 5 * 4,-_loc1_ - this.game.world.GetGroundElevation(this.minXr + this.wr / 5 * 4) * this.ratio);
         this.graphics.lineTo(this.maxX,-_loc1_ - this.game.world.GetGroundElevation(this.maxXr) * this.ratio);
         this.graphics.lineStyle();
         this.graphics.lineTo(this.maxX,0);
         this.graphics.lineTo(this.minX,0);
         this.graphics.lineTo(this.minX,-_loc1_ - this.game.world.GetGroundElevation(this.minXr) * this.ratio);
         this.graphics.endFill();
         this.graphics.beginFill(8114749,1);
         this.graphics.moveTo(this.minX,-_loc1_ - this.game.world.GetGroundElevation(this.minXr) * this.ratio);
         this.graphics.lineTo(this.minX + this.w / 5,-_loc1_ - this.game.world.GetGroundElevation(this.minXr + this.wr / 5) * this.ratio);
         this.graphics.lineTo(this.minX + this.w / 5 * 2,-_loc1_ - this.game.world.GetGroundElevation(this.minXr + this.wr / 5 * 2) * this.ratio);
         this.graphics.lineTo(this.minX + this.w / 5 * 3,-_loc1_ - this.game.world.GetGroundElevation(this.minXr + this.wr / 5 * 3) * this.ratio);
         this.graphics.lineTo(this.minX + this.w / 5 * 4,-_loc1_ - this.game.world.GetGroundElevation(this.minXr + this.wr / 5 * 4) * this.ratio);
         this.graphics.lineTo(this.maxX,-_loc1_ - this.game.world.GetGroundElevation(this.maxXr) * this.ratio);
         this.graphics.lineTo(this.maxX,-_loc1_ + _loc2_ - this.game.world.GetGroundElevation(this.maxXr) * this.ratio);
         this.graphics.lineTo(this.minX + this.w / 5 * 4,-_loc1_ + _loc2_ - this.game.world.GetGroundElevation(this.minXr + this.wr / 5 * 4) * this.ratio);
         this.graphics.lineTo(this.minX + this.w / 5 * 3,-_loc1_ + _loc2_ - this.game.world.GetGroundElevation(this.minXr + this.wr / 5 * 3) * this.ratio);
         this.graphics.lineTo(this.minX + this.w / 5 * 2,-_loc1_ + _loc2_ - this.game.world.GetGroundElevation(this.minXr + this.wr / 5 * 2) * this.ratio);
         this.graphics.lineTo(this.minX + this.w / 5,-_loc1_ + _loc2_ - this.game.world.GetGroundElevation(this.minXr + this.wr / 5) * this.ratio);
         this.graphics.lineTo(this.minX,-_loc1_ + _loc2_ - this.game.world.GetGroundElevation(this.minXr) * this.ratio);
         this.graphics.endFill();
         if(!this.sector.explored || !this.sector.viewed)
         {
            if(!this.sector.explored)
            {
               this.graphics.beginFill(0,1);
            }
            else if(!this.sector.viewed)
            {
               this.graphics.beginFill(0,0.5);
            }
            this.graphics.drawRect(this.minX,0,this.maxX - this.minX,-50);
            this.graphics.endFill();
         }
      }
   }
}

