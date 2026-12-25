package game.scenes.myth.shared
{
   import ash.core.Entity;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.group.TransportGroup;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.creators.ui.ButtonCreator;
   import game.data.scene.characterDialog.DialogData;
   import game.scene.template.CharacterDialogGroup;
   import game.scenes.myth.MythEvents;
   import game.scenes.myth.cerberus.Cerberus;
   import game.scenes.myth.mainStreet.MainStreet;
   import game.scenes.myth.poseidonBeach.PoseidonBeach;
   import game.scenes.myth.poseidonWater.PoseidonWater;
   import game.ui.popup.Popup;
   import game.util.PerformanceUtils;
   import game.util.TextUtils;
   
   public class Mirror extends Popup
   {
      
      private var direction:String = "right";
      
      private var _withHerc:Boolean;
      
      private var _dialogEvent:String = "";
      
      private var _hercAgrees:Boolean = true;
      
      private var characterDialogGroup:CharacterDialogGroup;
      
      private var _events:MythEvents;
      
      public function Mirror(container:DisplayObjectContainer = null, withHerc:Boolean = false)
      {
         _withHerc = withHerc;
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.darkenBackground = true;
         super.groupPrefix = "scenes/myth/shared/";
         super.screenAsset = "mirror.swf";
         super.init(container);
         this.load();
      }
      
      override public function loaded() : void
      {
         var textField:TextField = null;
         var data:DialogData = null;
         super.loaded();
         this.letterbox(this.screen.content,new Rectangle(0,0,500,600),false);
         loadCloseButton();
         characterDialogGroup = parent.getGroupById("characterDialogGroup") as CharacterDialogGroup;
         var textFormat:TextFormat = new TextFormat("CreativeBlock BB",16,0,false,false,false,null,null,"left",null,0,null,5);
         data = characterDialogGroup.allDialogData["mirror"]["description"];
         textField = TextUtils.refreshText(super.screen.content.description);
         textField.embedFonts = true;
         textField.wordWrap = true;
         textField.defaultTextFormat = textFormat;
         textField.text = data.dialog;
         var mirror:DisplayObject = this.screen.content.mirror;
         var bounds:Rectangle = mirror.getBounds(mirror.parent);
         bounds.inflate(48,48);
         this.createBitmap(mirror,1.5,bounds);
         this.createBitmap(this.screen.content.textBox);
         setupPortals();
         _events = super.shellApi.islandEvents as MythEvents;
      }
      
      private function setupPortals() : void
      {
         var button:Entity = null;
         var interaction:Interaction = null;
         var clip:MovieClip = null;
         var destination:Class = null;
         var posX:Number = NaN;
         var posY:Number = NaN;
         var number:int = 0;
         for(number = 1; number < 5; )
         {
            clip = MovieClip(MovieClip(super.screen.content).getChildByName("screen" + number));
            button = ButtonCreator.createButtonEntity(clip,this,null,null,["click","over"],null,true);
            interaction = button.get(Interaction);
            button.add(new Id("scene" + number));
            switch(number - 1)
            {
               case 0:
                  destination = Class(MainStreet);
                  posX = 2950;
                  posY = 1110;
                  break;
               case 1:
                  destination = Class(Cerberus);
                  posX = 1760;
                  posY = 550;
                  break;
               case 2:
                  destination = Class(PoseidonBeach);
                  posX = 1540;
                  posY = 788;
                  break;
               case 3:
                  destination = Class(PoseidonWater);
                  posX = 1643;
                  posY = 2032;
            }
            interaction.click.add(Command.create(loadScene,destination,posX,posY));
            interaction.over.add(playHoverSound);
            number++;
         }
         if(!super.shellApi.checkEvent("saw_poseidon_block"))
         {
            super.removeEntity(super.getEntityById("scene4"));
         }
         if(!super.shellApi.checkEvent("saw_cerberus"))
         {
            super.removeEntity(super.getEntityById("scene2"));
         }
      }
      
      private function playHoverSound(entity:Entity) : void
      {
         super.shellApi.triggerEvent("mirror_hover");
      }
      
      private function loadScene(entity:Entity, destination:Class, posX:Number, posY:Number) : void
      {
         var transportGroup:TransportGroup = null;
         if(_withHerc)
         {
            checkWithHerc(destination);
         }
         if(_hercAgrees)
         {
            if(_withHerc)
            {
               super.shellApi.triggerEvent("teleport_herc",true);
            }
            if(PerformanceUtils.qualityLevel >= 50)
            {
               transportGroup = super.shellApi.sceneManager.currentScene.addChildGroup(new TransportGroup()) as TransportGroup;
               transportGroup.targetScene = destination;
               transportGroup.transportOut(super.shellApi.player,true,posX,posY,direction);
               if(_withHerc)
               {
                  transportGroup.transportOut(super.shellApi.sceneManager.currentScene.getEntityById("herc"),false);
               }
            }
            else
            {
               this.shellApi.triggerEvent("teleport",true);
               this.shellApi.loadScene(destination,posX,posY,direction);
            }
            close();
         }
         else
         {
            super.shellApi.triggerEvent(_dialogEvent);
            close();
         }
      }
      
      private function checkWithHerc(destination:Class) : void
      {
         switch(destination)
         {
            case PoseidonBeach:
               _dialogEvent = "not_aphrodite";
               _hercAgrees = false;
               break;
            case Cerberus:
               if(super.shellApi.checkEvent("hades_throne_open"))
               {
                  _dialogEvent = "not_hades";
                  _hercAgrees = false;
               }
               else
               {
                  super.shellApi.triggerEvent("hercules_underground",true);
               }
               break;
            case PoseidonWater:
               if(super.shellApi.checkEvent("poseidon_throne_open"))
               {
                  _dialogEvent = "not_poseidon";
                  _hercAgrees = false;
               }
               else
               {
                  super.shellApi.triggerEvent("hercules_underwater",true);
               }
               break;
            case MainStreet:
               if(!super.shellApi.checkEvent("ready_to_face_zeus"))
               {
                  _dialogEvent = "not_zeus";
                  _hercAgrees = false;
               }
               else
               {
                  super.shellApi.triggerEvent("hercules_mainStreet",true);
               }
         }
      }
   }
}

