package game.scenes.examples.characterParts
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextFormat;
   import game.components.entity.character.Skin;
   import game.components.entity.character.part.PartLayer;
   import game.creators.ui.ButtonCreator;
   import game.data.character.LookData;
   import game.scene.template.PlatformerGameScene;
   import game.util.CharUtils;
   import game.util.SkinUtils;
   
   public class CharacterParts extends PlatformerGameScene
   {
      
      public function CharacterParts()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/characterParts/";
         super.init(container);
      }
      
      override public function loaded() : void
      {
         setupExampleButtons();
         super.loaded();
      }
      
      private function setupExampleButtons() : void
      {
         var btnClip:MovieClip = null;
         var labelFormat:TextFormat = new TextFormat("CreativeBlock BB",20,14017023);
         btnClip = MovieClip(super._hitContainer).btn1;
         ButtonCreator.createButtonEntity(btnClip,this,changePart);
         ButtonCreator.addLabel(btnClip,"Swap Shirt",labelFormat,"centered");
         btnClip = MovieClip(super._hitContainer).btn2;
         ButtonCreator.createButtonEntity(btnClip,this,changeColor);
         ButtonCreator.addLabel(btnClip,"Change Color",labelFormat,"centered");
         btnClip = MovieClip(super._hitContainer).btn3;
         ButtonCreator.createButtonEntity(btnClip,this,applyLook);
         ButtonCreator.addLabel(btnClip,"Apply Look",labelFormat,"centered");
         btnClip = MovieClip(super._hitContainer).btn4;
         ButtonCreator.createButtonEntity(btnClip,this,revertLook);
         ButtonCreator.addLabel(btnClip,"Revert Look",labelFormat,"centered");
         btnClip = MovieClip(super._hitContainer).btn5;
         ButtonCreator.createButtonEntity(btnClip,this,changingLayers);
         ButtonCreator.addLabel(btnClip,"Layer Change",labelFormat,"centered");
         btnClip = MovieClip(super._hitContainer).btn6;
         ButtonCreator.createButtonEntity(btnClip,this,changeLayerBack);
         ButtonCreator.addLabel(btnClip,"Revert Change",labelFormat,"centered");
         btnClip = MovieClip(super._hitContainer).btn7;
         ButtonCreator.createButtonEntity(btnClip,this,updateLookByEvent);
         ButtonCreator.addLabel(btnClip,"Look By Event",labelFormat,"centered");
         btnClip = MovieClip(super._hitContainer).btn8;
         ButtonCreator.createButtonEntity(btnClip,this,removeEvent);
         ButtonCreator.addLabel(btnClip,"Remove Event",labelFormat,"centered");
      }
      
      private function changePart(button:Entity) : void
      {
         var randomShirtValue:String = null;
         var redHead:Entity = super.getEntityById("redHead");
         var currentShirtValue:String = SkinUtils.getSkinPart(redHead,"shirt").value;
         var possibleShirts:Vector.<String> = new <String>["1","2","3","4","5","6","7","9","10","11"];
         while(true)
         {
            randomShirtValue = possibleShirts[Math.floor(Math.random() * possibleShirts.length)];
            if(randomShirtValue != currentShirtValue)
            {
               break;
            }
         }
         SkinUtils.setSkinPart(redHead,"shirt",randomShirtValue);
      }
      
      private function changeColor(button:Entity) : void
      {
         var randomSkinColorValue:Number = NaN;
         var orangeHead:Entity = super.getEntityById("orangeHead");
         var currentSkinColorValue:Number = SkinUtils.getSkinPart(orangeHead,"skinColor").value;
         var possibleColors:Vector.<Number> = new <Number>[16711680,65280,255,65535,16776960];
         do
         {
            randomSkinColorValue = possibleColors[Math.floor(Math.random() * possibleColors.length)];
         }
         while(randomSkinColorValue == currentSkinColorValue);
         SkinUtils.setSkinPart(orangeHead,"skinColor",randomSkinColorValue);
      }
      
      private function applyLook(button:Entity) : void
      {
         var greenHead:Entity = super.getEntityById("greenHead");
         var lookData:LookData = new LookData();
         lookData.applyLook("female",16762948,NaN,"mean","pgeisha1","pgeisha1","pgeisha1","empty","pgeisha1","pgeisha1","athena","","athena");
         lookData.getAspect("pants").value = "pbiker1";
         lookData.getAspect("mouth").value = "";
         SkinUtils.applyLook(greenHead,lookData,false,lookLoaded);
         var getLook:LookData = SkinUtils.getLook(greenHead);
         getLook = SkinUtils.getLook(greenHead,false);
      }
      
      private function lookLoaded(enity:Entity) : void
      {
         trace("Wow, the look has finished loading all of it\'s parts!");
      }
      
      private function revertLook(button:Entity) : void
      {
         var greenHead:Entity = super.getEntityById("greenHead");
         var skin:Skin = greenHead.get(Skin) as Skin;
         skin.revertAll();
         skin.getSkinPart("pants").revertValue();
      }
      
      private function changingLayers(button:Entity) : void
      {
         var blueHead:Entity = super.getEntityById("blueHead");
         var partLayer:PartLayer = CharUtils.getPartLayer(blueHead,"hair");
         partLayer.setInsert("headSkin",true);
      }
      
      private function changeLayerBack(button:Entity) : void
      {
         var blueHead:Entity = super.getEntityById("blueHead");
         var partLayer:PartLayer = CharUtils.getPartLayer(blueHead,"hair");
         partLayer.setInsert("headSkin",false);
      }
      
      private function updateLookByEvent(button:Entity) : void
      {
         shellApi.triggerEvent("change_purple_look");
      }
      
      private function removeEvent(button:Entity) : void
      {
         shellApi.triggerEvent("default");
      }
   }
}

