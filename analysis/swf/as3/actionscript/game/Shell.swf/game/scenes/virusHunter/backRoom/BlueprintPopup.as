package game.scenes.virusHunter.backRoom
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.creators.InteractionCreator;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.data.ui.TransitionData;
   import game.scenes.virusHunter.backRoom.components.PaperPiece;
   import game.scenes.virusHunter.backRoom.components.PaperPieces;
   import game.scenes.virusHunter.backRoom.systems.PaperPiecesSystem;
   import game.ui.popup.Popup;
   import game.util.DisplayPositionUtils;
   import org.osflash.signals.Signal;
   
   public class BlueprintPopup extends Popup
   {
      
      public var bpFound:Signal = new Signal();
      
      public var piecesManager:Entity;
      
      private var _interactions:Vector.<Interaction> = new Vector.<Interaction>();
      
      private var completedPuzzle:Boolean = false;
      
      private var _pickedUpPiece:Entity;
      
      public function BlueprintPopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function destroy() : void
      {
         for each(var interaction:Interaction in _interactions)
         {
            interaction.removeAll();
         }
         resetPieces();
         _interactions = null;
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.transitionIn = new TransitionData();
         super.transitionIn.duration = 0.3;
         super.transitionIn.startPos = new Point(0,-super.shellApi.viewportHeight - 150);
         super.transitionOut = super.transitionIn.duplicateSwitch();
         super.darkenBackground = true;
         super.groupPrefix = "scenes/virusHunter/backRoom/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(new Array("blueprintPopup.swf"));
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("blueprintPopup.swf",true) as MovieClip;
         DisplayPositionUtils.centerWithinDimensions(this.screen.content,this.shellApi.viewportWidth,this.shellApi.viewportHeight,986,733.45);
         this.fitToDimensions(this.screen.background,true);
         this.screen.content.bpC.x = 2000;
         this.screen.content.pdC.x = 2000;
         this.screen.content.psC.x = 2000;
         super.loadCloseButton();
         super.loaded();
         initPieces();
      }
      
      private function initPieces() : void
      {
         var c:int = 0;
         var bpEntity:Entity = null;
         var pdEntity:Entity = null;
         var psEntity:Entity = null;
         var bpInt:Interaction = null;
         var pdInt:Interaction = null;
         var psInt:Interaction = null;
         piecesManager = new Entity().add(new PaperPieces());
         super.addEntity(piecesManager);
         for(c = 1; c <= 9; )
         {
            bpEntity = new Entity().add(new Display(super.screen.content["bp" + c])).add(new PaperPiece(c,1));
            pdEntity = new Entity().add(new Display(super.screen.content["pd" + c])).add(new PaperPiece(c,2));
            psEntity = new Entity().add(new Display(super.screen.content["ps" + c])).add(new PaperPiece(c,3));
            super.screen.content["bp" + c].x = Math.random() * 800 + 80;
            super.screen.content["bp" + c].y = Math.random() * 150 + 340;
            super.screen.content["pd" + c].x = Math.random() * 800 + 80;
            super.screen.content["pd" + c].y = Math.random() * 150 + 340;
            super.screen.content["ps" + c].x = Math.random() * 800 + 80;
            super.screen.content["ps" + c].y = Math.random() * 150 + 340;
            bpInt = InteractionCreator.addToEntity(bpEntity,["down","up","releaseOutside","out"]);
            bpInt.down.add(pieceDown);
            bpInt.up.add(pieceUp);
            bpInt.releaseOutside.add(pieceUp);
            _interactions.push(bpInt);
            pdInt = InteractionCreator.addToEntity(pdEntity,["down","up","releaseOutside","out"]);
            pdInt.down.add(pieceDown);
            pdInt.up.add(pieceUp);
            pdInt.releaseOutside.add(pieceUp);
            _interactions.push(pdInt);
            psInt = InteractionCreator.addToEntity(psEntity,["down","up","releaseOutside","out"]);
            psInt.down.add(pieceDown);
            psInt.up.add(pieceUp);
            psInt.releaseOutside.add(pieceUp);
            _interactions.push(psInt);
            super.addEntity(bpEntity);
            super.addEntity(pdEntity);
            super.addEntity(psEntity);
            PaperPieces(piecesManager.get(PaperPieces)).bpPieces.push(bpEntity);
            PaperPieces(piecesManager.get(PaperPieces)).pdPieces.push(pdEntity);
            PaperPieces(piecesManager.get(PaperPieces)).psPieces.push(psEntity);
            super.addSystem(new PaperPiecesSystem(super.screen.content),58);
            c++;
         }
      }
      
      private function pieceDown($entity:Entity) : void
      {
         super.shellApi.triggerEvent("playPaperSound");
         PaperPiece($entity.get(PaperPiece)).down = true;
         PaperPiece($entity.get(PaperPiece)).up = false;
         PaperPiece($entity.get(PaperPiece)).offsetX = DisplayObjectContainer(super.screen.content).mouseX - Display($entity.get(Display)).displayObject.x;
         PaperPiece($entity.get(PaperPiece)).offsetY = DisplayObjectContainer(super.screen.content).mouseY - Display($entity.get(Display)).displayObject.y;
         DisplayObjectContainer(super.screen.content).setChildIndex(Display($entity.get(Display)).displayObject,DisplayObjectContainer(super.screen.content).numChildren - 1);
         if(_pickedUpPiece)
         {
            if(_pickedUpPiece != $entity)
            {
               Interaction(_pickedUpPiece.get(Interaction)).up.dispatch(_pickedUpPiece);
            }
         }
         _pickedUpPiece = $entity;
      }
      
      private function pieceUp($entity:Entity) : void
      {
         var potentialMatches:Vector.<Entity> = undefined;
         var matchPiece:PaperPiece = null;
         var matchClip:DisplayObject = null;
         super.shellApi.triggerEvent("playPaperSound");
         var draggedPiece:PaperPiece = $entity.get(PaperPiece);
         draggedPiece.down = false;
         draggedPiece.up = true;
         var draggedClip:DisplayObject = Display($entity.get(Display)).displayObject;
         switch(draggedPiece.type - 1)
         {
            case 0:
               potentialMatches = nearbyMatches($entity,PaperPieces(piecesManager.get(PaperPieces)).bpPieces);
               break;
            case 1:
               potentialMatches = nearbyMatches($entity,PaperPieces(piecesManager.get(PaperPieces)).pdPieces);
               break;
            case 2:
               potentialMatches = nearbyMatches($entity,PaperPieces(piecesManager.get(PaperPieces)).psPieces);
         }
         if(potentialMatches.length > 0)
         {
            for each(var pieceEntity:Entity in potentialMatches)
            {
               matchPiece = pieceEntity.get(PaperPiece);
               matchClip = Display(pieceEntity.get(Display)).displayObject;
               if(matchPiece.id < draggedPiece.id)
               {
                  draggedClip.x = matchClip.x + matchClip.width / 2 + draggedClip.width / 2;
                  draggedClip.y = matchClip.y;
                  matchPiece.joinedRight = $entity;
                  if(draggedPiece.joinedLeft == null)
                  {
                     super.shellApi.triggerEvent("playPieceCorrectSound");
                  }
                  draggedPiece.joinedLeft = pieceEntity;
               }
               else
               {
                  draggedClip.x = matchClip.x - matchClip.width / 2 - draggedClip.width / 2;
                  draggedClip.y = matchClip.y;
                  matchPiece.joinedLeft = $entity;
                  if(draggedPiece.joinedRight == null)
                  {
                     super.shellApi.triggerEvent("playPieceCorrectSound");
                  }
                  draggedPiece.joinedRight = pieceEntity;
               }
            }
         }
         var foundBP:Boolean = piecesComplete(PaperPieces(piecesManager.get(PaperPieces)).bpPieces);
         if(foundBP == true)
         {
            finishedBluePrint();
         }
      }
      
      private function piecesComplete($pieces:Vector.<Entity>) : Boolean
      {
         var c:int = 0;
         var complete:Boolean = true;
         for(c = 0; c < $pieces.length - 1; )
         {
            if(PaperPiece($pieces[c].get(PaperPiece)).joinedRight == null)
            {
               complete = false;
            }
            c++;
         }
         return complete;
      }
      
      private function nearbyMatches($paperPieceEntity:Entity, $pieces:Vector.<Entity>) : Vector.<Entity>
      {
         var clip:DisplayObject = null;
         var piece:PaperPiece = null;
         var sourceClip:DisplayObject = Display($paperPieceEntity.get(Display)).displayObject;
         var sourcePiece:PaperPiece = $paperPieceEntity.get(PaperPiece);
         var matches:Vector.<Entity> = new Vector.<Entity>();
         for each(var entity:Entity in $pieces)
         {
            clip = Display(entity.get(Display)).displayObject;
            piece = entity.get(PaperPiece);
            if(Math.abs(sourceClip.x - clip.x) < 60)
            {
               if(Math.abs(sourceClip.y - clip.y) < 100)
               {
                  if(sourceClip.x < clip.x)
                  {
                     if(sourcePiece.id == piece.id - 1)
                     {
                        matches.push(entity);
                     }
                  }
                  else if(sourcePiece.id == piece.id + 1)
                  {
                     matches.push(entity);
                  }
               }
            }
         }
         return matches;
      }
      
      private function resetPieces($removeMouseInteractions:Boolean = false) : void
      {
         for each(var bpPiece:Entity in PaperPieces(piecesManager.get(PaperPieces)).bpPieces)
         {
            pieceUp(bpPiece);
            if($removeMouseInteractions == true)
            {
               Display(bpPiece.get(Display)).displayObject.mouseEnabled = false;
               Display(bpPiece.get(Display)).displayObject.mouseChildren = false;
            }
         }
         for each(var pdPiece:Entity in PaperPieces(piecesManager.get(PaperPieces)).pdPieces)
         {
            pieceUp(pdPiece);
            if($removeMouseInteractions == true)
            {
               Display(pdPiece.get(Display)).displayObject.mouseEnabled = false;
               Display(pdPiece.get(Display)).displayObject.mouseChildren = false;
            }
         }
         for each(var psPiece:Entity in PaperPieces(piecesManager.get(PaperPieces)).psPieces)
         {
            pieceUp(psPiece);
            if($removeMouseInteractions == true)
            {
               Display(psPiece.get(Display)).displayObject.mouseEnabled = false;
               Display(psPiece.get(Display)).displayObject.mouseChildren = false;
            }
         }
      }
      
      private function finishedBluePrint() : void
      {
         if(!completedPuzzle)
         {
            super.shellApi.triggerEvent("playPageCompleteSound");
            completedPuzzle = true;
            resetPieces(true);
         }
         bpFound.dispatch();
      }
   }
}

