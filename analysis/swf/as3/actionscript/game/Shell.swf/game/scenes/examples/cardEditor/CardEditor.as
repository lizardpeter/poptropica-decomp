package game.scenes.examples.cardEditor
{
   import ash.core.Entity;
   import engine.group.DisplayGroup;
   import engine.group.Scene;
   import engine.systems.MotionSystem;
   import engine.systems.RenderSystem;
   import engine.systems.TweenSystem;
   import engine.util.Command;
   import fl.controls.CheckBox;
   import fl.controls.ColorPicker;
   import fl.controls.ComboBox;
   import fl.controls.TextInput;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.filesystem.File;
   import flash.filesystem.FileStream;
   import flash.filters.DropShadowFilter;
   import flash.net.SharedObject;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import game.components.ui.CardItem;
   import game.creators.entity.character.CharacterCreator;
   import game.creators.ui.ButtonCreator;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.data.ui.ButtonData;
   import game.data.ui.card.CardItemDataEditable;
   import game.scene.template.ui.CardGroupEditable;
   import game.systems.entity.character.DialogInteractionSystem;
   import game.systems.motion.FollowTargetSystem;
   import game.systems.motion.NavigationSystem;
   import game.systems.motion.PositionSmoothingSystem;
   import game.systems.motion.TargetEntitySystem;
   import game.systems.ui.NavigationArrowSystem;
   import game.systems.ui.TextDisplaySystem;
   import game.ui.card.CardView;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   
   public class CardEditor extends Scene
   {
      
      private static const FORMAT_BUTTON:TextFormat = new TextFormat("Billy Serif",18,0);
      
      private static const FORMAT_UI_BUTTON:TextFormat = new TextFormat("Billy Serif",24,0);
      
      private static const FORMAT_UIHEADER:TextFormat = new TextFormat("Billy Serif",20,16777215);
      
      private var _lookConverter:LookConverter;
      
      private var cardItem:CardItem;
      
      private var cardView:CardView;
      
      private var filePath:String;
      
      private var _characterCreator:CharacterCreator;
      
      private const _defaultButtonPath:String = "ui/card/card_btn.swf";
      
      private var uiHolder:Sprite;
      
      private var dropShadow:DropShadowFilter = new DropShadowFilter(2,45,0,1,2,2,1,1);
      
      private var FileMode:Object;
      
      private var cardActions:Array = ["track","triggerEvent","removeItem","showItem","getItem","gotoUrl","costumize","openPopup","openVideoPopup","loadScene","loadAS2Scene","applyLook","applyLookNPC","removeLook","activatePower","deactivatePower","addGroup","createClass"];
      
      private var _partTypes:Vector.<String> = new <String>["hair","pack","item","facial","marks","pants","overpants","shirt","overshirt","mouth"];
      
      private var _partDicts:Dictionary;
      
      private var currentLook:int = 0;
      
      private var newCardPath:String;
      
      public function CardEditor()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/cardEditor/";
         super.init(container);
         super.addSystem(new NavigationSystem(),2);
         super.addSystem(new TargetEntitySystem(),2);
         super.addSystem(new TextDisplaySystem(),2);
         super.addSystem(new DialogInteractionSystem(),114);
         super.addSystem(new TweenSystem(),2);
         super.addSystem(new NavigationArrowSystem(),2);
         super.addSystem(new FollowTargetSystem());
         super.addSystem(new RenderSystem());
         super.addSystem(new MotionSystem());
         super.addSystem(new PositionSmoothingSystem(),81);
         _characterCreator = new CharacterCreator();
         _characterCreator.addSystems(this);
         _lookConverter = new LookConverter();
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(["logo.png","background.swf"]);
      }
      
      override public function loaded() : void
      {
         var background:MovieClip = super.groupContainer.addChild(super.getAsset("background.swf",true)) as MovieClip;
         background.width = super.shellApi.viewportWidth;
         background.height = super.shellApi.viewportHeight;
         var rectangle:Shape = new Shape();
         rectangle.graphics.beginFill(0);
         rectangle.graphics.drawRect(super.shellApi.viewportWidth - 540,0,540,super.shellApi.viewportHeight);
         rectangle.graphics.endFill();
         rectangle.alpha = 0.3;
         super.groupContainer.addChild(rectangle);
         var logo:MovieClip = super.groupContainer.addChild(super.getAsset("logo.png",true)) as MovieClip;
         SceneUtil.hideCustomCursor(super.shellApi.inputEntity);
         allCharactersLoaded();
      }
      
      protected function allCharactersLoaded() : void
      {
         var popup:PathPopup = null;
         super.loaded();
         super.addChildGroup(new CardGroupEditable());
         uiHolder = new Sprite();
         uiHolder.x = 450;
         uiHolder.y = 20;
         super.groupContainer.addChild(uiHolder);
         setupPartNames();
         loadMainMenu();
         var my_so:SharedObject = SharedObject.getLocal("as2path");
         if(!my_so.data.path)
         {
            popup = super.addChildGroup(new PathPopup(super.overlayContainer,"Browse to the trunk folder of your AS2 repo (only done one time)","as2Path",firstPopupClosed)) as PathPopup;
            popup.id = "AS2PathPopup";
         }
      }
      
      private function firstPopupClosed() : void
      {
         var as3Popup:PathPopup = null;
         var my_as3:SharedObject = SharedObject.getLocal("as3Tools");
         if(!my_as3.data.path)
         {
            as3Popup = super.addChildGroup(new PathPopup(super.overlayContainer,"Browse to the tools folder that contains the scripts (only done one time)","as3Tools")) as PathPopup;
            as3Popup.id = "AS3ToolsPathPopup";
         }
      }
      
      private function loadMainMenu() : void
      {
         clearUI();
         loadUIButton(<button id="open"><x>20</x><y>10</y><label>Open A Card</label></button>,uiHolder,FORMAT_BUTTON);
         loadUIButton(<button id="create"><x>260</x><y>10</y><label>Create New Card</label></button>,uiHolder,FORMAT_BUTTON);
         if(cardItem)
         {
            loadUIButton(<button id="cardDetail"><x>160</x><y>110</y><label>Back to Card Detail</label></button>,uiHolder,FORMAT_BUTTON,0.8);
         }
      }
      
      private function newCardPopup() : void
      {
         var popup:NewCardPopup = super.addChildGroup(new NewCardPopup(super.overlayContainer)) as NewCardPopup;
         popup.id = "NewCardPopup";
         popup.CardCreated.add(createNewCard);
      }
      
      private function createNewCard(selectedCardID:String, srcPath:String, savePath:String) : void
      {
         trace(srcPath);
         trace(savePath);
         newCardPath = savePath;
         loadNewCard(selectedCardID,"examples",true);
      }
      
      private function browseForCard() : void
      {
         var file:File = new File();
         file.browseForOpen("Browse for card");
         file.addEventListener("select",fileSelected);
      }
      
      private function fileSelected(event:Event) : void
      {
         var file:File = event.target as File;
         var setId:String;
         filePath = setId = file.url;
         setId = setId.substring(setId.indexOf("data/items/") + 10,setId.lastIndexOf("/"));
         var itemId:String = file.name;
         itemId = itemId.substring(0,itemId.lastIndexOf("."));
         trace("data: " + file.data);
         loadNewCard(itemId,setId);
      }
      
      private function loadNewCard(itemId:String, setId:String, newCard:Boolean = false) : void
      {
         clearUI();
         if(cardItem)
         {
            super.groupContainer.removeChild(cardItem.spriteHolder);
            cardItem = null;
         }
         var cardGroup:CardGroupEditable = super.getGroupById("cardGroup") as CardGroupEditable;
         var cardDisplayGroup:DisplayGroup = new DisplayGroup(super.groupContainer);
         cardDisplayGroup.init();
         cardDisplayGroup.groupManager = this.groupManager;
         cardView = cardGroup.createCardViewByItem(cardDisplayGroup,super.groupContainer,itemId,setId,null,Command.create(cardLoadComplete,newCard));
         trace("cardview: " + cardView);
         cardItem = cardView.cardEntity.get(CardItem);
      }
      
      private function cardLoadComplete(cardItem:CardItem, newCard:Boolean = false) : void
      {
         var setId:String = null;
         var itemId:String = null;
         trace("card loaded");
         super.groupContainer.addChild(cardItem.spriteHolder);
         cardItem.spriteHolder.x = 210;
         cardItem.spriteHolder.y = 380;
         var theData:CardItemDataEditable = cardItem.cardData as CardItemDataEditable;
         createMainEditorUI(theData);
         loadUIButton(<button id="save"><x>460</x><y>580</y><label>Save XML (AS3)</label></button>,super.groupContainer,FORMAT_BUTTON);
         loadUIButton(<button id="saveAS2"><x>710</x><y>580</y><label>Save for AS2</label></button>,super.groupContainer,FORMAT_BUTTON);
         if(newCard)
         {
            filePath = newCardPath;
            setId = newCardPath.substring(newCardPath.indexOf("data/items/") + 10,newCardPath.lastIndexOf("/"));
            itemId = newCardPath.substring(newCardPath.lastIndexOf("/") + 1,newCardPath.lastIndexOf("."));
            theData.xmlData.@id = itemId;
            saveXML(newCardPath,theData.xmlData);
            loadNewCard(itemId,setId);
         }
      }
      
      private function createMainEditorUI(cardData:CardItemDataEditable) : void
      {
         var u:uint = 0;
         for(u = 0; u < cardData.assetsData.length; )
         {
            if(cardData.assetsData[u].id == "cardBack")
            {
               createBGEditorUI(cardData.assetsData[u].assetPath);
            }
            u++;
         }
         loadUIButton(<button id="mainMenu"><x>280</x><y>-16</y><label>Main Menu</label></button>,uiHolder,FORMAT_UI_BUTTON,0.5);
         createTextUI(cardData);
         createButtonUI(cardData);
         createRadioButtonUI(cardData);
         createLookUI(cardData);
         createTextEditBtn();
      }
      
      private function createBGEditorUI(filePath:String) : void
      {
         var v:uint = 0;
         var comboBox:ComboBox = new ComboBox();
         comboBox.width = 200;
         comboBox.buttonMode = true;
         comboBox.dropdownWidth = 200;
         comboBox.rowCount = 12;
         comboBox.name = "bg";
         comboBox.y = 45;
         comboBox.addEventListener("change",bgUpdate);
         uiHolder.addChild(comboBox);
         var bgHeader:TextField = createEditHeaderText("BACKGROUND");
         bgHeader.y = 20;
         uiHolder.addChild(bgHeader);
         comboBox.addItem({"label":filePath.substr(filePath.lastIndexOf("/") + 1)});
         var bgList:Array = File.applicationDirectory.resolvePath("assets/items/shared").getDirectoryListing();
         for(v = 0; v < bgList.length; )
         {
            if(bgList[v].name.indexOf("Background") != -1)
            {
               comboBox.addItem({"label":bgList[v].name});
            }
            v++;
         }
      }
      
      private function bgUpdate(e:Event) : void
      {
         var comboBox:ComboBox = e.currentTarget as ComboBox;
         super.shellApi.loadFile(shellApi.assetPrefix + "/items/shared/" + comboBox.selectedItem.label,bgLoadComplete,comboBox.selectedItem.label);
      }
      
      private function bgLoadComplete(displayObject:DisplayObjectContainer, filePath:String) : void
      {
         var cardGroup:CardGroupEditable = super.getGroupById("cardGroup") as CardGroupEditable;
         cardGroup.updateBG(cardItem,displayObject);
         var theData:CardItemDataEditable = cardItem.cardData as CardItemDataEditable;
         theData.updateAssetPath("cardBack","items/shared/" + filePath);
      }
      
      private function createTextUI(cardData:CardItemDataEditable) : void
      {
         var textString:String = "TEXTFIELDS (" + cardData.textData.length + ")";
         var textHeader:TextField = createEditHeaderText(textString);
         textHeader.y = 115;
         uiHolder.addChild(textHeader);
         loadUIButton(<button id="editText"><x>320</x><y>110</y><label>Edit Text</label></button>,uiHolder,FORMAT_UI_BUTTON,0.7);
         createDivider(uiHolder,165);
      }
      
      private function loadTextDetail() : void
      {
         var v:uint = 0;
         var ti:TextInput = null;
         var textHeader:TextField = null;
         clearUI();
         createBackButton();
         loadUIButton(<button id="addText"><x>330</x><y>0</y><label>Add TextField</label></button>,uiHolder,FORMAT_UI_BUTTON,0.7);
         var cardData:CardItemDataEditable = cardItem.cardData as CardItemDataEditable;
         for(v = 0; v < cardData.textData.length; )
         {
            trace(cardData.textData[v].value);
            ti = new TextInput();
            ti.text = cardData.textData[v].value;
            ti.name = String(v);
            ti.width = 300;
            ti.y = 100 + v * 100;
            ti.addEventListener("change",textUpdate);
            uiHolder.addChild(ti);
            textHeader = createEditHeaderText("TextField " + (v + 1));
            textHeader.y = ti.y - 30;
            uiHolder.addChild(textHeader);
            v++;
         }
      }
      
      private function textUpdate(e:Event) : void
      {
         var cardGroup:CardGroupEditable = super.getGroupById("cardGroup") as CardGroupEditable;
         cardGroup.updateText(Number(e.target.name),e.target.text);
         var theData:CardItemDataEditable = cardItem.cardData as CardItemDataEditable;
         theData.updateTextValue(Number(e.target.name),e.target.text);
      }
      
      private function addTextField() : void
      {
         var theData:CardItemDataEditable = cardItem.cardData as CardItemDataEditable;
         theData.addTextField();
         var cardGroup:CardGroupEditable = super.getGroupById("cardGroup") as CardGroupEditable;
         cardGroup.firstTextload = false;
         cardGroup.createText(cardItem);
         loadTextDetail();
      }
      
      private function createButtonUI(cardData:CardItemDataEditable) : void
      {
         var textString:String = "BUTTONS (" + cardData.buttonData.length + ")";
         var textHeader:TextField = createEditHeaderText(textString);
         textHeader.y = 205;
         uiHolder.addChild(textHeader);
         loadUIButton(<button id="editButton"><x>320</x><y>200</y><label>Edit Buttons</label></button>,uiHolder,FORMAT_UI_BUTTON,0.7);
         createDivider(uiHolder,255);
      }
      
      private function loadButtonDetail() : void
      {
         var v:uint = 0;
         var ti:TextInput = null;
         var comboBox:ComboBox = null;
         var i:uint = 0;
         var ii:TextInput = null;
         var visible:CheckBox = null;
         var textHeader:TextField = null;
         var actionHeader:TextField = null;
         var indexHeader:TextField = null;
         var visibleHeader:TextField = null;
         clearUI();
         createBackButton();
         loadUIButton(<button id="addButton"><x>330</x><y>0</y><label>Add Button</label></button>,uiHolder,FORMAT_UI_BUTTON,0.7);
         var theData:CardItemDataEditable = cardItem.cardData as CardItemDataEditable;
         for(v = 0; v < theData.buttonData.length; )
         {
            ti = new TextInput();
            ti.text = theData.buttonData[v].labelText;
            ti.name = "label_" + String(v);
            ti.width = 140;
            ti.y = 100 + v * 100;
            ti.addEventListener("change",buttonUpdate);
            uiHolder.addChild(ti);
            comboBox = new ComboBox();
            comboBox.width = 130;
            comboBox.buttonMode = true;
            comboBox.dropdownWidth = 130;
            comboBox.rowCount = 12;
            comboBox.name = "action_" + String(v);
            comboBox.y = 100 + v * 101;
            comboBox.x = 160;
            comboBox.addEventListener("change",buttonUpdate);
            uiHolder.addChild(comboBox);
            if(theData.buttonData[v].actions.length > 0)
            {
               comboBox.addItem({"label":theData.buttonData[v].actions[0].type});
            }
            else
            {
               comboBox.addItem({"label":""});
            }
            i = 0;
            while(i < cardActions.length)
            {
               comboBox.addItem({"label":cardActions[i]});
               i++;
            }
            ii = new TextInput();
            ii.text = theData.buttonData[v].index;
            ii.name = "index_" + String(v);
            ii.width = 50;
            ii.x = 310;
            ii.y = 100 + v * 100;
            ii.addEventListener("change",buttonUpdate);
            uiHolder.addChild(ii);
            visible = new CheckBox();
            visible.name = "visible_" + String(v);
            visible.selected = true;
            visible.label = "";
            visible.y = 100 + v * 104;
            visible.x = 410;
            visible.addEventListener("change",buttonUpdate);
            uiHolder.addChild(visible);
            textHeader = createEditHeaderText("Button " + (v + 1));
            textHeader.y = ti.y - 30;
            uiHolder.addChild(textHeader);
            actionHeader = createEditHeaderText("action");
            actionHeader.y = ti.y - 30;
            actionHeader.x = 160;
            uiHolder.addChild(actionHeader);
            indexHeader = createEditHeaderText("index");
            indexHeader.y = ti.y - 30;
            indexHeader.x = 310;
            uiHolder.addChild(indexHeader);
            visibleHeader = createEditHeaderText("visible");
            visibleHeader.y = ti.y - 30;
            visibleHeader.x = 390;
            uiHolder.addChild(visibleHeader);
            v++;
         }
      }
      
      private function buttonUpdate(e:Event) : void
      {
         var targetData:Array = e.target.name.split("_");
         var theData:CardItemDataEditable = cardItem.cardData as CardItemDataEditable;
         var cardGroup:CardGroupEditable = super.getGroupById("cardGroup") as CardGroupEditable;
         if(targetData[0] == "label" || targetData[0] == "index")
         {
            theData.updateButton(targetData,e.target.text);
            cardGroup.updateButton(cardItem,targetData,e.target.text);
         }
         else if(targetData[0] == "action")
         {
            theData.updateButton(targetData,e.target.selectedItem.label);
         }
         else if(targetData[0] == "visible")
         {
            cardGroup.updateButton(cardItem,targetData,e.target.selected);
         }
      }
      
      private function addButton() : void
      {
         var theData:CardItemDataEditable = cardItem.cardData as CardItemDataEditable;
         theData.addButton();
         var cardGroup:CardGroupEditable = super.getGroupById("cardGroup") as CardGroupEditable;
         cardGroup.reloadButtons(cardItem);
         loadButtonDetail();
      }
      
      private function createRadioButtonUI(cardData:CardItemDataEditable) : void
      {
         var textString:String = "RADIO BUTTONS (" + cardData.radioButtonData.length + ")";
         var textHeader:TextField = createEditHeaderText(textString);
         textHeader.y = 295;
         uiHolder.addChild(textHeader);
         loadUIButton(<button id="editRadioButton"><x>320</x><y>290</y><label>Edit Radio Buttons</label></button>,uiHolder,FORMAT_UI_BUTTON,0.7);
         createDivider(uiHolder,345);
      }
      
      private function loadRadioButtonDetail() : void
      {
         var v:uint = 0;
         var colorPicker:ColorPicker = null;
         var valHeader:TextField = null;
         var vi:TextInput = null;
         var textHeader:TextField = null;
         clearUI();
         createBackButton();
         loadUIButton(<button id="addRadioButton"><x>330</x><y>0</y><label>Add Radio Button</label></button>,uiHolder,FORMAT_UI_BUTTON,0.7);
         var theData:CardItemDataEditable = cardItem.cardData as CardItemDataEditable;
         for(v = 0; v < theData.radioButtonData.length; )
         {
            colorPicker = new ColorPicker();
            colorPicker.name = "color_" + String(v);
            colorPicker.selectedColor = theData.radioButtonData[v].color;
            colorPicker.y = 100 + v * 80;
            colorPicker.addEventListener("change",radioBtnUpdate);
            uiHolder.addChild(colorPicker);
            valHeader = createEditHeaderText("value");
            valHeader.y = colorPicker.y;
            valHeader.x = 250;
            valHeader.width = 50;
            uiHolder.addChild(valHeader);
            vi = new TextInput();
            vi.text = theData.radioButtonData[v].value;
            vi.name = "val_" + String(v);
            vi.width = 50;
            vi.x = 310;
            vi.y = colorPicker.y;
            vi.addEventListener("change",radioBtnUpdate);
            uiHolder.addChild(vi);
            textHeader = createEditHeaderText("RadioButton " + (v + 1));
            textHeader.y = colorPicker.y;
            textHeader.x = 50;
            uiHolder.addChild(textHeader);
            v++;
         }
      }
      
      private function radioBtnUpdate(e:Event) : void
      {
         var targetData:Array = e.target.name.split("_");
         var cardGroup:CardGroupEditable = super.getGroupById("cardGroup") as CardGroupEditable;
         var theData:CardItemDataEditable = cardItem.cardData as CardItemDataEditable;
         if(targetData[0] == "color")
         {
            cardGroup.updateRadioBtn(Number(targetData[1]),e.target.selectedColor);
            theData.updateRadioBtn(Number(targetData[1]),e.target.selectedColor,e.target.hexValue);
         }
         else if(targetData[0] == "val")
         {
            theData.updateRadioBtnValue(Number(targetData[1]),e.target.text);
         }
      }
      
      private function addRadioButton() : void
      {
         var theData:CardItemDataEditable = cardItem.cardData as CardItemDataEditable;
         theData.addRadioButton();
         var cardGroup:CardGroupEditable = super.getGroupById("cardGroup") as CardGroupEditable;
         cardGroup.reloadRadioButtons(cardItem);
         loadRadioButtonDetail();
      }
      
      private function createLookUI(cardData:CardItemDataEditable) : void
      {
         if(!cardData.looks)
         {
            cardData.looks = new Vector.<LookData>();
         }
         var textString:String = "LOOKS (" + cardData.looks.length + ")";
         var textHeader:TextField = createEditHeaderText(textString);
         textHeader.y = 390;
         uiHolder.addChild(textHeader);
         loadUIButton(<button id="editLooks"><x>320</x><y>385</y><label>Edit Looks</label></button>,uiHolder,FORMAT_UI_BUTTON,0.7);
         createDivider(uiHolder,440);
      }
      
      private function loadLookDetail() : void
      {
         var partType:String = null;
         var partNames:Vector.<String> = undefined;
         var comboBox:ComboBox = null;
         var u:uint = 0;
         var tF:TextField = null;
         var v:uint = 0;
         var xPos:Number = NaN;
         var yPos:Number = NaN;
         clearUI();
         createBackButton();
         loadUIButton(<button id="addLook"><x>330</x><y>0</y><label>Add Look</label></button>,uiHolder,FORMAT_UI_BUTTON,0.7);
         if(cardItem.cardData.looks.length == 0)
         {
            return;
         }
         u = 0;
         while(u < _partTypes.length)
         {
            partType = _partTypes[u];
            comboBox = new ComboBox();
            comboBox.buttonMode = true;
            comboBox.x = 0 + u % 4 * 125;
            comboBox.y = 300 + Math.floor(u / 4) * 50;
            comboBox.dropdownWidth = 100;
            comboBox.rowCount = 12;
            comboBox.name = partType;
            comboBox.addEventListener("change",updateLook);
            uiHolder.addChild(comboBox);
            tF = createEditHeaderText(partType);
            tF.x = comboBox.x;
            tF.y = comboBox.y - 25;
            uiHolder.addChild(tF);
            trace("making part combos: " + currentLook + " | " + cardItem.cardData.looks[currentLook] + " | " + partType + " | " + cardItem.cardData.looks[currentLook].getValue(partType));
            comboBox.addItem({"label":cardItem.cardData.looks[currentLook].getValue(partType)});
            partNames = _partDicts[partType];
            for(v = 0; v < partNames.length; )
            {
               comboBox.addItem({"label":partNames[v]});
               v++;
            }
            u++;
         }
         var i:int = 0;
         for each(var look:LookData in cardItem.cardData.looks)
         {
            xPos = 0 + i % 3 * 165;
            yPos = 140 + Math.floor(i / 3) * 40;
            loadUIButton(new XML("<button id=\"look_" + i + "\"><x>" + xPos + "</x><y>" + yPos + "</y><label>Look " + i + "</label></button>"),uiHolder,FORMAT_UI_BUTTON,0.7);
            i++;
         }
      }
      
      private function updateLook(e:Event) : void
      {
         var theData:CardItemDataEditable = cardItem.cardData as CardItemDataEditable;
         theData.updateLook(currentLook,e.target.name,e.target.selectedLabel);
         if(!cardItem.value)
         {
            cardItem.value = 0;
         }
      }
      
      private function addLook() : void
      {
         var theData:CardItemDataEditable = cardItem.cardData as CardItemDataEditable;
         theData.addLook();
         loadLookDetail();
      }
      
      private function setupPartNames() : void
      {
         var partFolder:File = null;
         var partFiles:Array = null;
         var partNames:Vector.<String> = undefined;
         var partFileURL:String = null;
         var partName:String = null;
         var i:int = 0;
         var k:int = 0;
         var partFolders:Array = File.applicationDirectory.resolvePath("data/entity/character/parts").getDirectoryListing();
         _partDicts = new Dictionary();
         for(i = 0; i < partFolders.length; )
         {
            partFolder = partFolders[i];
            if(_partTypes.indexOf(partFolder.name) != -1)
            {
               partNames = new Vector.<String>();
               _partDicts[partFolder.name] = partNames;
               partFiles = partFolder.getDirectoryListing();
               for(k = 0; k < partFiles.length; )
               {
                  partFileURL = File(partFiles[k]).url;
                  partName = partFileURL.substring(partFileURL.lastIndexOf("/") + 1,partFileURL.lastIndexOf("."));
                  if(partName != "")
                  {
                     partNames.push(partName);
                  }
                  k++;
               }
            }
            i++;
         }
      }
      
      private function createTextEditBtn() : void
      {
         loadUIButton(<button id="textedit"><x>400</x><y>-16</y><label>Text Mode</label></button>,uiHolder,FORMAT_UI_BUTTON,0.5);
      }
      
      private function loadTextEditor() : void
      {
         var theData:CardItemDataEditable = cardItem.cardData as CardItemDataEditable;
         var popup:TextEditorPopup = super.addChildGroup(new TextEditorPopup(super.overlayContainer,theData)) as TextEditorPopup;
         popup.id = "TextEditorPopup";
         popup.XMLUpdated.add(reloadCardFromXML);
      }
      
      private function reloadCardFromXML(newXMLData:XML) : void
      {
         var itemId:String = null;
         var pathPrefix:String = null;
         clearUI();
         if(cardItem)
         {
            itemId = cardItem.itemId;
            pathPrefix = cardItem.pathPrefix;
            super.groupContainer.removeChild(cardItem.spriteHolder);
            cardItem = null;
         }
         cardItem = new CardItem();
         cardItem.itemId = itemId;
         cardItem.pathPrefix = pathPrefix;
         var cardGroup:CardGroupEditable = super.getGroupById("cardGroup") as CardGroupEditable;
         cardGroup.onCardDataXmlLoaded(newXMLData,cardItem,true,Command.create(cardLoadComplete));
      }
      
      private function createEditHeaderText(str:String) : TextField
      {
         var tF:TextField = new TextField();
         tF.embedFonts = true;
         tF.defaultTextFormat = FORMAT_UIHEADER;
         tF.text = str;
         tF.height = 22;
         tF.width = 280;
         tF.filters = [dropShadow];
         tF.selectable = false;
         return tF;
      }
      
      private function createBackButton() : void
      {
         loadUIButton(<button id="back"><x>0</x><y>0</y><label>Back</label></button>,uiHolder,FORMAT_UI_BUTTON,0.7);
      }
      
      private function createDivider(parent:DisplayObjectContainer, ypos:Number) : Shape
      {
         var line:Shape = new Shape();
         line.graphics.lineStyle(1,3355443);
         line.graphics.moveTo(0,0);
         line.graphics.lineTo(490,0);
         line.y = ypos;
         parent.addChild(line);
         return line;
      }
      
      private function clearUI() : void
      {
         while(uiHolder.numChildren > 0)
         {
            uiHolder.removeChildAt(0);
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
         ButtonCreator.createButtonEntity(clip,this,Command.create(onButtonClicked,buttonData),parent);
         ButtonCreator.addLabel(clip.textContainer,buttonData.labelText,format,"centered");
      }
      
      private function onButtonClicked(entity:Entity, buttonData:ButtonData) : void
      {
         var theData:CardItemDataEditable = null;
         var my_as3:SharedObject = null;
         var path:String = null;
         var file:File = null;
         var targetData:Array = buttonData.id.split("_");
         if(targetData[0] == "look")
         {
            currentLook = targetData[1];
            loadLookDetail();
            return;
         }
         switch(buttonData.id)
         {
            case "open":
               browseForCard();
               break;
            case "create":
               newCardPopup();
               break;
            case "save":
               theData = cardItem.cardData as CardItemDataEditable;
               saveXML(filePath,theData.xmlData);
               break;
            case "saveAS2":
               saveParams();
               my_as3 = SharedObject.getLocal("as3Tools");
               path = my_as3.data.path + "/cardConversion/CardToAS2.jsfl";
               file = new File(path);
               file.openWithDefaultApplication();
               break;
            case "editText":
               loadTextDetail();
               break;
            case "addText":
               addTextField();
               break;
            case "editButton":
               loadButtonDetail();
               break;
            case "addButton":
               addButton();
               break;
            case "editRadioButton":
               loadRadioButtonDetail();
               break;
            case "addRadioButton":
               addRadioButton();
               break;
            case "editLooks":
               currentLook = 0;
               loadLookDetail();
               break;
            case "addLook":
               addLook();
               break;
            case "back":
               clearUI();
               theData = cardItem.cardData as CardItemDataEditable;
               createMainEditorUI(theData);
               break;
            case "textedit":
               loadTextEditor();
               break;
            case "mainMenu":
               loadMainMenu();
               break;
            case "cardDetail":
               clearUI();
               theData = cardItem.cardData as CardItemDataEditable;
               createMainEditorUI(theData);
         }
      }
      
      private function saveXML(filePath:String, xmlData:XML) : void
      {
         var newFileStream:FileStream = new FileStream();
         var appFile:File = new File(filePath);
         newFileStream.open(appFile,"write");
         newFileStream.writeUTFBytes(xmlData.toXMLString());
         newFileStream.close();
      }
      
      private function saveParams() : void
      {
         var i:uint = 0;
         var lookData:LookData = null;
         var lookString:String = null;
         var basePath:String = filePath.substr(0,filePath.indexOf("bin") - 1);
         var paramXML:XML = <args><cardXML></cardXML><pop1></pop1><pop2></pop2><lookStrings></lookStrings></args>;
         paramXML.cardXML = filePath;
         var my_so:SharedObject = SharedObject.getLocal("as2path");
         paramXML.pop1 = my_so.data.path;
         paramXML.pop2 = basePath;
         for(i = 0; i < cardItem.cardData.looks.length; )
         {
            lookData = cardItem.cardData.looks[i];
            lookString = SkinUtils.lookToString(lookData);
            paramXML.lookStrings.appendChild(<lookString></lookString>);
            paramXML.lookStrings.lookString[i] = lookString;
            i++;
         }
         var my_as3:SharedObject = SharedObject.getLocal("as3Tools");
         var paramPath:String = my_as3.data.path + "/cardConversion/as2Args.xml";
         saveXML(paramPath,paramXML);
      }
   }
}

