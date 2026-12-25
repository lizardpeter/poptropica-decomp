package game.scenes.myth.cerberus.systems
{
   import ash.core.Engine;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import game.components.timeline.Timeline;
   import game.scenes.myth.MythEvents;
   import game.scenes.myth.cerberus.components.CerberusControlComponent;
   import game.scenes.myth.cerberus.components.CerberusHeadComponent;
   import game.scenes.myth.cerberus.nodes.CerberusNode;
   import game.systems.GameSystem;
   import game.util.DataUtils;
   
   public class CerberusSystem extends GameSystem
   {
      
      private static const DELTA_T:Number = 0.05;
      
      private static const BOUNCE_Y:int = -400;
      
      private static const ASLEEP:String = "myth_cerb_asleep_01_loop.mp3";
      
      private static const FALLING_ASLEEP:String = "myth_cerb_falling_asleep_01.mp3";
      
      private static const IDLE_MOTION:String = "myth_cerb_idle_01_loop.mp3";
      
      private static const IDLE:String = "idle";
      
      private static const HIT:String = "hit";
      
      private static const SOOTH_START:String = "sooth_start";
      
      private static const SOOTHED:String = "soothed";
      
      private static const SLEEP:String = "sleep";
      
      private static const SNORE:String = "snore";
      
      private var _events:MythEvents;
      
      private var _cerberusControl:CerberusControlComponent;
      
      public function CerberusSystem(cerberusControl:CerberusControlComponent)
      {
         _cerberusControl = cerberusControl;
         super(CerberusNode,updateNode);
      }
      
      private function updateNode(node:CerberusNode, time:Number) : void
      {
         var timeline:Timeline = null;
         var zeeDisplay:* = null;
         var zeeSpatial:* = null;
         var randomX:Number = NaN;
         var randomY:Number = NaN;
         var tween:* = null;
         var zee:* = null;
         var audio:Audio = null;
         var head:CerberusHeadComponent = node.head;
         var spatial:Spatial = node.spatial;
         var id:Id = node.id;
         var headNumber:Number = DataUtils.getNumber(id.id.slice(4));
         var neckSpatial:Spatial = head.neckSpatial;
         var faceSpatial:Spatial = head.faceSpatial;
         var hitDisplay:Display = head.hitDisplay;
         if(!_cerberusControl.teleporting)
         {
            if(!_cerberusControl.isSoothed)
            {
               moveHead(node);
               switch(head.state)
               {
                  case "idle":
                     if(!head.isBlinking)
                     {
                        if(Math.random() * 120 < 1)
                        {
                           blink(node);
                        }
                     }
                     else
                     {
                        head.blinkCounter++;
                        if(head.blinkCounter > 5)
                        {
                           blink(node,false);
                        }
                     }
                     if(!_cerberusControl.isAttacking)
                     {
                        if(_cerberusControl.playerDisplay != null)
                        {
                           if(hitDisplay.displayObject.hitTestObject(_cerberusControl.playerDisplay.displayObject))
                           {
                              shakeFace(node);
                              group.shellApi.triggerEvent("chomp" + headNumber);
                           }
                        }
                     }
                     break;
                  case "hit":
                     head.hitCounter++;
                     if(head.hitCounter < 16)
                     {
                        faceSpatial.x = head.faceNeutral + Math.random() * 4 - 2;
                     }
                     else
                     {
                        faceSpatial.x = head.faceNeutral;
                        timeline = head.faceTimeline;
                        timeline.gotoAndStop(0);
                        head.state = "idle";
                        _cerberusControl.isAttacking = false;
                     }
               }
            }
            else
            {
               timeline = head.faceTimeline;
               audio = node.audio;
               switch(head.state)
               {
                  case "snore":
                     break;
                  case "idle":
                     head.state = "hit";
                     break;
                  case "hit":
                     timeline.gotoAndStop(2);
                     group.removeEntity(head.hit);
                     head.state = "sooth_start";
                     blink(node,false);
                     audio.play("effects/" + "myth_cerb_falling_asleep_01.mp3",false,"position");
                     break;
                  case "sooth_start":
                     spatial.rotation -= 1;
                     neckSpatial.rotation += -neckSpatial.rotation / 4;
                     faceSpatial.rotation = -spatial.rotation;
                     if(spatial.rotation < -90)
                     {
                        timeline.gotoAndStop(3);
                        head.state = "soothed";
                     }
                     break;
                  case "soothed":
                     if(spatial.rotation > -115)
                     {
                        spatial.rotation -= 1;
                     }
                     else
                     {
                        head.snoreCounter = 0;
                        head.timer = Math.random() * 6;
                        timeline.gotoAndStop(4);
                        audio.play("effects/" + "myth_cerb_asleep_01_loop.mp3",true,"position");
                        head.state = "sleep";
                     }
                     neckSpatial.rotation += -neckSpatial.rotation / 4;
                     faceSpatial.rotation = -spatial.rotation;
                     break;
                  case "sleep":
                     if(!group.shellApi.checkEvent("sleeping_cerberus"))
                     {
                        group.shellApi.triggerEvent("sleeping_cerberus");
                        _cerberusControl.isSnoring = true;
                        head.state = "snore";
                     }
               }
            }
         }
      }
      
      private function moveHead(node:CerberusNode) : void
      {
         var id:Id = node.id;
         var audio:Audio = node.audio;
         var head:CerberusHeadComponent = node.head;
         var spatial:Spatial = node.spatial;
         var neckSpatial:Spatial = head.neckSpatial;
         var faceSpatial:Spatial = head.faceSpatial;
         var blinkSpatial:Spatial = head.blinkSpatial;
         head.timer += 0.05;
         spatial.rotation = head.rotation + 20 * Math.sin(head.timer);
         spatial.rotation = 20 * Math.sin(head.timer - 2);
         spatial.rotation = head.rotation + 20 * Math.sin(head.timer);
         neckSpatial.rotation = 20 * Math.sin(head.timer - 2);
         faceSpatial.rotation = -spatial.rotation - neckSpatial.rotation;
         blinkSpatial.rotation = faceSpatial.rotation;
         if(Math.random() * 1000 > 999)
         {
            if(!audio.isPlaying("effects/" + "myth_cerb_idle_01_loop.mp3"))
            {
               audio.play("effects/" + "myth_cerb_idle_01_loop.mp3",false,"position",20);
            }
         }
      }
      
      private function blink(node:CerberusNode, on:Boolean = true) : void
      {
         var head:CerberusHeadComponent = node.head;
         var timeline:Timeline = head.blinkTimeline;
         var frame:int = 0;
         head.isBlinking = on;
         head.blinkCounter = 0;
         if(on)
         {
            frame = 1;
         }
         timeline.gotoAndStop(frame);
      }
      
      private function shakeFace(node:CerberusNode) : void
      {
         var head:CerberusHeadComponent = node.head;
         var timeline:Timeline = head.faceTimeline;
         timeline.gotoAndStop(1);
         head.state = "hit";
         head.faceNeutral = head.faceSpatial.x;
         head.hitCounter = 0;
         _cerberusControl.isAttacking = true;
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         _events = group.shellApi.islandEvents as MythEvents;
         super.addToEngine(systemManager);
      }
   }
}

