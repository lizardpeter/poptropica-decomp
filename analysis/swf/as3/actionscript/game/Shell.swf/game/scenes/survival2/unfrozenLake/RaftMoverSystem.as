package game.scenes.survival2.unfrozenLake
{
   import ash.core.Entity;
   import ash.core.System;
   import engine.components.Motion;
   import engine.components.Spatial;
   import game.components.entity.Sleep;
   import game.components.hit.EntityIdList;
   
   public class RaftMoverSystem extends System
   {
      
      public var _raft:Entity;
      
      public var _player:Entity;
      
      public var _raftVelocity:Number;
      
      public var _startY:Number;
      
      public var _curY:Number;
      
      public var _onRaft:Boolean = false;
      
      public var _hitRaft:Boolean = false;
      
      public var _count:Number = 0;
      
      public var _raftRotation:Number;
      
      public var _startR:Number;
      
      public var _curR:Number;
      
      public var _rotInc:Number;
      
      public var _maxRot:Number;
      
      public const INITDAMP:Number = 0.7;
      
      public const INC:Number = 60;
      
      public const DAMP:Number = 0.6;
      
      public const MAXX:Number = 3343;
      
      public const MINX:Number = 1767;
      
      public const REBOUND:Number = 3;
      
      public const STEP:Number = 0.05;
      
      public const RANGE:Number = 1.5;
      
      public const RAFTDIST:Number = 10;
      
      public const DISTSTEP:Number = 0.5;
      
      public const RAFTDISTR:Number = 3;
      
      public const DISTSTEPR:Number = 0.25;
      
      public const RADIUS:Number = 240;
      
      public function RaftMoverSystem()
      {
         super();
      }
      
      public function init(__raft:Entity, __player:Entity) : void
      {
         _raft = __raft;
         _player = __player;
         _startY = _curY = _raft.get(Spatial).y;
         _startR = _curR = _raft.get(Spatial).rotation;
         _rotInc = 240 / 3;
      }
      
      override public function update(time:Number) : void
      {
         var motion:Motion = null;
         var xVelocity:Number = NaN;
         var list:EntityIdList = null;
         if(_raft.get(Sleep).sleeping == false)
         {
            motion = _player.get(Motion);
            xVelocity = motion.velocity.x * 0.7;
            list = _raft.get(EntityIdList);
            if(list.entities.length > 0)
            {
               _hitRaft = true;
            }
            else
            {
               _hitRaft = false;
               _onRaft = false;
            }
            if(_raft.get(Spatial).x > 3343 || _raft.get(Spatial).x < 1767)
            {
               _raftVelocity = 0;
            }
            else if(_hitRaft == true && _onRaft == false)
            {
               _raftVelocity = xVelocity;
               _onRaft = true;
            }
            else if(_raftVelocity < -3 || _raftVelocity > 3)
            {
               _raftVelocity -= _raftVelocity * (0.6 / 60);
            }
            else
            {
               _raftVelocity = 0;
            }
            _raft.get(Motion).velocity.x = _raftVelocity;
            _raft.get(Motion).rotation = _curR;
            if(_raft.get(Spatial).x > 3343)
            {
               _raft.get(Spatial).x = 3343 - 3;
            }
            if(_raft.get(Spatial).x < 1767)
            {
               _raft.get(Spatial).x = 1767 + 3;
            }
            _count += 0.05;
            _raft.get(Spatial).y = _curY + Math.sin(_count) * 1.5;
            if(_curY < _startY + 10 && _onRaft == true)
            {
               _curY += 0.5;
            }
            else if(_curY > _startY && _onRaft == false)
            {
               _curY -= 0.5;
            }
            if(_onRaft == true)
            {
               _maxRot = -((_raft.get(Spatial).x - _player.get(Spatial).x) / _rotInc);
               if(_maxRot < 0)
               {
                  if(_curR > _maxRot)
                  {
                     _curR -= 0.25;
                  }
                  if(_curR < _maxRot)
                  {
                     _curR += 0.25;
                  }
               }
               else
               {
                  if(_curR < _maxRot)
                  {
                     _curR += 0.25;
                  }
                  if(_curR > _maxRot)
                  {
                     _curR -= 0.25;
                  }
               }
            }
            else if(_curR < _startR && _onRaft == false)
            {
               _curR += 0.25;
            }
            else if(_curR > _startR && _onRaft == false)
            {
               _curR -= 0.25;
            }
         }
      }
   }
}

