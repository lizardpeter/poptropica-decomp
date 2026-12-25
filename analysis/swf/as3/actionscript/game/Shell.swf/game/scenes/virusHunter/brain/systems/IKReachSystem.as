package game.scenes.virusHunter.brain.systems
{
   import ash.core.Entity;
   import ash.tools.ListIteratingSystem;
   import com.greensock.TweenLite;
   import engine.components.Display;
   import engine.group.Group;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.scenes.virusHunter.brain.components.IKReach;
   import game.scenes.virusHunter.brain.components.IKSegment;
   import game.scenes.virusHunter.brain.nodes.IKReachNode;
   
   public class IKReachSystem extends ListIteratingSystem
   {
      
      protected var _targetPoint:Point = new Point();
      
      protected var _smoothPoint:Point = new Point();
      
      protected var _smoothTween:TweenLite;
      
      protected var _container:DisplayObjectContainer;
      
      protected var _sceneGroup:Group;
      
      public function IKReachSystem($container:DisplayObjectContainer, $group:Group)
      {
         _sceneGroup = $group;
         _container = $container;
         super(IKReachNode,updateNode);
      }
      
      protected function updateNode($node:IKReachNode, $time:Number) : void
      {
         var ikReach:IKReach = null;
         var targetDisplay:Display = null;
         var targetPoint:Point = null;
         var tween:TweenLite = null;
         var target:Point = null;
         var i:int = 0;
         var segmentA:IKSegment = null;
         var segmentB:IKSegment = null;
         for each(var ikReachEntity:Entity in $node.ikReachBatch.ikReachBatch)
         {
            ikReach = IKReach(ikReachEntity.get(IKReach));
            if(ikReach.reaching == true)
            {
               targetDisplay = ikReach.targetEntity.get(Display);
               targetPoint = localToLocal(targetDisplay.displayObject,ikReach.display);
               if(_targetPoint != targetPoint)
               {
                  _targetPoint = targetPoint;
                  tween = new TweenLite(ikReach.reachPoint,1,{
                     "x":_targetPoint.x,
                     "y":_targetPoint.y
                  });
               }
               target = reach(ikReach.segments[0],ikReach.reachPoint.x,ikReach.reachPoint.y);
               for each(var ikSegment:IKSegment in ikReach.segments)
               {
                  target = reach(ikSegment,target.x,target.y);
               }
               for(i = ikReach.segments.length - 1; i > 0; )
               {
                  segmentA = ikReach.segments[i];
                  segmentB = ikReach.segments[i - 1];
                  position(segmentB,segmentA);
                  i--;
               }
            }
            else
            {
               ikReach.revertToOriginal();
            }
         }
      }
      
      protected function reach(segment:IKSegment, xpos:Number, ypos:Number) : Point
      {
         var dx:Number = xpos - segment.display.x;
         var dy:Number = ypos - segment.display.y;
         var angle:Number = Math.atan2(dy,dx);
         segment.display.rotation = angle * 180 / 3.141592653589793;
         var w:Number = segment.getPin().x - segment.display.x;
         var h:Number = segment.getPin().y - segment.display.y;
         var tx:Number = xpos - w;
         var ty:Number = ypos - h;
         return new Point(tx,ty);
      }
      
      protected function position($segmentA:IKSegment, $segmentB:IKSegment) : void
      {
         $segmentA.display.x = $segmentB.getPin().x;
         $segmentA.display.y = $segmentB.getPin().y;
      }
      
      protected function localToLocal(fr:DisplayObject, to:DisplayObject) : Point
      {
         return to.globalToLocal(fr.localToGlobal(new Point()));
      }
   }
}

