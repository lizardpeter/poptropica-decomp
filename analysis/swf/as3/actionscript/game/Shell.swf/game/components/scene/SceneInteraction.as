package game.components.scene
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.geom.Point;
   import org.osflash.signals.Signal;
   
   public class SceneInteraction extends Component
   {
      
      public var activated:Boolean = false;
      
      public var approach:Boolean = true;
      
      public var interactorID:String = "player";
      
      public var offsetX:Number = 0;
      
      public var offsetY:Number = 0;
      
      public var targetX:Number = 0;
      
      public var targetY:Number = 0;
      
      public var lockInput:Boolean = false;
      
      public var reached:Signal = new Signal(Entity,Entity);
      
      public var triggered:Signal = new Signal(Entity,Entity);
      
      public var offsetDirection:Boolean = false;
      
      public var faceDirection:String = "";
      
      public var ignorePlatformTarget:Boolean = true;
      
      public var minTargetDelta:Point = new Point(100,100);
      
      public var validCharStates:Vector.<String>;
      
      public var motionToZero:Vector.<String>;
      
      public var autoSwitchOffsets:Boolean = true;
      
      public var disabled:Boolean = false;
      
      public function SceneInteraction()
      {
         super();
      }
      
      override public function destroy() : void
      {
         reached.removeAll();
         triggered.removeAll();
         super.destroy();
      }
   }
}

