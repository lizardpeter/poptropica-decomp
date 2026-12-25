package game.scenes.lands.shared.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.Graphics;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.components.motion.Destination;
   import game.components.motion.Edge;
   import game.data.TimedEvent;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.classes.TileBitmapHits;
   import game.scenes.lands.shared.classes.TileSelector;
   import game.scenes.lands.shared.classes.TileTypeSpecial;
   import game.scenes.lands.shared.components.FocusTileComponent;
   import game.scenes.lands.shared.components.LandMeteor;
   import game.scenes.lands.shared.components.Life;
   import game.scenes.lands.shared.components.TileInteractor;
   import game.scenes.lands.shared.groups.LandUIGroup;
   import game.scenes.lands.shared.nodes.LandInteractionNode;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.tileTypes.ClipTileType;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.SceneUtil;
   
   public class LandInteractionSystem extends System
   {
      
      private var nodeList:NodeList;
      
      private var tileSpecials:Dictionary;
      
      private var rollOverClip:Sprite;
      
      private var lastFocusTile:LandTile;
      
      private var playerInteractor:TileInteractor;
      
      private var tileHits:TileBitmapHits;
      
      private var landGroup:LandGroup;
      
      public function LandInteractionSystem(mainGroup:LandGroup)
      {
         super();
         this.landGroup = mainGroup;
         var data:LandGameData = mainGroup.gameData;
         this.tileSpecials = data.tileSpecials;
         this.tileHits = data.tileHits;
         var clickTarget:TileSelector = new TileSelector();
         this.playerInteractor = new TileInteractor(clickTarget);
         mainGroup.getPlayer().add(this.playerInteractor,TileInteractor);
      }
      
      override public function update(time:Number) : void
      {
         var node:LandInteractionNode = this.nodeList.head;
         if(node.entity.sleeping)
         {
            return;
         }
         if(node.tileFocus.tile == null || node.editContext.curLayer.name != "foreground")
         {
            this.rollOverClip.visible = false;
            return;
         }
         if(node.tileFocus.tile == this.lastFocusTile)
         {
            return;
         }
         this.lastFocusTile = node.tileFocus.tile;
         var special:TileTypeSpecial = this.tileSpecials[node.tileFocus.type];
         if(special == null || special.clickable == false)
         {
            this.rollOverClip.visible = false;
            return;
         }
         this.showRollOver(node.tileFocus.type as ClipTileType,node.tileFocus.tile,node.tileFocus.tileMap.tileSize);
      }
      
      private function showRollOver(clipType:ClipTileType, focusTile:LandTile, tileSize:Number) : void
      {
         if(clipType == null)
         {
            return;
         }
         this.rollOverClip.width = clipType.clip.loaderInfo.width;
         this.rollOverClip.height = clipType.clip.loaderInfo.height;
         if(focusTile.tileDataX >= 0)
         {
            this.rollOverClip.x = (focusTile.col - focusTile.tileDataX) * tileSize + this.landGroup.gameData.mapOffsetX;
         }
         else
         {
            this.rollOverClip.x = (focusTile.col - focusTile.tileDataX) * tileSize - this.rollOverClip.width + this.landGroup.gameData.mapOffsetX;
         }
         this.rollOverClip.y = (focusTile.row - focusTile.tileDataY) * tileSize;
         this.rollOverClip.visible = true;
      }
      
      private function onUIModeChanged(newMode:uint) : void
      {
         if((newMode & 1 + 2) == 0)
         {
            this.lastFocusTile = null;
            this.rollOverClip.visible = false;
            this.rollOverClip.mouseEnabled = false;
         }
         else
         {
            this.rollOverClip.mouseEnabled = true;
         }
      }
      
      private function clickLandTarget(e:MouseEvent) : void
      {
         var dest:Destination = null;
         var edge:Edge = null;
         var playerY:Number = NaN;
         var focus:FocusTileComponent = (this.nodeList.head as LandInteractionNode).tileFocus;
         var clickTarget:TileSelector = this.playerInteractor.target;
         clickTarget.tile = focus.tile;
         clickTarget.tileMap = focus.tileMap;
         clickTarget.tileType = focus.type;
         var player:Entity = this.landGroup.getPlayer();
         var sp:Spatial = player.get(Spatial) as Spatial;
         var dx:Number = sp.x - (this.rollOverClip.x + this.rollOverClip.width / 2);
         if(Math.abs(dx) < this.rollOverClip.width / 2)
         {
            edge = player.get(Edge);
            playerY = sp.y + edge.rectangle.bottom;
            if(playerY + 8 > this.rollOverClip.y && playerY < this.rollOverClip.y + this.rollOverClip.height)
            {
               dest = CharUtils.followPath(player,new <Point>[new Point(sp.x,playerY)],null,false);
            }
            else
            {
               dest = CharUtils.followPath(player,new <Point>[new Point(sp.x,this.rollOverClip.y + this.rollOverClip.height)],null,false);
            }
         }
         else if(dx > 0)
         {
            dest = CharUtils.followPath(player,new <Point>[new Point(this.rollOverClip.x + this.rollOverClip.width + 8,this.rollOverClip.y + this.rollOverClip.height)],null,false);
         }
         else
         {
            dest = CharUtils.followPath(player,new <Point>[new Point(this.rollOverClip.x - 8,this.rollOverClip.y + this.rollOverClip.height)],null,false);
         }
         dest.onFinalReached.addOnce(this.targetReached);
      }
      
      public function interactTile(entity:Entity, selector:TileSelector) : TileInteractor
      {
         var dest:Destination = null;
         var interactor:TileInteractor = entity.get(TileInteractor);
         if(interactor == null)
         {
            interactor = new TileInteractor(selector);
            entity.add(interactor,TileInteractor);
         }
         else
         {
            interactor.target = selector;
         }
         var sp:Spatial = entity.get(Spatial) as Spatial;
         var destPoint:Point = this.tileHits.getTileCenter(selector.tile);
         var dx:Number = sp.x - destPoint.x;
         if(dx > 0)
         {
            dest = CharUtils.followPath(entity,new <Point>[new Point(destPoint.x,destPoint.y)],null,false);
         }
         else
         {
            dest = CharUtils.followPath(entity,new <Point>[new Point(destPoint.x,destPoint.y)],null,false);
         }
         dest.onFinalReached.addOnce(this.targetReached);
         return interactor;
      }
      
      private function playSpecialSound(snd:String) : void
      {
         if(snd != "")
         {
            AudioUtils.play(this.group,"effects/" + snd,1,false,"effects");
         }
      }
      
      private function targetReached(actor:Entity) : void
      {
         var targetY:int = 0;
         var targetX:int = 0;
         var interactor:TileInteractor = actor.get(TileInteractor) as TileInteractor;
         if(interactor == null)
         {
            return;
         }
         var targetTile:TileSelector = interactor.target;
         if(targetTile == null)
         {
            return;
         }
         var isPlayer:Boolean = false;
         if(actor == this.landGroup.getPlayer())
         {
            isPlayer = true;
         }
         var special:TileTypeSpecial = this.tileSpecials[targetTile.tileType];
         interactor.onInteracted.dispatch(actor,special);
         if(special == null)
         {
            return;
         }
         var type:String;
         switch(type = special.specialType)
         {
            case "swap":
               if(isPlayer)
               {
                  if(targetTile.tile == this.lastFocusTile)
                  {
                     this.lastFocusTile = null;
                     this.rollOverClip.visible = false;
                  }
                  if(special.bonus > 0 || special.refund)
                  {
                     this.collectPoptanium(special,targetTile);
                  }
               }
               this.playSpecialSound(special.sound);
               (targetTile.tileType as ClipTileType).swapClipTile(this.landGroup.gameData.fgLayer,targetTile,special.swapTile,special.offsetX,special.offsetY);
               this.landGroup.gameData.sceneMustSave = true;
               break;
            case "food":
               this.doEatFood(actor,special,targetTile);
               break;
            case "race_start":
               this.doRaceStart(special);
               break;
            case "race_finish":
               this.doRaceFinish(special);
               break;
            case "cannon":
               this.doFireCannon(actor,special,targetTile);
         }
         if(isPlayer)
         {
            this.landGroup.shellApi.track("Interacted",targetTile.tileType.name,"Realms");
         }
      }
      
      private function resetCannonballPan() : void
      {
         SceneUtil.addTimedEvent(this.group,new TimedEvent(1,1,resetCannonballPan2,true));
      }
      
      private function resetCannonballPan2() : void
      {
         this.group.shellApi.camera.jumpToTarget = false;
         this.group.shellApi.camera.target = this.group.shellApi.player.get(Spatial);
      }
      
      private function collectPoptanium(special:TileTypeSpecial, targetTile:TileSelector) : void
      {
         var amt:int = 0;
         if(special.refund)
         {
            amt = (targetTile.tileType as ClipTileType).cost;
            if(this.landGroup.worldMgr.publicMode)
            {
               amt = Math.ceil(amt / 10);
            }
         }
         else
         {
            amt = 0.5 * special.bonus * (1 + Math.random());
         }
         var targetX:Number = targetTile.tile.col * targetTile.tileMap.tileSize;
         var targetY:Number = targetTile.tile.row * targetTile.tileMap.tileSize;
         this.landGroup.collectPoptanium(targetX,targetY,amt);
         this.landGroup.gameData.sceneMustSave = true;
      }
      
      private function doEatFood(entity:Entity, special:TileTypeSpecial, targetTile:TileSelector) : void
      {
         var life:Life = entity.get(Life) as Life;
         if(life != null)
         {
            life.heal(special.bonus);
         }
         if(targetTile.tile == this.lastFocusTile)
         {
            this.lastFocusTile = null;
            this.rollOverClip.visible = false;
         }
         var targetX:int = targetTile.tile.col * targetTile.tileMap.tileSize;
         var targetY:int = targetTile.tile.row * targetTile.tileMap.tileSize;
         this.landGroup.displayFadeText(targetX,targetY,"Yum!",58880,"effects/chewing_2a.mp3");
         (targetTile.tileType as ClipTileType).swapClipTile(this.landGroup.gameData.fgLayer,targetTile,0,special.offsetX,special.offsetY);
         this.landGroup.gameData.sceneMustSave = true;
      }
      
      private function doRaceStart(special:TileTypeSpecial) : void
      {
         var race:RaceSystem = this.group.getSystem(RaceSystem) as RaceSystem;
         if(race == null)
         {
            race = new RaceSystem();
            this.group.addSystem(race,2);
         }
         else
         {
            race.currentTime = 0;
         }
         playSpecialSound(special.sound);
      }
      
      private function doRaceFinish(special:TileTypeSpecial) : void
      {
         var race1:RaceSystem = this.group.getSystem(RaceSystem) as RaceSystem;
         if(race1 != null)
         {
            race1.finishRace();
            playSpecialSound(special.sound);
         }
      }
      
      private function doFireCannon(user:Entity, special:TileTypeSpecial, cannonTile:TileSelector) : void
      {
         this.group.shellApi.loadFile((this.group as LandGroup).sharedAssetURL + "cannonball.swf",this.onCannonLoaded,user,cannonTile);
         playSpecialSound(special.sound);
      }
      
      private function onNodeAdded(node:LandInteractionNode) : void
      {
         var uiGroup:LandUIGroup = null;
         if(this.rollOverClip == null)
         {
            this.createRollOverClip();
            uiGroup = this.landGroup.getUIGroup();
            uiGroup.sharedTip.addClipTip(this.rollOverClip);
            uiGroup.inputManager.addEventListener(this.rollOverClip,"click",this.clickLandTarget);
         }
      }
      
      private function onNodeRemoved(node:LandInteractionNode) : void
      {
         this.rollOverClip.visible = false;
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.nodeList = systemManager.getNodeList(LandInteractionNode);
         this.nodeList.nodeAdded.add(this.onNodeAdded);
         this.nodeList.nodeRemoved.add(this.onNodeRemoved);
         if(this.nodeList.head)
         {
            this.onNodeAdded(this.nodeList.head);
         }
         this.landGroup.getUIGroup().onUIModeChanged.add(this.onUIModeChanged);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(LandInteractionNode);
         if(this.rollOverClip)
         {
            if(this.rollOverClip.parent)
            {
               this.rollOverClip.parent.removeChild(this.rollOverClip);
            }
            this.rollOverClip = null;
         }
         this.landGroup.getUIGroup().onUIModeChanged.remove(this.onUIModeChanged);
      }
      
      private function createRollOverClip() : void
      {
         this.rollOverClip = new Sprite();
         this.rollOverClip.mouseChildren = false;
         this.rollOverClip.visible = false;
         var s:Shape = new Shape();
         this.rollOverClip.addChild(s);
         s.alpha = 0;
         var g:Graphics = s.graphics;
         g.beginFill(0,1);
         g.drawRect(0,0,64,64);
         g.endFill();
         this.landGroup.curScene.hitContainer.addChild(this.rollOverClip);
      }
      
      public function getSourceTile(landTile:LandTile, tileMap:TileMap) : LandTile
      {
         var srcCol:int = landTile.col + landTile.tileDataX;
         if(srcCol < 0 || srcCol > tileMap.cols)
         {
            return null;
         }
         var srcRow:int = landTile.row + landTile.tileDataY;
         if(srcRow < 0 || srcRow >= tileMap.rows)
         {
            return null;
         }
         return tileMap.getTile(srcRow,srcCol);
      }
      
      private function onCannonLoaded(cannonball:MovieClip, shooter:Entity, cannonTile:TileSelector) : void
      {
         var startX:Number = NaN;
         var startY:Number = NaN;
         cannonball.mouseChildren = cannonball.mouseEnabled = false;
         var motion:Motion = new Motion();
         if(cannonTile.tile.tileDataX >= 0)
         {
            motion.velocity.x = 800;
            startX = this.rollOverClip.x + this.rollOverClip.width / 2 + 100;
            startY = this.rollOverClip.y + this.rollOverClip.height / 2 - 30;
         }
         else
         {
            motion.velocity.x = -800;
            startX = this.rollOverClip.x + this.rollOverClip.width / 2 - 100;
            startY = this.rollOverClip.y + this.rollOverClip.height / 2 - 30;
         }
         motion.velocity.y = -100;
         motion.acceleration.y = 200;
         var ball:Entity = new Entity().add(new Spatial(startX,startY),Spatial).add(new LandMeteor(),LandMeteor).add(new Display(cannonball,(this.group as LandGroup).curScene.hitContainer),Display).add(motion,Motion);
         this.systemManager.addEntity(ball);
         if(this.systemManager.getSystem(LandMeteorSystem) == null)
         {
            this.group.addSystem(new LandMeteorSystem(),2);
         }
         if(shooter == this.landGroup.getPlayer())
         {
            this.group.shellApi.camera.jumpToTarget = true;
            this.group.shellApi.camera.target = ball.get(Spatial);
            (ball.get(LandMeteor) as LandMeteor).onRemoved.addOnce(this.resetCannonballPan);
         }
      }
   }
}

