package game.data.text
{
   import flash.text.TextFormat;
   import game.data.ConditionalData;
   import game.data.display.EffectData;
   import game.util.DataUtils;
   
   public class TextData
   {
      
      public var id:String;
      
      public var value:String;
      
      public var styleFamily:String;
      
      public var styleId:String;
      
      public var format:TextFormat;
      
      public var size:Number;
      
      public var width:Number;
      
      public var textColor:uint;
      
      public var height:Number;
      
      public var xPos:Number = NaN;
      
      public var yPos:Number = NaN;
      
      public var effectData:EffectData;
      
      public var conditional:ConditionalData;
      
      public function TextData(param1:XML = null)
      {
         super();
         if(param1)
         {
            parse(param1);
         }
      }
      
      public function parse(param1:XML) : void
      {
         value = param1.value;
         size = param1.size;
         if(param1.@id)
         {
            id = param1.@id;
         }
         if(param1.hasOwnProperty("y"))
         {
            this.yPos = DataUtils.getNumber(param1.y);
         }
         if(param1.hasOwnProperty("x"))
         {
            this.xPos = DataUtils.getNumber(param1.x);
         }
         if(param1.hasOwnProperty("width"))
         {
            this.width = DataUtils.getNumber(param1.width);
         }
         if(param1.hasOwnProperty("height"))
         {
            this.height = DataUtils.getNumber(param1.height);
         }
         if(param1.hasOwnProperty("textColor"))
         {
            this.textColor = param1.textColor;
         }
         if(param1.hasOwnProperty("size"))
         {
            this.size = DataUtils.getNumber(param1.size);
         }
         if(param1.hasOwnProperty("styleFamily"))
         {
            this.styleFamily = DataUtils.getString(param1.styleFamily);
         }
         if(param1.hasOwnProperty("styleId"))
         {
            this.styleId = DataUtils.getString(param1.styleId);
         }
         if(param1.hasOwnProperty("effect"))
         {
            this.effectData = new EffectData(XML(param1.effect));
         }
         if(param1.hasOwnProperty("conditional"))
         {
            this.conditional = new ConditionalData(XML(param1.conditional));
         }
      }
      
      public function duplicate() : TextData
      {
         var _loc1_:TextData = new TextData();
         _loc1_.id = id;
         _loc1_.value = value;
         _loc1_.styleFamily = styleFamily;
         _loc1_.styleId = styleId;
         _loc1_.format = format;
         _loc1_.size = size;
         _loc1_.width = width;
         _loc1_.height = height;
         _loc1_.textColor = textColor;
         _loc1_.xPos = xPos;
         _loc1_.yPos = yPos;
         _loc1_.effectData = effectData.duplicate();
         _loc1_.conditional = conditional.duplicate();
         return _loc1_;
      }
   }
}

