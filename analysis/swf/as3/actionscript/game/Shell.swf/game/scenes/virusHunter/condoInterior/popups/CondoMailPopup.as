package game.scenes.virusHunter.condoInterior.popups
{
   import ash.core.Entity;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import game.components.actionChain.ActionExecutor;
   import game.scenes.virusHunter.condoInterior.classes.PopupDragItem;
   import game.systems.actionChain.ActionExecutionSystem;
   import game.systems.actionChain.actions.CallFunctionAction;
   import game.util.DisplayPositionUtils;
   
   public class CondoMailPopup extends SearchPopup
   {
      
      private var payStub:PopupDragItem;
      
      private var travelMail:PopupDragItem;
      
      private var sawPayStub:Boolean = false;
      
      private var sawTravelMail:Boolean = false;
      
      private var executorEntity:Entity;
      
      public var canFindLetters:Boolean = false;
      
      public var touchedItems:int = 0;
      
      public function CondoMailPopup(fileName:String, groupPrefix:String, container:DisplayObjectContainer = null, canFindLetters:Boolean = false)
      {
         super(fileName,groupPrefix,container,false);
         this.canFindLetters = canFindLetters;
         this.useCloseButton = true;
      }
      
      override public function loaded() : void
      {
         super.loaded();
         this.addSystem(new ActionExecutionSystem(),2);
         DisplayPositionUtils.centerWithinDimensions(this.screen.content,this.shellApi.viewportWidth,this.shellApi.viewportHeight,960,640);
         this.centerWithinDimensions(this.screen.background);
         this.screen.background.x = this.screen.background.y = 0;
         this.screen.background.width = this.shellApi.viewportWidth;
         this.screen.background.height = this.shellApi.viewportHeight;
         executorEntity = new Entity();
         var executor:ActionExecutor = new ActionExecutor(this);
         executorEntity.add(executor,ActionExecutor);
         this.addEntity(executorEntity);
         payStub = this.getDraggableByName("payStubMail");
         travelMail = this.getDraggableByName("travelMail");
         if(canFindLetters)
         {
            payStub.makePrize();
            payStub.onFound = this.markFound;
            payStub.onTouched = this.markTouched;
            travelMail.makePrize();
            travelMail.onFound = this.markFound;
            travelMail.onTouched = this.markTouched;
         }
      }
      
      private function markTouched(dragItem:PopupDragItem) : void
      {
         dragItem.onTouched = null;
         if(++this.touchedItems >= 2)
         {
            super.disableCloseButton();
         }
      }
      
      private function markFound(dragItem:PopupDragItem) : void
      {
         var a:CallFunctionAction = null;
         dragItem.isPrize = false;
         dragItem.onFound = null;
         if(dragItem == payStub)
         {
            sawPayStub = true;
         }
         else
         {
            sawTravelMail = true;
         }
         if(sawPayStub && sawTravelMail)
         {
            this.disableDrags();
            a = new CallFunctionAction(Command.create(this.onSearchComplete,this));
            a.startDelay = 2;
            a.execute(null,executorEntity.get(ActionExecutor));
         }
         else
         {
            a = new CallFunctionAction(dragItem.unzoomItem);
            a.startDelay = 2;
            a.execute(null,executorEntity.get(ActionExecutor));
         }
      }
   }
}

