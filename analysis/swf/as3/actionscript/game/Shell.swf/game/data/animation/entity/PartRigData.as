package game.data.animation.entity
{
   public class PartRigData
   {
      
      public var id:String;
      
      public var partType:String;
      
      public var layer:int;
      
      public var jointId:String;
      
      public var animDriven:Boolean = false;
      
      public var ignoreRotation:Boolean = false;
      
      public var isGraphic:Boolean = false;
      
      public function PartRigData()
      {
         super();
      }
   }
}

