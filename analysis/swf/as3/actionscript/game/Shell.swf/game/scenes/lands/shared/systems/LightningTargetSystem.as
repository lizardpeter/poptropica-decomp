package game.scenes.lands.shared.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import flash.display.DisplayObjectContainer;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.components.InputManager;
   import game.scenes.lands.shared.components.LightningStrike;
   import game.scenes.lands.shared.components.LightningTarget;
   import game.scenes.lands.shared.nodes.LightningStrikeNode;
   import game.scenes.lands.shared.nodes.LightningTargetNode;
   
   public class LightningTargetSystem extends System
   {
      
      private var lightningNodes:NodeList;
      
      private var targetNodes:NodeList;
      
      private var curTargetDisplay:DisplayObjectContainer;
      
      private var curTarget:LightningTarget;
      
      private var targetEntities:Dictionary;
      
      private var striking:Boolean;
      
      private var inputMgr:InputManager;
      
      private var paused:Boolean = true;
      
      public function LightningTargetSystem(input:InputManager)
      {
         super();
         this.targetEntities = new Dictionary(true);
         this.inputMgr = input;
      }
      
      public function pauseSystem() : void
      {
         var node:LightningTargetNode = null;
         this.paused = true;
         node = this.targetNodes.head;
         while(node)
         {
            this.disableTarget(node.target);
            node = node.next;
         }
         var lightningNode:LightningStrikeNode = this.lightningNodes.head;
         lightningNode.audio.stopActionAudio("strike");
         if(this.striking)
         {
            this.striking = false;
            this.curTarget = null;
            this.curTargetDisplay = null;
            lightningNode.lightning.stop();
         }
      }
      
      public function unpauseSystem() : void
      {
         var node:LightningTargetNode = null;
         node = this.targetNodes.head;
         while(node)
         {
            this.enableTarget(node.target);
            node = node.next;
         }
         this.paused = false;
      }
      
      override public function update(time:Number) : void
      {
         if(this.striking == false || this.paused)
         {
            return;
         }
         var lightningNode:LightningStrikeNode = this.lightningNodes.head;
         if(lightningNode.entity.sleeping)
         {
            return;
         }
         var lightning:LightningStrike = lightningNode.lightning;
         lightning.setTarget(lightning.effectParent.mouseX,lightning.effectParent.mouseY);
         if(this.curTarget && this.curTarget.enabled)
         {
            this.curTarget._timer += time;
            if(this.curTarget._timer > this.curTarget.strikeTime)
            {
               this.curTarget._timer = 0;
               if(Boolean(this.curTarget.strikeFunc))
               {
                  this.curTarget.strikeFunc(this.targetEntities[this.curTargetDisplay],lightning);
               }
            }
         }
      }
      
      private function setActiveTarget(entity:Entity, target:LightningTarget) : void
      {
         this.curTarget = target;
      }
      
      private function targetMouseDown(e:MouseEvent) : void
      {
         var display:DisplayObjectContainer = e.currentTarget as DisplayObjectContainer;
         this.curTarget = null;
         this.curTargetDisplay = null;
         var entity:Entity = this.targetEntities[display];
         if(entity == null)
         {
            return;
         }
         var target:LightningTarget = entity.get(LightningTarget) as LightningTarget;
         if(target)
         {
            if(!target.enabled)
            {
               return;
            }
         }
         target._timer = 0;
         this.curTarget = target;
         this.curTargetDisplay = display;
         this.striking = true;
         var lightningNode:LightningStrikeNode = this.lightningNodes.head;
         lightningNode.lightning.start();
         lightningNode.audio.playCurrentAction("strike");
      }
      
      private function onMouseRelease(e:MouseEvent) : void
      {
         if(!this.striking)
         {
            return;
         }
         this.striking = false;
         this.curTarget = null;
         this.curTargetDisplay = null;
         var lightningNode:LightningStrikeNode = this.lightningNodes.head;
         lightningNode.lightning.stop();
         lightningNode.audio.stopActionAudio("strike");
      }
      
      private function targetRollOver(e:MouseEvent) : void
      {
         if(!this.striking)
         {
            return;
         }
         var display:DisplayObjectContainer = e.target as DisplayObjectContainer;
         var entity:Entity = this.targetEntities[display];
         if(entity == null)
         {
            return;
         }
         var target:LightningTarget = entity.get(LightningTarget) as LightningTarget;
         if(target)
         {
            if(target.enabled)
            {
               this.curTargetDisplay = display;
               target._timer = 0;
               this.curTarget = target;
            }
         }
      }
      
      private function targetRollOut(e:MouseEvent) : void
      {
         if(!this.striking)
         {
            return;
         }
         var display:DisplayObjectContainer = e.target as DisplayObjectContainer;
         if(display == this.curTargetDisplay)
         {
            this.curTargetDisplay = null;
            this.curTarget = null;
         }
      }
      
      private function disableTarget(target:LightningTarget) : void
      {
         var display:DisplayObjectContainer = target.targetClip;
         this.inputMgr.removeEventListener(display,"rollOut",this.targetRollOut);
         this.inputMgr.removeEventListener(display,"rollOver",this.targetRollOver);
         this.inputMgr.removeEventListener(display,"mouseDown",this.targetMouseDown);
         this.inputMgr.removeEventListener(display,"mouseUp",this.onMouseRelease);
         this.inputMgr.removeEventListener(display,"releaseOutside",this.onMouseRelease);
      }
      
      private function enableTarget(target:LightningTarget) : void
      {
         var display:DisplayObjectContainer = target.targetClip;
         this.inputMgr.addEventListener(display,"rollOut",this.targetRollOut);
         this.inputMgr.addEventListener(display,"rollOver",this.targetRollOver);
         this.inputMgr.addEventListener(display,"mouseDown",this.targetMouseDown);
         this.inputMgr.addEventListener(display,"mouseUp",this.onMouseRelease);
         this.inputMgr.addEventListener(display,"releaseOutside",this.onMouseRelease);
      }
      
      private function targetNodeAdded(node:LightningTargetNode) : void
      {
         var display:DisplayObjectContainer = node.target.targetClip;
         display.mouseEnabled = true;
         this.targetEntities[display] = node.entity;
         if(!this.paused)
         {
            this.enableTarget(node.target);
         }
      }
      
      private function targetNodeRemoved(node:LightningTargetNode) : void
      {
         var display:DisplayObjectContainer = node.target.targetClip;
         delete this.targetEntities[display];
         if(!this.paused)
         {
            this.disableTarget(node.target);
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         var node:LightningTargetNode = null;
         this.lightningNodes = systemManager.getNodeList(LightningStrikeNode);
         this.targetNodes = systemManager.getNodeList(LightningTargetNode);
         var display:DisplayObjectContainer = this.group.shellApi.backgroundContainer;
         this.inputMgr.addEventListener(display,"mouseUp",this.onMouseRelease);
         node = this.targetNodes.head;
         while(node)
         {
            this.targetNodeAdded(node);
            node = node.next;
         }
         this.targetNodes.nodeAdded.add(this.targetNodeAdded);
         this.targetNodes.nodeRemoved.add(this.targetNodeRemoved);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         var lightningNode:LightningStrikeNode = this.lightningNodes.head;
         if(lightningNode && lightningNode.audio)
         {
            lightningNode.audio.stopActionAudio("strike");
         }
         var display:DisplayObjectContainer = this.group.shellApi.backgroundContainer;
         this.inputMgr.removeEventListener(display,"mouseUp",this.onMouseRelease);
         this.targetNodes.nodeAdded.remove(this.targetNodeAdded);
         this.targetNodes.nodeRemoved.remove(this.targetNodeRemoved);
         this.targetNodes = this.lightningNodes = null;
      }
   }
}

