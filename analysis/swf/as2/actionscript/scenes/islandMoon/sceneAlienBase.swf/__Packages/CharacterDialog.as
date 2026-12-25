class CharacterDialog
{
   var _asset;
   var _characterContainer;
   var _container;
   var _dialog;
   var _eventManager;
   var _hideWaitFrames;
   var _look;
   var dispatchEvent;
   var hideWait = 2000;
   var _clip = null;
   var _character = null;
   var _busy = false;
   var _currentLetter = 0;
   function CharacterDialog(container, asset)
   {
      this._container = container;
      this._asset = asset;
      this._eventManager = new EventManager();
      mx.events.EventDispatcher.initialize(this);
   }
   function show(look, dialog, npcLook)
   {
      if(look != undefined)
      {
         this._look = look;
      }
      if(dialog != undefined)
      {
         this._dialog = dialog;
      }
      if(this._clip != null)
      {
         caurina.transitions.Tweener.removeTweens(this._clip);
         if(this._character == null)
         {
            this._characterContainer = this._clip.character;
            this._character = new entity.character.Character(this._characterContainer);
            this._eventManager.add(this._character,"character","Loaded",Delegate.create(this,this.setupCharacter));
            this._character.load();
         }
         else
         {
            this._character.updateLook(this._look);
            this.say(this._dialog);
         }
      }
      else
      {
         this.display();
      }
   }
   function say(dialog)
   {
      this._dialog = dialog;
      this.displayText();
      caurina.transitions.Tweener.removeTweens(this._clip);
      if(this._clip._alpha != 100)
      {
         caurina.transitions.Tweener.addTween(this._clip,{_alpha:100,time:0.5});
      }
   }
   function displayText()
   {
      this._busy = true;
      this._clip.label.text = "";
      this._hideWaitFrames = this.hideWait / 1000 * 31;
      this.startCharacterTalking();
      this._clip.onEnterFrame = Delegate.create(this,this.update);
   }
   function update()
   {
      if(this._currentLetter < this._dialog.length)
      {
         this.addLetter(this._dialog.charAt(this._currentLetter));
         this._currentLetter = this._currentLetter + 1;
      }
      else if(this._character.clip.talking)
      {
         this.stopCharacterTalking();
      }
      else if(this._hideWaitFrames > 0)
      {
         this._hideWaitFrames = this._hideWaitFrames - 1;
      }
      else
      {
         this._currentLetter = 0;
         this._clip.onEnterFrame = null;
         this.hide();
      }
   }
   function addLetter(letter)
   {
      this._clip.label.text += letter;
   }
   function hide()
   {
      caurina.transitions.Tweener.removeTweens(this._clip);
      if(this._clip._alpha != 0)
      {
         caurina.transitions.Tweener.addTween(this._clip,{_alpha:0,time:0.5,onComplete:Delegate.create(this,this.hidden)});
      }
      this._busy = false;
   }
   function hidden()
   {
      this.dispatchEvent({type:"Complete"});
   }
   function startCharacterTalking()
   {
      this._character.clip.talking = true;
      this._character.clip.avatar.head.mouth.gotoAndStop("talk");
      this._character.clip.avatar.head.eyes.pupils.gotoAndStop(2);
   }
   function stopCharacterTalking()
   {
      this._character.clip.talking = false;
      this._character.clip.avatar.head.mouth.gotoAndStop(this._character.clip.avatar.mouthFrame);
      this._character.clip.avatar.head.eyes.pupils.gotoAndStop(1);
   }
   function display()
   {
      var _loc4_ = new MovieClipLoader();
      var _loc2_ = new Object();
      var _loc3_ = this._container.getNextHighestDepth();
      _loc4_.addListener(_loc2_);
      _loc2_.onLoadInit = Delegate.create(this,this.setup);
      _loc2_.onLoadError = Delegate.create(this,this.loadError);
      this._clip = this._container.createEmptyMovieClip("CharacterDialog" + _loc3_,_loc3_);
      _loc4_.loadClip(this._asset,this._clip);
   }
   function setup(clip)
   {
      trace("new dialog loaded : " + clip);
      this._clip._alpha = 0;
      this.show();
   }
   function loadError(clip, error)
   {
      trace("dialog load error :: " + error);
   }
   function setupCharacter(event)
   {
      this._eventManager.remove(this._character,"character","Loaded");
      this._character.clip._xscale = - this._character.clip._xscale;
      this._character.clip.setMask(this._clip.characterMask);
      this.show();
   }
   function get busy()
   {
      return this._busy;
   }
}
