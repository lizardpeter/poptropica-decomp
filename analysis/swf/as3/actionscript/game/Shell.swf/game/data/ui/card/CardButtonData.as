package game.data.ui.card
{
   import ash.core.Entity;
   import game.data.ConditionalData;
   import game.data.ui.ButtonData;
   import game.util.DataUtils;
   
   public class CardButtonData extends ButtonData
   {
      
      public var index:int = 0;
      
      public var disabled:Boolean = false;
      
      public var actions:Vector.<CardAction>;
      
      public var conditional:ConditionalData;
      
      public var y:Number;
      
      public var hide:Boolean = false;
      
      public var entity:Entity;
      
      public function CardButtonData(param1:XML = null)
      {
         super(param1);
      }
      
      override protected function parseXML(param1:XML) : void
      {
         var _loc2_:XMLList = null;
         var _loc3_:uint = 0;
         super.parseXML(param1);
         if(!actions)
         {
            actions = new Vector.<CardAction>();
         }
         this.disabled = DataUtils.getBoolean(param1.attribute("disabled"));
         if(param1.hasOwnProperty("index"))
         {
            this.index = DataUtils.getNumber(param1.index);
         }
         if(param1.hasOwnProperty("actions"))
         {
            _loc2_ = param1.actions.action;
            if(_loc2_)
            {
               _loc3_ = 0;
               while(_loc3_ < _loc2_.length())
               {
                  actions.push(new CardAction(_loc2_[_loc3_]));
                  _loc3_++;
               }
            }
         }
         if(param1.hasOwnProperty("y"))
         {
            y = DataUtils.getNumber(param1.y);
         }
         if(param1.hasOwnProperty("conditional"))
         {
            conditional = new ConditionalData(XML(param1.conditional));
         }
      }
   }
}

