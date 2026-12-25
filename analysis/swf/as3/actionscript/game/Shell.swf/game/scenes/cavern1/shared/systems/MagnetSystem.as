package game.scenes.cavern1.shared.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.Shape;
   import game.components.motion.FollowTarget;
   import game.components.motion.MotionControl;
   import game.data.motion.time.FixedTimestep;
   import game.scenes.cavern1.shared.components.MagneticData;
   import game.scenes.cavern1.shared.nodes.MagnetNode;
   import game.scenes.cavern1.shared.nodes.MagneticNode;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.Utils;
   
   public class MagnetSystem extends System
   {
      
      private var _magnetics:NodeList;
      
      private var _magnets:NodeList;
      
      public function MagnetSystem()
      {
         super();
         super._defaultPriority = 15;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      override public function update(time:Number) : void
      {
         var magnetNode:MagnetNode = null;
         var closestDistance:Number = NaN;
         var closestNode:MagneticNode = null;
         var magneticNode:MagneticNode = null;
         var distance:Number = NaN;
         var totalRadius:Number = NaN;
         var strength:Number = NaN;
         var distanceX:Number = NaN;
         magnetNode = this._magnets.head;
         while(magnetNode)
         {
            if(!EntityUtils.sleeping(magnetNode.entity))
            {
               closestDistance = 1.7976931348623157e+308;
               closestNode = null;
               magneticNode = this._magnetics.head;
               for(; magneticNode; magneticNode = magneticNode.next)
               {
                  if(magnetNode.entity != magneticNode.entity)
                  {
                     if(!EntityUtils.sleeping(magneticNode.entity))
                     {
                        if(magnetNode.magneticData.polarity != 0 && magneticNode.magneticData.polarity != 0)
                        {
                           distance = Utils.distance(magnetNode.spatial.x,magnetNode.spatial.y,magneticNode.spatial.x,magneticNode.spatial.y);
                           totalRadius = magnetNode.magneticData.radius + magneticNode.magneticData.radius;
                           if(distance <= totalRadius)
                           {
                              if(magneticNode.magnetic.isMovable)
                              {
                                 if(distance < 20 && magnetNode.spatial.y < magneticNode.spatial.y)
                                 {
                                    if(isAttracted(magnetNode.magneticData.polarity,magneticNode.magneticData.polarity))
                                    {
                                       continue;
                                    }
                                 }
                                 distanceX = Math.abs(magnetNode.spatial.x - magneticNode.spatial.x);
                                 if(distanceX < 20)
                                 {
                                    strength = magnetNode.magnet.strength * (distanceX / 20);
                                 }
                                 else
                                 {
                                    strength = magnetNode.magnet.strength;
                                 }
                                 if(!isAttracted(magnetNode.magneticData.polarity,magneticNode.magneticData.polarity))
                                 {
                                    strength *= -1;
                                 }
                                 if(magnetNode.spatial.x < magneticNode.spatial.x)
                                 {
                                    magneticNode.motion.velocity.x = -strength;
                                 }
                                 else
                                 {
                                    magneticNode.motion.velocity.x = strength;
                                 }
                              }
                              else if(distance < closestDistance)
                              {
                                 if(isAttracted(magnetNode.magneticData.polarity,magneticNode.magneticData.polarity))
                                 {
                                    magnetNode.charMotionControl.spinEnd = true;
                                    magnetNode.charMotionControl.gravity = 0;
                                    magnetNode.motionControl.lockInput = true;
                                 }
                                 else
                                 {
                                    if(magnetNode.platformCollider.isHit)
                                    {
                                       continue;
                                    }
                                    magnetNode.charMotionControl.gravity = MotionUtils.GRAVITY;
                                 }
                                 closestDistance = distance;
                                 closestNode = magneticNode;
                                 magnetNode.charMotionControl.allowAutoTarget = false;
                              }
                           }
                        }
                     }
                  }
               }
               if(closestNode == null)
               {
                  magnetNode.charMotionControl.gravity = MotionUtils.GRAVITY;
               }
               else
               {
                  this.handleMagnetMovement(magnetNode,closestNode);
               }
            }
            magnetNode = magnetNode.next;
         }
      }
      
      private function handleMagnetMovement(magnetNode:MagnetNode, magneticNode:MagneticNode) : void
      {
         var strength:Number = NaN;
         var distance:Number = Utils.distance(magnetNode.spatial.x,magnetNode.spatial.y,magneticNode.spatial.x,magneticNode.spatial.y);
         var totalRadius:Number = magnetNode.magneticData.radius + magneticNode.magneticData.radius;
         var radians:Number = Math.atan2(magneticNode.spatial.y - magnetNode.spatial.y,magneticNode.spatial.x - magnetNode.spatial.x);
         radians = radians + 3.141592653589793;
         if(isAttracted(magnetNode.magneticData.polarity,magneticNode.magneticData.polarity))
         {
            radians += 3.141592653589793;
         }
         if(distance < 20)
         {
            strength = magnetNode.magnet.strength * (distance / totalRadius);
         }
         else
         {
            strength = magnetNode.magnet.strength;
         }
         magnetNode.motion.velocity.x = Math.cos(radians) * strength;
         magnetNode.motion.velocity.y = Math.sin(radians) * strength;
      }
      
      private function isAttracted(polarity1:Number, polarity2:Number) : Boolean
      {
         if(polarity1 == 0 || polarity2 == 0)
         {
            return false;
         }
         if(polarity1 > 0 && polarity2 > 0)
         {
            return false;
         }
         if(polarity1 < 0 && polarity2 < 0)
         {
            return false;
         }
         return true;
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         var node:MagnetNode = null;
         super.addToEngine(systemManager);
         this._magnetics = systemManager.getNodeList(MagneticNode);
         this._magnets = systemManager.getNodeList(MagnetNode);
         this._magnets.nodeAdded.add(nodeAdded);
         node = this._magnets.head;
         while(node)
         {
            nodeAdded(node);
            node = node.next;
         }
      }
      
      private function nodeAdded(node:MagnetNode) : void
      {
         node.magneticData.polarityChanged.add(polarityChanged);
         polarityChanged(node.magneticData,NaN);
      }
      
      private function polarityChanged(magneticData:MagneticData, previous:Number) : void
      {
         var entity:Entity = null;
         var child:Entity = null;
         var shape:Shape = null;
         var container:DisplayObjectContainer = null;
         if(magneticData.componentManagers.length == 1)
         {
            entity = magneticData.componentManagers[0];
            if(magneticData.polarity >= 0)
            {
               MotionControl(entity.get(MotionControl)).lockInput = false;
            }
            child = EntityUtils.getChildById(entity,"pulse");
            if(magneticData.polarity != 0)
            {
               if(!child)
               {
                  shape = new Shape();
                  container = Display(entity.get(Display)).displayObject.parent;
                  container.addChildAt(shape,0);
                  child = EntityUtils.createSpatialEntity(entity.group,shape);
                  child.add(new Id("pulse"));
                  child.add(new FollowTarget(entity.get(Spatial)));
                  EntityUtils.addParentChild(child,entity);
               }
               shape = Display(child.get(Display)).displayObject;
               shape.graphics.clear();
               if(magneticData.polarity > 0)
               {
                  shape.graphics.beginFill(15767106,0.1);
                  shape.graphics.drawCircle(0,0,magneticData.radius);
                  shape.graphics.endFill();
               }
               else if(magneticData.polarity < 0)
               {
                  shape.graphics.beginFill(3650039,0.1);
                  shape.graphics.drawCircle(0,0,magneticData.radius);
                  shape.graphics.endFill();
               }
            }
            else if(child && magneticData.polarity == 0)
            {
               if(child)
               {
                  child.group.removeEntity(child);
               }
            }
         }
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(MagneticNode);
         systemManager.releaseNodeList(MagnetNode);
         this._magnetics = null;
         this._magnets = null;
         super.removeFromEngine(systemManager);
      }
   }
}

