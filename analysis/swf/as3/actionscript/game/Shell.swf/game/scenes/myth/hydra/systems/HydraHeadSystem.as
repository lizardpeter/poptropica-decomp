package game.scenes.myth.hydra.systems
{
   import ash.core.Engine;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import game.components.hit.Hazard;
   import game.components.timeline.Timeline;
   import game.scenes.myth.hydra.components.HydraControlComponent;
   import game.scenes.myth.hydra.components.HydraHeadComponent;
   import game.scenes.myth.hydra.components.HydraNeckComponent;
   import game.scenes.myth.hydra.nodes.HydraHeadNode;
   import game.systems.GameSystem;
   
   public class HydraHeadSystem extends GameSystem
   {
      
      private static const BASE_ROTATION:int = 50;
      
      private static const DEG_MODIFIER:Number = 3;
      
      private static const DEG_PER_RAD:Number = 57.29577951308232;
      
      private static const THICKNESS:Number = 38;
      
      private static const BORDER_THICKNESS:Number = 42;
      
      private static const MAX:Number = 0.4;
      
      private static const COLOR:uint = 7317142;
      
      private static const BORDER_COLOR:uint = 2834490;
      
      private static const ATTACK_OFFSET_X:int = 10;
      
      private static const ATTACK_OFFSET_Y:int = 200;
      
      private static const BOUNCE_Y:int = -400;
      
      private static const NORMAL:String = "normal";
      
      private static const RESET:String = "reset";
      
      private static const SEEK:String = "seek";
      
      private static const NOTICE:String = "notice";
      
      private static const SHAKE:String = "shake";
      
      private static const HUNGRY:String = "hungry";
      
      private static const ATTACK:String = "attack";
      
      private static const RETREAT:String = "retreat";
      
      private static const HIT:String = "hit";
      
      private static const KILL:String = "kill";
      
      private static const FALL:String = "fall";
      
      private static const DEAD:String = "dead";
      
      private static const BITE:String = "bite";
      
      private static const IDLE:String = "idle";
      
      private var _hydraControl:HydraControlComponent;
      
      private var playerSpatial:Spatial;
      
      private var playerMotion:Motion;
      
      private var playerDisplay:DisplayObject;
      
      public function HydraHeadSystem(hydraControl:HydraControlComponent)
      {
         _hydraControl = hydraControl;
         super(HydraHeadNode,updateNode);
         super.fixedTimestep = 0.03333333333333333;
      }
      
      private function updateNode(node:HydraHeadNode, time:Number) : void
      {
         var hitDisplay:Display = null;
         var deltaX:Number = NaN;
         var timeline:Timeline = null;
         var attackHead:int = 0;
         var audio:Audio = node.audio;
         var spatial:Spatial = node.spatial;
         var neck:HydraNeckComponent = node.neckComponent;
         var head:HydraHeadComponent = node.headComponent;
         var headNumber:Number = head.headNumber;
         if(!_hydraControl.defeated)
         {
            if(node.id.id == "hit0" && Math.random() * 100 > 99)
            {
               audio.playCurrentAction("idle");
            }
            switch(head.state)
            {
               case "dead":
                  break;
               case "normal":
                  neck.time += time;
                  moveNeck(node,time);
                  if(!_hydraControl.isAttacking)
                  {
                     _hydraControl.idleTimer++;
                     if(_hydraControl.idleTimer > 90)
                     {
                        do
                        {
                           attackHead = Math.round(Math.random() * 4);
                        }
                        while(!_hydraControl.activeHeads[attackHead]);
                        _hydraControl.isAttacking = true;
                        _hydraControl.attackHead = attackHead;
                        _hydraControl.idleTimer = 0;
                     }
                  }
                  else if(head.headNumber == _hydraControl.attackHead)
                  {
                     head.state = "seek";
                  }
                  break;
               case "seek":
                  deltaX = playerSpatial.x - neck.anchor.x;
                  if(!(deltaX < 40 || deltaX > 660))
                  {
                     head.attackTargetX = playerSpatial.x;
                     head.attackTargetY = playerSpatial.y;
                     head.seekTargetX = spatial.x - 10;
                     head.seekTargetY = spatial.y - 200;
                     timeline = head.headTimeline;
                     timeline.gotoAndStop("notice");
                     seekTo(node);
                     head.state = "notice";
                     audio.playCurrentAction("notice");
                  }
                  else
                  {
                     neck.time += time;
                     if(neck.time > 3)
                     {
                        head.state = "normal";
                        neck.time = 0;
                        _hydraControl.isAttacking = false;
                     }
                     moveNeck(node,time);
                  }
                  break;
               case "notice":
                  head.stretch = true;
                  neckThrust(node,time);
                  break;
               case "shake":
                  head.stretch = false;
                  head.attack = false;
                  switch(head.headTimeline.currentFrameData.label)
                  {
                     case "notice":
                        head.stretch = true;
                        break;
                     case "hungry":
                        head.attack = true;
                        break;
                     case "hit":
                        if(!head.hit)
                        {
                           head.removeHit();
                           head.attack = true;
                           head.hit = true;
                        }
                  }
                  shakeHead(node,time);
                  break;
               case "hungry":
                  head.seekTargetX = head.attackTargetX;
                  head.seekTargetY = head.attackTargetY;
                  seekTo(node);
                  head.state = "attack";
                  audio.playCurrentAction("attack");
                  head.hittable = true;
                  break;
               case "attack":
                  head.attack = true;
                  neckThrust(node,time);
                  break;
               case "reset":
                  head.attack = false;
                  _hydraControl.isAttacking = false;
                  resetHead(node,time);
                  break;
               case "kill":
                  killHead(node);
                  break;
               case "fall":
                  head.dead = true;
                  headFall(node,time);
            }
            hitDisplay = node.display;
            if(head.hittable)
            {
               hitDisplay = head.hitDisplay;
               if(playerMotion.velocity.y > 0)
               {
                  if(hitDisplay.displayObject.hitTestObject(playerDisplay))
                  {
                     setHit(node);
                     audio.playCurrentAction("hit");
                  }
               }
            }
            if(_hydraControl.deadHeads == 5)
            {
               group.shellApi.triggerEvent("hydra_defeated");
               _hydraControl.defeated = true;
            }
         }
         else
         {
            switch(head.state)
            {
               case "kill":
                  killHead(node);
                  break;
               case "fall":
                  head.dead = true;
                  headFall(node,time);
                  break;
               case "dead":
            }
         }
      }
      
      private function moveNeck(node:HydraHeadNode, time:Number) : void
      {
         var number:Number = NaN;
         var lastJoint:Spatial = null;
         var neck:HydraNeckComponent = node.neckComponent;
         var currentJoint:Spatial = neck.joints[0];
         var ghostJoint:Spatial = neck.joints[0];
         neck.pointTime[0] += time;
         currentJoint.rotation = neck.angle + Math.sin(node.neckComponent.pointTime[0]);
         currentJoint.x = neck.segLength * Math.cos(currentJoint.rotation);
         currentJoint.y = neck.segLength * Math.sin(currentJoint.rotation);
         ghostJoint.rotation = currentJoint.rotation;
         ghostJoint.x = currentJoint.x;
         ghostJoint.y = currentJoint.y;
         for(number = 1; number < node.neckComponent.joints.length; )
         {
            lastJoint = currentJoint;
            currentJoint = neck.joints[number];
            ghostJoint = neck.ghostJoints[number];
            neck.pointTime[number] += time * (number + 1);
            currentJoint.rotation = neck.angle + 0.4 * Math.sin(neck.pointTime[number]);
            currentJoint.x = lastJoint.x + neck.segLength * Math.cos(currentJoint.rotation);
            currentJoint.y = lastJoint.y + neck.segLength * Math.sin(currentJoint.rotation);
            ghostJoint.rotation = currentJoint.rotation;
            ghostJoint.x = currentJoint.x;
            ghostJoint.y = currentJoint.y;
            number++;
         }
         drawNeck(node);
      }
      
      private function drawNeck(node:HydraHeadNode) : void
      {
         var number:Number = NaN;
         var currentJoint:Spatial = null;
         var nextJoint:Spatial = null;
         var head:HydraHeadComponent = node.headComponent;
         var neck:HydraNeckComponent = node.neckComponent;
         var length:Number = neck.joints.length - 1;
         if(head.stretch)
         {
            length--;
         }
         if(head.dead)
         {
            length -= 2;
         }
         var clip:MovieClip = neck.anchor;
         clip.graphics.clear();
         clip.graphics.lineStyle(42,2834490);
         clip.graphics.moveTo(0,0);
         for(number = 0; number < length; )
         {
            currentJoint = neck.joints[number];
            nextJoint = neck.joints[number + 1];
            clip.graphics.curveTo(currentJoint.x,currentJoint.y,(currentJoint.x + nextJoint.x) / 2,(currentJoint.y + nextJoint.y) / 2);
            number++;
         }
         clip.graphics.lineStyle(38,7317142);
         clip.graphics.moveTo(0,0);
         for(number = 0; number < length; )
         {
            currentJoint = neck.joints[number];
            nextJoint = neck.joints[number + 1];
            clip.graphics.curveTo(currentJoint.x,currentJoint.y,(currentJoint.x + nextJoint.x) / 2,(currentJoint.y + nextJoint.y) / 2);
            number++;
         }
         moveHead(node);
      }
      
      private function moveHead(node:HydraHeadNode) : void
      {
         var length:int = node.neckComponent.joints.length - 1;
         var head:HydraHeadComponent = node.headComponent;
         var neck:HydraNeckComponent = node.neckComponent;
         var yModifier:int = 0;
         var xModifier:int = 0;
         if(head.attack)
         {
            length--;
         }
         if(head.stretch)
         {
            length--;
            yModifier = 20;
            xModifier = -10;
         }
         if(head.dead)
         {
            length -= 2;
         }
         var endJoint:Spatial = neck.joints[length];
         var spatial:Spatial = node.spatial;
         var displaySpatial:Spatial = head.headSpatial;
         spatial.x = endJoint.x + neck.anchor.x + xModifier;
         spatial.y = endJoint.y + neck.anchor.y + yModifier;
         spatial.rotation = neck.angle + 0.4 * Math.sin(neck.pointTime[3]);
         displaySpatial.rotation = spatial.rotation;
         if(head.state == "fall")
         {
            displaySpatial.rotation = 90;
         }
      }
      
      private function seekTo(node:HydraHeadNode) : void
      {
         var number:Number = NaN;
         var currentJoint:Spatial = null;
         var head:HydraHeadComponent = node.headComponent;
         var neck:HydraNeckComponent = node.neckComponent;
         var deltaX:Number = (head.seekTargetX - neck.anchor.x) / neck.numPoints;
         var deltaY:Number = (head.seekTargetY - neck.anchor.y) / neck.numPoints;
         for(number = neck.stiffJoints.length - 1; number >= 0; )
         {
            currentJoint = neck.stiffJoints[number];
            currentJoint.x = (number + 1) * deltaX;
            currentJoint.y = (number + 1) * deltaY;
            number--;
         }
         neck.time = 0;
      }
      
      private function shakeHead(node:HydraHeadNode, time:Number) : void
      {
         var number:Number = NaN;
         var currentJoint:Spatial = null;
         var currentLabel:String = null;
         var head:HydraHeadComponent = node.headComponent;
         var neck:HydraNeckComponent = node.neckComponent;
         for(number = neck.joints.length - 1; number >= 0; )
         {
            currentJoint = neck.joints[number];
            currentJoint.x = neck.stiffJoints[number].x - 4 + 8 * Math.random();
            currentJoint.y = neck.stiffJoints[number].y - 4 + 8 * Math.random();
            number--;
         }
         drawNeck(node);
         neck.time -= time * 2;
         if(neck.time < 0)
         {
            switch(currentLabel = head.headTimeline.currentFrameData.label)
            {
               case "notice":
                  head.headTimeline.gotoAndStop("hungry");
                  head.stretch = false;
                  head.attack = true;
                  head.state = "hungry";
                  break;
               case "hungry":
                  head.headTimeline.gotoAndStop("normal");
                  neck.time = 0;
                  head.state = "reset";
                  head.hittable = false;
                  break;
               case "hit":
                  head.headTimeline.gotoAndStop("dead");
                  computeFall(node);
                  head.state = "kill";
            }
         }
      }
      
      private function neckThrust(node:HydraHeadNode, time:Number) : void
      {
         var number:Number = NaN;
         var currentJoint:Spatial = null;
         var head:HydraHeadComponent = node.headComponent;
         var neck:HydraNeckComponent = node.neckComponent;
         var modifier:Number = Math.sin(neck.time);
         var minus:Number = 1 - modifier;
         neck.time += time * 5;
         computeWave(node,time);
         for(number = neck.joints.length - 1; number >= 0; )
         {
            currentJoint = neck.joints[number];
            currentJoint.x = modifier * neck.stiffJoints[number].x + minus * neck.ghostJoints[number].x;
            currentJoint.y = modifier * neck.stiffJoints[number].y + minus * neck.ghostJoints[number].y;
            number--;
         }
         drawNeck(node);
         if(neck.time >= 3.141592653589793 / 2)
         {
            for(number = 1; number < neck.stiffJoints.length; )
            {
               currentJoint = neck.stiffJoints[number];
               currentJoint.x = neck.joints[number].x;
               currentJoint.y = neck.joints[number].y;
               number++;
            }
            head.state = "shake";
         }
      }
      
      private function computeWave(node:HydraHeadNode, time:Number) : void
      {
         var number:Number = NaN;
         var lastJoint:Spatial = null;
         var neck:HydraNeckComponent = node.neckComponent;
         var ghostJoint:Spatial = neck.ghostJoints[0];
         neck.pointTime[0] += time;
         ghostJoint.rotation = neck.angle + Math.sin(neck.pointTime[0]);
         ghostJoint.x = neck.segLength * Math.cos(ghostJoint.rotation);
         ghostJoint.y = neck.segLength * Math.sin(ghostJoint.rotation);
         for(number = 1; number < neck.ghostJoints.length; )
         {
            lastJoint = ghostJoint;
            ghostJoint = neck.ghostJoints[number];
            neck.pointTime[number] += time;
            ghostJoint.rotation = neck.angle + 0.4 * Math.sin(neck.pointTime[number]);
            ghostJoint.x = lastJoint.x + neck.segLength * Math.cos(ghostJoint.rotation);
            ghostJoint.y = lastJoint.y + neck.segLength * Math.sin(ghostJoint.rotation);
            number++;
         }
      }
      
      private function computeFall(node:HydraHeadNode) : void
      {
         var number:int = 0;
         var lastJoint:Spatial = null;
         var head:HydraHeadComponent = node.headComponent;
         var neck:HydraNeckComponent = node.neckComponent;
         var finalAngle:Number = 1.8849555921538759;
         var currentJoint:Spatial = neck.stiffJoints[0];
         var deltaAngle:Number = (finalAngle - neck.angle) / neck.stiffJoints.length;
         currentJoint.rotation = neck.angle;
         currentJoint.x = neck.segLength * Math.cos(neck.angle);
         currentJoint.y = neck.segLength * Math.sin(neck.angle);
         for(number = 1; number < neck.stiffJoints.length; )
         {
            lastJoint = currentJoint;
            currentJoint = neck.stiffJoints[number];
            currentJoint.rotation = neck.angle + number * deltaAngle;
            currentJoint.x = lastJoint.x + neck.segLength * Math.cos(neck.angle);
            currentJoint.y = lastJoint.y + neck.segLength * Math.sin(neck.angle);
            number++;
         }
         neck.time = 0;
      }
      
      private function killHead(node:HydraHeadNode) : void
      {
         var number:int = 0;
         var currentJoint:Spatial = null;
         var lastJoint:Spatial = null;
         var head:HydraHeadComponent = node.headComponent;
         var neck:HydraNeckComponent = node.neckComponent;
         var deltaAngle:Number = 1.4922565104551517 / neck.joints.length;
         currentJoint = neck.ghostJoints[0];
         currentJoint.rotation = 3.141592653589793 / 8;
         currentJoint.x = neck.segLength * Math.cos(currentJoint.rotation);
         currentJoint.y = neck.segLength * Math.sin(currentJoint.rotation);
         for(number = 1; number < neck.ghostJoints.length; )
         {
            lastJoint = currentJoint;
            currentJoint = neck.ghostJoints[number];
            currentJoint.rotation = 3.141592653589793 / 8 + number * deltaAngle;
            currentJoint.x = lastJoint.x + neck.segLength * Math.cos(currentJoint.rotation);
            currentJoint.y = lastJoint.y + neck.segLength * Math.sin(currentJoint.rotation);
            number++;
         }
         node.entity.remove(Hazard);
         head.stretch = false;
         head.attack = false;
         neck.time = 0;
         head.state = "fall";
      }
      
      private function headFall(node:HydraHeadNode, time:Number) : void
      {
         var number:int = 0;
         var currentJoint:Spatial = null;
         var head:HydraHeadComponent = node.headComponent;
         var neck:HydraNeckComponent = node.neckComponent;
         neck.time = neck.time + time;
         var modifier:Number = Math.sin(neck.time);
         var minus:Number = 1 - modifier;
         for(number = neck.joints.length - 1; number >= 0; )
         {
            currentJoint = neck.joints[number];
            currentJoint.x = modifier * neck.ghostJoints[number].x + minus * currentJoint.x;
            currentJoint.y = modifier * neck.ghostJoints[number].y + minus * currentJoint.y;
            number--;
         }
         drawNeck(node);
         if(neck.time >= 3.141592653589793 / 2)
         {
            head.state = "dead";
            neck.time = 0;
            _hydraControl.activeHeads[head.headNumber] = false;
            _hydraControl.deadHeads++;
            _hydraControl.isAttacking = false;
         }
      }
      
      private function resetHead(node:HydraHeadNode, time:Number) : void
      {
         var ghostJoint:Spatial = null;
         var currentJoint:Spatial = null;
         var lastGhostJoint:Spatial = null;
         var lastJoint:Spatial = null;
         var number:int = 0;
         var head:HydraHeadComponent = node.headComponent;
         var neck:HydraNeckComponent = node.neckComponent;
         neck.time = neck.time + time;
         var minus:Number = 1 - neck.time;
         neck.pointTime[0] += 0.1;
         currentJoint = neck.joints[0];
         currentJoint.rotation = neck.angle + Math.sin(neck.pointTime[0]);
         ghostJoint = neck.stiffJoints[0];
         ghostJoint.x = neck.segLength * Math.cos(neck.angle);
         ghostJoint.y = neck.segLength * Math.sin(neck.angle);
         currentJoint.x = neck.time * ghostJoint.x + minus * currentJoint.x;
         currentJoint.y = neck.time * ghostJoint.y + minus * currentJoint.y;
         for(number = 1; number < neck.joints.length; )
         {
            lastJoint = currentJoint;
            lastGhostJoint = ghostJoint;
            currentJoint = neck.joints[number];
            ghostJoint = neck.stiffJoints[number];
            neck.pointTime[number] += 0.1;
            currentJoint.rotation = neck.angle + Math.sin(neck.pointTime[number]);
            ghostJoint.x = lastGhostJoint.x + neck.segLength * Math.cos(ghostJoint.rotation);
            ghostJoint.y = lastGhostJoint.y + neck.segLength * Math.sin(ghostJoint.rotation);
            currentJoint.x = neck.time * ghostJoint.x + minus * currentJoint.x;
            currentJoint.y = neck.time * ghostJoint.y + minus * currentJoint.y;
            number++;
         }
         drawNeck(node);
         if(neck.time >= 3.141592653589793 / 6)
         {
            head.state = "normal";
            head.stretch = false;
            head.attack = false;
            _hydraControl.isAttacking = false;
         }
      }
      
      private function setHit(node:HydraHeadNode) : void
      {
         playerMotion.velocity.y = -400;
         var neck:HydraNeckComponent = node.neckComponent;
         var head:HydraHeadComponent = node.headComponent;
         head.headTimeline.gotoAndStop("hit");
         head.state = "shake";
         head.hittable = false;
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         playerSpatial = group.shellApi.player.get(Spatial);
         playerMotion = group.shellApi.player.get(Motion);
         playerDisplay = group.shellApi.player.get(Display).displayObject;
         super.addToEngine(systemManager);
      }
   }
}

