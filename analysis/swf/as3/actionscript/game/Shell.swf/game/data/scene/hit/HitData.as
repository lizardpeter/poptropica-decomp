package game.data.scene.hit
{
   import ash.core.Component;
   import flash.utils.Dictionary;
   
   public class HitData extends Component
   {
      
      public var id:String;
      
      public var visible:String;
      
      public var color:uint;
      
      public var platform:Boolean;
      
      public var wrapX:uint;
      
      public var components:Dictionary;
      
      public function HitData()
      {
         super();
      }
   }
}

