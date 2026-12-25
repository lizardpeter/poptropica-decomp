package game.scenes.con2.shared.cardGame.systems.CCGHandSystem
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.DisplayObject;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   import game.util.TweenUtils;
   
   public class CCGHandSystem extends GameSystem
   {
      
      public function CCGHandSystem()
      {
         super(CCGHandNode,updateNode);
      }
      
      public function updateNode(node:CCGHandNode, time:Number) : void
      {
         var spatial:Spatial = null;
         var card:Entity = null;
         var index:uint = 0;
         var display:DisplayObject = null;
         var i:int = 0;
         var hand:Vector.<Entity> = node.hand.user.hand;
         var width:Number = node.spatial.width / node.spatial.scaleX;
         var centerY:Number = node.spatial.height / 2 / node.spatial.scaleY;
         var fraction:int = hand.length + 1;
         if(node.hand.takeCurrentSelection)
         {
            node.hand.takeCurrentSelection = false;
            if(node.hand.selectedCard != null)
            {
               index = node.hand.user.hand.indexOf(node.hand.selectedCard);
               node.hand.user.hand.splice(index,1);
            }
            node.hand.selectedCard = null;
         }
         if(node.hand.selectedCard != node.hand.user.currentSelection)
         {
            if(node.hand.selectedCard != null)
            {
               TweenUtils.entityTo(node.hand.selectedCard,Spatial,0.5,{
                  "scale":1,
                  "y":centerY
               });
               display = EntityUtils.getDisplayObject(node.hand.selectedCard);
               display.parent.setChildIndex(display,1 + node.hand.user.hand.indexOf(node.hand.selectedCard));
            }
            node.hand.selectedCard = node.hand.user.currentSelection;
            if(node.hand.selectedCard != null)
            {
               TweenUtils.entityTo(node.hand.selectedCard,Spatial,0.5,{
                  "scale":1.5,
                  "y":0
               });
               Display(node.hand.selectedCard.get(Display)).moveToFront();
            }
         }
         for(i = 0; i < hand.length; )
         {
            card = hand[i];
            spatial = card.get(Spatial);
            if(spatial != null)
            {
               spatial.x = width * (i + 1) / fraction;
               if(card != node.hand.selectedCard)
               {
                  spatial.y = centerY;
               }
            }
            i++;
         }
      }
   }
}

