package game.scenes.hub.cardRoom
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   import game.components.entity.Dialog;
   import game.components.scene.SceneInteraction;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.con2.shared.CCGCardManager;
   import game.scenes.con2.shared.cardGame.CardGame;
   import game.scenes.hub.cardRoom.cardGame.DeckManager;
   import game.util.SceneUtil;
   
   public class CardRoom extends PlatformerGameScene
   {
      
      private var cardManger:CCGCardManager;
      
      private const DEFEATED:String = "defeated_";
      
      private const PLAY:String = "play_";
      
      private const CLEAR_DECK:String = "clear_deck";
      
      private const OPEN_DECK:String = "open_deck";
      
      private const TEACHER:String = "teacher";
      
      public function CardRoom()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/hub/cardRoom/";
         super.init(container);
      }
      
      override public function load() : void
      {
         cardManger = shellApi.getManager(CCGCardManager) as CCGCardManager;
         if(cardManger == null)
         {
            cardManger = new CCGCardManager();
            shellApi.addManager(cardManger,CCGCardManager);
         }
         cardManger.createDeckData(super.load);
      }
      
      override public function loaded() : void
      {
         super.loaded();
         SceneInteraction(getEntityById("cardsInteraction").get(SceneInteraction)).reached.add(manageCards);
         shellApi.eventTriggered.add(onEventTriggered);
         var dialog:Dialog = getEntityById("npc").get(Dialog);
         if(shellApi.checkHasItem("3500","store"))
         {
            dialog.setCurrentById("play");
         }
         else
         {
            dialog.setCurrentById("new_player");
         }
      }
      
      private function onEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event.indexOf("play_") == 0)
         {
            openCardGamePopup(event.substr("play_".length));
         }
         if(event == "open_deck")
         {
            manageCards();
         }
         if(event == "clear_deck")
         {
            clearDeck();
         }
      }
      
      private function clearDeck() : void
      {
         cardManger.updateDeck("");
         shellApi.removeItem("3500","store");
         Dialog(getEntityById("npc").get(Dialog)).setCurrentById("new_player");
      }
      
      private function openCardGamePopup(cardPlayer:String) : void
      {
         var cardGame:CardGame = new CardGame(overlayContainer,cardPlayer);
         cardGame.gameComplete.add(cardGameComplete);
         cardGame.groupPrefix = groupPrefix + "cardGame/";
         addChildGroup(cardGame);
         Dialog(getEntityById("npc").get(Dialog)).setCurrentById("play");
      }
      
      protected function cardGameComplete(opponentId:String, reward:String, won:Boolean, onCardReceived:Function = null, lockInput:Boolean = false) : void
      {
         var opponent:Entity = getEntityById("npc");
         var dialog:Dialog = opponent.get(Dialog);
         dialog.setCurrentById("play");
         if(won)
         {
            if(!shellApi.checkEvent("defeated_" + opponentId) && reward != null)
            {
               if(lockInput)
               {
                  SceneUtil.lockInput(this);
               }
               cardManger.addCardToDeck(reward,null,true);
               shellApi.triggerEvent("defeated_" + opponentId,true);
               if(opponentId == "teacher")
               {
                  dialog.sayById("won_card");
               }
               else
               {
                  dialog.sayById("won");
               }
            }
            else
            {
               dialog.sayById("won");
            }
         }
         else
         {
            dialog.sayById("lost");
         }
      }
      
      private function manageCards(... args) : void
      {
         if(shellApi.checkHasItem("3500","store"))
         {
            addChildGroup(new DeckManager(overlayContainer));
         }
         else
         {
            Dialog(player.get(Dialog)).sayById("no_deck");
         }
      }
   }
}

