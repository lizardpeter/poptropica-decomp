package game.scenes.con2.shared.cardGame.systems.CCGAISystem
{
   import ash.core.Entity;
   import ash.tools.ListIteratingSystem;
   import flash.utils.Dictionary;
   import game.scenes.con2.shared.cardGame.CCGCard;
   import game.scenes.con2.shared.cardGame.CCGScore;
   import game.scenes.con2.shared.cardGame.CCGUser;
   
   public class CCGAISystem extends ListIteratingSystem
   {
      
      private var effectRatings:Dictionary;
      
      public function CCGAISystem()
      {
         super(CCGAINode,updateNode);
         effectRatings = new Dictionary();
         effectRatings["both"] = 10;
         effectRatings["deceive"] = 9;
         effectRatings["block"] = 8;
         effectRatings["skip"] = 7;
         effectRatings["greed"] = 4;
         effectRatings["steal"] = 3;
         effectRatings["enrage"] = 3;
         effectRatings["draw"] = 2;
         effectRatings["none"] = 0;
      }
      
      public function updateNode(node:CCGAINode, time:Number) : void
      {
         if(!node.data.myTurn)
         {
            return;
         }
         node.ai.time += time;
         if(node.ai.time < node.ai.decisionTimes)
         {
            return;
         }
         node.ai.time = 0;
         if(node.data.hand.length == 0 && node.data.state == "pick")
         {
            node.data.state == "play";
         }
         if(node.data.state == "play")
         {
            node.ai.game.turnBaseGroup.actionComplete();
            return;
         }
         if(node.ai.type == "smart")
         {
            makeSmartDecision(node);
            return;
         }
         if(node.ai.type == "to_13")
         {
            tryToMake13(node);
            return;
         }
         if(node.ai.type == "random")
         {
            makeRandomDecision(node);
         }
      }
      
      private function makeRandomDecision(node:CCGAINode) : void
      {
         var card:Entity = null;
         var rand:Number = NaN;
         var opponent:CCGScore = null;
         if(node.data.state == "pick")
         {
            if(node.data.currentSelection == null)
            {
               card = selectRandCard(node.data.hand);
               node.ai.game.selectCard(card,node.data);
            }
            else
            {
               node.ai.game.selectCard(node.data.currentSelection,node.data);
            }
         }
         else
         {
            rand = Math.random();
            opponent = node.ai.game.turnBaseGroup.getPlayerById("player").get(CCGUser).score;
            if(rand > 0.5 && opponent.score > 0)
            {
               node.ai.placement = "Attack";
            }
            else
            {
               node.ai.placement = "Bounty";
            }
            placeCard(node);
         }
      }
      
      private function tryToMake13(node:CCGAINode) : void
      {
         var selection:Entity = null;
         if(node.data.state == "pick")
         {
            if(node.data.currentSelection == null)
            {
               selection = selectHighestValuedCard(node.data.hand,node.data.score);
               node.ai.placement = "Bounty";
               if(selection == null)
               {
                  selection = selectHighestValuedCard(node.data.hand,node.data.score,false);
                  node.ai.placement = "Attack";
               }
               node.ai.game.selectCard(selection,node.data);
            }
            else
            {
               node.ai.game.selectCard(node.data.currentSelection,node.data);
            }
         }
         else
         {
            placeCard(node);
         }
      }
      
      private function makeSmartDecision(node:CCGAINode) : void
      {
         var card:CCGCard = null;
         var selection:Entity = null;
         var opponent:CCGScore = null;
         if(node.data.state == "pick")
         {
            if(node.data.currentSelection == null)
            {
               opponent = node.ai.game.turnBaseGroup.getPlayerById("player").get(CCGUser).score;
               selection = selectHighestValuedCard(node.data.hand,node.data.score,true,true);
               node.ai.placement = "Bounty";
               if(selection == null)
               {
                  selection = selectHighestValuedCard(node.data.hand,opponent,false,true);
                  node.ai.placement = "Attack";
               }
               else
               {
                  card = selection.get(CCGCard);
                  if(card.value <= 2)
                  {
                     if(opponent.score > node.data.score.score + card.value)
                     {
                        node.ai.placement = "Attack";
                     }
                  }
               }
               node.ai.game.selectCard(selection,node.data);
            }
            else
            {
               node.ai.game.selectCard(node.data.currentSelection,node.data);
            }
         }
         else
         {
            placeCard(node);
         }
      }
      
      private function placeCard(node:CCGAINode) : void
      {
         var dock:Entity = node.ai.game.getEntityById(node.data.id + "Dock");
         var slot:Entity = node.ai.game.getEntityById(node.data.id + node.ai.placement);
         node.ai.game.placeCardInSlot(slot,dock,node.data);
      }
      
      private function selectRandCard(hand:Vector.<Entity>) : Entity
      {
         var rand:int = Math.random() * hand.length;
         return hand[rand];
      }
      
      private function selectHighestValuedCard(hand:Vector.<Entity>, score:CCGScore, bounty:Boolean = true, favorEffects:Boolean = false) : Entity
      {
         var selection:Entity = null;
         var current:Entity = null;
         var card:CCGCard = null;
         var i:int = 0;
         var val:int = -1;
         var valDirection:int = 1;
         if(!bounty)
         {
            valDirection = -1;
         }
         var effectRating:int = -1;
         for(i = 0; i < hand.length; )
         {
            current = hand[i];
            card = current.get(CCGCard);
            if(score.validPoints(card.value * valDirection))
            {
               if(score.winningPoints(card.value) && bounty && card.effect != "steal" || score.winningPoints(card.value + 1) && card.effect == "steal" && bounty || !bounty && score.winningPoints(1) && card.effect == "steal")
               {
                  return current;
               }
               if(favorEffects && score.score != 0)
               {
                  if(effectRatings[card.effect] > effectRating && effectRatings[card.effect] > val || card.value > effectRating && card.value > val)
                  {
                     val = int(card.value);
                     selection = current;
                     effectRating = int(effectRatings[card.effect]);
                  }
               }
               else if(card.value > val)
               {
                  val = int(card.value);
                  selection = current;
               }
            }
            i++;
         }
         return selection;
      }
   }
}

