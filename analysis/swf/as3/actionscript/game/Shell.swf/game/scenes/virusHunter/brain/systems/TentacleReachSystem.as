package game.scenes.virusHunter.brain.systems
{
   import ash.core.Entity;
   import com.greensock.TimelineLite;
   import com.greensock.TweenLite;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.scenes.virusHunter.brain.components.IKSegment;
   import game.scenes.virusHunter.brain.components.TentacleReach;
   import game.scenes.virusHunter.brain.nodes.IKReachNode;
   
   public class TentacleReachSystem extends IKReachSystem
   {
      
      private var _leftTween:TweenLite;
      
      private var _rightTween:TweenLite;
      
      private var _shipPoint:Point;
      
      private var _targetRightPoint:Point;
      
      private var _targetLeftPoint:Point;
      
      private var _waveLine:TimelineLite;
      
      private var _waving:Boolean = false;
      
      private var _waveOffset:Point = new Point(200,0);
      
      public function TentacleReachSystem($container:DisplayObjectContainer, $group:Group)
      {
         super($container,$group);
      }
      
      override protected function updateNode($node:IKReachNode, $time:Number) : void
      {
         var ikReach:TentacleReach = null;
         var targetPoint:Point = null;
         var rightClaw:Entity = null;
         var leftClaw:Entity = null;
         var rightClawPoint:Point = null;
         var leftClawPoint:Point = null;
         var targetDisplay:Display = null;
         var target:Point = null;
         var i:int = 0;
         var segmentA:IKSegment = null;
         var segmentB:IKSegment = null;
         for each(var ikReachEntity:Entity in $node.ikReachBatch.tentacleBatch)
         {
            ikReach = TentacleReach(ikReachEntity.get(TentacleReach));
            if(ikReach.reaching == true)
            {
               if(ikReach.reaching == true)
               {
                  if(ikReach.display.name == "tenticleRight")
                  {
                     rightClawPoint = localToLocal(ikReach.display["ikNode_0"],_container);
                     rightClaw = _sceneGroup.getEntityById("rightClaw");
                     Spatial(rightClaw.get(Spatial)).x = rightClawPoint.x;
                     Spatial(rightClaw.get(Spatial)).y = rightClawPoint.y;
                  }
                  else
                  {
                     leftClawPoint = localToLocal(ikReach.display["ikNode_0"],_container);
                     leftClaw = _sceneGroup.getEntityById("leftClaw");
                     Spatial(leftClaw.get(Spatial)).x = leftClawPoint.x;
                     Spatial(leftClaw.get(Spatial)).y = leftClawPoint.y;
                  }
                  targetDisplay = ikReach.targetEntity.get(Display);
                  if(_shipPoint == null)
                  {
                     _shipPoint = localToLocal(targetDisplay.displayObject,ikReach.display);
                  }
                  targetPoint = localToLocal(targetDisplay.displayObject,ikReach.display);
               }
               if(ikReach.display.name == "tenticleRight")
               {
                  if(_targetRightPoint != targetPoint)
                  {
                     _targetRightPoint = targetPoint;
                     _rightTween = new TweenLite(ikReach.reachPoint,0.8,{
                        "x":_targetRightPoint.x,
                        "y":_targetRightPoint.y
                     });
                  }
               }
               else if(_targetLeftPoint != targetPoint)
               {
                  _targetLeftPoint = targetPoint;
                  _leftTween = new TweenLite(ikReach.reachPoint,1,{
                     "x":_targetLeftPoint.x,
                     "y":_targetLeftPoint.y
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
               if(_rightTween)
               {
                  if(_rightTween.active)
                  {
                     _rightTween.kill();
                  }
                  _rightTween = null;
               }
               if(_leftTween)
               {
                  if(_leftTween.active)
                  {
                     _leftTween.kill();
                  }
                  _leftTween = null;
               }
               _shipPoint = null;
               ikReach.revertToOriginal();
               if(ikReach.display.name == "tenticleRight")
               {
                  rightClaw = _sceneGroup.getEntityById("rightClaw");
                  Spatial(rightClaw.get(Spatial)).x = 0;
                  Spatial(rightClaw.get(Spatial)).y = 0;
               }
               else
               {
                  leftClaw = _sceneGroup.getEntityById("leftClaw");
                  Spatial(leftClaw.get(Spatial)).x = 0;
                  Spatial(leftClaw.get(Spatial)).y = 0;
               }
            }
         }
      }
   }
}

