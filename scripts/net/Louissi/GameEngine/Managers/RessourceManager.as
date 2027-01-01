package net.louissi.GameEngine.Managers
{
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import net.louissi.GameEngine.Utils.ArrayUtil;
   
   public final class RessourceManager
   {
      
      public static const RESSOURCE_SWF:int = 0;
      
      public static const RESSOURCE_XML:int = 1;
      
      private static var _instance:RessourceManager = new RessourceManager();
      
      private const POS_TYPE:int = 0;
      
      private const POS_BYTE:int = 1;
      
      private const POS_URL:int = 2;
      
      private const POS_HANDLER:int = 3;
      
      public var isLoadingEmbedded:Boolean = true;
      
      private var _force:Boolean = false;
      
      private var queue:Array;
      
      private var loaders:Array;
      
      public function RessourceManager()
      {
         super();
         if(_instance)
         {
            throw new Error("Singleton can only be accessed through Singleton.getInstance()");
         }
         this.queue = [];
         this.loaders = [];
      }
      
      public static function getInstance() : RessourceManager
      {
         return _instance;
      }
      
      public function loadSWF(param1:Class, param2:String, param3:Function) : void
      {
         var _loc4_:MovieClip = null;
         var _loc5_:Loader = null;
         if(Boolean(param1) || param2 != "")
         {
            if(!this._force)
            {
               this.queue.push([RESSOURCE_SWF,param1,param2,param3]);
            }
            if(this.queue.length == 1 || this._force)
            {
               this._force = false;
               if(Boolean(this.isLoadingEmbedded) && Boolean(param1) || param2 == "")
               {
                  _loc4_ = new param1();
                  _loc5_ = _loc4_.getChildAt(0) as Loader;
               }
               else
               {
                  _loc5_ = new Loader();
                  _loc5_.load(new URLRequest(param2));
               }
               _loc5_.contentLoaderInfo.addEventListener(Event.COMPLETE,this.SWFCompleteHandler);
               this.loaders.push(_loc5_);
            }
         }
         else
         {
            param3(null);
         }
      }
      
      public function loadXML(param1:Class, param2:String, param3:Function) : void
      {
         var _loc4_:URLLoader = null;
         if(Boolean(param1) || param2 != "")
         {
            if(Boolean(this.isLoadingEmbedded) && Boolean(param1) || param2 == "")
            {
               param3(new XML(param1.data));
            }
            else
            {
               if(!this._force)
               {
                  this.queue.push([RESSOURCE_XML,param1,param2,param3]);
               }
               if((this.queue.length == 1 || this._force) && param2 != "")
               {
                  this._force = false;
                  _loc4_ = new URLLoader(new URLRequest(param2));
                  _loc4_.addEventListener(Event.COMPLETE,this.XMLCompleteHandler);
                  this.loaders.push(_loc4_);
               }
            }
         }
         else
         {
            param3(null);
         }
      }
      
      private function checkNextItem() : void
      {
         this.queue.shift();
         if(this.queue.length != 0)
         {
            this._force = true;
            this.loadRessource(this.queue[0]);
         }
      }
      
      private function loadRessource(param1:Array) : void
      {
         switch(param1[this.POS_TYPE])
         {
            case RESSOURCE_SWF:
               this.loadSWF(param1[this.POS_BYTE],param1[this.POS_URL],param1[this.POS_HANDLER]);
               break;
            case RESSOURCE_XML:
               this.loadXML(param1[this.POS_BYTE],param1[this.POS_URL],param1[this.POS_HANDLER]);
               break;
            default:
               throw new Error("Invalid ressource type");
         }
      }
      
      private function SWFCompleteHandler(param1:Event) : void
      {
         var _loc2_:LoaderInfo = null;
         var _loc3_:MovieClip = null;
         _loc2_ = param1.currentTarget as LoaderInfo;
         _loc3_ = _loc2_.content as MovieClip;
         this.queue[0][this.POS_HANDLER](_loc3_);
         _loc2_.removeEventListener(Event.COMPLETE,this.SWFCompleteHandler);
         ArrayUtil.removeElement(this.loaders,_loc2_.loader);
         this.checkNextItem();
      }
      
      private function XMLCompleteHandler(param1:Event) : void
      {
         var _loc2_:URLLoader = null;
         _loc2_ = param1.currentTarget as URLLoader;
         this.queue[0][this.POS_HANDLER](new XML(_loc2_.data));
         _loc2_.removeEventListener(Event.COMPLETE,this.XMLCompleteHandler);
         ArrayUtil.removeElement(this.loaders,_loc2_);
         this.checkNextItem();
      }
   }
}

