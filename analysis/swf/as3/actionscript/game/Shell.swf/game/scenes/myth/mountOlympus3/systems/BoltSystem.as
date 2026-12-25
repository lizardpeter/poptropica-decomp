package game.scenes.myth.mountOlympus3.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import engine.components.Audio;
   import engine.components.Motion;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import game.components.motion.Edge;
   import game.data.motion.time.FixedTimestep;
   import game.scenes.myth.mountOlympus3.bossStates.ZeusState;
   import game.scenes.myth.mountOlympus3.components.Bolt;
   import game.scenes.myth.mountOlympus3.nodes.BoltNode;
   import game.scenes.myth.mountOlympus3.nodes.CloudCharacterStateNode;
   import game.scenes.myth.mountOlympus3.nodes.ZeusStateNode;
   import game.systems.GameSystem;
   import game.util.GeomUtils;
   
   public class BoltSystem extends GameSystem
   {
      
      private static const EFFECTS:String = "effects";
      
      private static const HIT:String = "hit";
      
      private static const REFLECT:String = "reflect";
      
      private static const SPAWN:String = "spawn";
      
      private static const STOP:String = "stop";
      
      private var _playerNode:CloudCharacterStateNode;
      
      private var _zeusNode:ZeusStateNode;
      
      private var _rotationUnit:Number;
      
      public function BoltSystem()
      {
         super(BoltNode,updateNode);
         super._defaultPriority = 10;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         var playerNode:NodeList = systemManager.getNodeList(CloudCharacterStateNode);
         var zeusNode:NodeList = systemManager.getNodeList(ZeusStateNode);
         _playerNode = playerNode.head as CloudCharacterStateNode;
         _zeusNode = zeusNode.head as ZeusStateNode;
         _rotationUnit = 360 / _zeusNode.boss.maxBolts;
         super.addToEngine(systemManager);
      }
      
      private function updateNode(node:BoltNode, time:Number) : void
      {
         var startX:int = 0;
         var startY:int = 0;
         var radians:Number = NaN;
         var bolt:Bolt = node.bolt;
         var motion:Motion = node.motion;
         var audio:Audio = node.audio;
         switch(bolt.state)
         {
            case "off":
               break;
            case "spawn":
               node.audio.stopAll("effects");
               audio.playCurrentAction("spawn");
               node.display.visible = true;
               motion.zeroMotion();
               if(bolt.isEnemy)
               {
                  bolt.rotation = bolt.index * _rotationUnit;
                  startX = _zeusNode.motion.x;
                  startY = _zeusNode.motion.y;
               }
               else
               {
                  startX = _playerNode.motion.x;
                  startY = _playerNode.motion.y;
               }
               radians = GeomUtils.degreeToRadian(bolt.rotation);
               node.spatial.rotation = bolt.rotation;
               node.spatial.x = startX + Math.cos(radians) * bolt.radiusFromSource;
               node.spatial.y = startY + Math.sin(radians) * bolt.radiusFromSource;
               motion.velocity.x = Math.cos(radians) * bolt.speed;
               motion.velocity.y = Math.sin(radians) * bolt.speed;
               bolt.timer = 0;
               bolt.state = "flying";
               break;
            case "flying":
               if(bolt.isEnemy)
               {
                  if(_playerNode.fsmControl.state.type != "cloudHurt" && checkForCollision(node,_playerNode.motion,_playerNode.edge))
                  {
                     node.audio.stopAll("effects");
                     node.audio.playCurrentAction("hit");
                     bolt.state = "end";
                     _playerNode.hazardCollider.isHit = true;
                     _playerNode.hazardCollider.coolDown = 0.2;
                     _playerNode.hazardCollider.interval = 0.1;
                     _playerNode.motion.acceleration.x = motion.velocity.x * 10;
                     _playerNode.motion.acceleration.y = motion.velocity.y * 10;
                     _playerNode.fsmControl.setState("cloudHurt");
                     break;
                  }
               }
               else if(checkForCollision(node,_zeusNode.motion,_zeusNode.edge))
               {
                  _zeusNode.audio.stopAll("effects");
                  if(!_zeusNode.boss.invincible)
                  {
                     _zeusNode.audio.playCurrentAction("hit");
                     if(_zeusNode.boss.health <= 0)
                     {
                        super.group.shellApi.triggerEvent("zeus_downed");
                        _zeusNode.fsmControl.setState("defeat");
                     }
                     else
                     {
                        ZeusState(_zeusNode.fsmControl.state).hurt(bolt.damage);
                     }
                     bolt.state = "end";
                  }
                  else
                  {
                     node.audio.playCurrentAction("reflect");
                     motion.velocity.x *= -1;
                     motion.velocity.y *= -1;
                     bolt.zeusReflected = true;
                     bolt.isEnemy = true;
                  }
                  break;
               }
               bolt.timer += time;
               if(motion.x < -30 || motion.x > 2740 || motion.y > 1640 || motion.y < -30)
               {
                  bolt.state = "end";
               }
               else if(bolt.timer > bolt.duration)
               {
                  bolt.state = "end";
               }
               break;
            case "end":
               node.display.visible = false;
               bolt.timer = 0;
               motion.zeroMotion();
               bolt.state = "off";
               node.sleep.sleeping = true;
               if(bolt.isEnemy)
               {
                  if(bolt.zeusReflected)
                  {
                     bolt.zeusReflected = false;
                     bolt.isEnemy = false;
                     _playerNode.bolts.pool.release(node.entity,"player_bolt");
                  }
                  else
                  {
                     _zeusNode.boss.activeBolts--;
                     _zeusNode.entityPool.pool.release(node.entity,"boss_bolt");
                  }
               }
               else
               {
                  _playerNode.bolts.pool.release(node.entity,"player_bolt");
               }
         }
      }
      
      private function checkForCollision(node:BoltNode, targetMotion:Motion, targetEdge:Edge) : Boolean
      {
         var motion:Motion = node.motion;
         var sprite:Sprite = node.display.displayObject as Sprite;
         var boltBounds:Rectangle = sprite.getBounds(sprite.parent);
         boltBounds.x = motion.x - boltBounds.width / 2;
         boltBounds.y = motion.y - boltBounds.height / 2;
         var topLeftToBotRight:Boolean = motion.x < 0 && motion.y < 0 || motion.x > 0 && motion.y > 0;
         var targetBounds:Rectangle = new Rectangle(targetMotion.x + targetEdge.rectangle.left,targetMotion.y + targetEdge.rectangle.top,targetEdge.rectangle.width,targetEdge.rectangle.height);
         return GeomUtils.lineRectCollision(targetBounds,boltBounds,topLeftToBotRight);
      }
   }
}

