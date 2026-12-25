package game.scenes.myth.mountOlympus3.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import engine.components.Motion;
   import game.data.motion.time.FixedTimestep;
   import game.scenes.myth.mountOlympus3.bossStates.OrbsState;
   import game.scenes.myth.mountOlympus3.bossStates.ZeusState;
   import game.scenes.myth.mountOlympus3.components.Orb;
   import game.scenes.myth.mountOlympus3.nodes.CloudCharacterStateNode;
   import game.scenes.myth.mountOlympus3.nodes.OrbNode;
   import game.scenes.myth.mountOlympus3.nodes.ZeusStateNode;
   import game.systems.GameSystem;
   import game.util.GeomUtils;
   
   public class OrbSystem extends GameSystem
   {
      
      private const HIT:String = "hit";
      
      private const SPAWN:String = "spawn";
      
      private const SHOOT:String = "shoot";
      
      private var _playerNode:CloudCharacterStateNode;
      
      private var _zeusNode:ZeusStateNode;
      
      public function OrbSystem()
      {
         super(OrbNode,nodeUpdate);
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
         super.addToEngine(systemManager);
      }
      
      private function nodeUpdate(node:OrbNode, time:Number) : void
      {
         var next:OrbNode = null;
         var orb:Orb = node.orb;
         var state:OrbsState = _zeusNode.fsmControl.getState("orbs") as OrbsState;
         if(orb.timer > orb.duration && orb.state != "end" && orb.state != "off")
         {
            orb.state = "end";
         }
         switch(orb.state)
         {
            case "off":
               if(_zeusNode.boss.orbEnd)
               {
                  _zeusNode.boss.orbEnd = false;
                  _zeusNode.spatial.rotation = 0;
                  state.setInvincible(false);
                  ZeusState(_zeusNode.fsmControl.state).moveToNext();
               }
               break;
            case "spawn":
               node.audio.playCurrentAction("spawn");
               node.display.visible = true;
               node.motion.zeroMotion();
               orb.orbitStep = -orb.startOrbitStep;
               node.spatial.x = orb.orbitTarget.x + orb.radius * Math.sin(orb.orbitStep);
               node.spatial.y = orb.orbitTarget.y - orb.radius * Math.cos(orb.orbitStep);
               orb.state = "orbit";
               node.hazard.active = true;
               _zeusNode.boss.activeOrbs++;
               break;
            case "orbit":
               orbit(node);
               if(orb.orbitStep > 0)
               {
                  orb.orbitStep = 0;
                  orb.state = "full_orbit";
                  next = node.next as OrbNode;
                  if(next)
                  {
                     next.orb.state = "spawn";
                     next.sleep.sleeping = false;
                  }
               }
               break;
            case "full_orbit":
               orbit(node);
               break;
            case "home":
               orb.timer++;
               homing(node);
               break;
            case "drift":
               orb.timer++;
               drift(node);
               break;
            case "end":
               orb.timer = 0;
               end(node);
         }
      }
      
      private function end(node:OrbNode) : void
      {
         node.display.visible = false;
         node.orb.state = "off";
         node.hazard.active = false;
         node.spatial.x = -100;
         node.spatial.y = -100;
         node.motion.zeroMotion();
         _zeusNode.boss.activeOrbs--;
         if(_zeusNode.boss.activeOrbs == 0)
         {
            _zeusNode.boss.orbEnd = true;
         }
      }
      
      private function drift(node:OrbNode) : void
      {
         checkHit(node);
      }
      
      private function orbit(node:OrbNode) : void
      {
         var orb:Orb = node.orb;
         orb.orbitStep += orb.increment;
         node.motion.x = orb.orbitTarget.x + orb.radius * Math.sin(orb.orbitStep);
         node.motion.y = orb.orbitTarget.y - orb.radius * Math.cos(orb.orbitStep);
         if(orb.orbitStep >= 3 * 3.141592653589793)
         {
            node.audio.playCurrentAction("shoot");
            orb.state = "home";
         }
      }
      
      private function homing(node:OrbNode) : void
      {
         if(node.orb.timer > 100)
         {
            node.orb.state = "drift";
         }
         var motion:Motion = node.motion;
         var dist:Number = GeomUtils.dist(motion.x,motion.y,_playerNode.spatial.x,_playerNode.spatial.y);
         var dx:Number = _playerNode.motion.x - motion.x;
         var dy:Number = _playerNode.motion.y - motion.y;
         dist = 30 / dist;
         motion.velocity.x = 0.98 * (motion.velocity.x + dist * dx);
         motion.velocity.y = 0.98 * (motion.velocity.y + dist * dy);
         checkHit(node);
      }
      
      private function checkHit(node:OrbNode) : void
      {
         if(node.hazard.collided)
         {
            node.hazard.collided = false;
            node.audio.playCurrentAction("hit");
            node.orb.state = "end";
         }
      }
   }
}

