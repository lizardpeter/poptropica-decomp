package game.scenes.lands.shared.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import game.components.input.Input;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.classes.LandInventory;
   import game.scenes.lands.shared.classes.ResourceType;
   import game.scenes.lands.shared.components.LandEditContext;
   import game.scenes.lands.shared.nodes.LandEditNode;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.tileTypes.ClipTileType;
   
   public class DecalDropSystem extends System
   {
      
      private var editContext:LandEditContext;
      
      private var masterNode:LandEditNode;
      
      private var mouseIsDown:Boolean;
      
      private var deleteMode:Boolean;
      
      private var curDecalType:ClipTileType;
      
      private var editNodes:NodeList;
      
      private var active:Boolean;
      
      private var inventory:LandInventory;
      
      private var expResource:ResourceType;
      
      private var popResource:ResourceType;
      
      private var curDecalCost:int;
      
      public function DecalDropSystem()
      {
         super();
         this.active = false;
      }
      
      private function onEditModeChanged(newMode:int) : void
      {
         if(newMode == 16)
         {
            if(!this.active)
            {
               this.activate();
            }
         }
         else if(this.active)
         {
            this.deactivate();
         }
      }
      
      public function deactivate() : void
      {
         this.active = false;
         this.mouseIsDown = false;
         var input:Input = super.group.shellApi.inputEntity.get(Input) as Input;
         input.inputDown.remove(this.onMouseDown);
         input.inputUp.remove(this.onMouseUp);
         this.curDecalType = null;
      }
      
      public function activate() : void
      {
         this.masterNode.hilite.tileGrid.visible = this.masterNode.hilite.hiliteBox.visible = true;
         var input:Input = super.group.shellApi.inputEntity.get(Input) as Input;
         input.inputDown.add(this.onMouseDown);
         input.inputUp.add(this.onMouseUp);
         this.active = true;
         this.deleteMode = false;
         this.mouseIsDown = false;
      }
      
      override public function update(time:Number) : void
      {
         if(!this.active || this.editContext.curTileType == null)
         {
            return;
         }
         if(this.curDecalType != this.editContext.curTileType)
         {
            this.setActiveDecal(this.editContext.curTileType as ClipTileType);
         }
         var focus:LandTile = this.masterNode.focus.tile;
         if(!focus)
         {
            return;
         }
         if(!this.mouseIsDown)
         {
            if(focus.type == this.curDecalType.type)
            {
               if(!this.deleteMode)
               {
                  this.doDeleteMode();
               }
            }
            else if(this.deleteMode)
            {
               this.deleteMode = false;
               this.setDropHilite();
            }
         }
         else if(this.deleteMode && focus.type == this.curDecalType.type)
         {
            this.deleteCurTile();
         }
      }
      
      private function setActiveDecal(decalType:ClipTileType) : void
      {
         this.curDecalType = decalType;
         this.mouseIsDown = false;
         if(!this.deleteMode)
         {
            this.setDropHilite();
         }
      }
      
      private function setDropHilite() : void
      {
         var decalClip:MovieClip = this.curDecalType.clip;
         var decalTileSize:int = this.editContext.curTileSize;
         var hiliteRect:Rectangle = this.masterNode.hilite.hiliteRect;
         var cols:int = Math.ceil(decalClip.loaderInfo.width / decalTileSize);
         var rows:int = Math.ceil(decalClip.loaderInfo.height / decalTileSize);
         this.curDecalCost = rows * cols;
         hiliteRect.width = decalTileSize * cols;
         hiliteRect.height = decalTileSize * rows;
         this.masterNode.hilite.setHiliteColor(16777215);
      }
      
      private function doDeleteMode() : void
      {
         var hiliteRect:Rectangle = this.masterNode.hilite.hiliteRect;
         hiliteRect.width = hiliteRect.height = this.editContext.curTileSize;
         this.masterNode.hilite.setHiliteColor(15597568);
         this.deleteMode = true;
      }
      
      private function onMouseDown(input:Input) : void
      {
         if(this.active && this.curDecalType != null)
         {
            this.mouseIsDown = true;
         }
      }
      
      private function deleteCurTile() : void
      {
         this.masterNode.audio.playCurrentAction("erase");
         this.masterNode.focus.tile.type = 0;
         this.editContext.curLayer.renderArea(this.masterNode.hilite.hiliteRect);
      }
      
      private function onMouseUp(input:Input) : void
      {
         if(!this.mouseIsDown || !this.active || this.curDecalType == null)
         {
            return;
         }
         this.mouseIsDown = false;
         if(this.deleteMode)
         {
            return;
         }
         var tileMap:TileMap = this.editContext.curTileMap;
         if(tileMap.tileSet.setType != "decal")
         {
            return;
         }
         var popCost:int = this.curDecalCost;
         if(this.curDecalType.cost != 0 && this.editContext.curLayer.name == "foreground")
         {
            popCost = this.curDecalType.cost;
         }
         if(this.popResource.count < popCost)
         {
            (this.group as LandGroup).getUIGroup().showPoptaniumWarning();
            return;
         }
         this.masterNode.game.gameData.sceneMustSave = true;
         var rect:Rectangle = this.masterNode.hilite.hiliteRect;
         if(this.editContext.flipped)
         {
            this.curDecalType.dropFlippedDecal(tileMap,rect);
         }
         else
         {
            this.curDecalType.dropDecal(tileMap,rect);
         }
         this.editContext.curLayer.renderArea(rect);
         this.masterNode.audio.playCurrentAction("build");
         (this.group as LandGroup).losePoptanium(rect.x + rect.width / 2 - 40,rect.y,popCost);
         this.inventory.collectResource(this.expResource,this.curDecalCost);
         (this.group as LandGroup).gameData.progress.tryLevelUp(this.expResource.count);
      }
      
      private function editNodeAdded(node:LandEditNode) : void
      {
         this.setMasterNode(node);
      }
      
      private function editNodeRemoved(node:LandEditNode) : void
      {
         if(this.masterNode == node)
         {
            this.setMasterNode(this.editNodes.head);
         }
      }
      
      private function setMasterNode(node:LandEditNode) : void
      {
         this.masterNode = node;
         if(node)
         {
            this.editContext = node.editContext;
            this.editContext.onEditModeChanged.add(this.onEditModeChanged);
         }
         else if(this.active)
         {
            this.deactivate();
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.editNodes = systemManager.getNodeList(LandEditNode);
         this.editNodes.nodeAdded.add(this.editNodeAdded);
         this.editNodes.nodeRemoved.add(this.editNodeRemoved);
         this.setMasterNode(this.editNodes.head);
         if(!ClipTileType.TestBitmap)
         {
            ClipTileType.TestBitmap = new BitmapData(16,16,true);
         }
         this.inventory = (this.group as LandGroup).gameData.inventory;
         this.popResource = inventory.getResource("poptanium");
         this.expResource = inventory.getResource("experience");
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         if(this.active)
         {
            this.deactivate();
         }
         if(ClipTileType.TestBitmap)
         {
            ClipTileType.TestBitmap.dispose();
            ClipTileType.TestBitmap = null;
         }
         this.editNodes.nodeAdded.remove(this.editNodeAdded);
         this.editNodes.nodeRemoved.remove(this.editNodeRemoved);
         this.inventory = null;
         this.popResource = this.expResource = null;
         this.editNodes = null;
      }
   }
}

