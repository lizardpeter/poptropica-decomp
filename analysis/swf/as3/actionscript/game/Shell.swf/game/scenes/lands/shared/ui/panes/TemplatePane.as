package game.scenes.lands.shared.ui.panes
{
   import engine.util.Command;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.utils.ByteArray;
   import game.scenes.lands.shared.classes.SaveAndLoadFile;
   import game.scenes.lands.shared.groups.LandUIGroup;
   import game.scenes.lands.shared.systems.TemplateSystem;
   import game.scenes.lands.shared.tileLib.classes.LandEncoder;
   import game.scenes.lands.shared.tileLib.templates.TileTemplate;
   
   public class TemplatePane extends LandPane
   {
      
      private var templateSystem:TemplateSystem;
      
      private var saveY:int;
      
      private var lastSaveFile:String = "landTemplate.xml";
      
      public function TemplatePane(clip:MovieClip, group:LandUIGroup)
      {
         super(clip,group);
         this.initButtons();
      }
      
      private function initButtons() : void
      {
         super.makeButton(this.clipPane.btnSave,this.onSaveClick,"Save Template");
         super.makeButton(this.clipPane.btnLoad,this.onLoadClick,"Load Template");
         super.makeButton(this.clipPane.btnClose,this.doClose,"Close",2);
      }
      
      private function doClose(e:MouseEvent) : void
      {
         this.myGroup.getEditContext().curEditMode = 1;
         this.hide();
      }
      
      private function onSaveClick(e:MouseEvent) : void
      {
         var template:TileTemplate = this.templateSystem.tryCreateTemplate();
         if(template == null)
         {
            trace("template too small or something.");
            return;
         }
         var encoder:LandEncoder = new LandEncoder();
         encoder.encodeTemplate(template);
         var save:SaveAndLoadFile = new SaveAndLoadFile();
         save.save(encoder.encodeTemplate(template),this.lastSaveFile,this.templateSaved);
      }
      
      private function templateSaved(fileName:String, error:String) : void
      {
         if(fileName != null)
         {
            this.lastSaveFile = fileName;
         }
      }
      
      private function templateSaveFailed() : void
      {
         this.myGroup.showDialog("Could not save template. You have no manner of luck at all.");
      }
      
      private function onLoadClick(e:MouseEvent) : void
      {
         var load:SaveAndLoadFile = new SaveAndLoadFile();
         load.browseAndLoad(this.templateDataLoaded);
      }
      
      private function templateDataLoaded(bytes:ByteArray, error:String) : void
      {
         if(error || bytes == null)
         {
            this.loadTemplateFailed(error);
            return;
         }
         var template:TileTemplate = new TileTemplate();
         var encoder:LandEncoder = new LandEncoder();
         if(encoder.decodeTemplate(template,new XML(bytes.readUTFBytes(bytes.length))))
         {
            if(this.myGroup.assetLoader.loadMapDecals(template.getGrids(),Command.create(this.mapDecalsLoaded,template)) == true)
            {
               return;
            }
            this.templateSystem.beginTemplateDrop(template);
         }
         else
         {
            this.myGroup.showDialog("Could not load template. Maybe Binary Bard stole it?");
         }
      }
      
      private function mapDecalsLoaded(template:TileTemplate) : void
      {
         this.templateSystem.beginTemplateDrop(template);
      }
      
      private function loadTemplateFailed(eventType:String) : void
      {
         trace("TemplatePane: Could not load template");
      }
      
      public function isVisible() : Boolean
      {
         return this.myPane.visible;
      }
      
      override public function show() : void
      {
         if(this.templateSystem == null)
         {
            this.templateSystem = new TemplateSystem(this.myGroup.curScene,this.myGroup.landGroup.gameData);
         }
         this.myGroup.addSystem(this.templateSystem,2);
         this.templateSystem.beginTemplateCreate();
         super.show();
      }
      
      override public function hide() : void
      {
         super.hide();
         this.myGroup.removeSystem(this.templateSystem,false);
      }
   }
}

