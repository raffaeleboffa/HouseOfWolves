package net.Louissi.Frey.global
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.geom.Matrix;
   import flash.utils.Dictionary;
   import net.louissi.GameEngine.Animations.BitmapDataAnimation;
   
   public class AnimationDictionary
   {
      
      private static var _instance:AnimationDictionary = new AnimationDictionary();
      
      private var loading_completeHandler:Function;
      
      private var loading_progressHandler:Function;
      
      private var animationDatas:Dictionary = new Dictionary();
      
      private var currentUnit:int = 0;
      
      private var currentRessource:int = 0;
      
      private var currentProjectile:int = 0;
      
      private var currentBuilding:int = 0;
      
      private var currentFx:int = 0;
      
      private var currentGround:int = 0;
      
      private var loading:Boolean = false;
      
      private var loading_units:Boolean = false;
      
      private var loading_ressources:Boolean = false;
      
      private var loading_projectiles:Boolean = false;
      
      private var loading_fx:Boolean = false;
      
      private var loading_buildings:Boolean = false;
      
      private var loading_ground:Boolean = false;
      
      private var nb_units:int = 27;
      
      private var nb_ressources:int = 9;
      
      private var nb_fx:int = 21;
      
      private var nb_projectiles:int = 4;
      
      private var nb_buildings:int = 16;
      
      private var scale:Number = 1;
      
      private var groundArray:Array;
      
      private var sliceW:Number = 32;
      
      private var sliceH:Number = 256;
      
      private var groundW:Number = 1024;
      
      private var groundSlices:int = this.groundW / this.sliceW;
      
      public function AnimationDictionary()
      {
         super();
         if(_instance)
         {
            throw new Error("Singleton can only be accessed through Singleton.getInstance()");
         }
         this.groundArray = new Array(this.groundSlices);
      }
      
      public static function getInstance() : AnimationDictionary
      {
         return _instance;
      }
      
      public function Render() : void
      {
         if(this.loading)
         {
            if(this.loading_units)
            {
               if(this.currentUnit >= this.nb_units)
               {
                  this.loading_units = false;
                  this.loading_buildings = true;
               }
               else
               {
                  ++this.currentUnit;
                  this.addUnit(this.currentUnit);
                  this.sendProgress();
               }
            }
            else if(this.loading_buildings)
            {
               if(this.currentBuilding >= this.nb_buildings)
               {
                  this.loading_buildings = false;
                  this.loading_projectiles = true;
               }
               else
               {
                  ++this.currentBuilding;
                  this.addBuilding(this.currentBuilding);
                  this.sendProgress();
               }
            }
            else if(this.loading_projectiles)
            {
               if(this.currentProjectile >= this.nb_projectiles)
               {
                  this.loading_projectiles = false;
                  this.loading_fx = true;
               }
               else
               {
                  ++this.currentProjectile;
                  this.addProjectile(this.currentProjectile);
                  this.sendProgress();
               }
            }
            else if(this.loading_fx)
            {
               if(this.currentFx >= this.nb_fx)
               {
                  this.loading_fx = false;
                  this.loading_ressources = true;
               }
               else
               {
                  ++this.currentFx;
                  this.addFx(this.currentFx);
                  this.sendProgress();
               }
            }
            else if(this.loading_ressources)
            {
               if(this.currentRessource >= this.nb_ressources)
               {
                  this.loading_ressources = false;
                  this.loading_ground = true;
               }
               else
               {
                  ++this.currentRessource;
                  this.addRessource(this.currentRessource);
                  this.sendProgress();
               }
            }
            else if(this.loading_ground)
            {
               if(this.currentGround >= this.groundSlices)
               {
                  this.loading_ground = false;
                  this.loading = false;
                  this.sendComplete();
               }
               else
               {
                  this.drawGround(this.currentGround);
                  ++this.currentGround;
                  this.sendProgress();
               }
            }
         }
      }
      
      public function CacheAnimations(param1:Function = null, param2:Function = null) : void
      {
         trace("CACHE ANIMS");
         this.currentUnit = 0;
         this.currentRessource = 0;
         this.currentGround = 0;
         this.currentBuilding = 0;
         this.currentFx = 0;
         this.loading = true;
         this.loading_units = true;
         if(param1 != null)
         {
            this.loading_progressHandler = param1;
         }
         if(param2 != null)
         {
            this.loading_completeHandler = param2;
         }
      }
      
      public function getUnitAnimation(param1:int) : BitmapDataAnimation
      {
         return this.animationDatas["unit" + param1];
      }
      
      public function getFxAnimation(param1:int) : BitmapDataAnimation
      {
         return this.animationDatas["fx" + param1];
      }
      
      public function getRessourceAnimation(param1:int) : BitmapDataAnimation
      {
         return this.animationDatas["ressource" + param1];
      }
      
      public function getProjectileAnimation(param1:int) : BitmapDataAnimation
      {
         return this.animationDatas["projectile" + param1];
      }
      
      public function getBuildingAnimation(param1:int) : BitmapDataAnimation
      {
         return this.animationDatas["building" + param1];
      }
      
      public function getGroundSlice(param1:int) : BitmapData
      {
         return this.groundArray[param1];
      }
      
      private function addUnit(param1:int) : void
      {
         var _loc2_:MovieClip = GlobalVariables.assets_sprites;
         var _loc3_:MovieClip = new (_loc2_.loaderInfo.applicationDomain.getDefinition("unit" + param1))() as MovieClip;
         var _loc4_:BitmapDataAnimation = new BitmapDataAnimation(_loc3_,30,null,this.scale);
         this.animationDatas["unit" + param1] = _loc4_;
         trace("[ANIM DICTIONARY] unit" + param1 + " added to librairy");
      }
      
      private function drawGround(param1:int) : void
      {
         var _loc3_:Bitmap = null;
         var _loc2_:MovieClip = new (GlobalVariables.assets_sprites.loaderInfo.applicationDomain.getDefinition("ground"))() as MovieClip;
         var _loc4_:BitmapData = new BitmapData(this.sliceW,this.sliceH,true,0);
         var _loc5_:Matrix = new Matrix();
         _loc5_.translate(-param1 * this.sliceW,0);
         _loc4_.draw(_loc2_,_loc5_);
         this.groundArray[param1] = _loc4_;
         trace("[ANIM DICTIONARY] ground slice " + param1 + " added to librairy");
      }
      
      private function addRessource(param1:int) : void
      {
         var _loc2_:MovieClip = GlobalVariables.assets_sprites;
         var _loc3_:MovieClip = new (_loc2_.loaderInfo.applicationDomain.getDefinition("ressource" + param1))() as MovieClip;
         var _loc4_:BitmapDataAnimation = new BitmapDataAnimation(_loc3_,30,null,this.scale);
         this.animationDatas["ressource" + param1] = _loc4_;
         trace("[ANIM DICTIONARY] ressource" + param1 + " added to librairy");
      }
      
      private function addBuilding(param1:int) : void
      {
         var _loc2_:MovieClip = GlobalVariables.assets_sprites;
         var _loc3_:MovieClip = new (_loc2_.loaderInfo.applicationDomain.getDefinition("building" + param1))() as MovieClip;
         var _loc4_:BitmapDataAnimation = new BitmapDataAnimation(_loc3_,30,null,this.scale);
         this.animationDatas["building" + param1] = _loc4_;
         trace("[ANIM DICTIONARY] building" + param1 + " added to librairy");
      }
      
      private function addProjectile(param1:int) : void
      {
         var _loc2_:MovieClip = GlobalVariables.assets_sprites;
         var _loc3_:MovieClip = new (_loc2_.loaderInfo.applicationDomain.getDefinition("projectile" + param1))() as MovieClip;
         var _loc4_:BitmapDataAnimation = new BitmapDataAnimation(_loc3_,30,null,this.scale);
         this.animationDatas["projectile" + param1] = _loc4_;
         trace("[ANIM DICTIONARY] projectile" + param1 + " added to librairy");
      }
      
      private function addFx(param1:int) : void
      {
         var _loc2_:MovieClip = GlobalVariables.assets_sprites;
         var _loc3_:MovieClip = new (_loc2_.loaderInfo.applicationDomain.getDefinition("fx" + param1))() as MovieClip;
         var _loc4_:BitmapDataAnimation = new BitmapDataAnimation(_loc3_,30,null,this.scale);
         this.animationDatas["fx" + param1] = _loc4_;
         trace("[ANIM DICTIONARY] fx" + param1 + " added to librairy");
      }
      
      private function sendProgress() : void
      {
         if(this.loading_progressHandler != null)
         {
            this.loading_progressHandler((this.currentUnit + this.currentRessource + this.currentBuilding + this.currentProjectile + this.currentFx + this.currentGround) / (this.nb_units + this.nb_ressources + this.nb_buildings + this.nb_projectiles + this.nb_fx + this.groundSlices));
         }
      }
      
      private function sendComplete() : void
      {
         if(this.loading_completeHandler != null)
         {
            this.loading_completeHandler();
         }
      }
   }
}

