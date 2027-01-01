package net.Louissi.Frey.screens
{
   import flash.utils.ByteArray;
   import mx.core.MovieClipLoaderAsset;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol4")]
   public class Preloader_PRELOADER_SWF extends MovieClipLoaderAsset
   {
      
      private static var bytes:ByteArray = null;
      
      public var dataClass:Class = Preloader_PRELOADER_SWF_dataClass;
      
      public function Preloader_PRELOADER_SWF()
      {
         super();
         initialWidth = 16000 / 20;
         initialHeight = 9200 / 20;
      }
      
      override public function get movieClipData() : ByteArray
      {
         if(bytes == null)
         {
            bytes = ByteArray(new this.dataClass());
         }
         return bytes;
      }
   }
}

