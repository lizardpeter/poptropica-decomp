package game.scenes.con2.shared.cardGame.systems.CardSlotSystem
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.display.DisplayObject;
   import flash.text.TextField;
   
   public class CardSlot extends Component
   {
      
      public var card:Entity;
      
      public var highLight:Boolean;
      
      public var display:DisplayObject;
      
      public var text:TextField;
      
      public var highLightValue:Number;
      
      public var highLightSpeed:Number;
      
      public var maxHihgLight:Number;
      
      public function CardSlot(display:DisplayObject = null, highLightSpeed:Number = 1, maxHighLight:Number = 1)
      {
         super();
         highLightValue = 0;
         highLight = false;
         this.highLightSpeed = highLightSpeed;
         this.display = display;
         this.maxHihgLight = maxHighLight;
      }
      
      public static function canSwapCards(from:CardSlot, to:CardSlot, fromCanBeEmpty:Boolean = false) : Boolean
      {
         if(!from.isEmpty || fromCanBeEmpty)
         {
            return true;
         }
         return false;
      }
      
      public static function swapCards(from:CardSlot, to:CardSlot) : void
      {
         var card:Entity = to.card;
         to.card = from.card;
         from.card = card;
      }
      
      public function get isEmpty() : Boolean
      {
         return card == null;
      }
   }
}

