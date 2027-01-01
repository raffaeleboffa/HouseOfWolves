package net.Louissi.Frey.game.actors
{
   import flash.display.Sprite;
   import net.Louissi.Frey.game.actors.base.Actor;
   import net.Louissi.Frey.game.actors.base.IActor;
   import net.Louissi.Frey.global.AnimationDictionary;
   import net.Louissi.Frey.global.GlobalVariables;
   import net.Louissi.Frey.screens.GameScreen;
   import net.louissi.GameEngine.Animations.BitmapAnimation;
   
   public class BuildingPrompt extends Actor implements IActor
   {
      
      public var buildingType:int;
      
      private var woodMax:int;
      
      private var masker:Sprite;
      
      private var house:Sprite;
      
      public var canBuild:Boolean;
      
      private var size:Number;
      
      private var canAfford:Boolean;
      
      public function BuildingPrompt(param1:GameScreen, param2:int)
      {
         super(ActorType.BUILDING_PROMPT,param1);
         this.buildingType = param2;
         animation = new BitmapAnimation(AnimationDictionary.getInstance().getBuildingAnimation(param2 + 1));
         this.canBuild = false;
         this.house = new Sprite();
         this.house.addChild(animation.bitmap);
         display = new Sprite();
         this.size = GlobalVariables.stats_buildings[param2][3];
         display.addChild(this.house);
         animation.setFrame(0);
         zPos = -Math.random();
         AddToStage();
      }
      
      public function Render(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         if(onStage)
         {
            _loc2_ = Math.atan2(game.world.GetGroundElevation(xPos - 30) - game.world.GetGroundElevation(xPos + 30),60) * (180 / Math.PI);
            this.canBuild = false;
            if(Math.ceil(Math.abs(_loc2_)) < 20)
            {
               this.canBuild = true;
            }
            if(this.hitOtherBuildings())
            {
               this.canBuild = false;
            }
            this.canAfford = game.CanAfforBuilding(this.buildingType);
            if(this.canBuild && this.canAfford)
            {
               animation.setFrame(1);
            }
            else if(this.canAfford)
            {
               animation.setFrame(0);
            }
            else
            {
               animation.setFrame(2);
            }
            UpdateDisplay();
         }
      }
      
      private function hitOtherBuildings() : Boolean
      {
         var _loc1_:Number = NaN;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < game.actorsBuildings.length)
         {
            _loc1_ = Math.abs(xPos - game.actorsBuildings[_loc2_].xPos) - (this.size + game.actorsBuildings[_loc2_].size);
            if(_loc1_ <= 0)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function Unload() : void
      {
         alive = false;
      }
      
      public function Destroy() : void
      {
         this.house.removeChild(animation.bitmap);
         display.removeChild(this.house);
         this.house = null;
         animation.destroy();
         animation = null;
         display = null;
      }
   }
}

