package game.scenes.myth.hercsHut
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   import game.components.entity.Dialog;
   import game.scenes.myth.shared.Mirror;
   import game.scenes.myth.shared.MythScene;
   
   public class HercsHut extends MythScene
   {
      
      private var agreed:Boolean = false;
      
      public function HercsHut()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/myth/hercsHut/";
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
         setupHercDialog();
      }
      
      private function eventTriggers(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var entity:Entity = null;
         var dialog:Dialog = null;
         if(event == "hercules_following")
         {
            if(!agreed)
            {
               showPopup();
            }
         }
         if(event == "use_mirror")
         {
            showPopup();
         }
         if(event == "not_aphrodite" || event == "not_hades" || event == "not_poseidon" || event == "not_zeus")
         {
            entity = super.getEntityById("herc");
            dialog = entity.get(Dialog);
            dialog.sayById(event + "_text");
         }
      }
      
      private function setupHercDialog() : void
      {
         var dialog:Dialog = getEntityById("herc").get(Dialog);
         if(shellApi.checkEvent("hercules_following"))
         {
            dialog.setCurrentById("herc_follow");
         }
         else if(shellApi.checkEvent("can_transport_hercules"))
         {
            dialog.setCurrentById("transport_convo");
         }
         else if(shellApi.checkEvent("zeus_appears_steal"))
         {
            dialog.setCurrentById("zeus_stole");
         }
         else if(shellApi.checkEvent("zeus_appears_tree"))
         {
            dialog.setCurrentById("apple");
         }
      }
      
      private function showPopup() : void
      {
         var popup:Mirror = super.addChildGroup(new Mirror(super.overlayContainer,true)) as Mirror;
         popup.id = "mirror";
         agreed = true;
      }
   }
}

