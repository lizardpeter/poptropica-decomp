package game.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import engine.DynamicSystem;
   import engine.components.SpatialOffset;
   import engine.managers.GroupManager;
   import game.nodes.ParticleNode;
   import game.util.EntityUtils;
   import org.flintparticles.common.counters.Random;
   import org.flintparticles.common.counters.Steady;
   import org.flintparticles.twoD.emitters.Emitter2D;
   
   public class ParticleSystem extends DynamicSystem
   {
      
      private var nodes:NodeList;
      
      [Inject]
      public var _groupManager:GroupManager;
      
      public function ParticleSystem()
      {
         super();
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         nodes = param1.getNodeList(ParticleNode);
         nodes.nodeRemoved.add(nodeRemoved);
         super._defaultPriority = 10;
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:ParticleNode = null;
         var _loc4_:Emitter2D = null;
         var _loc3_:SpatialOffset = null;
         _loc2_ = nodes.head;
         while(_loc2_)
         {
            if(EntityUtils.sleeping(_loc2_.entity))
            {
               if(_loc2_.emitter.removeOnSleep)
               {
                  _groupManager.removeEntity(_loc2_.entity);
               }
            }
            else
            {
               _loc4_ = _loc2_.emitter.emitter;
               if(_loc4_ != null)
               {
                  _loc4_.x = _loc2_.spatial.x;
                  _loc4_.y = _loc2_.spatial.y;
                  _loc4_.rotation = _loc2_.spatial.rotation;
                  _loc3_ = _loc2_.entity.get(SpatialOffset);
                  if(_loc3_ != null)
                  {
                     _loc4_.x = _loc2_.spatial.x + _loc3_.x;
                     _loc4_.y = _loc2_.spatial.y + _loc3_.y;
                     _loc4_.rotation = _loc2_.spatial.rotation + _loc3_.rotation;
                  }
                  if(_loc2_.emitter.start)
                  {
                     _loc2_.emitter.start = false;
                     _loc4_.start();
                  }
                  if(_loc2_.emitter.pause)
                  {
                     _loc2_.emitter.pause = false;
                     _loc4_.pause();
                  }
                  if(_loc2_.emitter.resume)
                  {
                     _loc2_.emitter.resume = false;
                     _loc4_.resume();
                  }
                  if(_loc2_.emitter.stop)
                  {
                     _loc2_.emitter.stop = false;
                     _loc4_.stop();
                  }
                  _loc4_.update(param1);
                  if(_loc2_.emitter.remove)
                  {
                     if(_loc4_.counter is Steady)
                     {
                        Steady(_loc4_.counter).rate = 0;
                     }
                     else if(_loc4_.counter is Random)
                     {
                        Random(_loc4_.counter).stop();
                     }
                     if(_loc4_.particles.length == 0)
                     {
                        _groupManager.removeEntity(_loc2_.entity);
                     }
                  }
               }
            }
            _loc2_ = _loc2_.next;
         }
      }
      
      private function nodeRemoved(param1:ParticleNode) : void
      {
         param1.emitter.emitter.stop();
         param1.emitter.emitter.removeAllInitializers();
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(ParticleNode);
         nodes = null;
      }
   }
}

