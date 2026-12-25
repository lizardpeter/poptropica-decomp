package game.data.character.part
{
   import game.util.DataUtils;
   
   public class SkinPartId
   {
      
      public var partType:String;
      
      public var partId:String;
      
      public function SkinPartId(param1:String = "", param2:String = "")
      {
         super();
         this.partType = DataUtils.getString(param1);
         this.partId = DataUtils.getString(param2);
      }
      
      public function equals(param1:SkinPartId) : Boolean
      {
         if(param1.partType == this.partType)
         {
            if(param1.partId == this.partId)
            {
               return true;
            }
         }
         return false;
      }
      
      public function clone() : SkinPartId
      {
         return new SkinPartId(this.partType,this.partId);
      }
      
      public function toString() : String
      {
         return " partType: " + this.partType + ", partId: " + this.partId;
      }
   }
}

