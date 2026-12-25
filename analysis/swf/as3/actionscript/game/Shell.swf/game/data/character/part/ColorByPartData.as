package game.data.character.part
{
   public class ColorByPartData
   {
      
      public var partId:String;
      
      public var partColorId:String;
      
      public var colorId:String;
      
      public function ColorByPartData(param1:String = "", param2:String = "", param3:String = "")
      {
         super();
         if(param1 != "")
         {
            this.partId = param1;
         }
         if(param2 != "")
         {
            this.partColorId = param2;
         }
         if(param3 != "")
         {
            this.colorId = param3;
         }
      }
   }
}

