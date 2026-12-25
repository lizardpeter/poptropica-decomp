package game.scenes.carrot.smelter.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import engine.components.Motion;
   import engine.components.Spatial;
   import game.components.motion.Edge;
   import game.components.motion.MotionControl;
   import game.components.motion.TargetEntity;
   import game.scenes.carrot.smelter.components.Smasher;
   import game.scenes.carrot.smelter.nodes.SmasherNode;
   import game.systems.GameSystem;
   import org.osflash.signals.Signal;
   
   public class SmasherSystem extends GameSystem
   {
      
      private static const CAP_UP_Y:uint = 500;
      
      private static const CAP_DOWN_Y:uint = 730;
      
      private static const CAP_SCALE_STEP:uint = 20;
      
      private static const MIN_WALL_SCALE:Number = 0.21;
      
      private static const MAX_WALL_SCALE:uint = 1;
      
      private static const WALL_SCALE_STEP:Number = 0.1;
      
      private static const WALL_WIDTH:uint = 80;
      
      private static const PLAYER_SCALE_STEP:Number = 0.05;
      
      private static const OFFSET_STEP:Number = 5.1;
      
      private var _targetEntity:TargetEntity;
      
      private var _motionControl:MotionControl;
      
      private var _nodes:NodeList;
      
      private var _hitFlag:Boolean = false;
      
      private var _playerMotion:Motion;
      
      private var _playerSpatial:Spatial;
      
      private var _playerEdge:Edge;
      
      public var _squished:Signal = new Signal();
      
      public var _unsquished:Signal = new Signal();
      
      public function SmasherSystem()
      {
         super(SmasherNode,updateNode);
      }
      
      override public function addToEngine(systemsManager:Engine) : void
      {
         super.addToEngine(systemManager);
         _playerMotion = group.shellApi.player.get(Motion);
         _playerSpatial = group.shellApi.player.get(Spatial);
         _motionControl = group.shellApi.player.get(MotionControl);
         _targetEntity = group.shellApi.player.get(TargetEntity);
         _playerEdge = group.shellApi.player.get(Edge);
      }
      
      private function updateNode(node:SmasherNode, time:Number) : void
      {
         var smasher:Smasher = node.smasher;
         var capSpatial:Spatial = smasher.capSpatial;
         var capMotion:Motion = smasher.capMotion;
         var wallMotion:Motion = smasher.wallMotion;
         var wallSpatial:Spatial = smasher.wallSpatial;
         smasher = node.smasher;
         switch(smasher.state)
         {
            case "start_down":
               if(wallSpatial.scaleY < 1)
               {
                  capMotion.y = 5;
                  wallSpatial.scaleY += 0.1;
               }
               else
               {
                  capSpatial.y = 730;
                  wallSpatial.scaleY = 1;
               }
               checkPlayer(wallMotion,capMotion);
               break;
            case "pause_down":
               capMotion.y = 730;
               wallSpatial.scaleY = 1;
               if(!_hitFlag)
               {
                  checkPlayer(wallMotion,capMotion);
               }
               else
               {
                  _playerSpatial.scaleY = 0.05;
               }
               haltPlayerMove(wallMotion);
               break;
            case "start_up":
               if(_hitFlag)
               {
                  _unsquished.dispatch();
                  _hitFlag = false;
               }
               if(wallSpatial.scaleY > 0.21)
               {
                  capMotion.y -= 20;
                  wallSpatial.scaleY -= 0.1;
               }
               else
               {
                  capMotion.y = 500;
                  wallSpatial.scaleY = 0.21;
               }
               break;
            case "pause_up":
               capMotion.y = 500;
               wallSpatial.scaleY = 0.21;
         }
      }
      
      private function checkPlayer(wallMotion:Motion, capMotion:Motion) : void
      {
         if(wallMotion.x - 80 < _playerMotion.x && _playerMotion.x < wallMotion.x + 80 && _playerSpatial.y > 300)
         {
            if(_playerMotion.y < capMotion.y)
            {
               _playerMotion.y = capMotion.y;
               if(_playerEdge.rectangle.bottom + _playerMotion.y > 730)
               {
                  if(!_hitFlag)
                  {
                     _squished.dispatch();
                  }
                  _motionControl.lockInput = true;
                  _motionControl.moveToTarget = false;
                  _motionControl.inputActive = false;
                  _targetEntity.active = false;
                  if(_playerSpatial.scaleY > 0.05)
                  {
                     _playerSpatial.scaleY -= 0.05;
                  }
                  _hitFlag = true;
               }
            }
         }
      }
      
      private function haltPlayerMove(wallMotion:Motion) : void
      {
         if(_playerMotion.y > 300)
         {
            if(wallMotion.x + 80 - 20 < _playerMotion.x && _playerMotion.x < wallMotion.x + 80 + 30)
            {
               _playerMotion.x = wallMotion.x + 80 + 30;
            }
         }
      }
      
      override public function removeFromEngine(systemsManager:Engine) : void
      {
         systemsManager.releaseNodeList(SmasherNode);
         _nodes = null;
      }
   }
}

