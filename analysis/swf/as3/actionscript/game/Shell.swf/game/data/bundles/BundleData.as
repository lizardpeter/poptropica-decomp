package game.data.bundles
{
   import flash.display.DisplayObjectContainer;
   import game.components.ui.CardItem;
   import game.data.display.AssetData;
   import game.data.ui.card.CardSet;
   import game.util.DataUtils;
   
   public class BundleData
   {
      
      private var _id:String = "";
      
      private var _free:Boolean;
      
      public var title:String = "Bundle Title";
      
      public var index:int;
      
      public var cardSets:Vector.<CardSet>;
      
      public var cardSetActive:CardSet;
      
      public var cards:Vector.<CardItem>;
      
      public var bundleNum:int = 0;
      
      public var assetsData:Vector.<AssetData> = new Vector.<AssetData>();
      
      public var isLoading:Boolean = false;
      
      public var clip:DisplayObjectContainer;
      
      public function BundleData()
      {
         super();
         cardSets = new Vector.<CardSet>();
      }
      
      public function get id() : String
      {
         return _id;
      }
      
      public function get free() : Boolean
      {
         return _free;
      }
      
      public function clearAssets() : void
      {
         clip = null;
         isLoading = false;
      }
      
      public function destroy() : void
      {
         var _loc1_:int = 0;
         if(cards && cards.length > 0)
         {
            _loc1_ = 0;
            while(_loc1_ < cards.length)
            {
               cards[_loc1_].manualDestroy();
               _loc1_++;
            }
         }
         cards = null;
      }
      
      public function numCards() : int
      {
         if(cards)
         {
            return cards.length;
         }
         return 0;
      }
      
      public function applyDLCData(param1:BundleDLCData) : void
      {
         _id = param1.id;
         _free = param1.free;
      }
      
      public function parse(param1:XML) : void
      {
         var _loc2_:XMLList = null;
         var _loc4_:XML = null;
         var _loc3_:XMLList = null;
         var _loc6_:CardSet = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:uint = 0;
         var _loc9_:XMLList = null;
         if(param1.hasOwnProperty("id"))
         {
            this.title = DataUtils.getString(param1.id);
         }
         if(param1.hasOwnProperty("name"))
         {
            this.title = DataUtils.getString(param1.name);
         }
         if(param1.hasOwnProperty("cardSets"))
         {
            if(param1.cardSets.hasOwnProperty("cardSet"))
            {
               _loc2_ = param1.cardSets.elements("cardSet") as XMLList;
               _loc7_ = 0;
               while(_loc7_ < _loc2_.length())
               {
                  _loc4_ = _loc2_[_loc7_] as XML;
                  if(_loc4_.hasOwnProperty("card"))
                  {
                     _loc6_ = new CardSet(DataUtils.getString(_loc4_.attribute("id")));
                     _loc3_ = _loc4_.elements("card") as XMLList;
                     _loc8_ = 0;
                     while(_loc8_ < _loc3_.length())
                     {
                        _loc6_.add(DataUtils.getString(_loc3_[_loc8_]));
                        _loc8_++;
                     }
                     this.cardSets.push(_loc6_);
                  }
                  _loc7_++;
               }
            }
         }
         if(param1.hasOwnProperty("bundleNum"))
         {
            this.bundleNum = DataUtils.getNumber(param1.bundleNum);
         }
         if(param1.hasOwnProperty("assets"))
         {
            _loc9_ = param1.assets.asset;
            if(_loc9_)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc9_.length())
               {
                  assetsData.push(new AssetData(_loc9_[_loc5_]));
                  _loc5_++;
               }
            }
         }
      }
   }
}

