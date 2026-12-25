package game.scenes.lands.shared.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import flash.display.Shape;
   import game.scenes.lands.shared.classes.TileSelector;
   import game.scenes.lands.shared.components.FocusTileComponent;
   import game.scenes.lands.shared.components.LandEditContext;
   import game.scenes.lands.shared.components.LandHiliteComponent;
   import game.scenes.lands.shared.nodes.LandEditNode;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   
   public class FocusTileSystem extends System
   {
      
      private var focusNodes:NodeList;
      
      private var editContext:LandEditContext;
      
      private var hilite:LandHiliteComponent;
      
      private var focus:FocusTileComponent;
      
      private var hiliteBox:Shape;
      
      protected var tileGrid:Shape;
      
      private var mapOffsetX:int;
      
      private var masterNode:LandEditNode;
      
      private var newFocus:TileSelector;
      
      public function FocusTileSystem(mapOffsetX:int)
      {
         super();
         this.mapOffsetX = mapOffsetX;
         this.newFocus = new TileSelector();
      }
      
      override public function update(time:Number) : void
      {
         var r:int = 0;
         var c:int = 0;
         var tile:LandTile = null;
         if(this.masterNode == null || this.masterNode.entity.sleeping || this.focus.enabled == false)
         {
            return;
         }
         var x:Number = this.tileGrid.mouseX;
         var y:Number = this.tileGrid.mouseY;
         if(this.editContext.curEditMode == 1)
         {
            tile = this.focus.tile = this.findTopMinable(x,y,this.newFocus);
            if(tile == null)
            {
               this.focus.tile = null;
               this.focus.type = null;
               this.focus.tileMap = null;
            }
            else
            {
               this.focus.type = this.newFocus.tileType;
               this.focus.tileMap = this.newFocus.tileMap;
            }
            return;
         }
         if(this.editContext.curEditMode & 2)
         {
            tile = this.findTopMinable(x,y,this.newFocus);
            if(tile == null)
            {
               this.hiliteBox.visible = false;
               this.focus.tile = null;
               this.focus.type = null;
            }
            else
            {
               r = tile.row;
               c = tile.col;
               if(this.newFocus.tileMap != this.editContext.curTileMap)
               {
                  this.editContext.setCurTileMap(this.newFocus.tileMap);
                  this.hilite.setBrushSize(this.editContext.curTileSize);
               }
               this.focus.tileMap = this.newFocus.tileMap;
               this.focus.type = this.newFocus.tileType;
               this.hiliteBox.visible = true;
            }
         }
         else if(this.editContext.curEditMode == 4)
         {
            r = Math.floor(y / this.editContext.curTileSize);
            c = Math.floor(x / this.editContext.curTileSize);
            tile = this.focus.tile = this.editContext.curTileMap.getTile(r,c);
            if(!this.editContext.isPainting)
            {
               if(tile == null || tile.type == 0 || !this.editContext.curTileMap.hasType(tile,this.editContext.curTileType.type))
               {
                  if(this.hilite.hiliteColor != 16777215)
                  {
                     this.hilite.setHiliteColor(16777215);
                  }
               }
               else if(this.hilite.hiliteColor != 15597568)
               {
                  this.hilite.setHiliteColor(15597568);
               }
            }
         }
         else
         {
            r = Math.floor(y / this.editContext.curTileSize);
            c = Math.floor(x / this.editContext.curTileSize);
            tile = this.focus.tile = this.editContext.curTileMap.getTile(r,c);
         }
         if(this.hilite.autoUpdate)
         {
            this.hiliteBox.y = this.hilite.hiliteRect.y = this.editContext.curTileSize * r;
            this.hilite.hiliteRect.x = this.editContext.curTileSize * c;
            this.hiliteBox.x = this.hilite.hiliteRect.x + this.mapOffsetX;
            this.focus.tile = tile;
         }
      }
      
      private function findTopMinable(x:Number, y:Number, highTile:TileSelector) : LandTile
      {
         var tmap:TileMap = null;
         var tile:LandTile = null;
         var i:int = 0;
         var tmaps:Vector.<TileMap> = this.editContext.curLayer.getMaps();
         for(i = tmaps.length - 1; i >= 0; )
         {
            tmap = tmaps[i];
            tile = tmap.getTileAt(x,y);
            if(tile != null && tile.type != 0)
            {
               highTile.tileType = tmap.getType(tile);
               if(highTile.tileType.allowMining)
               {
                  highTile.tileMap = tmap;
                  highTile.tile = tile;
                  return tile;
               }
            }
            i--;
         }
         return null;
      }
      
      private function editNodeAdded(node:LandEditNode) : void
      {
         this.setMasterNode(node);
      }
      
      private function editNodeRemoved(node:LandEditNode) : void
      {
         if(this.masterNode == node)
         {
            this.setMasterNode(this.focusNodes.head);
         }
      }
      
      private function setMasterNode(node:LandEditNode) : void
      {
         this.masterNode = node;
         if(node)
         {
            this.editContext = node.editContext;
            this.hilite = node.hilite;
            this.tileGrid = node.hilite.tileGrid;
            this.hiliteBox = node.hilite.hiliteBox;
            this.focus = node.focus;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.focusNodes = systemManager.getNodeList(LandEditNode);
         this.focusNodes.nodeAdded.add(this.editNodeAdded);
         this.focusNodes.nodeRemoved.add(this.editNodeRemoved);
         this.setMasterNode(this.focusNodes.head);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         if(this.tileGrid.parent)
         {
            this.tileGrid.parent.removeChild(this.tileGrid);
         }
         if(this.hiliteBox.parent)
         {
            this.hiliteBox.parent.removeChild(this.hiliteBox);
         }
         this.focusNodes.nodeAdded.remove(this.editNodeAdded);
         this.focusNodes.nodeRemoved.remove(this.editNodeRemoved);
         this.focusNodes = null;
      }
   }
}

