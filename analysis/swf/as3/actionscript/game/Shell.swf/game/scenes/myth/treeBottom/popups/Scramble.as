package game.scenes.myth.treeBottom.popups
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.creators.InteractionCreator;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.data.TimedEvent;
   import game.scenes.virusHunter.backRoom.components.PaperPiece;
   import game.scenes.virusHunter.backRoom.components.PaperPieces;
   import game.scenes.virusHunter.backRoom.systems.PaperPiecesSystem;
   import game.ui.popup.Popup;
   import game.util.SceneUtil;
   import org.osflash.signals.Signal;
   
   public class Scramble extends Popup
   {
      
      private var _pieces:Vector.<Entity> = new Vector.<Entity>();
      
      public var complete:Signal = new Signal();
      
      public var piecesManager:Entity;
      
      private var _interactions:Vector.<Interaction> = new Vector.<Interaction>();
      
      private var completedPuzzle:Boolean = false;
      
      private var _pickedUpPiece:Entity;
      
      public function Scramble(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function destroy() : void
      {
         for each(var interaction:Interaction in _interactions)
         {
            interaction.removeAll();
         }
         _interactions = null;
         _pieces = null;
         complete.removeAll();
         complete = null;
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.darkenBackground = true;
         super.groupPrefix = "scenes/myth/treeBottom/";
         super.init(container);
         super.autoOpen = false;
         load();
      }
      
      override public function load() : void
      {
         super.loadFiles(["scramble.swf"],false,true,loaded);
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("scramble.swf",true) as MovieClip;
         super.layout.centerUI(super.screen.content);
         loadCloseButton();
         super.loaded();
         super.open();
         initPieces();
      }
      
      private function initPieces() : void
      {
         var number:int = 0;
         var entity:Entity = null;
         var interaction:Interaction = null;
         piecesManager = new Entity().add(new PaperPieces());
         super.addEntity(piecesManager);
         for(number = 0; number < 5; )
         {
            entity = new Entity().add(new Display(super.screen.content["p" + number])).add(new PaperPiece(number,1));
            super.screen.content["p" + number].x = Math.random() * 500 + 50;
            super.screen.content["p" + number].y = Math.random() * 300 + 100;
            interaction = InteractionCreator.addToEntity(entity,["down","up","releaseOutside","out"]);
            interaction.down.add(pieceDown);
            interaction.up.add(pieceUp);
            interaction.releaseOutside.add(pieceUp);
            _interactions.push(interaction);
            super.addEntity(entity);
            _pieces.push(entity);
            PaperPieces(piecesManager.get(PaperPieces)).bpPieces.push(entity);
            super.addSystem(new PaperPiecesSystem(super.screen.content),58);
            number++;
         }
      }
      
      private function pieceDown($entity:Entity) : void
      {
         PaperPiece($entity.get(PaperPiece)).down = true;
         PaperPiece($entity.get(PaperPiece)).up = false;
         PaperPiece($entity.get(PaperPiece)).offsetX = DisplayObjectContainer(super.screen.content).mouseX - Display($entity.get(Display)).displayObject.x;
         PaperPiece($entity.get(PaperPiece)).offsetY = DisplayObjectContainer(super.screen.content).mouseY - Display($entity.get(Display)).displayObject.y;
         DisplayObjectContainer(super.screen.content).setChildIndex(Display($entity.get(Display)).displayObject,DisplayObjectContainer(super.screen.content).numChildren - 1);
         super.shellApi.triggerEvent("moved_paper");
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
         var draggedPiece:PaperPiece = $entity.get(PaperPiece);
         draggedPiece.down = false;
         draggedPiece.up = true;
         var draggedClip:DisplayObject = Display($entity.get(Display)).displayObject;
         switch(draggedPiece.type - 1)
         {
            case 0:
               potentialMatches = nearbyMatches($entity,_pieces);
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
                     super.shellApi.triggerEvent("connect_paper");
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
                     super.shellApi.triggerEvent("connect_paper");
                  }
                  draggedPiece.joinedRight = pieceEntity;
               }
            }
         }
         var foundBP:Boolean = piecesComplete(_pieces);
         if(foundBP == true)
         {
            SceneUtil.addTimedEvent(this,new TimedEvent(2,1,finishedScramble));
         }
      }
      
      private function piecesComplete($pieces:Vector.<Entity>) : Boolean
      {
         var number:int = 0;
         var complete:Boolean = true;
         for(number = 0; number < $pieces.length - 1; )
         {
            if(PaperPiece($pieces[number].get(PaperPiece)).joinedRight == null)
            {
               complete = false;
            }
            number++;
         }
         return complete;
      }
      
      private function finishedScramble() : void
      {
         if(!completedPuzzle)
         {
            completedPuzzle = true;
         }
         complete.dispatch();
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
            if(Math.abs(sourceClip.x - clip.x) < sourceClip.width / 2 + clip.width / 2 + 10 && Math.abs(sourceClip.x - clip.x) > sourceClip.width / 2)
            {
               if(Math.abs(sourceClip.y - clip.y) < 20)
               {
                  trace(Math.abs(sourceClip.y - clip.y));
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
   }
}

