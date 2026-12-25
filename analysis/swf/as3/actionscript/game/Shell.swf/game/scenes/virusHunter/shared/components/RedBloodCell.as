package game.scenes.virusHunter.shared.components
{
   import ash.core.Component;
   
   public class RedBloodCell extends Component
   {
      
      public var state:String;
      
      public var recycleDistance:Number = 600;
      
      public var seekVelocity:Number = 50;
      
      public var type:String = "redBloodCell";
      
      public var angle:Number;
      
      public var turnSpeed:Number;
      
      public var radius:Number;
      
      public const FLOAT:String = "seek";
      
      public const DIE:String = "die";
      
      public const INACTIVE:String = "inactive";
      
      public function RedBloodCell()
      {
         super();
      }
   }
}

