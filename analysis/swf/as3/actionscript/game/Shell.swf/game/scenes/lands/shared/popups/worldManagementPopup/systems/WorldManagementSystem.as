package game.scenes.lands.shared.popups.worldManagementPopup.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Spatial;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import game.scenes.lands.shared.popups.worldManagementPopup.WorldManagementPopup;
   import game.scenes.lands.shared.popups.worldManagementPopup.components.BubbleRealm;
   import game.scenes.lands.shared.popups.worldManagementPopup.nodes.BubbleRealmNode;
   import game.scenes.lands.shared.popups.worldManagementPopup.nodes.WorldNode;
   
   public class WorldManagementSystem extends System
   {
      
      private var _bubbleList:NodeList;
      
      private var _worldList:NodeList;
      
      private var bgClip:MovieClip;
      
      private var managementPopup:WorldManagementPopup;
      
      private var mouseContainer:DisplayObject;
      
      private var stageWidth:Number;
      
      private var stageHeight:Number;
      
      private var art:MovieClip;
      
      private var twirl:MovieClip;
      
      private var glow:MovieClip;
      
      public function WorldManagementSystem()
      {
         super();
         super._defaultPriority = 2;
      }
      
      override public function addToEngine(systemsManager:Engine) : void
      {
         this._bubbleList = systemManager.getNodeList(BubbleRealmNode);
         this._worldList = systemManager.getNodeList(WorldNode);
         this.managementPopup = super.group as WorldManagementPopup;
         this.bgClip = this.managementPopup.bgClip;
         this.mouseContainer = this.managementPopup.container;
         this.stageWidth = this.managementPopup.shellApi.viewportWidth;
         this.stageHeight = this.managementPopup.shellApi.viewportHeight;
      }
      
      override public function update(time:Number) : void
      {
         var spatial:Spatial = null;
         var bubbleNode:BubbleRealmNode = null;
         var loadArrow:MovieClip = null;
         var worldNode:WorldNode = null;
         var worldClip:MovieClip = null;
         var targetX:Number = this.mouseContainer.mouseX;
         var targetY:Number = this.mouseContainer.mouseY;
         var mouseVX:Number = (this.stageWidth / 2 - targetX) * 0.025;
         var mouseVY:Number = (this.stageHeight / 2 - targetY) * 0.025;
         if(this.managementPopup.selectedWorld != null)
         {
            spatial = this.managementPopup.selectedWorld.get(Spatial);
            targetX = spatial.x;
            targetY = spatial.y + 50;
            if(this.managementPopup.selectedWorld.get(BubbleRealm))
            {
               targetY -= 75;
            }
            if(this.managementPopup.zoomSelectedWorld)
            {
               spatial.scale += 0.01;
            }
            mouseVX = (this.stageWidth / 2 - targetX) * 0.05;
            mouseVY = (this.stageHeight / 2 - targetY) * 0.05;
         }
         this.bgClip.x += mouseVX * 0.15;
         this.bgClip.y += mouseVY * 0.15;
         if(this.bgClip.x > 0)
         {
            this.bgClip.x -= this.bgClip.width / 2;
         }
         else if(this.bgClip.x < -this.bgClip.width + this.stageWidth)
         {
            this.bgClip.x += this.bgClip.width / 2;
         }
         if(this.bgClip.y > 0)
         {
            this.bgClip.y -= this.bgClip.height / 2;
         }
         else if(this.bgClip.y < -this.bgClip.height + this.stageHeight)
         {
            this.bgClip.y += this.bgClip.height / 2;
         }
         bubbleNode = this._bubbleList.head;
         while(bubbleNode)
         {
            spatial = bubbleNode.spatial;
            spatial.x = spatial.x + (bubbleNode.bubble.vx + mouseVX * (spatial.scaleX * 0.7));
            spatial.y += bubbleNode.bubble.vy + mouseVY * (spatial.scaleX * 0.7);
            this.checkBounds(spatial);
            loadArrow = MovieClip(bubbleNode.display.displayObject["loadIcon"]);
            if(loadArrow.visible)
            {
               loadArrow.rotation += 5;
            }
            bubbleNode = bubbleNode.next;
         }
         worldNode = this._worldList.head;
         while(worldNode)
         {
            spatial = worldNode.spatial;
            spatial.x = spatial.x + (worldNode.world.vx + mouseVX);
            spatial.y += worldNode.world.vy + mouseVY;
            this.checkBounds(spatial);
            worldClip = worldNode.display.displayObject;
            this.art = worldClip["art"];
            this.twirl = worldClip["twirl"];
            this.glow = this.art["glow"];
            this.art.scaleX = this.art.scaleY = this.twirl.scaleX = this.twirl.scaleY += (worldNode.world.targetScale - this.art.scaleX) / 4;
            if(this.managementPopup.selectedWorld == worldNode.entity)
            {
               this.glow.alpha += (1 - this.glow.alpha) / 4;
            }
            else
            {
               this.glow.alpha += (0.2 - this.glow.alpha) / 4;
            }
            this.twirl.rotation += 2;
            worldNode = worldNode.next;
         }
         this.managementPopup.curInfoPane.pane.y += (this.managementPopup.worldInfoTargetY - this.managementPopup.curInfoPane.pane.y) / 4;
      }
      
      public function initRealmWorld(e:Entity) : void
      {
      }
      
      public function initBubbleWorld(e:Entity) : void
      {
      }
      
      private function realmWorldLoaded(e:Entity) : void
      {
      }
      
      private function bubbleWorldLoaded(e:Entity) : void
      {
      }
      
      private function checkBounds(spatial:Spatial) : void
      {
         if(spatial.x < -spatial.width / 2)
         {
            spatial.x += this.stageWidth + spatial.width;
         }
         else if(spatial.x > this.stageWidth + spatial.width / 2)
         {
            spatial.x -= this.stageWidth + spatial.width;
         }
         if(spatial.y < -spatial.height / 2)
         {
            spatial.y += this.stageHeight + spatial.height;
         }
         else if(spatial.y > this.stageHeight + spatial.height / 2)
         {
            spatial.y -= this.stageHeight + spatial.height;
         }
      }
      
      override public function removeFromEngine(systemsManager:Engine) : void
      {
         systemsManager.releaseNodeList(BubbleRealmNode);
         systemsManager.releaseNodeList(WorldNode);
         this._bubbleList = null;
         this._worldList = null;
         this.managementPopup = null;
         this.art = null;
         this.twirl = null;
         this.glow = null;
      }
   }
}

