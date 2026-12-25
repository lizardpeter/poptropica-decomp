package game.scenes.survival2.beaverDen.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.util.Command;
   import flash.geom.Point;
   import game.data.motion.time.FixedTimestep;
   import game.scenes.survival2.beaverDen.components.BeaverComponent;
   import game.scenes.survival2.beaverDen.components.DamControlComponent;
   import game.scenes.survival2.beaverDen.components.LeakComponent;
   import game.scenes.survival2.beaverDen.nodes.BeaverNode;
   import game.scenes.survival2.beaverDen.nodes.DamControlNode;
   import game.scenes.survival2.beaverDen.nodes.LeakNode;
   import game.scenes.survival2.beaverDen.nodes.TreeLogNode;
   import game.systems.GameSystem;
   import game.util.GeomUtils;
   import game.util.SceneUtil;
   import org.osflash.signals.Signal;
   
   public class BeaverSystem extends GameSystem
   {
      
      private const HIT:String = "hit";
      
      private const TARGET_DELTA:int = 25;
      
      private var _damControlNode:DamControlNode;
      
      private var _logList:NodeList;
      
      private var _leakList:NodeList;
      
      private var _dispatched:Boolean = false;
      
      public var victory:Signal = new Signal();
      
      public function BeaverSystem()
      {
         super(BeaverNode,updateNode);
         super._defaultPriority = 14;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         _damControlNode = systemManager.getNodeList(DamControlNode).head as DamControlNode;
         _leakList = systemManager.getNodeList(LeakNode);
         _logList = systemManager.getNodeList(TreeLogNode);
         super.addToEngine(systemManager);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(TreeLogNode);
         super.removeFromEngine(systemManager);
      }
      
      private function updateNode(node:BeaverNode, time:Number) : void
      {
         var angle:Number = NaN;
         var degrees:Number = NaN;
         var delta:Number = NaN;
         var dx:Number = NaN;
         var dy:Number = NaN;
         var number:Number = NaN;
         var targetDistance:Number = NaN;
         var open:Vector.<LeakNode> = undefined;
         var leakNode:LeakNode = null;
         var leak:LeakComponent = null;
         var logNode:TreeLogNode = null;
         var beaver:BeaverComponent = node.beaver;
         var motion:Motion = node.motion;
         var spatial:Spatial = node.spatial;
         var damControl:DamControlComponent = _damControlNode.damControl;
         if(damControl.waterSpatial.y > 1220 && !beaver.isDefeated && beaver.state != "hurt")
         {
            if(!damControl.victory)
            {
               damControl.victory = true;
               SceneUtil.lockInput(group);
            }
            beaver.isDefeated = true;
            beaver.state = "grumpy";
            motion.zeroMotion();
            beaver.isMoving = false;
            node.timeline.gotoAndPlay("waterDrain");
            setupStateOnLabel(node,"endWaterDrain","defeated");
         }
         switch(beaver.state)
         {
            case "busy":
               if(beaver.subState == "to")
               {
                  this.setMotionToTarget(node,beaver.pointA);
                  motion.velocity.x *= 0.5;
                  beaver.subState = "swim_to";
                  if(spatial.scaleX < 0)
                  {
                     spatial.scaleX *= -1;
                  }
               }
               else if(beaver.subState == "swim_to")
               {
                  targetDistance = GeomUtils.spatialDistance(spatial,beaver.pointA);
                  if(targetDistance < 25)
                  {
                     beaver.subState = "fro";
                  }
               }
               else if(beaver.subState == "fro")
               {
                  this.setMotionToTarget(node,beaver.pointB);
                  motion.velocity.x *= 0.5;
                  beaver.subState = "swim_fro";
                  if(spatial.scaleX > 0)
                  {
                     spatial.scaleX *= -1;
                  }
               }
               else if(beaver.subState == "swim_fro")
               {
                  targetDistance = GeomUtils.spatialDistance(node.spatial,beaver.pointB);
                  if(targetDistance < 25)
                  {
                     beaver.subState = "to";
                  }
               }
               break;
            case "idle":
               if(damControl.activeLeaks > 0 && !beaver.isBusy)
               {
                  open = new Vector.<LeakNode>();
                  leakNode = _leakList.head;
                  while(leakNode)
                  {
                     leak = leakNode.leak;
                     if(leak.state == leak.ON && !leak.tended)
                     {
                        open.push(leakNode);
                     }
                     leakNode = leakNode.next;
                  }
                  if(open.length > 0)
                  {
                     number = Math.round(Math.random() * (open.length - 1));
                     leakNode = open[number];
                     leak = leakNode.leak;
                     leak.tended = true;
                     beaver.holeTarget = new Spatial(leakNode.spatial.x + 70,leakNode.spatial.y + 40);
                     beaver.state = "swim_to_entrance";
                     beaver.leak = leak;
                     beaver.isBusy = true;
                     this.faceTarget(node,beaver.exitTarget);
                     this.setMotionToTarget(node,beaver.exitTarget,true);
                  }
               }
               break;
            case "swim_to_entrance":
               if(!beaver.isMoving)
               {
                  this.setMotionToTarget(node,beaver.exitTarget,true);
               }
               else
               {
                  targetDistance = GeomUtils.spatialDistance(node.spatial,beaver.exitTarget);
                  if(targetDistance < 25)
                  {
                     beaver.isMoving = false;
                     beaver.state = "swim_to_hole";
                  }
               }
               break;
            case "swim_to_hole":
               if(!beaver.isMoving)
               {
                  this.setMotionToTarget(node,beaver.holeTarget);
               }
               else
               {
                  targetDistance = GeomUtils.spatialDistance(node.spatial,beaver.holeTarget);
                  if(targetDistance < 25)
                  {
                     node.motion.zeroMotion();
                     beaver.isMoving = false;
                     node.timeline.gotoAndPlay("turnStart");
                     setupStateOnLabel(node,"turnEnd","repair");
                     beaver.state = "turn";
                     beaver.leak.state = beaver.leak.REPAIR;
                  }
               }
               break;
            case "repair":
               logNode = _logList.head;
               while(logNode)
               {
                  if(logNode.entityList.entities.length > 0 && logNode.motion.velocity.y > 15)
                  {
                     if(node.display.displayObject.hitTestObject(logNode.log.hit))
                     {
                        node.motion.zeroMotion();
                        node.tween.to(node.spatial,1,{
                           "x":node.spatial.x + Math.random() * 30 - 60,
                           "y":node.spatial.y + 35
                        });
                        beaver.state = "hurt";
                        beaver.leak.state = beaver.leak.ON;
                        node.audio.playCurrentAction("hit");
                        node.timeline.gotoAndPlay("bonked");
                        setupStateOnLabel(node,"recoverComplete","swim_to_den","swim");
                        return;
                     }
                  }
                  logNode = logNode.next;
               }
               if(beaver.leak.state == beaver.leak.OFF)
               {
                  beaver.state = "turn";
                  node.timeline.reverse = true;
                  node.timeline.gotoAndPlay("turnEnd");
                  setupStateOnLabel(node,"turnStart","swim_to_den","swim");
               }
               break;
            case "swim_to_den":
               if(!node.beaver.isMoving)
               {
                  faceTarget(node,beaver.exitTarget);
                  setMotionToTarget(node,beaver.exitTarget,true);
               }
               else
               {
                  targetDistance = GeomUtils.spatialDistance(node.spatial,beaver.exitTarget);
                  if(targetDistance < 100)
                  {
                     beaver.isMoving = false;
                     beaver.state = "surfacing";
                  }
               }
               break;
            case "surfacing":
               if(!node.beaver.isMoving)
               {
                  this.setMotionToTarget(node,beaver.originTarget);
               }
               else
               {
                  targetDistance = GeomUtils.spatialDistance(node.spatial,beaver.originTarget);
                  if(targetDistance < 25)
                  {
                     beaver.isMoving = false;
                     node.motion.zeroMotion();
                     beaver.state = "idle";
                     node.spatial.rotation = 0;
                     beaver.leak.tended = false;
                     beaver.isBusy = false;
                     beaver.state = "idle";
                  }
               }
               break;
            case "grumpy":
               if(spatial.y < 1320)
               {
                  spatial.y += 5;
               }
               else
               {
                  spatial.y = 1320;
                  motion.velocity.y = 0;
               }
               break;
            case "defeated":
               if(!beaver.isMoving)
               {
                  node.timeline.gotoAndPlay("running");
                  faceTarget(node,beaver.exitTarget);
                  motion.velocity = new Point(150,0);
                  beaver.isMoving = true;
                  beaver.timer = 0;
               }
               else
               {
                  beaver.timer += time;
                  if(beaver.timer > 3)
                  {
                     if(!_dispatched)
                     {
                        _dispatched = true;
                        victory.dispatch();
                     }
                     targetDistance = GeomUtils.spatialDistance(node.spatial,beaver.exitTarget);
                     if(targetDistance < 100)
                     {
                        beaver.state = "off";
                        node.sleep.sleeping = true;
                     }
                  }
               }
         }
      }
      
      private function setupStateOnLabel(node:BeaverNode, label:String, state:String, nextLabel:String = "") : void
      {
         node.timeline.handleLabel(label,Command.create(changeStateOnLabel,node,state,nextLabel));
      }
      
      private function changeStateOnLabel(node:BeaverNode, state:String, nextLabel:String = "") : void
      {
         node.beaver.state = state;
         if(nextLabel != "")
         {
            node.timeline.reverse = false;
            node.timeline.gotoAndPlay(nextLabel);
         }
      }
      
      private function setMotionToTarget(node:BeaverNode, target:Spatial, rotateToTarget:Boolean = false) : void
      {
         var angle:Number = NaN;
         var degrees:Number = NaN;
         var delta:Number = NaN;
         var dx:Number = NaN;
         var dy:Number = NaN;
         var targetDistance:Number = NaN;
         var beaver:BeaverComponent = node.beaver;
         var motion:Motion = node.motion;
         var spatial:Spatial = node.spatial;
         dx = target.x - spatial.x;
         dy = target.y - spatial.y;
         angle = Math.atan2(dy,dx);
         motion.velocity.x = Math.cos(angle) * 350;
         motion.velocity.y = Math.sin(angle) * 350;
         node.beaver.isMoving = true;
         spatial.rotation = 0;
         if(rotateToTarget)
         {
            degrees = angle * (180 / 3.141592653589793);
            delta = spatial.rotation - degrees;
            if(delta < -180)
            {
               spatial.rotation += 360;
               delta += 360;
            }
            else if(delta >= 180)
            {
               spatial.rotation -= 360;
               delta -= 360;
            }
            if(Math.abs(delta) < 0.2)
            {
               spatial.rotation = degrees;
            }
            else
            {
               spatial.rotation -= delta * 0.1;
            }
         }
      }
      
      private function faceTarget(node:BeaverNode, target:Spatial) : void
      {
         var beaver:BeaverComponent = node.beaver;
         var spatial:Spatial = node.spatial;
         if(spatial.scaleX > 0 && spatial.x < target.x)
         {
            spatial.scaleX *= -1;
            spatial.x -= 65;
         }
         else if(spatial.scaleX < 0 && spatial.x > target.x)
         {
            spatial.scaleX *= -1;
            spatial.x += 65;
         }
      }
   }
}

