package game.scenes.hub.cardRoom.cardGame
{
   public class CardLayoutData
   {
      
      public var cardGroups:Vector.<CardGroupData>;
      
      public var groupNumber:int = 0;
      
      public function CardLayoutData(xml:XML)
      {
         super();
         cardGroups = new Vector.<CardGroupData>();
         parse(xml);
      }
      
      public function parse(xml:XML) : void
      {
         var i:int = 0;
         if(xml == null)
         {
            return;
         }
         var list:XMLList = xml.children();
         for(i = 0; i < list.length(); )
         {
            cardGroups.push(new CardGroupData(list[i]));
            i++;
         }
      }
   }
}

