package net.Louissi.Frey.global
{
   import flash.utils.ByteArray;
   import mx.core.MovieClipLoaderAsset;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol4")]
   public class Ressources_GAMESCREEN_SWF extends MovieClipLoaderAsset
   {
      
      private static var bytes:ByteArray = null;
      
      public var dataClass:Class = Ressources_GAMESCREEN_SWF_dataClass;
      
      public function Ressources_GAMESCREEN_SWF()
      {
         super();
         initialWidth = 15000 / 20;
         initialHeight = 6800 / 20;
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

