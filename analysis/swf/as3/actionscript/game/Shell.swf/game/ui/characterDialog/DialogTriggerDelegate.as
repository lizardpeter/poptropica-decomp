package game.ui.characterDialog
{
   import game.data.scene.characterDialog.DialogData;
   
   public interface DialogTriggerDelegate
   {
      
      function handleDialogTriggerEvent(param1:DialogData) : void;
   }
}

