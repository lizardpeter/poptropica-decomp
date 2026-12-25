package game.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.group.Scene;
   import engine.systems.CameraSystem;
   import flash.geom.Point;
   import game.nodes.ParticleMovementNode;
   import org.flintparticles.twoD.particles.Particle2D;
   
   public class ParticleMovementSystem extends System
   {
      
      private var emitters:NodeList;
      
      private var camera:CameraSystem;
      
      private var previous:Point;
      
      public function ParticleMovementSystem(param1:Scene)
      {
         super();
         this.camera = param1.shellApi.camera;
         this.previous = new Point(-camera.x,-camera.y);
      }
      
      override public function update(param1:Number) : void
      {
         var _loc5_:Array = null;
         var _loc4_:Particle2D = null;
         var _loc6_:ParticleMovementNode = null;
         var _loc3_:uint = 0;
         if(-camera.x == previous.y && -camera.y == previous.y)
         {
            return;
         }
         var _loc7_:Number = -camera.x - previous.x;
         var _loc2_:Number = -camera.y - previous.y;
         _loc6_ = this.emitters.head;
         while(_loc6_)
         {
            _loc5_ = _loc6_.emitter.emitter.particlesArray;
            _loc3_ = 0;
            while(_loc3_ < _loc5_.length)
            {
               _loc4_ = _loc5_[_loc3_];
               _loc4_.x = _loc4_.x - _loc7_;
               _loc4_.y -= _loc2_;
               _loc3_++;
            }
            _loc6_ = _loc6_.next;
         }
         this.previous.x = -this.camera.x;
         this.previous.y = -this.camera.y;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         this.emitters = param1.getNodeList(ParticleMovementNode);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(ParticleMovementNode);
         this.emitters = null;
      }
   }
}

