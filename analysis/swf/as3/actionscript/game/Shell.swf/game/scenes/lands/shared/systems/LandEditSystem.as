package game.scenes.lands.shared.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.DisplayObject;
   import flash.geom.Rectangle;
   import game.components.entity.character.Skin;
   import game.components.entity.character.animation.RigAnimation;
   import game.components.input.Input;
   import game.components.ui.Cursor;
   import game.creators.entity.AnimationSlotCreator;
   import game.data.animation.entity.character.BottleShake;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.classes.LandInventory;
   import game.scenes.lands.shared.classes.ObjectIconPair;
   import game.scenes.lands.shared.classes.ResourceType;
   import game.scenes.lands.shared.classes.TileSelector;
   import game.scenes.lands.shared.components.FocusTileComponent;
   import game.scenes.lands.shared.components.LandEditContext;
   import game.scenes.lands.shared.components.LightningStrike;
   import game.scenes.lands.shared.groups.LandUIGroup;
   import game.scenes.lands.shared.nodes.LandEditNode;
   import game.scenes.lands.shared.particles.GlitterEffect;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.ui.ScrollControl;
   import game.scenes.lands.shared.ui.panes.LandStatusPane;
   import game.util.CharUtils;
   import org.flintparticles.twoD.renderers.DisplayObjectRenderer;
   
   public class LandEditSystem extends System
   {
      
      private const TILE_DESTROY_TIME:Number = 0.25;
      
      private const MOVE_WAIT_FRAMES:Number = 10;
      
      private var destroyTarget:LandTile;
      
      private var clickDisplay:DisplayObject;
      
      private var editNodes:NodeList;
      
      private var masterNode:LandEditNode;
      
      private var editContext:LandEditContext;
      
      private var landGroup:LandGroup;
      
      private var glitterEffect:GlitterEffect;
      
      private var scrollControl:ScrollControl;
      
      private var active:Boolean;
      
      private var expResource:ResourceType;
      
      private var popResource:ResourceType;
      
      private var statusPane:LandStatusPane;
      
      public function LandEditSystem(group:LandGroup, clickMask:DisplayObject)
      {
         super();
         this.landGroup = group;
         var uiGroup:LandUIGroup = group.getUIGroup();
         this.statusPane = uiGroup.getStatusPane();
         this.scrollControl = uiGroup.getScrollControl();
         uiGroup.onUIModeChanged.add(this.onUIModeChanged);
         this.initHammerGlitter();
         this.statusPane = statusPane;
         this.clickDisplay = clickMask;
      }
      
      public function get EditEffect() : GlitterEffect
      {
         return this.glitterEffect;
      }
      
      override public function update(time:Number) : void
      {
         var hiliteRect:Rectangle = null;
         var hasCost:Boolean = false;
         var maxFills:int = 0;
         var fillCount:int = 0;
         var focus:FocusTileComponent = null;
         var node:LandEditNode = this.editNodes.head;
         if(node == null || node.entity.sleeping)
         {
            return;
         }
         var context:LandEditContext = node.editContext;
         if(context.isPainting == false)
         {
            if(context.curEditMode & 2)
            {
               if(node.focus.tile == null || node.focus.type == null)
               {
                  node.strikeTarget.enabled = false;
               }
               else
               {
                  node.strikeTarget.enabled = true;
               }
               if(context.charMoveDelay > 0)
               {
                  if(--context.charMoveDelay <= 0)
                  {
                     this.unlockPlayer();
                  }
               }
            }
            return;
         }
         if(context.curEditMode & 4)
         {
            hiliteRect = node.hilite.hiliteRect;
            if(context.toggleDelete)
            {
               if(context.curTileMap.clearTypeRange(hiliteRect.y / context.curTileSize,hiliteRect.x / context.curTileSize,hiliteRect.bottom / context.curTileSize,hiliteRect.right / context.curTileSize,context.curTileType.type) > 0)
               {
                  node.audio.playCurrentAction("erase");
                  context.curLayer.renderArea(hiliteRect);
                  this.landGroup.gameData.sceneMustSave = true;
               }
            }
            else
            {
               hasCost = context.curTileType.allowEdit;
               if(hasCost)
               {
                  maxFills = this.popResource.count;
                  if(maxFills <= 0)
                  {
                     (this.group as LandGroup).getUIGroup().showPoptaniumWarning();
                     return;
                  }
               }
               else
               {
                  maxFills = 16777215;
               }
               fillCount = context.curTileMap.fillRange(hiliteRect.y / context.curTileSize,hiliteRect.x / context.curTileSize,hiliteRect.bottom / context.curTileSize,hiliteRect.right / context.curTileSize,context.curTileType.type,maxFills);
               if(fillCount > 0)
               {
                  if(hasCost)
                  {
                     this.expResource.count += fillCount;
                     this.popResource.count -= fillCount;
                     this.statusPane.refresh();
                  }
                  this.landGroup.gameData.sceneMustSave = true;
                  node.audio.playCurrentAction("build");
                  context.curLayer.renderArea(hiliteRect);
               }
            }
         }
         else if(context.curEditMode & 2)
         {
            focus = node.focus;
            context.charMoveDelay = 10;
            if(!(focus.tile == null || focus.type == null))
            {
               if(focus.tile != this.destroyTarget)
               {
                  this.destroyTarget = focus.tile;
                  node.strikeTarget.resetStrikeTimer();
               }
               else
               {
                  node.blaster.crumble(focus.type,this.clickDisplay.mouseX,this.clickDisplay.mouseY);
               }
            }
         }
      }
      
      private function onLightningStrike(hitEntity:Entity, lightning:LightningStrike) : void
      {
         var node:LandEditNode = this.editNodes.head;
         var focus:FocusTileComponent = node.focus;
         node.editContext.charMoveDelay = 10;
         if(!(focus.tile == null || focus.type == null))
         {
            this.landGroup.gameData.sceneMustSave = true;
            node.strikeTarget.resetStrikeTimer();
            node.blaster.addImmediate(new TileSelector(focus.tile,focus.type,node.editContext.curTileMap));
         }
      }
      
      private function onUIModeChanged(newMode:uint) : void
      {
         var input:Input = this.landGroup.shellApi.inputEntity.get(Input) as Input;
         if(this.editContext.isPainting)
         {
            this.masterNode.audio.stopActionAudio("magic");
         }
         if(newMode & 4 || (newMode & 2) != 0)
         {
            if(!this.active)
            {
               this.active = true;
               input.inputUp.add(this.endPaint);
               input.inputDown.add(this.startPaint);
            }
            if((newMode & 2) != 0)
            {
               this.masterNode.strikeTarget.enabled = false;
            }
            else
            {
               this.masterNode.strikeTarget.enabled = true;
            }
         }
         else
         {
            this.masterNode.strikeTarget.enabled = false;
            if(this.active)
            {
               this.active = false;
               input.inputDown.remove(this.startPaint);
               input.inputUp.remove(this.endPaint);
            }
         }
      }
      
      protected function startPaint(input:Input) : void
      {
         var tile:LandTile = this.masterNode.focus.tile;
         if(tile == null)
         {
            return;
         }
         if(this.editContext.curEditMode == 4)
         {
            this.doHammerAnimation();
            this.glitterEffect.start();
            this.masterNode.audio.playCurrentAction("magic");
            if(this.editContext.curEditMode == 4)
            {
               if(this.editContext.curTileMap == null || this.editContext.curTileType == null)
               {
                  return;
               }
               this.editContext.isPainting = true;
               if(this.editContext.curTileMap.hasType(tile,this.editContext.curTileType.type))
               {
                  this.editContext.toggleDelete = true;
               }
            }
         }
         else if(this.editContext.curEditMode & 2)
         {
            if(tile.type != 0)
            {
               this.masterNode.hilite.hiliteBox.visible = true;
               this.lockPlayer();
               this.doHammerAnimation();
               this.editContext.isPainting = true;
            }
            else
            {
               this.editContext.isPainting = false;
            }
         }
      }
      
      private function doHammerAnimation() : void
      {
         var animationSlot:Entity = null;
         var player:Entity = this.landGroup.getPlayer();
         var rigAnim:RigAnimation = CharUtils.getRigAnim(player,1);
         if(rigAnim == null)
         {
            animationSlot = AnimationSlotCreator.create(player);
            rigAnim = animationSlot.get(RigAnimation) as RigAnimation;
         }
         rigAnim.next = BottleShake;
         rigAnim.addParts("hand1","arm1");
      }
      
      public function isPainting() : Boolean
      {
         return this.editContext.isPainting;
      }
      
      private function endPaint(input:Input) : void
      {
         var s:Spatial = null;
         var animationSlot:Entity = null;
         if(this.editContext.curEditMode == 4)
         {
            this.masterNode.audio.stopActionAudio("magic");
            this.landGroup.gameData.progress.tryLevelUp(this.expResource.count);
            this.statusPane.refresh();
            this.masterNode.game.gameData.inventory.collectResource(this.popResource,0);
            this.masterNode.game.gameData.inventory.collectResource(this.expResource,0);
            this.glitterEffect.stop();
            if(this.editContext.curTileType != null)
            {
               s = this.scrollControl.getScrollSpatial();
               s.x = this.clickDisplay.mouseX;
               s.y = this.clickDisplay.mouseY;
            }
         }
         this.editContext.isPainting = false;
         this.editContext.toggleDelete = false;
         var player:Entity = this.landGroup.getPlayer();
         var rigAnim:RigAnimation = CharUtils.getRigAnim(player,1);
         if(rigAnim == null)
         {
            animationSlot = AnimationSlotCreator.create(player);
            rigAnim = animationSlot.get(RigAnimation) as RigAnimation;
         }
         rigAnim.end = true;
      }
      
      public function lockPlayer() : void
      {
         CharUtils.lockControls(this.landGroup.getPlayer(),true);
         Cursor(this.landGroup.shellApi.inputEntity.get(Cursor)).defaultType = "target";
      }
      
      public function unlockPlayer() : void
      {
         CharUtils.lockControls(this.landGroup.getPlayer(),false,false);
         Cursor(this.landGroup.shellApi.inputEntity.get(Cursor)).defaultType = "navigationArrow";
      }
      
      private function onLevelUp(newLevel:int, unlocked:Vector.<ObjectIconPair>) : void
      {
         if(this.masterNode)
         {
            this.masterNode.strikeTarget.strikeTime = 0.25 * Math.exp(-newLevel / 10);
         }
      }
      
      private function onLevelChanged(newLevel:int) : void
      {
         if(this.masterNode)
         {
            this.masterNode.strikeTarget.strikeTime = 0.25 * Math.exp(-newLevel / 10);
         }
      }
      
      private function editNodeAdded(node:LandEditNode) : void
      {
         this.masterNode = node;
         var gameData:LandGameData = this.landGroup.gameData;
         gameData.progress.onLevelChanged.add(this.onLevelChanged);
         gameData.progress.onLevelUp.add(this.onLevelUp);
         this.editContext = this.masterNode.editContext;
         this.masterNode.strikeTarget.strikeTime = 0.25 * Math.exp(-gameData.progress.curLevel / 10);
         node.strikeTarget.strikeFunc = this.onLightningStrike;
         var inventory:LandInventory = gameData.inventory;
         this.popResource = inventory.getResource("poptanium");
         this.expResource = inventory.getResource("experience");
      }
      
      private function initHammerGlitter() : void
      {
         var d:DisplayObjectRenderer = new DisplayObjectRenderer();
         d.x = d.y = 0;
         d.mouseEnabled = d.mouseChildren = false;
         this.landGroup.curScene.hitContainer.addChild(d);
         var skin:Skin = this.landGroup.getPlayer().get(Skin) as Skin;
         var item:Entity = skin.getSkinPartEntity("item");
         this.glitterEffect = new GlitterEffect(d,item.get(Display) as Display);
         this.glitterEffect.init();
         d.addEmitter(this.glitterEffect);
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.editNodes = systemManager.getNodeList(LandEditNode);
         this.editNodes.nodeAdded.add(this.editNodeAdded);
         this.editNodeAdded(this.editNodes.head);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.editNodes.nodeAdded.remove(this.editNodeAdded);
         this.popResource = this.expResource = null;
         this.landGroup = null;
         this.editContext = null;
         this.glitterEffect = null;
         this.scrollControl = null;
         this.editNodes = null;
      }
   }
}

