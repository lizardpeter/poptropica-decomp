package game.scenes.virusHunter.condoInterior.creators
{
   import ash.core.Entity;
   import engine.components.Interaction;
   import engine.creators.InteractionCreator;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.scenes.virusHunter.condoInterior.components.Fountain;
   import game.scenes.virusHunter.condoInterior.components.SimpleUpdater;
   
   public class FountainCreator
   {
      
      public function FountainCreator()
      {
         super();
      }
      
      public function createFountain(fountClip:Sprite, fountClick:MovieClip, droplet:MovieClip) : Entity
      {
         var e:Entity = new Entity();
         var interaction:Interaction = new Interaction();
         InteractionCreator.addToComponent(fountClick,["down","up"],interaction);
         fountClick.mouseEnabled = true;
         var fountain:Fountain = new Fountain(fountClip,e,droplet);
         interaction.down.add(fountain.turnOn);
         interaction.up.add(fountain.turnOff);
         var updater:SimpleUpdater = new SimpleUpdater(fountain.update);
         e.add(interaction).add(updater).add(fountain);
         return e;
      }
   }
}

