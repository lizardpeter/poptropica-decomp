package game.scenes.custom
{
   import game.data.island.IslandEvents;
   import game.scenes.custom.ecInterior.ECInterior;
   import game.scenes.custom.partyRoom.PartyRoom;
   import game.scenes.custom.questGame.QuestGame;
   import game.scenes.custom.questInterior.QuestInterior;
   
   public class CustomEvents extends IslandEvents
   {
      
      public function CustomEvents()
      {
         super();
         super.scenes = [PartyRoom,QuestInterior,QuestGame,ECInterior];
         var overlays:Array = [CardAnimPower,AutoCardVideo,AdLoseGamePopup,AdStartGamePopup,AdWinGamePopup,AdLoseQuestPopup,AdStartQuestPopup,AdWinQuestPopup,BeatGamePower,CardVideoPower,InfoPopup,TwitchGamePower,PhotoPopup,TargetShootingGamePower,WishlistPopup,CardPlayMobileVideo,TrackBuilderPopup];
      }
   }
}

