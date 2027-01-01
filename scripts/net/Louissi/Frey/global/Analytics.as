package net.Louissi.Frey.global
{
   import com.google.analytics.AnalyticsTracker;
   import com.google.analytics.GATracker;
   import flash.display.DisplayObjectContainer;
   import flash.display.Stage;
   
   public class Analytics
   {
      
      private static var _tracker:AnalyticsTracker;
      
      private static var _gameName:String;
      
      public function Analytics()
      {
         super();
      }
      
      public static function init(param1:DisplayObjectContainer, param2:String) : void
      {
         var root:DisplayObjectContainer = param1;
         var gameName:String = param2;
         if(_tracker)
         {
            return;
         }
         try
         {
            _tracker = new GATracker(root,"UA-199325-7");
            _gameName = gameName;
         }
         catch(e:Error)
         {
            trace("Analytics failed to initalize.\n",e);
         }
      }
      
      public static function trackPlay() : void
      {
         send("play");
      }
      
      public static function trackLevelComplete(param1:*) : void
      {
         send("level/" + String(param1));
      }
      
      public static function trackGameComplete() : void
      {
         send("complete");
      }
      
      public static function trackDomain(param1:Stage) : void
      {
         var _loc2_:String = getDomain(param1);
         if(_loc2_ == "")
         {
            return;
         }
         send("domain/" + _loc2_);
      }
      
      public static function trackDomainLockTriggered(param1:Stage) : void
      {
         var _loc2_:String = getDomain(param1);
         if(_loc2_ == "")
         {
            return;
         }
         send("security/DomainLock/" + _loc2_);
      }
      
      public static function getDomain(param1:Stage) : String
      {
         var _loc2_:String = param1.loaderInfo.url;
         var _loc3_:int = _loc2_.indexOf(":/") + 3;
         var _loc4_:int = _loc2_.indexOf("/",_loc3_);
         var _loc5_:String = _loc2_.substring(_loc3_,_loc4_);
         var _loc6_:int = _loc5_.lastIndexOf(".") - 1;
         var _loc7_:int = _loc5_.lastIndexOf(".",_loc6_) + 1;
         return _loc5_.substring(_loc7_,_loc5_.length);
      }
      
      public static function send(param1:String = "") : void
      {
         var page:String = param1;
         if(!_tracker)
         {
            return;
         }
         try
         {
            _tracker.trackPageview("/game/" + _gameName + "/" + page);
         }
         catch(e:Error)
         {
            trace("Analytics failed to track view.\n",e);
         }
      }
      
      public static function sendEvent(param1:String, param2:String = null, param3:Number = NaN) : void
      {
         var action:String = param1;
         var label:String = param2;
         var value:Number = param3;
         if(!_tracker)
         {
            return;
         }
         try
         {
            _tracker.trackEvent(_gameName,action,label,value);
         }
         catch(e:Error)
         {
            trace("Analytics failed to track event.\n",e);
         }
      }
   }
}

