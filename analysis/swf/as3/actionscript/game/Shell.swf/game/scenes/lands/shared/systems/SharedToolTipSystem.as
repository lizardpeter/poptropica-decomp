package game.scenes.lands.shared.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.scenes.lands.shared.classes.SharedTipTarget;
   import game.scenes.lands.shared.components.SharedToolTip;
   import game.scenes.lands.shared.nodes.SharedToolTipNode;
   
   public class SharedToolTipSystem extends System
   {
      
      private var _wait:int = 8;
      
      private var nodeList:NodeList;
      
      private var defaultDisplay:Sprite;
      
      public function SharedToolTipSystem()
      {
         super();
         this.defaultDisplay = new Sprite();
      }
      
      override public function update(time:Number) : void
      {
         var targets:Vector.<SharedTipTarget> = undefined;
         var target:SharedTipTarget = null;
         var shared:SharedToolTip = null;
         var clip:DisplayObjectContainer = null;
         var i:int = 0;
         var node:SharedToolTipNode = this.nodeList.head;
         if(node.entity.sleeping)
         {
            return;
         }
         if(this._wait-- < 0)
         {
            this._wait = 8;
            targets = node.shared.tipTargets;
            for(i = targets.length - 1; i >= 0; )
            {
               target = targets[i];
               clip = target.clip;
               if(clip.visible && clip.hitTestPoint(clip.stage.mouseX,clip.stage.mouseY))
               {
                  node.toolTip.type = target.tipType;
                  node.toolTip.label = target.tipText;
                  node.display.displayObject = clip;
                  if(target.rollOverFrame > 0)
                  {
                     (clip as MovieClip).gotoAndStop(target.rollOverFrame);
                  }
                  node.shared.curTip = target;
                  return;
               }
               i--;
            }
         }
         shared = node.shared;
         if(shared.curTip != null)
         {
            clip = shared.curTip.clip;
            if(!(!clip.visible || !clip.hitTestPoint(clip.stage.mouseX,clip.stage.mouseY)))
            {
               return;
            }
            if(shared.curTip.rollOverFrame > 0)
            {
               (clip as MovieClip).gotoAndStop(1);
            }
            shared.curTip = null;
         }
         if(shared.curTip == null)
         {
            node.display.displayObject = this.defaultDisplay;
            node.toolTip.showing = false;
            node.toolTip.type = "";
         }
      }
      
      private function onNodeAdded(node:SharedToolTipNode) : void
      {
         node.display.displayObject = this.defaultDisplay;
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         var n:SharedToolTipNode = null;
         this.nodeList = systemManager.getNodeList(SharedToolTipNode);
         this.nodeList.nodeAdded.add(this.onNodeAdded);
         n = this.nodeList.head;
         while(n)
         {
            this.onNodeAdded(n);
            n = n.next;
         }
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(SharedToolTipNode);
      }
   }
}

