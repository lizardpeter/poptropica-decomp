package game.scenes.hub.town.wheelPopup
{
   import flash.utils.Dictionary;
   import game.util.DataUtils;
   import game.util.GeomUtils;
   
   public class PrizeWheelData
   {
      
      public var asset:String;
      
      public var prizes:Vector.<PrizeData>;
      
      public var inventory:Dictionary;
      
      public function PrizeWheelData(xml:XML = null)
      {
         super();
         prizes = new Vector.<PrizeData>();
         inventory = new Dictionary();
         parse(xml);
      }
      
      private function parse(xml:XML) : void
      {
         var childXml:XML = null;
         var list:XMLList = null;
         var i:int = 0;
         var prizeInvetory:PrizeInventoryData = null;
         if(xml == null)
         {
            return;
         }
         if(xml.hasOwnProperty("asset"))
         {
            asset = DataUtils.getString(xml.child("asset")[0]);
         }
         if(xml.hasOwnProperty("prizes"))
         {
            childXml = xml.child("prizes")[0];
            list = childXml.children();
            for(i = 0; i < list.length(); )
            {
               prizes.push(new PrizeData(list[i]));
               i++;
            }
         }
         if(xml.hasOwnProperty("inventory"))
         {
            childXml = xml.child("inventory")[0];
            list = childXml.children();
            for(i = 0; i < list.length(); )
            {
               prizeInvetory = new PrizeInventoryData(list[i]);
               inventory[prizeInvetory.id] = prizeInvetory;
               i++;
            }
         }
      }
      
      public function getRandomPrizeFromInventory(id:String) : PrizeData
      {
         var index:int = 0;
         var typeInventory:PrizeInventoryData = inventory[id];
         if(typeInventory)
         {
            if(typeInventory.prizes.length == 0)
            {
               return null;
            }
            index = GeomUtils.randomInt(0,typeInventory.prizes.length - 1);
            return typeInventory.prizes[index];
         }
         return null;
      }
   }
}

