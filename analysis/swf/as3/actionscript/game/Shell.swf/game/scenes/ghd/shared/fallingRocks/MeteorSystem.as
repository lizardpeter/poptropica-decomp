package game.scenes.ghd.shared.fallingRocks
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import com.greensock.easing.Linear;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.components.Emitter;
   import game.components.entity.Children;
   import game.components.entity.collider.WallCollider;
   import game.components.hit.Bounce;
   import game.components.hit.CurrentHit;
   import game.components.hit.Platform;
   import game.components.hit.Wall;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.hit.WallHitNode;
   import game.scenes.deepDive2.predatorArea.particles.GlassParticles;
   import game.scenes.ghd.shared.groundShadows.GroundShadow;
   import game.systems.GameSystem;
   import game.util.AudioUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.MotionUtils;
   
   public class MeteorSystem extends GameSystem
   {
      
      private var rockList:NodeList;
      
      private var player:Entity;
      
      private const ROCK_SMASH:String = "effects/large_stone_01.mp3";
      
      private const HIT_SOUND:String = "effects/rock_hit_03.mp3";
      
      private const FALL_SOUND:String = "effects/object_fall_01.mp3";
      
      private var wallList:NodeList;
      
      private var targetRadius:Number = 200;
      
      public function MeteorSystem()
      {
         super(MeteorNode,nodeUpdate,nodeAdded,nodeRemoved);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         super._defaultPriority = 12;
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         super.addToEngine(systemManager);
         player = group.shellApi.player;
         rockList = systemManager.getNodeList(MeteorHitRockNode);
         wallList = systemManager.getNodeList(WallHitNode);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         super.removeFromEngine(systemManager);
      }
      
      public function nodeUpdate(node:MeteorNode, time:Number) : void
      {
         var shad:Entity = null;
         var curhit:Entity = null;
         var hitRock:Boolean = false;
         var rock:Entity = null;
         var rockDisp:Display = null;
         var child:Entity = null;
         var i:int = 0;
         var rockNode:MeteorHitRockNode = rockList.head;
         var meteorEnt:Entity = node.entity;
         var meteor:Meteor = node.meteor;
         var spat:Spatial = node.spatial;
         var disp:Display = node.display;
         switch(meteor.state)
         {
            case "falling":
               node.hazard.active = true;
               shad = node.child.getChildByName("shadow");
               if(shad)
               {
                  GroundShadow(shad.get(GroundShadow)).on = true;
               }
               curhit = CurrentHit(meteorEnt.get(CurrentHit)).hit;
               hitRock = false;
               if(rockNode && curhit)
               {
                  rockNode = rockList.head;
                  while(rockNode)
                  {
                     rock = rockNode.entity;
                     rockDisp = rockNode.display;
                     for(i = 0; i < rockNode.child.children.length; )
                     {
                        child = rockNode.child.children[i];
                        if(curhit.get(Id).id == child.get(Id).id || curhit.get(Id).id == rock.get(Id).id)
                        {
                           explode(node,rockNode);
                           hitRock = true;
                           return;
                        }
                        if(WallCollider(meteorEnt.get(WallCollider)).isHit)
                        {
                           hitRock = wallCheck(node,rockNode,child);
                        }
                        i++;
                     }
                     rockNode = rockNode.next;
                  }
                  if(!hitRock && !curhit.has(Bounce))
                  {
                     explode(node);
                  }
               }
               break;
            case "explode":
               updateExplode(node,time);
               break;
            case "resetting":
               meteor.respawnTimer += time;
               if(meteor.respawnTimer > meteor.respawnDelay)
               {
                  meteor.respawnTimer = 0;
                  launchMeteor(node);
               }
         }
      }
      
      private function wallCheck(node:MeteorNode, rockNode:MeteorHitRockNode, child:Entity) : Boolean
      {
         var wallNode:WallHitNode = wallList.head;
         wallNode = wallList.head;
         while(wallNode)
         {
            if(wallNode.id.id == child.get(Id).id)
            {
               if(wallNode.hits.entities.indexOf("meteor") != -1)
               {
                  explode(node,rockNode);
                  return true;
               }
            }
            wallNode = wallNode.next;
         }
         return false;
      }
      
      private function updateExplode(node:MeteorNode, time:Number) : void
      {
         node.meteor.respawnTimer += time;
         if(Emitter(node.child.getChildByName("emitter").get(Emitter)).emitter.particles.length <= 0)
         {
            node.meteor.respawnTimer = 0;
            node.meteor.state = "resetting";
         }
      }
      
      private function explode(node:MeteorNode, rockNode:MeteorHitRockNode = null) : void
      {
         var child:Entity = null;
         var rockEnt:Entity = null;
         var rock:MeteorHitRock = null;
         var rockDisplay:Display = null;
         var rockChilds:Children = null;
         var i:int = 0;
         var meteorEnt:Entity = node.entity;
         var mChilds:Children = node.child;
         node.meteor.state = "explode";
         MotionUtils.zeroMotion(meteorEnt);
         node.display.visible = false;
         child = mChilds.getChildByName("emitter");
         if(child.has(Emitter))
         {
            GlassParticles(child.get(Emitter).emitter).spark(50,160);
            AudioUtils.playSoundFromEntity(meteorEnt,"effects/large_stone_01.mp3",600,0.35,1,Linear.easeInOut);
         }
         node.hazard.active = false;
         node.motion.zeroAcceleration();
         node.motion.zeroMotion();
         if(node.meteor.impactSig != null)
         {
            node.meteor.impactSig.dispatch(meteorEnt);
         }
         if(rockNode)
         {
            rockEnt = rockNode.entity;
            rockEnt.remove(Platform);
            rockEnt.remove(Wall);
            rock = rockNode.rock;
            rockDisplay = rockNode.display;
            rockChilds = rockNode.child;
            for(i = 0; i < rockChilds.children.length; )
            {
               child = rockChilds.children[i];
               if(child.has(Wall))
               {
                  child.remove(Wall);
               }
               else if(child.has(Platform))
               {
                  child.remove(Platform);
               }
               else if(child.has(Emitter))
               {
                  GlassParticles(child.get(Emitter).emitter).spark(50,160);
               }
               i++;
            }
            if(rock.onHitSignal != null)
            {
               rock.onHitSignal.dispatch(rockEnt);
            }
            rockDisplay.visible = false;
            rockNode.rock.hit = true;
         }
      }
      
      private function launchMeteor(node:MeteorNode) : void
      {
         var meteor:Meteor = node.meteor;
         var pPos:Point = EntityUtils.getPosition(player);
         var mPos:Point = new Point();
         var mDisplay:Display = node.display;
         mDisplay.visible = true;
         meteor.state = "falling";
         mPos.x = GeomUtils.randomInRange(pPos.x - targetRadius * 1.5,pPos.x + targetRadius * 0.5);
         mPos.y = pPos.y - 800;
         EntityUtils.position(node.entity,mPos.x,mPos.y);
         node.motion.acceleration = new Point(0,meteor.fallSpeed);
         meteor.spinRate = 30 + GeomUtils.randomInt(-90,60);
         var motion:Motion = node.motion;
         motion.velocity.x = meteor.xDrift;
         motion.rotationVelocity = meteor.spinRate;
         AudioUtils.playSoundFromEntity(node.entity,"effects/object_fall_01.mp3",800,0.5,1.5,Linear.easeInOut);
      }
      
      public function nodeAdded(node:MeteorNode) : void
      {
      }
      
      public function nodeRemoved(node:MeteorNode) : void
      {
      }
   }
}

