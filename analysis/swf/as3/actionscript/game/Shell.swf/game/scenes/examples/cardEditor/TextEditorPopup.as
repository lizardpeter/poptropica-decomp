package game.scenes.examples.cardEditor
{
   import ash.core.Entity;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.creators.ui.ButtonCreator;
   import game.data.ui.ButtonData;
   import game.data.ui.TransitionData;
   import game.data.ui.card.CardItemDataEditable;
   import game.ui.popup.Popup;
   import org.osflash.signals.Signal;
   
   public class TextEditorPopup extends Popup
   {
      
      private static const FORMAT_BUTTON:TextFormat = new TextFormat("Billy Serif",18,0);
      
      private static const FORMAT_HEADER:TextFormat = new TextFormat("Billy Serif",24,16777215,null,null,null,null,null,"center");
      
      private static const FORMAT_EDITOR:TextFormat = new TextFormat("Arial",14,0,null,null,null,null,null,"left");
      
      private const _defaultButtonPath:String = "ui/card/card_btn.swf";
      
      private var tF:TextField;
      
      private var textArea:TextField;
      
      private var button:Entity;
      
      private var xmlData:XML;
      
      public var XMLUpdated:Signal;
      
      public function TextEditorPopup(container:DisplayObjectContainer = null, cardData:CardItemDataEditable = null)
      {
         xmlData = cardData.xmlData;
         super(container);
      }
      
      override public function destroy() : void
      {
         this.XMLUpdated.removeAll();
         this.XMLUpdated = null;
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         this.XMLUpdated = new Signal(XML);
         super.transitionIn = new TransitionData();
         super.transitionIn.duration = 0.3;
         super.transitionIn.startPos = new Point(0,super.shellApi.viewportHeight);
         super.transitionOut = super.transitionIn.duplicateSwitch();
         super.darkenBackground = true;
         super.groupPrefix = "scenes/examples/cardEditor/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(new Array("PopupBG.swf"));
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("PopupBG.swf",true) as MovieClip;
         super.layout.centerUI(super.screen.content);
         super.loaded();
         tF = new TextField();
         tF.embedFonts = true;
         tF.defaultTextFormat = FORMAT_HEADER;
         tF.text = "XMl text Editor";
         tF.wordWrap = true;
         tF.height = 100;
         tF.width = 340;
         tF.x = -80;
         tF.y = 600;
         tF.selectable = false;
         super.groupContainer.addChild(tF);
         textArea = new TextField();
         textArea.defaultTextFormat = FORMAT_EDITOR;
         textArea.width = 900;
         textArea.height = 500;
         textArea.background = true;
         textArea.backgroundColor = 16777215;
         textArea.border = true;
         textArea.type = "input";
         textArea.x = 30;
         textArea.y = 40;
         textArea.text = xmlData;
         super.groupContainer.addChild(textArea);
         loadUIButton(<button id="saveclose"><x>500</x><y>580</y><label>Keep Changes and Close</label></button>,super.groupContainer,FORMAT_BUTTON,1);
         loadUIButton(<button id="close"><x>730</x><y>580</y><label>Undo Changes and Close</label></button>,super.groupContainer,FORMAT_BUTTON,1);
      }
      
      override public function close(removeOnClose:Boolean = true, onCloseHandler:Function = null) : void
      {
         super.groupContainer.removeChild(tF);
         super.groupContainer.removeChild(textArea);
         super.close();
      }
      
      private function loadUIButton(buttonXML:XML, parent:DisplayObjectContainer, format:TextFormat, scale:Number = 1) : void
      {
         var buttonData:ButtonData = new ButtonData(buttonXML);
         super.shellApi.loadFile(shellApi.assetPrefix + "ui/card/card_btn.swf",buttonUILoaded,buttonData,parent,format,scale);
      }
      
      private function buttonUILoaded(displayObject:DisplayObjectContainer, buttonData:ButtonData, parent:DisplayObjectContainer, format:TextFormat, scale:Number = 1) : void
      {
         var clip:MovieClip = MovieClip(displayObject).content;
         clip.scaleX = clip.scaleY = scale;
         clip.x = buttonData.position.x;
         clip.y = buttonData.position.y;
         button = ButtonCreator.createButtonEntity(clip,this,Command.create(onButtonClicked,buttonData),parent);
         ButtonCreator.addLabel(clip.textContainer,buttonData.labelText,format,"centered");
      }
      
      private function onButtonClicked(entity:Entity, buttonData:ButtonData) : void
      {
         var xmlData:XML = null;
         switch(buttonData.id)
         {
            case "close":
               close();
               break;
            case "saveclose":
               trace(textArea.text);
               xmlData = new XML(textArea.text);
               trace(xmlData);
               XMLUpdated.dispatch(xmlData);
               close();
         }
      }
   }
}

