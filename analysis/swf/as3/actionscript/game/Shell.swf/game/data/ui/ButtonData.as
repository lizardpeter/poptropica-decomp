package game.data.ui
{
   import flash.geom.Point;
   import flash.text.TextFormat;
   import game.data.display.EffectData;
   import game.util.DataUtils;
   
   public class ButtonData
   {
      
      public static const STATE_UP:String = "up";
      
      public static const STATE_OVER:String = "over";
      
      public static const STATE_DOWN:String = "down";
      
      public var id:String;
      
      public var assetPath:String;
      
      public var effectData:EffectData;
      
      public var position:Point;
      
      public var styleFamily:String;
      
      public var styleId:String;
      
      public var value:*;
      
      public var labelAsset:String;
      
      public var labelText:String;
      
      public var textFormat:TextFormat;
      
      public var row:int;
      
      public var column:int;
      
      public var unitWidth:int = 1;
      
      public var unitHeight:int = 1;
      
      public var active:Boolean = true;
      
      public var state:String = "up";
      
      public function ButtonData(param1:XML = null)
      {
         super();
         this.position = new Point();
         if(param1 != null)
         {
            parseXML(param1);
         }
      }
      
      public static function create(param1:*, param2:String = "", param3:int = 1, param4:int = 1) : ButtonData
      {
         var _loc5_:ButtonData = new ButtonData();
         _loc5_.value = param1;
         _loc5_.labelText = param2 == "" ? String(param1) : param2;
         _loc5_.unitWidth = param3;
         _loc5_.unitHeight = param4;
         return _loc5_;
      }
      
      protected function parseXML(param1:XML) : void
      {
         this.id = DataUtils.getString(param1.attribute("id"));
         if(param1.hasOwnProperty("x"))
         {
            this.position.x = DataUtils.getNumber(param1.x);
         }
         if(param1.hasOwnProperty("y"))
         {
            this.position.y = DataUtils.getNumber(param1.y);
         }
         if(param1.hasOwnProperty("label"))
         {
            this.labelText = DataUtils.getString(param1.label);
         }
         if(param1.hasOwnProperty("styleFamily"))
         {
            this.styleFamily = DataUtils.getString(param1.styleFamily);
         }
         if(param1.hasOwnProperty("styleId"))
         {
            this.styleId = DataUtils.getString(param1.styleId);
         }
         if(param1.hasOwnProperty("asset"))
         {
            this.assetPath = DataUtils.getString(param1.asset);
         }
         if(param1.hasOwnProperty("effect"))
         {
            this.effectData = new EffectData(XML(param1.effect));
         }
      }
   }
}

