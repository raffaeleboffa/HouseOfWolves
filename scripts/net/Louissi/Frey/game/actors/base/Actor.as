package net.Louissi.Frey.game.actors.base
{
   import flash.display.Sprite;
   import net.Louissi.Frey.game.actors.ActorType;
   import net.Louissi.Frey.game.level.WorldSection;
   import net.Louissi.Frey.global.GlobalVariables;
   import net.Louissi.Frey.screens.GameScreen;
   import net.louissi.GameEngine.Animations.BitmapAnimation;
   import net.louissi.GameEngine.Global.GlobalVars;
   
   public class Actor
   {
      
      public var display:Sprite;
      
      public var alive:Boolean;
      
      public var game:GameScreen;
      
      public var xPos:Number;
      
      public var yPos:Number;
      
      public var zPos:Number;
      
      public var type:int;
      
      public var id:int;
      
      public var animation:BitmapAnimation;
      
      public var depth:Number;
      
      public var onStage:Boolean;
      
      public var displayX:int;
      
      public var displayY:int;
      
      public var marked:Boolean;
      
      public var fov_hidden:Boolean;
      
      public function Actor(param1:int, param2:GameScreen)
      {
         super();
         this.alive = true;
         this.id = -1;
         this.game = param2;
         this.type = param1;
         this.depth = 0;
         this.xPos = 0;
         this.yPos = 0;
         this.zPos = 0;
         this.displayX = 0;
         this.displayY = 0;
         this.onStage = false;
         this.marked = false;
         this.fov_hidden = true;
      }
      
      public function CheckVisible() : void
      {
         var _loc4_:WorldSection = null;
         var _loc1_:int = this.xPos - this.game.cameraX;
         this.fov_hidden = false;
         var _loc2_:int = Math.floor(this.xPos / this.game.world.sectionWidth);
         var _loc3_:int = this.game.world.sectorIdsList.indexOf(_loc2_);
         if(_loc3_ == -1)
         {
            this.fov_hidden = true;
         }
         else
         {
            _loc4_ = this.game.world.sectors[_loc3_];
            if(!_loc4_.explored && this.type == ActorType.RESSOURCE)
            {
               this.fov_hidden = true;
            }
            if(!_loc4_.viewed && (this.type == ActorType.UNIT || this.type == ActorType.BUILDING))
            {
               this.fov_hidden = true;
            }
         }
         if(_loc1_ > -50 && _loc1_ < GlobalVars.stageWidth + 50 && !this.fov_hidden)
         {
            if(!this.onStage)
            {
               this.AddToStage();
            }
         }
         else if(this.onStage)
         {
            this.RemoveFromStage();
         }
         if(this.onStage)
         {
            this.UpdateDepth();
         }
      }
      
      public function AssignId(param1:int) : void
      {
         this.id = param1;
      }
      
      public function AddToStage() : void
      {
         this.UpdateDepth();
         this.game.AddToStage(this);
         this.onStage = true;
      }
      
      public function RemoveFromStage() : void
      {
         this.game.RemoveFromStage(this);
         this.onStage = false;
      }
      
      public function UpdateDepth() : void
      {
         this.depth = this.xPos / 1000 + this.zPos * 10000000000;
      }
      
      public function UpdateDisplay() : void
      {
         this.CheckVisible();
         if(this.onStage)
         {
            this.displayX = Math.round(this.xPos);
            this.displayY = Math.round(-(GlobalVariables.world.GetGroundElevation(this.xPos) - this.zPos / 1.5 + this.yPos));
            this.display.x = this.displayX;
            this.display.y = this.displayY;
         }
      }
   }
}

