package game.scenes.con3.shared
{
   import ash.core.Entity;
   import engine.ShellApi;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.group.Group;
   import flash.display.MovieClip;
   import game.components.entity.Sleep;
   import game.components.timeline.Timeline;
   import game.components.ui.Button;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.ToolTipCreator;
   import game.scenes.con3.Con3Events;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   import org.osflash.signals.Signal;
   
   public class WeaponHudGroup extends Group
   {
      
      private var _events:Con3Events;
      
      private const WORLD_GUY:String = "poptropicon_worldguy";
      
      private const SILVER_AGE_WORLD_GUY:String = "poptropicon_saworldguy";
      
      private const GOLD_FACE_FRONT:String = "poptropicon_goldface_front";
      
      public function WeaponHudGroup(shellApi:ShellApi)
      {
         super();
         this.shellApi = shellApi;
         _events = shellApi.islandEvents as Con3Events;
         shellApi.eventTriggered.add(this.eventTriggered);
         super.shellApi.loadFile(super.shellApi.assetPrefix + "scenes/con3/shared/weapons_gui.swf",setupWeaponsGUI);
      }
      
      public function setupWeaponsGUI(asset:MovieClip) : void
      {
         var button:Button = null;
         var clip:MovieClip = null;
         var child:Entity = null;
         var display:Display = null;
         var id:Id = null;
         var interaction:Interaction = null;
         var sleep:* = null;
         var timeline:Timeline = null;
         var weapon:Entity = null;
         var weapons:Vector.<MovieClip> = new <MovieClip>[asset.getChildByName("bow") as MovieClip,asset.getChildByName("gauntlets") as MovieClip,asset.getChildByName("shield") as MovieClip];
         for each(clip in weapons)
         {
            shellApi.currentScene.overlayContainer.addChildAt(clip,0);
            clip.y = shellApi.viewportHeight - clip.height / 2;
            weapon = ButtonCreator.createButtonEntity(clip,this.parent,useWeapon);
            ToolTipCreator.removeFromEntity(weapon);
            button = weapon.get(Button);
            interaction = weapon.get(Interaction);
            interaction.releaseOutside = new Signal();
            interaction.releaseOutside.add(button["upHandler"]);
            display = weapon.get(Display);
            id = weapon.get(Id);
            id.id = clip.name + "Button";
            button.isSelected = false;
            if(clip.name == "bow")
            {
               if(SkinUtils.hasSkinValue(shellApi.player,"item","bow"))
               {
                  button.isSelected = true;
               }
               else if(!shellApi.checkHasItem(clip.name))
               {
                  toggleWeapon(clip.name,false);
               }
            }
            else if(clip.name == "shield")
            {
               child = TimelineUtils.convertClip(display.displayObject.getChildByName("asset"),this.parent,null,weapon,false);
               child.add(new Id("shieldAsset"));
               timeline = child.get(Timeline);
               if(SkinUtils.hasSkinValue(shellApi.player,"item","poptropicon_worldguy") || SkinUtils.hasSkinValue(shellApi.player,"item","poptropicon_saworldguy"))
               {
                  button.isSelected = true;
               }
               if(shellApi.checkHasItem("shield"))
               {
                  timeline.gotoAndStop("current");
               }
               else if(!shellApi.checkHasItem("old_shield"))
               {
                  toggleWeapon("shield",false);
               }
            }
            else if(clip.name == "gauntlets")
            {
               if(SkinUtils.hasSkinValue(shellApi.player,"item","poptropicon_goldface_front"))
               {
                  button.isSelected = true;
               }
               else if(!shellApi.checkHasItem(clip.name))
               {
                  toggleWeapon(clip.name,false);
               }
            }
         }
         this.groupReady();
      }
      
      private function toggleWeapon(weaponName:String, activate:Boolean = true) : void
      {
         var timeline:Timeline = null;
         var weapon:Entity = this.parent.getEntityById(weaponName + "Button");
         var display:Display = weapon.get(Display);
         var sleep:Sleep = weapon.get(Sleep);
         var child:Entity = this.parent.getEntityById("shieldAsset");
         if(activate)
         {
            display.visible = true;
            sleep.sleeping = false;
            if(weaponName == "shield")
            {
               timeline = child.get(Timeline);
               if(shellApi.checkEvent("hasItem_" + "shield"))
               {
                  timeline.gotoAndStop(1);
               }
               else
               {
                  timeline.gotoAndStop(0);
               }
            }
         }
         else
         {
            display.visible = false;
            sleep.sleeping = true;
         }
      }
      
      private function useWeapon(weapon:Entity) : void
      {
         var button:Button = null;
         var display:Display = weapon.get(Display);
         var id:Id = weapon.get(Id);
         var value:String = id.id.substr(0,id.id.length - 6);
         if(value == "gauntlets")
         {
            value = "poptropicon_goldface_front";
            button = this.parent.getEntityById("bowButton").get(Button);
            button.isSelected = false;
            button = this.parent.getEntityById("shieldButton").get(Button);
            button.isSelected = false;
         }
         if(value == "shield")
         {
            if(shellApi.checkHasItem("shield"))
            {
               value = "poptropicon_worldguy";
            }
            else
            {
               value = "poptropicon_saworldguy";
            }
            button = this.parent.getEntityById("bowButton").get(Button);
            button.isSelected = false;
            button = this.parent.getEntityById("gauntletsButton").get(Button);
            button.isSelected = false;
         }
         if(value == "bow")
         {
            button = this.parent.getEntityById("gauntletsButton").get(Button);
            button.isSelected = false;
            button = this.parent.getEntityById("shieldButton").get(Button);
            button.isSelected = false;
         }
         button = weapon.get(Button);
         if(!SkinUtils.hasSkinValue(shellApi.player,"item",value))
         {
            SkinUtils.setSkinPart(shellApi.player,"item",value,true);
            button.isSelected = true;
         }
         else
         {
            SkinUtils.emptySkinPart(shellApi.player,"item",true);
            button.isSelected = false;
         }
      }
      
      protected function eventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var toggle:Boolean = false;
         if(event == "gotItem_" + "bow")
         {
            toggle = shellApi.checkEvent("hasItem_" + "bow");
            toggleWeapon("bow",toggle);
         }
         if(event == "gotItem_" + "gauntlets")
         {
            toggle = shellApi.checkEvent("hasItem_" + "gauntlets");
            toggleWeapon("gauntlets",toggle);
         }
         if(event == "gotItem_" + "old_shield" || event == "gotItem_" + "shield")
         {
            toggle = shellApi.checkEvent("hasItem_" + "old_shield") || shellApi.checkEvent("hasItem_" + "old_shield");
            toggleWeapon("shield",toggle);
         }
         if(event == "hasItem_" + "shield" || event == "hasItem_" + "old_shield")
         {
            toggleWeapon("shield");
         }
         if(event == "hasItem_" + "bow")
         {
            toggleWeapon("bow");
         }
         if(event == "hasItem_" + "gauntlets")
         {
            toggleWeapon("gauntlets");
         }
      }
   }
}

