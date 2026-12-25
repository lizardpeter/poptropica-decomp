package game.scenes.virusHunter.shared.components
{
   import ash.core.Component;
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.scenes.virusHunter.shared.data.TentacleDisplayData;
   import org.as3commons.collections.ArrayList;
   
   public class Tentacle extends Component
   {
      
      public static const BORDER_COLOR:uint = 3158805;
      
      public static const SHADE_COLOR:uint = 8950076;
      
      public static const BASE_COLOR:uint = 10924104;
      
      public var target:Spatial;
      
      public var reference:Spatial;
      
      public var isPaused:Boolean;
      
      public var minDistance:Number;
      
      public var maxDistance:Number;
      
      public var minMagnitude:Number;
      
      public var maxMagnitude:Number;
      
      public var minSpeed:Number;
      
      public var maxSpeed:Number;
      
      public var delay:Number;
      
      public var time:Number;
      
      public var segments:ArrayList;
      
      private var numSegments:uint;
      
      private var segmentLength:uint;
      
      public var displayData:ArrayList;
      
      public function Tentacle(numSegments:uint = 20, segmentLength:uint = 30, displayData:ArrayList = null)
      {
         var i:uint = 0;
         super();
         this.target = target;
         this.reference = reference;
         this.isPaused = false;
         this.minDistance = 500;
         this.maxDistance = 800;
         this.minMagnitude = 0.01;
         this.maxMagnitude = 0.1;
         this.minSpeed = 0.01;
         this.maxSpeed = 5;
         this.delay = 0.1;
         this.time = 0;
         this.segments = new ArrayList();
         this.numSegments = numSegments;
         this.segmentLength = segmentLength;
         for(i = 0; i <= numSegments; )
         {
            this.segments.add(new Point(i * segmentLength,0));
            i++;
         }
         this.displayData = displayData;
         if(!this.displayData)
         {
            this.displayData = new ArrayList();
            this.displayData.add(new TentacleDisplayData(3158805,42,26));
            this.displayData.add(new TentacleDisplayData(8950076,36,20));
            this.displayData.add(new TentacleDisplayData(10924104,20,8));
         }
      }
      
      public function getNumSegments() : uint
      {
         return this.numSegments;
      }
      
      public function setNumSegments(numSegments:* = 20) : void
      {
         var i:uint = 0;
         this.segments = new ArrayList();
         this.numSegments = numSegments;
         for(i = 0; i <= this.numSegments; )
         {
            this.segments.add(new Point(i * this.segmentLength,0));
            i++;
         }
      }
      
      public function getSegmentLength() : uint
      {
         return this.segmentLength;
      }
      
      public function setSegmentLength(segmentLength:* = 20) : void
      {
         var i:uint = 0;
         this.segments = new ArrayList();
         this.segmentLength = segmentLength;
         for(i = 0; i <= this.numSegments; )
         {
            this.segments.add(new Point(i * this.segmentLength,0));
            i++;
         }
      }
   }
}

