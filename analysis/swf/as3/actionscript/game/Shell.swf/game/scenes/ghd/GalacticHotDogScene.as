package game.scenes.ghd
{
   import game.scene.template.PlatformerGameScene;
   
   public class GalacticHotDogScene extends PlatformerGameScene
   {
      
      private const NEON_WIENER:String = "NeonWiener";
      
      private const ARENA:String = "Arena";
      
      protected var _events:GalacticHotDogEvents;
      
      public function GalacticHotDogScene()
      {
         super();
      }
      
      override public function loaded() : void
      {
         _events = super.events as GalacticHotDogEvents;
         super.loaded();
         shellApi.eventTriggered.add(eventTriggers);
      }
      
      protected function eventTriggers(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "use_fuel_cell")
         {
            if(shellApi.checkEvent("got_nuclear_pellet"))
            {
               if(shellApi.sceneName == "NeonWiener")
               {
                  shellApi.triggerEvent("give_fuel_cell",true);
               }
               else
               {
                  shellApi.triggerEvent("no_use_full_fuel_cell");
               }
            }
            else if(shellApi.sceneName != "Arena")
            {
               shellApi.triggerEvent("no_use_empty_fuel_cell");
            }
         }
      }
   }
}

