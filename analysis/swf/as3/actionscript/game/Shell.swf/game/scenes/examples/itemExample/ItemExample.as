package game.scenes.examples.itemExample
{
   import ash.core.Entity;
   import engine.components.Id;
   import fl.controls.ComboBox;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.filesystem.File;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import game.components.entity.character.part.SkinPart;
   import game.creators.ui.ButtonCreator;
   import game.scene.template.PlatformerGameScene;
   import game.systems.entity.SkinSystem;
   import game.util.SkinUtils;
   
   public class ItemExample extends PlatformerGameScene
   {
      
      private var _files:Array = [];
      
      private var _currentPartIndex:uint = 0;
      
      private var _currentType:String = "hair";
      
      private var _currentTypeIndex:uint = 0;
      
      private var _halt:Boolean = true;
      
      private var _tfType:TextField;
      
      private var _tfPart:TextField;
      
      private var _tfError:TextField;
      
      private var _npc:Entity;
      
      private var _partFiles:Array = [];
      
      private var _partTypes:Vector.<String> = new <String>["hair","pack","item","facial","marks","pants","overpants","shirt","overshirt","mouth"];
      
      private var _partErrorTimer:uint;
      
      private var _partCycleTimer:uint;
      
      private var _errorLogs:Vector.<String> = new Vector.<String>();
      
      private var _waitTime:Number = 100;
      
      private var _partDicts:Dictionary;
      
      private var _lookUpdateTarget:Entity;
      
      public function ItemExample()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/itemExample/";
         super.init(container);
      }
      
      override public function loaded() : void
      {
         _npc = super.getEntityById("dummyNpc");
         setupPartChecker();
         giveCards();
         super.loaded();
      }
      
      private function receiveItems() : void
      {
         super.shellApi.getItem("tribe_specific_card",null,true);
         super.shellApi.getItem("standard_card",null,true);
      }
      
      private function giveCards() : void
      {
         var i:int = 0;
         var startIndex:int = 3000;
         var maxStore:int = 100;
         for(i = startIndex + maxStore; i >= startIndex; )
         {
            shellApi.getItem(String(i),"store");
            i--;
         }
      }
      
      private function setupPartChecker() : void
      {
         var partFolder:File = null;
         var partFiles:Array = null;
         var partNames:Vector.<String> = undefined;
         var partFileURL:String = null;
         var partName:String = null;
         var i:int = 0;
         var k:int = 0;
         SkinSystem(super.getSystem(SkinSystem)).errorSignal.add(logError);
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
         setupTextDisplay();
         setupButtons();
         setupComboBoxes();
         toggleLookTarget();
      }
      
      private function setupTextDisplay() : void
      {
         _tfType = MovieClip(super._hitContainer["textDisplay"]).tfType as TextField;
         _tfPart = MovieClip(super._hitContainer["textDisplay"]).tfPart as TextField;
         _tfError = MovieClip(super._hitContainer["textDisplay"]).tfError as TextField;
      }
      
      private function setupButtons() : void
      {
         var labelFormat:TextFormat = new TextFormat("CreativeBlock BB",20,14017023);
         ButtonCreator.createButtonEntity(super._hitContainer["startCycleButton"],this,startCycle);
         ButtonCreator.addLabel(super._hitContainer["startCycleButton"],"Start Cycle",labelFormat,"centered");
         ButtonCreator.createButtonEntity(super._hitContainer["stopCycleButton"],this,stopCycle);
         ButtonCreator.addLabel(super._hitContainer["stopCycleButton"],"Stop Cycle",labelFormat,"centered");
         ButtonCreator.createButtonEntity(super._hitContainer["checkAllButton"],this,checkAll);
         ButtonCreator.addLabel(super._hitContainer["checkAllButton"],"Speed Check All",labelFormat,"centered");
         ButtonCreator.createButtonEntity(super._hitContainer["stepForwardBtn"],this,stepForward);
         ButtonCreator.addLabel(super._hitContainer["stepForwardBtn"],"Step Forward",labelFormat,"centered");
         ButtonCreator.createButtonEntity(super._hitContainer["stepBackBtn"],this,stepBack);
         ButtonCreator.addLabel(super._hitContainer["stepBackBtn"],"Step Back",labelFormat,"centered");
         ButtonCreator.createButtonEntity(super._hitContainer["printButton"],this,logErrors);
         ButtonCreator.addLabel(super._hitContainer["printButton"],"Log Errors",labelFormat,"centered");
         ButtonCreator.createButtonEntity(super._hitContainer["toggleLookTargetButton"],this,toggleLookTarget);
         ButtonCreator.addLabel(super._hitContainer["toggleLookTargetButton"],"Look Target",labelFormat,"centered");
      }
      
      private function toggleLookTarget(... args) : void
      {
         if(_lookUpdateTarget == _npc)
         {
            _lookUpdateTarget = super.shellApi.player;
         }
         else
         {
            _lookUpdateTarget = _npc;
         }
         super._hitContainer["lookTargetText"].text = _lookUpdateTarget.get(Id).id;
      }
      
      private function setupComboBoxes() : void
      {
         var partType:String = null;
         var partNames:Vector.<String> = undefined;
         var comboBox:ComboBox = null;
         var u:uint = 0;
         var tF:TextField = null;
         var v:uint = 0;
         for(u = 0; u < _partTypes.length; )
         {
            partType = _partTypes[u];
            comboBox = new ComboBox();
            comboBox.buttonMode = true;
            comboBox.x = 400 + u % 3 * 150;
            comboBox.y = 500 + Math.floor(u / 3) * 50;
            comboBox.dropdownWidth = 100;
            comboBox.rowCount = 12;
            comboBox.name = partType;
            comboBox.addEventListener("change",comboUpdate);
            super._hitContainer.addChild(comboBox);
            tF = new TextField();
            tF.text = partType;
            tF.x = comboBox.x;
            tF.y = comboBox.y - 18;
            tF.height = 22;
            super._hitContainer.addChild(tF);
            partNames = _partDicts[partType];
            for(v = 0; v < partNames.length; )
            {
               comboBox.addItem({"label":partNames[v]});
               v++;
            }
            u++;
         }
      }
      
      private function comboUpdate(e:Event) : void
      {
         var comboBox:ComboBox = e.currentTarget as ComboBox;
         _currentType = comboBox.name;
         _currentTypeIndex = _partTypes.indexOf(_currentType);
         _currentPartIndex = comboBox.selectedIndex;
         setSkin();
      }
      
      private function startCycle(btnEntity:Entity = null) : void
      {
         stopCycle();
         if(_currentTypeIndex < _partTypes.length)
         {
            _currentType = _partTypes[_currentTypeIndex];
            _halt = false;
            loadCycle();
         }
      }
      
      private function checkAll(btnEntity:Entity = null) : void
      {
         stopCycle();
         _errorLogs.length = 0;
         _currentTypeIndex = _currentPartIndex = 0;
         _currentType = _partTypes[_currentTypeIndex];
         _halt = false;
         _waitTime = 0;
         loadCycle();
      }
      
      private function stopCycle(btnEntity:Entity = null) : void
      {
         clearTimeout(_partErrorTimer);
         clearTimeout(_partCycleTimer);
         _halt = true;
      }
      
      private function stepForward(btnEntity:Entity = null) : void
      {
         if(_currentPartIndex < _partDicts[_currentType].length - 1)
         {
            _currentPartIndex++;
         }
         setSkin();
      }
      
      private function stepBack(btnEntity:Entity = null) : void
      {
         if(_currentPartIndex > 0)
         {
            _currentPartIndex--;
         }
         setSkin();
      }
      
      private function setSkin() : void
      {
         clearTimeout(_partErrorTimer);
         _partErrorTimer = setTimeout(partFailed,1500);
         SkinUtils.setSkinPart(_lookUpdateTarget,_currentType,_partDicts[_currentType][_currentPartIndex],true,partLoaded);
      }
      
      private function updateText(errorMessage:String = "No Error") : void
      {
         _tfType.text = _currentType;
         _tfPart.text = _partDicts[_currentType][_currentPartIndex];
         _tfError.text = errorMessage;
      }
      
      private function loadCycle() : void
      {
         if(!_halt)
         {
            clearTimeout(_partErrorTimer);
            if(_currentTypeIndex < _partTypes.length)
            {
               _partErrorTimer = setTimeout(partFailedCycle,1500);
               SkinUtils.setSkinPart(_lookUpdateTarget,_currentType,_partDicts[_currentType][_currentPartIndex],false,partLoadedCycle);
            }
            else
            {
               trace("Batch Complete: ");
               logErrors();
            }
         }
      }
      
      private function logErrors(btnEntity:Entity = null) : void
      {
         var i:int = 0;
         trace("Part Errors:\n");
         if(_errorLogs.length == 0)
         {
            trace("No Part Errors Found.");
         }
         else
         {
            _currentTypeIndex--;
            for(i = 0; i < _errorLogs.length; )
            {
               trace(_errorLogs[i]);
               i++;
            }
         }
      }
      
      private function logError(errorMessage:String) : void
      {
         _errorLogs.push(errorMessage);
         _tfError.text = errorMessage;
      }
      
      private function partLoadedCycle(skinPart:SkinPart = null) : void
      {
         updateText();
         if(_currentPartIndex < _partDicts[_currentType].length - 1)
         {
            _currentPartIndex++;
         }
         else
         {
            _currentPartIndex = 0;
            _currentTypeIndex++;
            if(_currentTypeIndex < _partTypes.length)
            {
               _currentType = _partTypes[_currentTypeIndex];
            }
         }
         if(_waitTime > 0)
         {
            clearTimeout(_partCycleTimer);
            _partCycleTimer = setTimeout(loadCycle,_waitTime);
         }
         else
         {
            loadCycle();
         }
      }
      
      private function partFailedCycle() : void
      {
         updateText("ERROR : Timed Out");
         logError("Timed Out on " + _partDicts[_currentType][_currentPartIndex] + " of type: " + _currentType);
         partLoadedCycle();
      }
      
      private function partLoaded(skinPart:Object) : void
      {
         updateText();
         clearTimeout(_partCycleTimer);
         clearTimeout(_partErrorTimer);
      }
      
      private function partFailed() : void
      {
         updateText("ERROR : Timed Out");
         logError("Timed Out on " + _partDicts[_currentType][_currentPartIndex] + " of type: " + _currentType);
         clearTimeout(_partCycleTimer);
         clearTimeout(_partErrorTimer);
      }
   }
}

