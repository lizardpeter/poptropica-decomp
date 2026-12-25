package game.scenes.arab2.entrance.thiefAttack
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.components.animation.FSMControl;
   import game.components.entity.collider.HazardCollider;
   import game.components.motion.TargetEntity;
   import game.util.CharUtils;
   import game.util.GeomUtils;
   
   public class ThiefAttackSystem extends System
   {
      
      private var _attackers:NodeList;
      
      private var _targets:NodeList;
      
      public function ThiefAttackSystem()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var attacker:ThiefAttackNode = null;
         var closetDistanceSquared:Number = NaN;
         var target:ThiefAttackTargetNode = null;
         var distanceSquared:Number = NaN;
         attacker = this._attackers.head;
         while(attacker)
         {
            closetDistanceSquared = 1.7976931348623157e+308;
            target = this._targets.head;
            while(target)
            {
               distanceSquared = GeomUtils.distSquared(attacker.attack.startX,attacker.attack.startY,target.spatial.x,target.spatial.y);
               if(distanceSquared < attacker.attack._distance * attacker.attack._distance)
               {
                  if(distanceSquared < closetDistanceSquared)
                  {
                     closetDistanceSquared = distanceSquared;
                     if(attacker.attack._target != target.entity)
                     {
                        attacker.attack._target = target.entity;
                        CharUtils.followEntity(attacker.entity,target.entity,new Point());
                        FSMControl(attacker.entity.get(FSMControl)).removeState("jump");
                        attacker.entity.remove(HazardCollider);
                     }
                  }
               }
               target = target.next;
            }
            if(closetDistanceSquared == 1.7976931348623157e+308)
            {
               attacker.attack._target = null;
               TargetEntity(attacker.entity.get(TargetEntity)).target = new Spatial(attacker.attack.startX,attacker.attack.startY);
            }
            attacker = attacker.next;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         var node:ThiefAttackNode = null;
         this._attackers = systemManager.getNodeList(ThiefAttackNode);
         this._targets = systemManager.getNodeList(ThiefAttackTargetNode);
         node = this._attackers.head;
         while(node)
         {
            this.attackNodeAdded(node);
            node = node.next;
         }
         this._attackers.nodeAdded.add(this.attackNodeAdded);
         this._targets.nodeRemoved.add(targetNodeRemoved);
      }
      
      private function targetNodeRemoved(node:ThiefAttackTargetNode) : void
      {
         var attacker:ThiefAttackNode = null;
         attacker = this._attackers.head;
         while(attacker)
         {
            if(attacker.attack._target == node.entity)
            {
               attacker.attack._target = null;
               TargetEntity(attacker.entity.get(TargetEntity)).target = new Spatial(attacker.attack.startX,attacker.attack.startY);
            }
            attacker = attacker.next;
         }
      }
      
      private function attackNodeAdded(node:ThiefAttackNode) : void
      {
         node.entity.add(new TargetEntity());
         node.attack.startX = node.spatial.x;
         node.attack.startY = node.spatial.y;
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(ThiefAttackNode);
         systemManager.releaseNodeList(ThiefAttackTargetNode);
         this._attackers = null;
         this._targets = null;
      }
   }
}

