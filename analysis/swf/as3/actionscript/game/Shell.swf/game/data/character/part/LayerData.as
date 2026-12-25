package game.data.character.part
{
   import game.util.DataUtils;
   
   public class LayerData
   {
      
      public static const ABOVE:String = "above";
      
      public static const BELOW:String = "below";
      
      public static const TOP:String = "top";
      
      public static const BOTTOM:String = "bottom";
      
      public var partId:String;
      
      public var position:String;
      
      public function LayerData(param1:String = "", param2:String = "")
      {
         super();
         this.partId = DataUtils.getString(param1);
         this.position = DataUtils.getString(param2);
      }
   }
}

