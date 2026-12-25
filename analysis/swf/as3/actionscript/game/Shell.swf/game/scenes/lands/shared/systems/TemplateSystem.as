package game.scenes.lands.shared.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import flash.display.DisplayObject;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.input.Input;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.components.LandEditContext;
   import game.scenes.lands.shared.nodes.LandEditNode;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.templates.TileTemplate;
   
   public class TemplateSystem extends System
   {
      
      public const MODE_CREATE_TEMPLATE:int = 1;
      
      public const MODE_DROP_TEMPLATE:int = 2;
      
      public var TILE_CHUNK_SIZE:int = 64;
      
      public var biggestMap:TileMap;
      
      private var curMode:int = 1;
      
      private var clickDisplay:DisplayObject;
      
      private var editContext:LandEditContext;
      
      private var mapOffsetX:int;
      
      private var masterNode:LandEditNode;
      
      private var dragging:Boolean;
      
      private var dropping:Boolean;
      
      private var dragStart:Point;
      
      private var dragEnd:Point;
      
      private var gameData:LandGameData;
      
      private var curTemplate:TileTemplate;
      
      private var editNodes:NodeList;
      
      public function TemplateSystem(curScene:PlatformerGameScene, gameData:LandGameData)
      {
         super();
         this.gameData = gameData;
         this.mapOffsetX = gameData.mapOffsetX;
         this.dragStart = new Point();
         this.dragEnd = new Point();
      }
      
      private function onMouseDown(input:Input) : void
      {
         if(this.curMode == 1)
         {
            this.dragStart.x = this.TILE_CHUNK_SIZE * Math.floor(this.clickDisplay.mouseX / this.TILE_CHUNK_SIZE);
            this.dragStart.y = this.TILE_CHUNK_SIZE * Math.floor(this.clickDisplay.mouseY / this.TILE_CHUNK_SIZE);
            this.dragging = true;
            this.masterNode.hilite.hiliteRect.setTo(this.dragStart.x,this.dragStart.y,this.TILE_CHUNK_SIZE,this.TILE_CHUNK_SIZE);
            this.masterNode.hilite.redrawHilite();
            this.masterNode.hilite.hiliteBox.visible = true;
            this.masterNode.hilite.hiliteBox.x = this.dragStart.x + this.mapOffsetX;
            this.masterNode.hilite.hiliteBox.y = this.dragStart.y;
         }
         else if(this.curMode == 2)
         {
            this.dropping = true;
         }
      }
      
      private function onMouseUp(input:Input) : void
      {
         var xmouse:Number = NaN;
         var ymouse:Number = NaN;
         var rect:Rectangle = null;
         if(this.dropping && this.curMode == 2)
         {
            this.dropping = false;
            xmouse = this.TILE_CHUNK_SIZE * Math.floor(this.clickDisplay.mouseX / this.TILE_CHUNK_SIZE);
            ymouse = this.TILE_CHUNK_SIZE * Math.floor(this.clickDisplay.mouseY / this.TILE_CHUNK_SIZE);
            this.curTemplate.pasteTemplate(this.gameData.tileMaps,xmouse,ymouse);
            this.curMode = 1;
            rect = new Rectangle(xmouse,ymouse,this.curTemplate.width,this.curTemplate.height);
            this.gameData.fgLayer.renderArea(rect);
            this.gameData.bgLayer.renderArea(rect);
            this.editContext.curEditMode = 1;
            this.masterNode.hilite.hiliteBox.visible = false;
         }
         else if(this.curMode == 1 && this.dragging)
         {
            this.dragging = false;
            this.dragEnd.x = this.TILE_CHUNK_SIZE * Math.ceil(this.clickDisplay.mouseX / this.TILE_CHUNK_SIZE);
            this.dragEnd.y = this.TILE_CHUNK_SIZE * Math.ceil(this.clickDisplay.mouseY / this.TILE_CHUNK_SIZE);
         }
      }
      
      override public function update(time:Number) : void
      {
         var mousex:int = 0;
         var mousey:int = 0;
         if(this.curMode == 2)
         {
            mousex = this.TILE_CHUNK_SIZE * Math.floor(this.clickDisplay.mouseX / this.TILE_CHUNK_SIZE);
            mousey = this.TILE_CHUNK_SIZE * Math.floor(this.clickDisplay.mouseY / this.TILE_CHUNK_SIZE);
            this.masterNode.hilite.hiliteRect.setTo(mousex,mousey,this.TILE_CHUNK_SIZE * Math.ceil(this.curTemplate.width / this.TILE_CHUNK_SIZE),this.TILE_CHUNK_SIZE * Math.ceil(this.curTemplate.height / this.TILE_CHUNK_SIZE));
            this.masterNode.hilite.hiliteBox.x = mousex + this.mapOffsetX;
            this.masterNode.hilite.hiliteBox.y = mousey;
         }
         else if(this.dragging)
         {
            mousex = this.clickDisplay.mouseX;
            if(mousex < this.dragStart.x)
            {
               mousex = this.TILE_CHUNK_SIZE * Math.floor(this.clickDisplay.mouseX / this.TILE_CHUNK_SIZE);
            }
            else
            {
               mousex = this.TILE_CHUNK_SIZE * Math.ceil(this.clickDisplay.mouseX / this.TILE_CHUNK_SIZE);
            }
            mousey = this.clickDisplay.mouseY;
            if(mousey < this.dragStart.y)
            {
               mousey = this.TILE_CHUNK_SIZE * Math.floor(this.clickDisplay.mouseY / this.TILE_CHUNK_SIZE);
            }
            else
            {
               mousey = this.TILE_CHUNK_SIZE * Math.ceil(this.clickDisplay.mouseY / this.TILE_CHUNK_SIZE);
            }
            this.masterNode.hilite.hiliteRect.setTo(this.dragStart.x,this.dragStart.y,this.TILE_CHUNK_SIZE * Math.ceil((mousex - this.dragStart.x) / this.TILE_CHUNK_SIZE),this.TILE_CHUNK_SIZE * Math.ceil((mousey - this.dragStart.y) / this.TILE_CHUNK_SIZE));
            this.masterNode.hilite.redrawHilite();
         }
      }
      
      public function beginTemplateCreate() : void
      {
         this.curMode = 1;
         this.masterNode.hilite.hiliteBox.visible = false;
         this.masterNode.hilite.redrawGrid(this.biggestMap.tileSize,this.biggestMap.rows,this.biggestMap.cols);
      }
      
      public function beginTemplateDrop(template:TileTemplate) : void
      {
         this.dropping = false;
         this.curTemplate = template;
         this.curMode = 2;
         var xstart:int = this.TILE_CHUNK_SIZE * Math.floor(this.clickDisplay.mouseX / this.TILE_CHUNK_SIZE);
         var ystart:int = this.TILE_CHUNK_SIZE * Math.floor(this.clickDisplay.mouseY / this.TILE_CHUNK_SIZE);
         this.masterNode.hilite.hiliteRect.setTo(xstart,ystart,this.TILE_CHUNK_SIZE * Math.ceil(template.width / this.TILE_CHUNK_SIZE),this.TILE_CHUNK_SIZE * Math.ceil(template.height / this.TILE_CHUNK_SIZE));
         this.masterNode.hilite.hiliteBox.x = xstart + this.mapOffsetX;
         this.masterNode.hilite.hiliteBox.y = ystart;
         this.masterNode.hilite.hiliteBox.visible = true;
         this.masterNode.hilite.redrawHilite();
      }
      
      public function tryCreateTemplate() : TileTemplate
      {
         var minX:Number = NaN;
         var minY:Number = NaN;
         var width:Number = NaN;
         var height:Number = NaN;
         if(this.dragEnd.x <= this.dragStart.x)
         {
            minX = this.dragEnd.x;
            width = this.dragStart.x - minX;
         }
         else
         {
            minX = this.dragStart.x;
            width = this.dragEnd.x - minX;
         }
         if(this.dragEnd.y <= this.dragStart.y)
         {
            minY = this.dragEnd.y;
            height = this.dragStart.y - minY;
         }
         else
         {
            minY = this.dragStart.y;
            height = this.dragEnd.y - minY;
         }
         if(width < 64 || height < 64)
         {
            return null;
         }
         var template:TileTemplate = new TileTemplate();
         template.createTemplate(this.gameData.tileMaps,minX,minY,width,height,this.gameData.tileSpecials);
         return template;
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
            this.clickDisplay = node.hilite.tileGrid;
            this.biggestMap = this.gameData.getFGLayer().findBiggestTiles();
            this.TILE_CHUNK_SIZE = this.biggestMap.tileSize;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.editNodes = systemManager.getNodeList(LandEditNode);
         this.editNodes.nodeAdded.add(this.editNodeAdded);
         this.editNodes.nodeRemoved.add(this.editNodeRemoved);
         this.setMasterNode(this.editNodes.head);
         var input:Input = super.group.shellApi.inputEntity.get(Input) as Input;
         input.inputDown.add(this.onMouseDown);
         input.inputUp.add(this.onMouseUp);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         var input:Input = super.group.shellApi.inputEntity.get(Input) as Input;
         input.inputDown.remove(this.onMouseDown);
         input.inputUp.remove(this.onMouseUp);
         this.editNodes.nodeAdded.remove(this.editNodeAdded);
         this.editNodes.nodeRemoved.remove(this.editNodeRemoved);
         this.editNodes = null;
      }
   }
}

