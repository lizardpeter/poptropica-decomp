package game.scenes.virusHunter.heart.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import org.osflash.signals.Signal;
   
   public class RigidArmExtend extends Component
   {
      
      public var targetSegments:uint;
      
      public var segmentRadius:Number;
      
      public var segmentFile:String;
      
      public var extendTime:Number = 1;
      
      public var onSegmentAdded:Signal;
      
      public var onSegmentRemoved:Signal;
      
      public var autoHandleEntities:Boolean = true;
      
      public var onExtendComplete:Signal;
      
      public function RigidArmExtend()
      {
         super();
         onExtendComplete = new Signal(Entity);
         onSegmentAdded = new Signal(Entity,ArmSegment);
         onSegmentRemoved = new Signal(Entity,ArmSegment);
      }
   }
}

