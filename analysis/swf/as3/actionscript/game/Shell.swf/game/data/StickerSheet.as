package game.data
{
   import game.util.DataUtils;
   
   public class StickerSheet
   {
      
      public var stickers:Vector.<StickerAssetData>;
      
      public var title:String;
      
      public var columns:uint;
      
      public function StickerSheet(xml:XML = null)
      {
         super();
         title = "";
         columns = 1;
         parse(xml);
      }
      
      public function parse(xml:XML) : void
      {
         var i:int = 0;
         stickers = new Vector.<StickerAssetData>();
         if(xml == null)
         {
            return;
         }
         if(xml.hasOwnProperty("@title"))
         {
            title = DataUtils.getString(xml.attribute("title")[0]);
         }
         if(xml.hasOwnProperty("@columns"))
         {
            columns = DataUtils.getUint(xml.attribute("columns")[0]);
         }
         for(i = 0; i < xml.children().length(); )
         {
            stickers.push(new StickerAssetData(xml.children()[i]));
            i++;
         }
      }
      
      public function getStickerById(id:String) : StickerAssetData
      {
         var i:int = 0;
         for(i = 0; i < stickers.length; )
         {
            if(stickers[i].id == id)
            {
               return stickers[i];
            }
            i++;
         }
         return null;
      }
      
      public function destroy() : void
      {
         while(stickers.length > 0)
         {
            stickers.pop().destroy();
         }
         stickers = null;
         title = null;
      }
   }
}

