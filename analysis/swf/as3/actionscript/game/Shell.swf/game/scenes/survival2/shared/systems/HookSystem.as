package game.scenes.survival2.shared.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.scenes.survival2.shared.components.Hook;
   import game.scenes.survival2.shared.components.Hookable;
   import game.scenes.survival2.shared.nodes.HookNode;
   import game.scenes.survival2.shared.nodes.HookableNode;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import org.osflash.signals.Signal;
   
   public class HookSystem extends System
   {
      
      private var _hooks:NodeList;
      
      private var _hookables:NodeList;
      
      public var onHookStart:Signal;
      
      public function HookSystem()
      {
         super();
         onHookStart = new Signal();
         this._defaultPriority = 2;
      }
      
      override public function update(time:Number) : void
      {
         var hookNode:HookNode = null;
         var hook:Hook = null;
         var spatial:Spatial = null;
         var motion:Motion = null;
         var hookDisplay:DisplayObject = null;
         hookNode = this._hooks.head;
         while(hookNode)
         {
            if(!EntityUtils.sleeping(hookNode.entity))
            {
               hook = hookNode.hook;
               spatial = hookNode.spatial;
               motion = hookNode.motion;
               hookDisplay = hookNode.display.displayObject;
               updateLineStartPosition(hookNode);
               if(spatial.y > hook.line.y + hook.lineLength)
               {
                  spatial.y = hook.line.y + hook.lineLength;
                  motion.velocity.y = 0;
               }
               if(spatial.y > hook.line.y)
               {
                  if(Math.abs(spatial.x - hook.line.x) > 10)
                  {
                     if(spatial.x > hook.line.x)
                     {
                        motion.velocity.x = -50;
                     }
                     else
                     {
                        motion.velocity.x = 50;
                     }
                  }
               }
               if(hookNode.platformCollider.isHit)
               {
                  motion.zeroMotion();
                  spatial.y -= 1;
                  hook.state = 3;
               }
               switch(hook.state)
               {
                  case 0:
                     hook.state = 1;
                     AudioUtils.play(this.group,"effects/fish_rod_reel_out_01_loop.mp3",1,true,["effects"]);
                     spatial.x = hook.lineStart.x;
                     spatial.y = hook.lineStart.y;
                     hookNode.display.visible = true;
                     hook.line.visible = true;
                     this.onHookStart.dispatch();
                     break;
                  case 1:
                     if(spatial.y >= hook.line.y + hook.lineLength)
                     {
                        hook.state = 2;
                        AudioUtils.stop(this.group,"effects/fish_rod_reel_out_01_loop.mp3");
                     }
                     break;
                  case 2:
                     break;
                  case 3:
                     motion.velocity.y = hook.reelingVelocity;
                     if(hook.hooked)
                     {
                        if(spatial.y < hook.line.y + hook.hookedMinY)
                        {
                           hook.state = 4;
                           AudioUtils.stop(this.group,"effects/fish_rod_reel_in_01_loop.mp3");
                           motion.zeroMotion();
                        }
                     }
                     else if(spatial.y < hook.line.y)
                     {
                        hook.state = 4;
                        AudioUtils.stop(this.group,"effects/fish_rod_reel_in_01_loop.mp3");
                        motion.zeroMotion();
                        hook.remove = true;
                     }
               }
               hook.line.graphics.clear();
               hook.line.graphics.lineStyle(1,16777215);
               hook.line.graphics.lineTo(spatial.x - hook.line.x,spatial.y - hook.line.y);
               hook.line.graphics.endFill();
               updateHookable(hookNode);
            }
            hookNode = hookNode.next;
         }
      }
      
      private function updateHookable(hookNode:HookNode) : void
      {
         var hookableNode:HookableNode = null;
         var hookable:Hookable = null;
         var hookableDisplay:MovieClip = null;
         var hook:Hook = hookNode.hook;
         var hookDisplay:DisplayObject = hookNode.display.displayObject;
         hookableNode = this._hookables.head;
         for(; hookableNode; hookableNode = hookableNode.next)
         {
            if(EntityUtils.sleeping(hookableNode.entity))
            {
               continue;
            }
            switch((hookable = hookableNode.hookable).state)
            {
               case 0:
                  hookableDisplay = hookableNode.display.displayObject as MovieClip;
                  if(!hook.hooked && hookDisplay.hitTestObject(hookableDisplay))
                  {
                     if(hook.bait == hookable.bait || hookable.bait == "any")
                     {
                        hookable.state = 1;
                        hookable.reeling.dispatch(hookableNode.entity,hookNode.entity);
                        hook.state = 3;
                        hook.hooked = true;
                        AudioUtils.stop(this.group,"effects/fish_rod_reel_out_01_loop.mp3");
                        AudioUtils.play(this.group,"effects/fish_rod_reel_in_01_loop.mp3",1,true,["effects"]);
                        AudioUtils.play(this.group,"effects/put_misc_item_down_01.mp3",1,false,["effects"]);
                        DisplayUtils.moveToOverUnder(hookDisplay,hookableDisplay,false);
                     }
                     else if(!hookable._hitHook)
                     {
                        hookable.wrongBait.dispatch(hookableNode.entity,hookNode.entity);
                     }
                     hookable._hitHook = true;
                  }
                  else
                  {
                     hookable._hitHook = false;
                  }
                  break;
               case 1:
                  hookableNode.spatial.x = hookNode.spatial.x + hookable.offsetX;
                  hookableNode.spatial.y = hookNode.spatial.y + hookable.offsetY;
                  if(hook.state == 4)
                  {
                     hookable.state = 2;
                     hookable.reeled.dispatch(hookableNode.entity,hookNode.entity);
                  }
                  break;
               case 2:
                  if(hookable.remove)
                  {
                     this.group.removeEntity(hookableNode.entity,true);
                     hook.remove = true;
                  }
            }
         }
      }
      
      private function updateLineStartPosition(hookNode:HookNode) : void
      {
         var offsetX:Number = NaN;
         var offsetY:Number = NaN;
         var hookC:Hook = hookNode.hook;
         var partDisplay:MovieClip = CharUtils.getPart(hookNode.parent.parent,"item").get(Display).displayObject as MovieClip;
         var playerDisplay:DisplayObject = hookNode.parent.parent.get(Display).displayObject;
         var point:Point = DisplayUtils.localToLocal(partDisplay,playerDisplay.parent);
         var lineStart:MovieClip = partDisplay.lineStart;
         var lineStartX:int = lineStart.x;
         var lineStartY:int = lineStart.y;
         var radians:Number = GeomUtils.degreeToRadian(partDisplay.rotation);
         if(hookNode.parent.parent.get(Spatial).scaleX < 0)
         {
            hookC.line.x = hookC.lineStart.x = point.x - Math.cos((radians + hookC.poleRotation) * -1) * hookC.poleDistance;
            hookC.line.y = hookC.lineStart.y = point.y - Math.sin((radians + hookC.poleRotation) * -1) * hookC.poleDistance;
         }
         else
         {
            hookC.line.x = hookC.lineStart.x = point.x + Math.cos(radians + hookC.poleRotation) * hookC.poleDistance;
            hookC.line.y = hookC.lineStart.y = point.y + Math.sin(radians + hookC.poleRotation) * hookC.poleDistance;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this._hooks = systemManager.getNodeList(HookNode);
         this._hookables = systemManager.getNodeList(HookableNode);
         this._hooks.nodeRemoved.add(hookNodeRemoved);
      }
      
      private function hookNodeRemoved(node:HookNode) : void
      {
         var hookableNode:HookableNode = null;
         AudioUtils.stop(this.group,"effects/fish_rod_reel_out_01_loop.mp3");
         AudioUtils.stop(this.group,"effects/fish_rod_reel_in_01_loop.mp3");
         hookableNode = this._hookables.head;
         while(hookableNode)
         {
            hookableNode.hookable.state = 0;
            hookableNode = hookableNode.next;
         }
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(HookNode);
         systemManager.releaseNodeList(HookableNode);
         this._hooks = null;
         this._hookables = null;
      }
   }
}

