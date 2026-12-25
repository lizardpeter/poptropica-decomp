package game.data.scene.hit
{
   import ash.core.Component;
   
   public class HitDataComponent extends Component
   {
      
      public var type:String;
      
      public var visible:String;
      
      public var visibles:Array;
      
      public var xml:XML;
      
      public var followProperties:Array;
      
      public function HitDataComponent()
      {
         super();
      }
   }
}

