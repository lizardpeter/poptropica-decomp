package game.scenes.con3.expo
{
   import flash.display.DisplayObjectContainer;
   import game.data.character.LookData;
   import game.ui.popup.EpisodeEndingPopup;
   
   public class EndingPopup extends EpisodeEndingPopup
   {
      
      public function EndingPopup(container:DisplayObjectContainer = null)
      {
         super(container);
         configData("finalPopup.swf","scenes/con3/expo/");
         updateText("You have defeated Omegon and saved humankind. Congratulations!","THE END");
      }
      
      override public function photoReady(... args) : void
      {
         var playerLook:LookData = photo.getPlayerLook();
         playerLook.setValue("eyeState","open");
         photo.addCharacterPose(photo.screen.image.pose,playerLook,onCharLoaded);
      }
   }
}

