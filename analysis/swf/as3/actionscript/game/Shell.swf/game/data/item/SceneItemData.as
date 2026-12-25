package game.data.item
{
   import game.data.scene.labels.LabelData;
   
   public class SceneItemData
   {
      
      public var id:String;
      
      public var x:Number;
      
      public var y:Number;
      
      public var asset:String;
      
      public var label:LabelData;
      
      public var event:String;
      
      public var collection:String;
      
      public var triggeredByEvent:String;
      
      public function SceneItemData()
      {
         super();
      }
   }
}

