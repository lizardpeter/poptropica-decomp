package game.scenes.carrot.computer
{
   import ash.core.Entity;
   import engine.components.Display;
   import flash.display.DisplayObjectContainer;
   import game.components.timeline.Timeline;
   import game.data.scene.characterDialog.DialogData;
   import game.ui.popup.CharacterDialogWindow;
   import game.util.TimelineUtils;
   
   public class MessageWindow extends CharacterDialogWindow
   {
      
      private var _animationTimeline:Timeline;
      
      public function MessageWindow(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function loaded() : void
      {
         super.loaded();
         var animationEntity:Entity = TimelineUtils.convertClip(super.screen.content,this);
         _animationTimeline = animationEntity.get(Timeline);
         _animationTimeline.labelReached.add(handleLabelReached);
         super._isOpen = false;
      }
      
      override protected function triggerDialogue() : void
      {
         super.triggerDialogue();
      }
      
      override protected function onDialogComplete(dialog:DialogData = null) : void
      {
         closeMessage();
      }
      
      override protected function openTransition() : void
      {
         if(!super.isOpened)
         {
            super.hide(false);
            super._isOpen = true;
            _animationTimeline.gotoAndPlay("open");
         }
         else if(!_animationTimeline.reverse)
         {
            triggerDialogue();
         }
      }
      
      override protected function closeTransition() : void
      {
         if(super.isOpened)
         {
            _animationTimeline.gotoAndPlay("close");
         }
         else
         {
            super.messageClose(true);
         }
         super._isOpen = false;
      }
      
      private function handleLabelReached(label:String) : void
      {
         if(label == "opened")
         {
            super.charEntity.get(Display).visible = true;
            triggerDialogue();
         }
         if(label == "close")
         {
            super.charEntity.get(Display).visible = false;
         }
         if(label == "closed")
         {
            super.messageClose(true);
         }
      }
   }
}

