package game.scenes.examples.cardEditor
{
   import ash.core.Entity;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.filesystem.File;
   import flash.geom.Point;
   import flash.net.SharedObject;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.creators.ui.ButtonCreator;
   import game.data.ui.ButtonData;
   import game.data.ui.TransitionData;
   import game.ui.popup.Popup;
   
   public class PathPopup extends Popup
   {
      
      private static const FORMAT_BUTTON:TextFormat = new TextFormat("Billy Serif",18,0);
      
      private static const FORMAT_HEADER:TextFormat = new TextFormat("Billy Serif",24,16777215,null,null,null,null,null,"center");
      
      private const _defaultButtonPath:String = "ui/card/card_btn.swf";
      
      private var tF:TextField;
      
      private var button:Entity;
      
      private var _userText:String;
      
      private var _saveShare:String;
      
      private var _closeHandler:Function;
      
      public function PathPopup(container:DisplayObjectContainer = null, userText:String = "", saveShare:String = "", closeHandler:Function = null)
      {
         super(container);
         _userText = userText;
         _saveShare = saveShare;
         _closeHandler = closeHandler;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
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
         super.loadFiles(new Array("AS2PathPopup.swf"));
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("AS2PathPopup.swf",true) as MovieClip;
         super.layout.centerUI(super.screen.content);
         super.loaded();
         tF = new TextField();
         tF.embedFonts = true;
         tF.defaultTextFormat = FORMAT_HEADER;
         tF.text = _userText;
         tF.wordWrap = true;
         tF.height = 100;
         tF.width = 340;
         tF.x = 330;
         tF.y = 220;
         tF.selectable = false;
         super.groupContainer.addChild(tF);
         loadUIButton(<button id="browse"><x>400</x><y>350</y><label>Browse for Folder</label></button>,super.groupContainer,FORMAT_BUTTON,1);
      }
      
      override public function close(removeOnClose:Boolean = true, onCloseHandler:Function = null) : void
      {
         super.groupContainer.removeChild(tF);
         super.close(removeOnClose);
         if(onCloseHandler != null)
         {
            onCloseHandler();
         }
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
         var _loc3_:String = buttonData.id;
         if("browse" === _loc3_)
         {
            browseForPath();
         }
      }
      
      private function browseForPath() : void
      {
         var file:File = new File();
         file.browseForDirectory("browse for directory");
         file.addEventListener("select",pathSelected);
      }
      
      private function pathSelected(event:Event) : void
      {
         var file:File = event.target as File;
         var my_so:SharedObject = SharedObject.getLocal(_saveShare);
         my_so.data.path = file.url;
         close(true,_closeHandler);
      }
   }
}

