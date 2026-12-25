package game.scenes.virusHunter.brain.components
{
   import ash.core.Component;
   import ash.core.Entity;
   
   public class IKReachBatch extends Component
   {
      
      public var ikReachBatch:Vector.<Entity>;
      
      public var tentacleBatch:Vector.<Entity> = new Vector.<Entity>();
      
      public function IKReachBatch($ikReachBatch:Vector.<Entity>)
      {
         super();
         ikReachBatch = $ikReachBatch;
      }
   }
}

