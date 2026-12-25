package game.components.entity.character.part
{
   import ash.core.Component;
   import game.data.character.part.PartMetaData;
   
   public class MetaPart extends Component
   {
      
      public var id:String;
      
      public var type:String;
      
      public var hasPart:Boolean = true;
      
      public var replace:Boolean = false;
      
      public var currentData:PartMetaData;
      
      public var nextData:PartMetaData;
      
      public function MetaPart(param1:String = "", param2:String = "")
      {
         super();
         this.id = param1;
         this.type = param2;
      }
   }
}

