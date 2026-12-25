package game.scenes.deepDive2.shared.popups
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.motion.Draggable;
   import game.components.timeline.Timeline;
   import game.components.ui.ToolTip;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.ui.TransitionData;
   import game.scenes.backlot.shared.components.Dragable;
   import game.scenes.deepDive1.shared.SubScene;
   import game.scenes.deepDive2.DeepDive2Events;
   import game.scenes.deepDive2.shared.components.PieceData;
   import game.systems.motion.DraggableSystem;
   import game.ui.popup.Popup;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   
   public class PuzzleKey1Popup extends Popup
   {
      
      private var pieceShufflePoints:Array;
      
      private var pieces:Vector.<Entity>;
      
      private var _outlineEntity:Entity;
      
      private var _events:DeepDive2Events;
      
      private var linkedPieces:int = 0;
      
      private const PIECE_COUNT:int = 6;
      
      private var foundPieces:int = 0;
      
      private var allPieces:Boolean;
      
      public function PuzzleKey1Popup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.transitionIn = new TransitionData();
         super.transitionIn.duration = 0.3;
         super.transitionIn.startPos = new Point(0,-super.shellApi.viewportHeight);
         super.transitionOut = super.transitionIn.duplicateSwitch();
         super.darkenBackground = true;
         super.groupPrefix = "scenes/deepDive2/shared/popups/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.loadFiles(["puzzleKey1Popup.swf"],false,true,loaded);
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("puzzleKey1Popup.swf",true) as MovieClip;
         this.letterbox(this.screen.content,new Rectangle(0,0,960,640),false);
         _events = new DeepDive2Events();
         pieceShufflePoints = [new Point(745,442),new Point(868,166),new Point(111,111),new Point(112,297),new Point(694,100),new Point(163,509)];
         setupPuzzle();
         AudioUtils.play(this,"ambient/futuristic_drone_01_loop.mp3",0.65,true);
         super.loaded();
      }
      
      private function setupPuzzle() : void
      {
         var clip:MovieClip = null;
         var i:int = 0;
         var piece:Entity = null;
         var dragable:Draggable = null;
         var spat:Spatial = null;
         var pieceData:PieceData = null;
         DraggableSystem(addSystem(new DraggableSystem()));
         allPieces = shellApi.checkEvent("got_all_puzzle_pieces");
         pieces = new Vector.<Entity>();
         for(i = 1; i <= 6; )
         {
            clip = screen.content["piece" + i];
            if(shellApi.checkEvent("got_puzzle_piece_" + i))
            {
               foundPieces++;
               if(PerformanceUtils.qualityLevel < 50)
               {
                  BitmapUtils.convertContainer(clip,1.25);
               }
               piece = EntityUtils.createSpatialEntity(this,clip);
               InteractionCreator.addToEntity(piece,["down","up","releaseOutside"]);
               dragable = new Draggable();
               dragable.drag.add(pieceGrabbed);
               dragable.drop.add(pieceDropped);
               piece.add(dragable);
               ToolTipCreator.addUIRollover(piece);
               spat = piece.get(Spatial);
               pieceData = new PieceData(spat.x,spat.y,20);
               piece.add(pieceData);
               pieces.push(piece);
            }
            else
            {
               clip.parent.removeChild(clip);
            }
            i++;
         }
         clip = screen.content["outline"];
         if(PerformanceUtils.qualityLevel < 50)
         {
            _outlineEntity = BitmapTimelineCreator.createBitmapTimeline(clip,true,true,null,1.25);
            this.addEntity(_outlineEntity);
         }
         else
         {
            _outlineEntity = EntityUtils.createMovingTimelineEntity(this,clip);
         }
         EntityUtils.visible(_outlineEntity,false,true);
         DisplayUtils.moveToBack(clip);
         scatterPieces(350,150);
         super.loadCloseButton();
      }
      
      private function pieceGrabbed(piece:Entity) : void
      {
         AudioUtils.play(this,"effects/single_stone_impact_03.mp3",1.5,false);
      }
      
      private function pieceDropped(piece:Entity) : void
      {
         var pieceData:PieceData = piece.get(PieceData);
         var pos:Point = EntityUtils.getPosition(piece);
         var range:Number = GeomUtils.distSquaredPt(pos,pieceData.startingPos);
         if(pieceData.snapRadius * pieceData.snapRadius >= range)
         {
            EntityUtils.position(piece,pieceData.startingPos.x,pieceData.startingPos.y);
            linkedPieces++;
            piece.remove(Dragable);
            piece.remove(Interaction);
            piece.remove(ToolTip);
            Display(piece.get(Display)).disableMouse();
            AudioUtils.play(this,"effects/stone_impact_04.mp3",1.5,false);
         }
         else
         {
            AudioUtils.play(this,"effects/single_stone_impact_04.mp3",1.5,false);
         }
         if(linkedPieces >= 6)
         {
            puzzleWin();
         }
         DisplayUtils.moveToTop(EntityUtils.getDisplayObject(super.closeButton));
      }
      
      private function puzzleWin() : void
      {
         SceneUtil.timedLockInput(this,true,false,3);
         animateLines();
         shellApi.triggerEvent("puzzle_assembled",true);
      }
      
      private function animateLines() : void
      {
         var i:int = 0;
         AudioUtils.play(this,"effects/electric_zap_06.mp3",1,false);
         for(i = 0; i < pieces.length; )
         {
            Display(pieces[i].get(Display)).displayObject["outline"].visible = false;
            i++;
         }
         Display(_outlineEntity.get(Display)).moveToFront();
         EntityUtils.visible(_outlineEntity,true);
         var tl:Timeline = Timeline(_outlineEntity.get(Timeline));
         tl.gotoAndPlay("start");
         tl.handleLabel("noLines",morphSound);
         tl.handleLabel("ending",onMorphComplete);
      }
      
      private function morphSound(... p) : void
      {
         AudioUtils.play(this,"effects/electric_zap_05.mp3",1,false);
         SceneUtil.addTimedEvent(this,new TimedEvent(1.1,1,Command.create(AudioUtils.play,this,"effects/points_ping_01d.mp3",1,false)));
      }
      
      private function onMorphComplete(... p) : void
      {
         SceneUtil.delay(this,2,close);
      }
      
      private function scatterPieces(rangeX:Number, rangeY:Number) : void
      {
         var pieceSpat:Spatial = null;
         var i:int = 0;
         for(i = 0; i < pieces.length; )
         {
            pieceSpat = pieces[i].get(Spatial);
            pieceSpat.x = pieceShufflePoints[i].x;
            pieceSpat.y = pieceShufflePoints[i].y;
            i++;
         }
      }
      
      override public function close(removeOnClose:Boolean = true, onCloseHandler:Function = null) : void
      {
         var missingCount:int = 0;
         var words:String = null;
         if(super.isOpened)
         {
            if(!allPieces)
            {
               missingCount = 6 - foundPieces;
               words = null;
               if(missingCount == 1)
               {
                  words = "missingPieces1";
               }
               else if(missingCount > 1)
               {
                  words = "missingPieces2";
               }
               if(words != null)
               {
                  SceneUtil.addTimedEvent(parent,new TimedEvent(0.8,1,Command.create(SubScene(parent).playMessage,words)));
               }
            }
            super.close(removeOnClose,onCloseHandler);
         }
      }
   }
}

