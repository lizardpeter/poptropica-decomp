package game.scenes.examples.specialAbilityExample
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import game.components.specialAbility.SpecialAbilityControl;
   import game.creators.ui.ButtonCreator;
   import game.data.specialAbility.SpecialAbilityData;
   import game.scene.template.PlatformerGameScene;
   import game.systems.specialAbility.SpecialAbilityControlSystem;
   import game.systems.timeline.TimelineClipSystem;
   import game.systems.timeline.TimelineControlSystem;
   import game.util.CharUtils;
   import game.util.SkinUtils;
   
   public class SpecialAbilityExample extends PlatformerGameScene
   {
      
      private var _specialData:SpecialAbilityData;
      
      private var specialAbilityXML:XML;
      
      private var buttonData:Dictionary;
      
      private var buttonStartX:Number = 40;
      
      private var buttonStartY:Number = 460;
      
      public var entityTarget:Entity;
      
      public function SpecialAbilityExample()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/specialAbilityExample/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var i:Number = NaN;
         super.loaded();
         super.addSystem(new SpecialAbilityControlSystem());
         super.addSystem(new TimelineControlSystem());
         super.addSystem(new TimelineClipSystem());
         buttonData = new Dictionary();
         entityTarget = getEntityById("npc3");
         var items:Array = ["3050"];
         for(i = 0; i < items.length; )
         {
            shellApi.getItem(items[i],"store");
            i++;
         }
      }
      
      private function loadSpecialAbilityXML() : void
      {
         var i:int = 0;
         var currBtnXML:XML = null;
         var label:String = null;
         var xPos:Number = NaN;
         var yPos:Number = NaN;
         specialAbilityXML = super.getData("specialAbilitiesAnimations.xml");
         var specials:XMLList = new XMLList(specialAbilityXML.specialAbility);
         trace("number of specials: " + specials.length());
         for(i = 0; i < specials.length(); )
         {
            currBtnXML = specials[i];
            label = currBtnXML.@id;
            xPos = buttonStartX + Math.floor(i / 5) * 205;
            yPos = buttonStartY + i % 5 * 40;
            createButton(label,currBtnXML,xPos,yPos);
            i++;
         }
         createTriggerButton();
      }
      
      private function createButton(label:String, xmlData:XML, x:Number, y:Number) : void
      {
         super.loadFile("button.swf",buttonLoadComplete,label,xmlData,x,y);
      }
      
      private function buttonLoadComplete(button:MovieClip, label:String, xmlData:XML, x:Number, y:Number) : void
      {
         var labelFormat:TextFormat = new TextFormat("CreativeBlock BB",16,14017023);
         super._hitContainer.addChild(button);
         var newButton:Entity = ButtonCreator.createButtonEntity(button,this,addSpecialAbility);
         ButtonCreator.addLabel(button,label,labelFormat,"topLeft");
         newButton.add(new Spatial(x,y));
         super.addEntity(newButton);
         buttonData[newButton] = {};
         buttonData[newButton].xml = xmlData;
      }
      
      private function createTriggerButton() : void
      {
         super.loadFile("button.swf",triggerButtonLoadComplete);
      }
      
      private function triggerButtonLoadComplete(button:MovieClip) : void
      {
         var labelFormat:TextFormat = new TextFormat("CreativeBlock BB",20,14017023);
         super._hitContainer.addChild(button);
         var newButton:Entity = ButtonCreator.createButtonEntity(button,this,callTrigger);
         ButtonCreator.addLabel(button,"Trigger Special",labelFormat,"topLeft");
         newButton.add(new Spatial(40,680));
         super.addEntity(newButton);
      }
      
      private function addSpecialAbility(button:Entity) : void
      {
         var xmlData:XML = buttonData[button].xml;
         if(xmlData.part.length() > 0)
         {
            trace(xmlData.part != null);
            SkinUtils.setSkinPart(super.shellApi.player,String(xmlData.part.@type),String(xmlData.part),true,partLoadComplete);
         }
         else
         {
            SkinUtils.getSkinPart(super.shellApi.player,"item").setValue("1");
         }
      }
      
      private function partLoadComplete() : void
      {
         trace("part loaded");
      }
      
      private function removeSpecialAbility() : void
      {
         var specialControl:SpecialAbilityControl = super.player.get(SpecialAbilityControl) as SpecialAbilityControl;
         if(specialControl)
         {
            specialControl.removeSpecialByType(_specialData.type);
         }
      }
      
      private function callTrigger(button:Entity) : void
      {
         CharUtils.triggerSpecialAbility(super.player);
      }
   }
}

