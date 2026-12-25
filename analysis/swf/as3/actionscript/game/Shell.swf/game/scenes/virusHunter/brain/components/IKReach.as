package game.scenes.virusHunter.brain.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import com.greensock.TweenLite;
   import flash.display.DisplayObject;
   import flash.geom.Point;
   
   public class IKReach extends Component
   {
      
      public var display:DisplayObject;
      
      public var segmentPrefix:String;
      
      public var segWidth:Number;
      
      public var startAtInt:int;
      
      public var segments:Vector.<IKSegment>;
      
      public var targetEntity:Entity;
      
      public var grabRadius:Number;
      
      public var revertPoint:Point;
      
      public var reachPoint:Point = new Point();
      
      public var reaching:Boolean = false;
      
      public var reverting:Boolean = false;
      
      public var connectedToPoint:Point;
      
      public var pauseMotion:Boolean = false;
      
      public var hitWaitTime:Number = 0;
      
      public var minHitWaitTime:Number = 1;
      
      public function IKReach($segmentPrefix:String, $display:DisplayObject, $segWidth:Number, $startAtInt:int = 0)
      {
         super();
         segmentPrefix = $segmentPrefix;
         display = $display;
         startAtInt = $startAtInt;
         segWidth = $segWidth;
         storeSegments();
      }
      
      protected function storeSegments() : void
      {
         segments = new Vector.<IKSegment>();
         var c:int = startAtInt;
         while(display[segmentPrefix + c] != null)
         {
            segments.push(new IKSegment(display[segmentPrefix + c],segWidth));
            c++;
         }
      }
      
      public function revertToOriginal() : void
      {
         if(reverting == false)
         {
            for each(var ikSegment:IKSegment in segments)
            {
               TweenLite.to(ikSegment.display,1,{
                  "x":ikSegment.origPoint.x,
                  "y":ikSegment.origPoint.y,
                  "rotation":ikSegment.origRotation
               });
            }
            reverting = true;
            reachPoint = new Point(revertPoint.x,revertPoint.y);
            connectedToPoint = null;
         }
      }
   }
}

