package game.data.ui.card
{
   import game.data.ui.ButtonData;
   import game.util.DataUtils;
   
   public class CardRadioButtonData extends ButtonData
   {
      
      public var color:int;
      
      public var xPos:Number;
      
      public var yPos:Number;
      
      public var alpha:Number;
      
      public function CardRadioButtonData(param1:XML = null)
      {
         super(param1);
         this.xPos = xPos;
         this.yPos = yPos;
      }
      
      override protected function parseXML(param1:XML) : void
      {
         var _loc2_:String = null;
         super.parseXML(param1);
         if(param1.hasOwnProperty("color"))
         {
            this.color = DataUtils.getNumber(param1.color);
         }
         if(param1.hasOwnProperty("val"))
         {
            _loc2_ = DataUtils.getString(param1.val);
            if(isNaN(Number(_loc2_)))
            {
               this.value = _loc2_;
            }
            else
            {
               this.value = int(_loc2_);
            }
         }
         if(param1.hasOwnProperty("alpha"))
         {
            this.alpha = DataUtils.getNumber(param1.alpha);
         }
         if(param1.hasOwnProperty("x"))
         {
            this.xPos = DataUtils.getNumber(param1.x);
         }
         if(param1.hasOwnProperty("y"))
         {
            this.yPos = DataUtils.getNumber(param1.y);
         }
      }
   }
}

