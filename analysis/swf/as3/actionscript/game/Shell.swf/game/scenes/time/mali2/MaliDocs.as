package game.scenes.time.mali2
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.Dialog;
   import game.components.motion.Draggable;
   import game.components.motion.Edge;
   import game.creators.motion.DraggableCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.ui.TransitionData;
   import game.scene.template.CharacterDialogGroup;
   import game.scene.template.CharacterGroup;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.mali2.components.PuzzlePiece;
   import game.systems.motion.DraggableSystem;
   import game.systems.motion.SpatialToMouseSystem;
   import game.ui.popup.Popup;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.Utils;
   import org.osflash.signals.Signal;
   
   public class MaliDocs extends Popup
   {
      
      private var _connections:Array;
      
      private var _selectedPiece:PuzzlePiece;
      
      private var events:TimeEvents;
      
      private var piecesInited:Boolean;
      
      private var talkingHead:Entity;
      
      private var _victory:Boolean;
      
      private const XMax:Number = 100;
      
      private const XMin:Number = 50;
      
      private const YMax:Number = 60;
      
      private const YMin:Number = 30;
      
      public var complete:Signal = new Signal();
      
      public function MaliDocs(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function destroy() : void
      {
         _connections = null;
         complete.removeAll();
         super.shellApi.eventTriggered.remove(this.handleEventTriggered);
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         _connections = [];
         _victory = false;
         piecesInited = false;
         super.transitionIn = new TransitionData();
         super.transitionIn.duration = 0.3;
         super.transitionIn.startPos = new Point(0,-super.shellApi.viewportHeight - 150);
         super.transitionOut = super.transitionIn.duplicateSwitch();
         super.darkenBackground = true;
         super.groupPrefix = "scenes/time/mali2/docsPopup/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.loadFiles(["npcs.xml","dialog.xml","maliDocs.swf"],false,true,loaded);
      }
      
      override public function loaded() : void
      {
         events = shellApi.islandEvents as TimeEvents;
         super.screen = super.getAsset("maliDocs.swf",true) as MovieClip;
         this.letterbox(this.screen.content,new Rectangle(0,0,960,640),false);
         this.screen.content.board.alpha = 0;
         super.shellApi.eventTriggered.add(this.handleEventTriggered);
         super.addSystem(new DraggableSystem(),10);
         super.loadCloseButton();
         super.loaded();
         setupTalkingHead();
      }
      
      private function handleEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         switch(event)
         {
            case "maliDocs_complete":
               playEndMessage(talkingHead);
               break;
            case "maliDocs_start":
               if(!piecesInited)
               {
                  initPuzzlePieces();
               }
               break;
            case "maliDocs_exitPuzzle":
               complete.dispatch();
         }
      }
      
      public function setupTalkingHead() : void
      {
         var characterGroup:CharacterGroup = new CharacterGroup();
         var characterDialogGroup:CharacterDialogGroup = new CharacterDialogGroup();
         characterGroup.setupGroup(this,super.screen,super.getData("npcs.xml"),allCharactersLoaded);
         characterDialogGroup.setupGroup(this,super.getData("dialog.xml"),super.screen);
      }
      
      protected function allCharactersLoaded() : void
      {
         talkingHead = super.getEntityById("merc");
         Dialog(talkingHead.get(Dialog)).container = this.screen;
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,Command.create(playStartMessage,talkingHead)));
      }
      
      private function initPuzzlePieces() : void
      {
         var piece:PuzzlePiece = null;
         var clip:MovieClip = null;
         var pos:* = null;
         var entity:Entity = null;
         var draggable:Draggable = null;
         var r:int = 0;
         var c:int = 0;
         var p:int = 0;
         var startX:Number = 0;
         var startY:Number = 0;
         var creator:DraggableCreator = new DraggableCreator();
         this.addSystem(new SpatialToMouseSystem());
         _connections = new Array([]);
         for(r = 0; r < 6; )
         {
            _connections[r] = new Array(3);
            for(c = 0; c < 3; )
            {
               p++;
               clip = super.screen.content.board["pc" + p];
               startX = Utils.randInRange(-250,250);
               startY = Utils.randInRange(-150,150);
               entity = EntityUtils.createSpatialEntity(this,clip);
               InteractionCreator.addToEntity(entity,["down","up","releaseOutside"]);
               entity.add(new Draggable());
               EntityUtils.position(entity,startX,startY);
               ToolTipCreator.addToEntity(entity);
               piece = new PuzzlePiece(c,r);
               entity.add(piece);
               entity.add(new Id("piece" + p));
               entity.add(new Edge(-50,-25,50,25));
               draggable = entity.get(Draggable);
               draggable.drag.add(pieceDown);
               draggable.drop.add(pieceUp);
               _connections[r][c] = entity;
               c++;
            }
            r++;
         }
         Tween(this.getGroupEntityComponent(Tween)).to(this.screen.content.board,1,{"alpha":1});
         piecesInited = true;
      }
      
      private function pieceDown(entity:Entity, extra:Boolean = false) : void
      {
         var draggable:Draggable = null;
         var piece:PuzzlePiece = entity.get(PuzzlePiece);
         snapPieces(entity,piece,true);
         if(!extra)
         {
            _selectedPiece = piece;
            shellApi.triggerEvent("pickup_piece_sound");
         }
         if(_victory)
         {
            draggable = entity.get(Draggable);
            draggable.onDrop();
            return;
         }
      }
      
      private function invalidateFollower(follower:Entity, draggedSpatial:Spatial, offsetX:Number, offsetY:Number, dragging:Boolean) : void
      {
         var display:DisplayObject = null;
         var spatial:Spatial = follower.get(Spatial);
         if(!dragging && draggedSpatial.x + offsetX - spatial.x < 1 && draggedSpatial.y + offsetY - spatial.y < 1)
         {
            return;
         }
         spatial.x = draggedSpatial.x + offsetX;
         spatial.y = draggedSpatial.y + offsetY;
         var draggable:Draggable = follower.get(Draggable);
         if(dragging)
         {
            if(!draggable._active)
            {
               display = follower.get(Display).displayObject;
               draggable.offsetX = spatial.x - display.parent.mouseX;
               draggable.offsetY = spatial.y - display.parent.mouseY;
               draggable.onDrag();
               pieceDown(follower,true);
            }
         }
         else
         {
            draggable.onDrop();
            pieceUp(follower);
         }
      }
      
      private function pieceUp(entity:Entity) : void
      {
         var checkEnt:Entity = null;
         var checkPiece:PuzzlePiece = null;
         var number:int = 0;
         var puzzlePiece:PuzzlePiece = null;
         var draggable:Draggable = null;
         var potentialMatches:Vector.<Entity> = nearbyMatches(entity);
         var piece:PuzzlePiece = entity.get(PuzzlePiece);
         var victoryCount:int = 0;
         var playThatSound:Boolean = false;
         if(potentialMatches.length > 0)
         {
            for each(checkEnt in potentialMatches)
            {
               checkPiece = checkEnt.get(PuzzlePiece);
               if(checkPiece.columnId < piece.columnId)
               {
                  if(!(checkPiece.joinedRight || piece.joinedLeft))
                  {
                     if(!(checkPiece.connected && piece.connected))
                     {
                        playThatSound = true;
                     }
                     checkPiece.connected = true;
                     piece.connected = true;
                     checkPiece.joinedRight = true;
                     piece.joinedLeft = true;
                  }
               }
               else if(checkPiece.columnId > piece.columnId)
               {
                  if(!(checkPiece.joinedLeft || piece.joinedRight))
                  {
                     if(!(checkPiece.connected && piece.connected))
                     {
                        playThatSound = true;
                     }
                     checkPiece.connected = true;
                     piece.connected = true;
                     checkPiece.joinedLeft = true;
                     piece.joinedRight = true;
                  }
               }
               else if(checkPiece.rowId < piece.rowId)
               {
                  if(!(checkPiece.joinedBottom || piece.joinedTop))
                  {
                     if(!(checkPiece.connected && piece.connected))
                     {
                        playThatSound = true;
                     }
                     checkPiece.connected = true;
                     piece.connected = true;
                     checkPiece.joinedBottom = true;
                     piece.joinedTop = true;
                  }
               }
               else if(checkPiece.rowId > piece.rowId)
               {
                  if(!(checkPiece.joinedTop || piece.joinedBottom))
                  {
                     if(!(checkPiece.connected && piece.connected))
                     {
                        playThatSound = true;
                     }
                     checkPiece.connected = true;
                     piece.connected = true;
                     checkPiece.joinedTop = true;
                     piece.joinedBottom = true;
                  }
               }
            }
         }
         snapPieces(entity,piece,false);
         if(playThatSound)
         {
            shellApi.triggerEvent("piece_connected_sound");
         }
         for(number = 1; number < 19; )
         {
            entity = getEntityById("piece" + number);
            puzzlePiece = entity.get(PuzzlePiece);
            if(puzzlePiece.connected)
            {
               victoryCount++;
            }
            draggable = entity.get(Draggable);
            if(draggable._active)
            {
               draggable.onDrop();
            }
            number++;
         }
         if(victoryCount == 18)
         {
            super.shellApi.triggerEvent("maliDocs_complete",true);
            _victory = true;
         }
      }
      
      private function snapPieces(entity:Entity, piece:PuzzlePiece, dragging:Boolean) : void
      {
         var follower:Entity = null;
         var draggedSpatial:Spatial = entity.get(Spatial);
         if(piece.joinedBottom)
         {
            follower = _connections[piece.rowId + 1][piece.columnId];
            this.invalidateFollower(follower,draggedSpatial,0,45,dragging);
         }
         if(piece.joinedLeft)
         {
            follower = _connections[piece.rowId][piece.columnId - 1];
            this.invalidateFollower(follower,draggedSpatial,-90,0,dragging);
         }
         if(piece.joinedRight)
         {
            follower = _connections[piece.rowId][piece.columnId + 1];
            this.invalidateFollower(follower,draggedSpatial,90,0,dragging);
         }
         if(piece.joinedTop)
         {
            follower = _connections[piece.rowId - 1][piece.columnId];
            this.invalidateFollower(follower,draggedSpatial,0,-45,dragging);
         }
      }
      
      private function nearbyMatches(entity:Entity) : Vector.<Entity>
      {
         var checkEnt:Entity = null;
         var checkSpatial:Spatial = null;
         var checkPiece:PuzzlePiece = null;
         var number:int = 0;
         var spatial:Spatial = entity.get(Spatial);
         var piece:PuzzlePiece = entity.get(PuzzlePiece);
         var matches:Vector.<Entity> = new Vector.<Entity>();
         for(number = 1; number < 19; )
         {
            checkEnt = getEntityById("piece" + number);
            checkSpatial = checkEnt.get(Spatial);
            checkPiece = checkEnt.get(PuzzlePiece);
            if(checkSpatial.x - spatial.x < 100 && checkSpatial.x - spatial.x > 50 && Math.abs(checkSpatial.y - spatial.y) < 30 && piece.rowId == checkPiece.rowId && piece.columnId == checkPiece.columnId - 1 || spatial.x - checkSpatial.x < 100 && Math.abs(checkSpatial.y - spatial.y) < 30 && spatial.x - checkSpatial.x > 50 && piece.rowId == checkPiece.rowId && piece.columnId == checkPiece.columnId + 1 || checkSpatial.y - spatial.y < 60 && checkSpatial.y - spatial.y > 30 && Math.abs(checkSpatial.x - spatial.x) < 50 && piece.columnId == checkPiece.columnId && piece.rowId == checkPiece.rowId - 1 || spatial.y - checkSpatial.y < 60 && spatial.y - checkSpatial.y > 30 && Math.abs(checkSpatial.x - spatial.x) < 50 && piece.columnId == checkPiece.columnId && piece.rowId == checkPiece.rowId + 1)
            {
               matches.push(checkEnt);
            }
            number++;
         }
         return matches;
      }
      
      private function playStartMessage(char:Entity) : void
      {
         var dialog:Dialog = null;
         if(!shellApi.checkEvent("gotItem_" + "declaration"))
         {
            dialog = Dialog(char.get(Dialog));
            dialog.sayById("docTalk1");
         }
         else
         {
            shellApi.triggerEvent("maliDocs_start");
         }
      }
      
      private function playEndMessage(char:Entity) : void
      {
         var dialog:Dialog = Dialog(char.get(Dialog));
         dialog.sayById("puzzleComplete");
      }
   }
}

