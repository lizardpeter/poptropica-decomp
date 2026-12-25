package game.scenes.hub.cardRoom.cardGame
{
   public class CardGroupData
   {
      
      public var cards:Array;
      
      public var title:String;
      
      public function CardGroupData(xml:XML)
      {
         super();
         cards = [];
         parse(xml);
      }
      
      public function parse(xml:XML) : void
      {
         var i:int = 0;
         if(xml == null)
         {
            return;
         }
         if(xml.hasOwnProperty("@title"))
         {
            title = xml.attribute("title")[0];
         }
         var list:XMLList = xml.children();
         for(i = 0; i < list.length(); )
         {
            cards.push(list[i]);
            i++;
         }
      }
   }
}

