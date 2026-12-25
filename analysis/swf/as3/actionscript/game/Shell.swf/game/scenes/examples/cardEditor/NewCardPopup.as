package game.scenes.examples.cardEditor
{
   import ash.core.Entity;
   import engine.util.Command;
   import flash.display.Bitmap;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.filesystem.File;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.creators.ui.ButtonCreator;
   import game.data.ui.ButtonData;
   import game.data.ui.TransitionData;
   import game.ui.popup.Popup;
   import org.osflash.signals.Signal;
   
   public class NewCardPopup extends Popup
   {
      
      private static const FORMAT_BUTTON:TextFormat = new TextFormat("Billy Serif",18,0);
      
      private static const FORMAT_HEADER:TextFormat = new TextFormat("Billy Serif",24,16777215,null,null,null,null,null,"left");
      
      private static const FORMAT_INPUT:TextFormat = new TextFormat("Billy Serif",24,4473924,null,null,null,null,null,"left");
      
      private static const FORMAT_URL:TextFormat = new TextFormat("Billy Serif",16,7829367,null,null,null,null,null,"left");
      
      private const _defaultButtonPath:String = "ui/card/card_btn.swf";
      
      private var cardTypes:Array = ["Ability Card","Apply Part Card","Costume Card","Load Scene Card","Open Popup Card","Standard Card","Standard Island Card","Tribe Specific Card","Trigger Event Card","URL Card"];
      
      private var cardIDs:Array = ["ability_card","apply_part_card","costume_card","load_scene_card","open_popup_card","standard_card","standard_island_card","tribe_specific_card","trigger_event_card","url_card"];
      
      private var cardButtons:Array = [];
      
      private var currentStep:int = 0;
      
      private var tF:TextField;
      
      private var tF2:TextField;
      
      private var tfFilepath:TextField;
      
      private var tfFilename:TextField;
      
      private var tfInput:TextField;
      
      private var tfCardType:TextField;
      
      private var button:Entity;
      
      private var saveFolderPath:String;
      
      private var prefix:String;
      
      private var selectedCardID:String;
      
      private var cardHolder:Sprite;
      
      public var CardCreated:Signal;
      
      public function NewCardPopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function destroy() : void
      {
         this.CardCreated.removeAll();
         this.CardCreated = null;
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         this.CardCreated = new Signal(String,String,String);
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
         super.loadFiles(new Array("PopupBG.swf","ability_card.jpg","apply_part_card.jpg","costume_card.jpg","load_scene_card.jpg","open_popup_card.jpg","standard_card.jpg","standard_island_card.jpg","tribe_specific_card.jpg","trigger_event_card.jpg","url_card.jpg"));
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("PopupBG.swf",true) as MovieClip;
         super.loadCloseButton();
         super.layout.centerUI(super.screen.content);
         super.loaded();
         tF = new TextField();
         tF.embedFonts = true;
         tF.defaultTextFormat = FORMAT_HEADER;
         tF.text = "Create a New Card";
         tF.wordWrap = true;
         tF.height = 100;
         tF.width = 340;
         tF.x = 20;
         tF.y = 600;
         tF.selectable = false;
         super.groupContainer.addChild(tF);
         tF2 = new TextField();
         tF2.embedFonts = true;
         tF2.defaultTextFormat = FORMAT_HEADER;
         tF2.text = "1. Select the Folder Your Card Will be Saved In";
         tF2.wordWrap = true;
         tF2.height = 100;
         tF2.width = 600;
         tF2.x = 20;
         tF2.y = 120;
         tF2.selectable = false;
         super.groupContainer.addChild(tF2);
         tfFilepath = new TextField();
         tfFilepath.embedFonts = true;
         tfFilepath.defaultTextFormat = FORMAT_URL;
         tfFilepath.text = "";
         tfFilepath.wordWrap = true;
         tfFilepath.height = 100;
         tfFilepath.width = 600;
         tfFilepath.x = 250;
         tfFilepath.y = 170;
         tfFilepath.selectable = false;
         super.groupContainer.addChild(tfFilepath);
         loadUIButton(<button id="browse"><x>30</x><y>160</y><label>Browse for Folder</label></button>,super.groupContainer,FORMAT_BUTTON,1);
      }
      
      override public function close(removeOnClose:Boolean = true, onCloseHandler:Function = null) : void
      {
         var i:int = 0;
         super.groupContainer.removeChild(tF);
         if(groupContainer.contains(tF2))
         {
            groupContainer.removeChild(tF2);
         }
         if(groupContainer.contains(tfFilepath))
         {
            groupContainer.removeChild(tfFilepath);
         }
         tfFilename ? super.groupContainer.removeChild(tfFilename) : null;
         tfInput ? super.groupContainer.removeChild(tfInput) : null;
         cardHolder ? super.groupContainer.removeChild(cardHolder) : null;
         tfCardType ? super.groupContainer.removeChild(tfCardType) : null;
         for(i = 0; i < cardButtons.length; )
         {
            super.groupContainer.removeChild(cardButtons[i]);
            i++;
         }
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
         cardButtons.push(clip);
         ButtonCreator.addLabel(clip.textContainer,buttonData.labelText,format,"centered");
      }
      
      private function onButtonClicked(entity:Entity, buttonData:ButtonData) : void
      {
         var targetData:Array = buttonData.id.split("_");
         if(targetData[0] == "card")
         {
            pickCardType(targetData[1]);
            return;
         }
         switch(buttonData.id)
         {
            case "browse":
               browseForPath();
               break;
            case "createCard":
               createCardComplete();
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
         tfFilepath.text = saveFolderPath = file.url;
         prefix = file.url.substr(0,file.url.indexOf("/trunk/"));
         if(currentStep == 0)
         {
            setupPickFileName();
         }
      }
      
      private function setupPickFileName() : void
      {
         tfFilename = new TextField();
         tfFilename.embedFonts = true;
         tfFilename.defaultTextFormat = FORMAT_HEADER;
         tfFilename.text = "2. Pick a File Name (you don\'t need to put the file extension)";
         tfFilename.wordWrap = true;
         tfFilename.height = 100;
         tfFilename.width = 700;
         tfFilename.x = 20;
         tfFilename.y = 250;
         tfFilename.selectable = false;
         super.groupContainer.addChild(tfFilename);
         tfInput = new TextField();
         tfInput.embedFonts = true;
         tfInput.defaultTextFormat = FORMAT_INPUT;
         tfInput.width = 400;
         tfInput.height = 30;
         tfInput.background = true;
         tfInput.backgroundColor = 16777215;
         tfInput.border = true;
         tfInput.type = "input";
         tfInput.x = 20;
         tfInput.y = 290;
         tfInput.text = "";
         tfInput.restrict = "a-zA-Z0-9_";
         tfInput.addEventListener("change",inputChanged);
         super.groupContainer.addChild(tfInput);
         currentStep++;
      }
      
      private function inputChanged(e:Event) : void
      {
         if(currentStep == 1)
         {
            showPickCardType();
         }
      }
      
      private function showPickCardType() : void
      {
         var i:int = 0;
         var xPos:Number = NaN;
         var yPos:Number = NaN;
         tfCardType = new TextField();
         tfCardType.embedFonts = true;
         tfCardType.defaultTextFormat = FORMAT_HEADER;
         tfCardType.text = "3. What Kind of Card Do You Want to Make?";
         tfCardType.height = 100;
         tfCardType.width = 700;
         tfCardType.x = 20;
         tfCardType.y = 360;
         tfCardType.selectable = false;
         super.groupContainer.addChild(tfCardType);
         for(i = 0; i < cardTypes.length; )
         {
            xPos = 20 + i % 4 * 160;
            yPos = 400 + Math.floor(i / 4) * 40;
            loadUIButton(new XML("<button id=\"card_" + i + "\"><x>" + xPos + "</x><y>" + yPos + "</y><label>" + cardTypes[i] + "</label></button>"),super.groupContainer,FORMAT_BUTTON,0.7);
            i++;
         }
         currentStep++;
      }
      
      private function pickCardType(index:int) : void
      {
         selectedCardID = cardIDs[index];
         if(currentStep == 2)
         {
            cardHolder = new Sprite();
            cardHolder.x = 780;
            cardHolder.y = 360;
            super.groupContainer.addChild(cardHolder);
            loadUIButton(<button id="createCard"><x>740</x><y>580</y><label>Create This Card!</label></button>,super.groupContainer,FORMAT_BUTTON,1);
            currentStep++;
         }
         var cardImage:Bitmap = super.getAsset(cardIDs[index] + ".jpg") as Bitmap;
         cardImage.scaleX = cardImage.scaleY = 0.5;
         cardHolder.addChild(cardImage);
      }
      
      private function createCardComplete() : void
      {
         var srcPath:String = prefix + "/trunk/bin/data/items/examples/" + selectedCardID + ".xml";
         var savePath:String = saveFolderPath + "/" + tfInput.text + ".xml";
         CardCreated.dispatch(selectedCardID,srcPath,savePath);
         close();
      }
   }
}

