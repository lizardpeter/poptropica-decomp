package game.adparts.creators
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.DisplayGroup;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.adparts.parts.AdPoster;
   import game.components.entity.Sleep;
   import game.creators.ui.ToolTipCreator;
   
   public class AdPosterCreator
   {
      
      public function AdPosterCreator()
      {
         super();
      }
      
      public function create(group:DisplayGroup, posterClip:MovieClip, posterData:Object, interactiveClip:DisplayObjectContainer) : Entity
      {
         var text:String = null;
         var poster:Entity = new Entity().add(new AdPoster(posterData,group,interactiveClip));
         var display:Display = new Display(posterClip);
         display.isStatic = true;
         poster.add(display);
         poster.add(new Id(posterClip.name));
         poster.add(new Spatial());
         poster.add(new Sleep());
         group.addEntity(poster);
         var offset:Point = new Point(posterClip.width / 2,posterClip.height / 2);
         if(posterData.enterPhotoBooth || posterData.enterQuest)
         {
            text = "Enter";
         }
         ToolTipCreator.addToEntity(poster,"click",text,offset);
         var interaction:Interaction = InteractionCreator.addToEntity(poster,["click"],posterClip);
         interaction.click.add(clickPoster);
         if(posterClip.totalFrames != 1)
         {
            posterClip.gotoAndStop(1);
            posterClip.addEventListener("rollOver",buttonRollover);
            posterClip.addEventListener("rollOut",buttonRollout);
         }
         else
         {
            poster.get(Display).alpha = 0;
            posterClip.alpha = 0;
         }
         return poster;
      }
      
      private function clickPoster(clickedEntity:Entity) : void
      {
         clickedEntity.get(AdPoster).clickPoster(clickedEntity.get(Id).id);
      }
      
      private function buttonRollover(aEvent:MouseEvent) : void
      {
         MovieClip(aEvent.currentTarget).gotoAndStop(2);
      }
      
      private function buttonRollout(aEvent:MouseEvent) : void
      {
         MovieClip(aEvent.currentTarget).gotoAndStop(1);
      }
   }
}

