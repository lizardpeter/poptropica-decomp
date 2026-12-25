package game.scenes.con1.shared
{
   import game.components.entity.Dialog;
   import game.components.entity.character.Skin;
   import game.scene.template.AudioGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.con1.Con1Events;
   import game.util.SkinUtils;
   
   public class Poptropicon1Scene extends PlatformerGameScene
   {
      
      protected var _audioGroup:AudioGroup;
      
      protected var _events:Con1Events;
      
      public function Poptropicon1Scene()
      {
         super();
      }
      
      override public function loaded() : void
      {
         _audioGroup = getGroupById("audioGroup") as AudioGroup;
         _events = shellApi.islandEvents as Con1Events;
         newLookApplied();
         Skin(player.get(Skin)).lookLoadComplete.add(newLookApplied);
         shellApi.eventTriggered.add(handleEventTrigger);
         super.loaded();
      }
      
      public function handleEventTrigger(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var itemId:String = null;
         if(event.indexOf("give_") != -1)
         {
            itemId = event.slice("give_".length);
            if(itemId == "jetpack")
            {
               Dialog(player.get(Dialog)).sayById("jetpack_wrong");
            }
            else if(itemId == "fremulon_mask")
            {
               Dialog(player.get(Dialog)).sayById("no_use");
            }
         }
      }
      
      private function newLookApplied() : void
      {
         if(SkinUtils.hasSkinValue(player,"facial","poptropicon_wizard") && SkinUtils.hasSkinValue(player,"hair","poptropicon_wizard") && SkinUtils.hasSkinValue(player,"pack","poptropicon_wizard") && SkinUtils.hasSkinValue(player,"overshirt","poptropicon_wizard"))
         {
            shellApi.completeEvent("dressed_as_wizard");
            shellApi.removeEvent("some_wizard_parts");
         }
         else if(SkinUtils.hasSkinValue(player,"facial","poptropicon_wizard") || SkinUtils.hasSkinValue(player,"hair","poptropicon_wizard") || SkinUtils.hasSkinValue(player,"pack","poptropicon_wizard") || SkinUtils.hasSkinValue(player,"overshirt","poptropicon_wizard"))
         {
            shellApi.completeEvent("some_wizard_parts");
            shellApi.removeEvent("dressed_as_wizard");
         }
         else
         {
            shellApi.removeEvent("dressed_as_wizard");
            shellApi.removeEvent("some_wizard_parts");
         }
         if(SkinUtils.hasSkinValue(player,"marks","poptropicon_thor"))
         {
            SkinUtils.emptySkinPart(player,"facial");
         }
      }
   }
}

