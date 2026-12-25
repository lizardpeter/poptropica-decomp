package game.scenes.con2.shared.cardGame
{
   import engine.components.Spatial;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import game.scenes.con2.shared.cardGame.systems.CCGScoreSystem.CCGSCoreSystem;
   import game.scenes.con2.shared.turnBased.TurnBasedGroup;
   import game.util.SceneUtil;
   import game.util.TweenUtils;
   
   public class TurnBasedCCG extends TurnBasedGroup
   {
      
      private var cardGame:CardGame;
      
      private const DEFEATED:String = "defeated_";
      
      private var additionalCards:Vector.<UseCardData>;
      
      private var cards:Vector.<UseCardData>;
      
      private var cardNumber:uint;
      
      private var activeCard:UseCardData;
      
      private var scoresDetermined:int;
      
      private var _waitForDialog:Boolean;
      
      private const ATTACK:String = "attack";
      
      private const BOUNTY:String = "bounty";
      
      public function TurnBasedCCG(container:DisplayObjectContainer)
      {
         super(container);
      }
      
      override public function start() : void
      {
         var i:int = 0;
         index = 0;
         cardGame = parent as CardGame;
         setTurnIndexByPlayerId("enemy");
         if(shellApi.checkEvent("defeated_" + cardGame.enemyId) && cardGame.hasDialog("start2",false))
         {
            cardGame.playMessage("start2");
         }
         else
         {
            cardGame.playMessage("start",false);
         }
         CCGSCoreSystem(getSystem(CCGSCoreSystem)).scoreDetermined.add(resultsAreIn);
         for(i = 0; i < players.length; )
         {
            cardGame.dealCards(players[i],3);
            i++;
         }
         SceneUtil.delay(parent,4,Command.create(cardGame.setUser,currentPlayer));
      }
      
      private function setTurnIndexByPlayerId(playerId:String) : void
      {
         var i:int = players.indexOf(getPlayerById(playerId));
         if(i >= 0)
         {
            index = i;
            currentPlayer = getPlayerById(playerId);
         }
      }
      
      public function actionComplete() : void
      {
         nextTurn();
      }
      
      override protected function nextTurn() : void
      {
         CCGUser(currentPlayer.get(CCGUser)).myTurn = false;
         ++index;
         if(index >= players.length)
         {
            index = 0;
         }
         currentPlayer = players[index];
         if(index > 0)
         {
            cardGame.setUser(currentPlayer);
         }
         else
         {
            result();
         }
      }
      
      override protected function result() : void
      {
         var enemy:CCGUser = getPlayerById("enemy").get(CCGUser);
         var player:CCGUser = getPlayerById("player").get(CCGUser);
         preActiveLogic(enemy,player);
         cardNumber = scoresDetermined = 0;
         animateCard(cards[cardNumber],true);
      }
      
      private function preActiveLogic(enemy:CCGUser, player:CCGUser) : void
      {
         var enemyBlocks:String = null;
         var playerBlocks:String = null;
         var enemyAttack:CCGCard = null;
         var enemyBounty:CCGCard = null;
         var playerAttack:CCGCard = null;
         var playerBounty:CCGCard = null;
         cards = new Vector.<UseCardData>();
         if(enemy.attack.card != null)
         {
            enemyAttack = enemy.attack.card.get(CCGCard);
         }
         if(enemy.bounty.card != null)
         {
            enemyBounty = enemy.bounty.card.get(CCGCard);
         }
         if(player.attack.card != null)
         {
            playerAttack = player.attack.card.get(CCGCard);
         }
         if(player.bounty.card != null)
         {
            playerBounty = player.bounty.card.get(CCGCard);
         }
         playerBlocks = determineBlock(enemyAttack,playerAttack,playerBounty);
         playerBlocks += determineBlock(enemyBounty,playerAttack,playerBounty);
         enemyBlocks = determineBlock(playerAttack,enemyAttack,enemyBounty);
         enemyBlocks = enemyBlocks + determineBlock(playerBounty,enemyAttack,enemyBounty);
         trace("player blocks: " + playerBlocks + " enemy blocks: " + enemyBlocks);
         cards.push(new UseCardData(enemy.attack.card,true,enemyBlocks.indexOf("attack") >= 0,player,enemy),new UseCardData(player.attack.card,true,playerBlocks.indexOf("attack") >= 0,enemy,player),new UseCardData(enemy.bounty.card,false,enemyBlocks.indexOf("bounty") >= 0,player,enemy),new UseCardData(player.bounty.card,false,playerBlocks.indexOf("bounty") >= 0,enemy,player));
         additionalCards = new Vector.<UseCardData>();
         for each(var useCardData:UseCardData in cards)
         {
            activatePreTurnEffects(useCardData);
         }
         cards = cards.concat(additionalCards);
      }
      
      private function activatePreTurnEffects(useCardData:UseCardData) : void
      {
         var otherCardData:UseCardData = null;
         if(useCardData.card == null || useCardData.blocked)
         {
            return;
         }
         switch(useCardData.card.effect)
         {
            case "deceive":
               for each(otherCardData in cards)
               {
                  if(!(otherCardData.card == null || otherCardData.user.id == useCardData.user.id))
                  {
                     otherCardData.opponent = useCardData.opponent;
                     otherCardData.user = useCardData.user;
                  }
               }
               for each(otherCardData in additionalCards)
               {
                  if(!(otherCardData.card == null || otherCardData.user.id == useCardData.user.id))
                  {
                     otherCardData.opponent = useCardData.opponent;
                     otherCardData.user = useCardData.user;
                  }
               }
               break;
            case "enrage":
               for each(otherCardData in cards)
               {
                  if(!(otherCardData.card == null || otherCardData.user.id == useCardData.user.id))
                  {
                     if(otherCardData.attacking)
                     {
                        additionalCards.push(new UseCardData(useCardData.entity,useCardData.attacking,false,useCardData.opponent,useCardData.user));
                     }
                  }
               }
               break;
            case "greed":
               for each(otherCardData in cards)
               {
                  if(!(otherCardData.card == null || otherCardData.user.id == useCardData.user.id))
                  {
                     if(!otherCardData.attacking)
                     {
                        additionalCards.push(new UseCardData(useCardData.entity,useCardData.attacking,false,useCardData.opponent,useCardData.user));
                     }
                  }
               }
         }
      }
      
      private function animateCard(data:UseCardData, activate:Boolean) : void
      {
         if(data.entity)
         {
            cardGame.flipCard(data.user,data.entity,false,true,true);
            SceneUtil.delay(this,1,Command.create(useCardVisual,data,activate));
         }
         else if(activate)
         {
            useCard(data);
         }
      }
      
      private function useCard(data:UseCardData) : void
      {
         var method:Function = null;
         activeCard = cards[cardNumber];
         ++cardNumber;
         trace("used card: " + cardNumber + " out of: " + cards.length);
         if(data.card != null)
         {
            trace(data.card.id + " " + data.card.value + " " + data.card.effect + " " + data.attacking + " " + data.blocked);
            if(!data.blocked)
            {
               if(data.card.value == 0)
               {
                  method = useNextCard;
               }
               else
               {
                  method = Command.create(activateCard,data);
               }
               if(cardGame.hasDialog(data.user.id + "_used_" + data.card.effect,false))
               {
                  cardGame.playMessage(data.user.id + "_used_" + data.card.effect,false,method);
                  _waitForDialog = true;
               }
               else
               {
                  method();
               }
            }
            else if(cardGame.hasDialog(data.user.id + "_blocked",false))
            {
               cardGame.playMessage(data.user.id + "_blocked",false,useNextCard);
            }
            else
            {
               useNextCard();
            }
         }
         else if(scoresDetermined < cards.length)
         {
            resultsAreIn();
         }
      }
      
      private function activateCard(data:UseCardData) : void
      {
         switch(data.card.effect)
         {
            case "steal":
               if(data.opponent.score.validPoints(-1))
               {
                  data.opponent.stolenFrom = true;
                  data.opponent.score.removePoints(1);
                  data.user.score.addPoints(1);
               }
               break;
            case "draw":
               cardGame.dealCards(getPlayerById(data.user.id));
               break;
            case "skip":
               data.opponent.skip = true;
         }
         if(data.attacking)
         {
            data.opponent.score.removePoints(data.card.value);
         }
         else
         {
            data.user.score.addPoints(data.card.value);
         }
      }
      
      private function useNextCard() : void
      {
         if(scoresDetermined < cards.length)
         {
            SceneUtil.delay(parent,1,resultsAreIn);
         }
      }
      
      private function useCardVisual(data:UseCardData, toUse:Boolean) : void
      {
         if(toUse)
         {
            TweenUtils.entityTo(data.entity,Spatial,0.5,{
               "scale":1.1,
               "onComplete":Command.create(useCard,data)
            });
         }
         else
         {
            TweenUtils.entityTo(data.entity,Spatial,0.5,{"scale":1});
         }
      }
      
      private function resultsAreIn() : void
      {
         var player:CCGUser = null;
         var enemy:CCGUser = null;
         if(cardGame.dialogWindow.messageComplete.numListeners > 1 && _waitForDialog)
         {
            return;
         }
         _waitForDialog = false;
         animateCard(activeCard,false);
         ++scoresDetermined;
         trace("played cards: " + scoresDetermined + " out of: " + cards.length);
         if(scoresDetermined == cards.length)
         {
            player = getPlayerById("player").get(CCGUser);
            enemy = getPlayerById("enemy").get(CCGUser);
            if(player.hand.length == 0 && enemy.hand.length == 0)
            {
               trace("all cards used");
               if(player.score.score == enemy.score.score)
               {
                  cardGame.setWinner();
               }
               else if(player.score.score > enemy.score.score)
               {
                  cardGame.setWinner(player);
               }
               else
               {
                  cardGame.setWinner(enemy);
               }
               return;
            }
            if(player.score.hasWinningScore() && enemy.score.hasWinningScore())
            {
               cardGame.setWinner();
               return;
            }
            if(player.score.hasWinningScore())
            {
               cardGame.setWinner(player);
               return;
            }
            if(enemy.score.hasWinningScore())
            {
               cardGame.setWinner(enemy);
               return;
            }
            SceneUtil.delay(parent,2,Command.create(cardGame.clearBoard,currentPlayer));
         }
         else if(cardNumber < cards.length)
         {
            trace("next");
            animateCard(cards[cardNumber],true);
         }
      }
      
      private function determineBlock(blocker:CCGCard, attack:CCGCard, bounty:CCGCard) : String
      {
         var block:String = "";
         if(blocker == null)
         {
            return block;
         }
         if(blocker.effect != "block")
         {
            return block;
         }
         var value:uint = blocker.value;
         if(attack != null)
         {
            if(attack.value <= value)
            {
               block += "attack";
            }
         }
         if(bounty != null)
         {
            if(bounty.value <= value)
            {
               block += "bounty";
            }
         }
         return block;
      }
   }
}

