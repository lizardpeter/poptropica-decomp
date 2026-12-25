package game.scenes.survival4.adStreet2
{
   import flash.display.DisplayObjectContainer;
   import game.components.entity.Dialog;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.survival4.Survival4Events;
   
   public class AdStreet2 extends PlatformerGameScene
   {
      
      private var _events:Survival4Events;
      
      public function AdStreet2()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/survival4/adStreet2/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         super.shellApi.eventTriggered.add(eventTriggers);
      }
      
      private function eventTriggers(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var dialog:Dialog = null;
         if(player)
         {
            dialog = player.get(Dialog);
            if(dialog)
            {
               switch(event)
               {
                  case "use_full_pitcher":
                     dialog.sayById("no_use");
                     break;
                  case "use_trophy_room_key":
                     dialog.sayById("no_use");
                     break;
                  case "use_armory_key":
                     dialog.sayById("no_use");
                     break;
                  case "use_empty_pitcher":
                     dialog.sayById("no_use");
                     break;
                  case "use_spear":
                     dialog.sayById("no_use");
                     break;
                  case "use_tainted_meat":
                     dialog.sayById("no_use");
               }
            }
         }
      }
   }
}

