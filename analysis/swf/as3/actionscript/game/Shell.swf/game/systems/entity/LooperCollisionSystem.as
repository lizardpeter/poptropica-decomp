package game.systems.entity
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Display;
   import flash.display.DisplayObject;
   import game.components.Emitter;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.LooperCollisionNode;
   import game.nodes.hit.LooperHitNode;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   
   public class LooperCollisionSystem extends GameSystem
   {
      
      private var _hits:NodeList;
      
      public function LooperCollisionSystem()
      {
         super(LooperCollisionNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         super._defaultPriority = 12;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         _hits = param1.getNodeList(LooperHitNode);
      }
      
      public function updateNode(param1:LooperCollisionNode, param2:Number) : void
      {
         var _loc10_:Entity = null;
         var _loc9_:LooperHitNode = null;
         var _loc5_:DisplayObject = null;
         var _loc3_:Display = null;
         var _loc7_:* = null;
         var _loc6_:* = null;
         var _loc4_:Boolean = false;
         var _loc8_:Boolean = false;
         _loc9_ = _hits.head;
         while(_loc9_)
         {
            if(!EntityUtils.sleeping(_loc9_.entity))
            {
               _loc3_ = _loc9_.display;
               _loc5_ = param1.display.displayObject;
               if(param1.display.displayObject.getChildByName("hit"))
               {
                  _loc5_ = param1.display.displayObject.getChildByName("hit");
               }
               if(_loc3_.displayObject.hitTestObject(_loc5_))
               {
                  _loc8_ = hit(param1,_loc9_);
                  if(_loc8_ == false && _loc9_.looperHit.alwaysOn)
                  {
                     for each(_loc10_ in _loc9_.looperHit.colliders)
                     {
                        if(_loc10_ == param1.entity)
                        {
                           _loc9_.looperHit.colliders = removeFromVector(_loc10_,_loc9_.looperHit.colliders);
                        }
                     }
                  }
                  else
                  {
                     _loc4_ = _loc8_;
                  }
               }
               else if(_loc3_.displayObject.hitTestObject(_loc5_))
               {
                  _loc8_ = hit(param1,_loc9_);
                  if(_loc8_ == false && _loc9_.looperHit.alwaysOn)
                  {
                     for each(_loc10_ in _loc9_.looperHit.colliders)
                     {
                        if(_loc10_ == param1.entity)
                        {
                           _loc9_.looperHit.colliders = removeFromVector(_loc10_,_loc9_.looperHit.colliders);
                        }
                     }
                  }
                  else
                  {
                     _loc4_ = _loc8_;
                  }
               }
               else
               {
                  for each(_loc10_ in _loc9_.looperHit.colliders)
                  {
                     if(_loc10_ == param1.entity)
                     {
                        _loc9_.looperHit.colliders = removeFromVector(_loc10_,_loc9_.looperHit.colliders);
                     }
                  }
               }
            }
            _loc9_ = _loc9_.next;
         }
         if(!_loc4_)
         {
            param1.collider.isHit = false;
            param1.currentHit.hit = null;
         }
      }
      
      private function hit(param1:LooperCollisionNode, param2:LooperHitNode) : Boolean
      {
         var _loc4_:Emitter = null;
         var _loc5_:Entity = null;
         var _loc3_:Boolean = true;
         trace("collided with " + param2.id.id);
         for each(_loc5_ in param2.looperHit.colliders)
         {
            if(param1.entity == _loc5_)
            {
               _loc3_ = false;
            }
         }
         if(_loc3_ || param2.looperHit.alwaysOn)
         {
            trace("have not already hit " + param2.id.id);
            if(param2.looperHit.type)
            {
               param1.collider.collisionType = param2.looperHit.type;
               param1.collider.hitSpatial = param2.spatial;
               param1.collider.hitDisplay = param2.display;
               param1.collider.hitEdge = param2.edge;
               param1.collider.hitMotion = param2.motion;
               if(param1.player && param1.fsmControl.check(param1.fsmControl.state.type))
               {
                  param2.looperHit.colliders.push(param1.entity);
                  if(param2.hitAudioData)
                  {
                     param1.currentHit.hit = param2.entity;
                     EntityUtils.playAudioAction(param1.hitAudio,param2.hitAudioData);
                  }
                  if(param2.looperHit.emitters)
                  {
                     for each(_loc4_ in param2.looperHit.emitters)
                     {
                        _loc4_.start = true;
                     }
                  }
               }
               else if(!param1.player)
               {
                  if(Boolean(param1.collider.triggerFunction))
                  {
                     param1.collider.triggerFunction(param1.id.id);
                  }
                  param2.looperHit.colliders.push(param1.entity);
                  param1.currentHit.hit = param2.entity;
                  EntityUtils.playAudioAction(param1.hitAudio,param2.hitAudioData);
                  if(param2.looperHit.emitters)
                  {
                     for each(_loc4_ in param2.looperHit.emitters)
                     {
                        _loc4_.start = true;
                     }
                  }
               }
            }
         }
         else
         {
            trace(param1.id.id + " already hit : " + param2.id.id);
         }
         return _loc3_;
      }
      
      private function removeFromVector(param1:Entity, param2:Vector.<Entity>) : Vector.<Entity>
      {
         var _loc4_:uint = 0;
         var _loc3_:Vector.<Entity> = new Vector.<Entity>();
         var _loc5_:uint = param2.indexOf(param1);
         var _loc6_:uint = param2.length;
         _loc4_ = 0;
         while(_loc4_ < _loc6_)
         {
            if(_loc4_ != _loc5_)
            {
               _loc3_.push(param2.pop());
            }
            _loc4_++;
         }
         return _loc3_;
      }
   }
}

