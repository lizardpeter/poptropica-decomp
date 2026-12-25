class GhostScene
{
   var _base;
   var _boundsMax;
   var _boundsMin;
   var _char;
   var _characterManager;
   var _container;
   var _detector;
   var _eventManager;
   var _lso;
   var _scene;
   var dispatchEvent;
   var _stateWait = false;
   var MAX_DISTANCE = 2500;
   var MIN_DISTANCE = 40;
   var GHOST_VISION_DISTANCE = 200;
   var active = true;
   var _campaign = "GhostPromo";
   var contained = false;
   var finale = false;
   function GhostScene(base, scene)
   {
      this._base = base;
      this._scene = scene;
      this._char = this._scene.char;
      this._lso = SharedObject.getLocal("Char","/");
      this._boundsMin = new flash.geom.Point(this._scene.leftLimit,this._scene.upLimit + 50);
      this._boundsMax = new flash.geom.Point(this._scene.rightLimit,this._scene.baseGround);
      this._eventManager = new EventManager();
      this._container = this._scene.createEmptyMovieClip("GhostContainer",this._scene.getNextHighestDepth());
      this._characterManager = new entity.character.CharacterManager(this._container,this._base);
      this._eventManager.add(this._characterManager,"characterManager","Loaded",Delegate.create(this,this.loaded));
      mx.events.EventDispatcher.initialize(this);
   }
   function add(look, colors, x, y)
   {
      var _loc3_ = this._container.getNextHighestDepth();
      var _loc4_ = this._container.createEmptyMovieClip("ghost" + _loc3_,_loc3_);
      var _loc2_ = new Ghost(_loc4_,new flash.geom.Point(this._scene.leftLimit,this._scene.upLimit),this._boundsMax);
      this._eventManager.add(_loc2_,"ghost" + _loc3_,"Hidden",Delegate.create(this,this.ghostHidden));
      if(x == undefined)
      {
         x = utils.Utils.getRandomNumber(this._boundsMin.x,this._boundsMax.x);
      }
      if(y == undefined)
      {
         y = utils.Utils.getRandomNumber(this._boundsMin.y,this._boundsMax.y);
      }
      _loc2_.x = x;
      _loc2_.y = y;
      _loc2_.look = look;
      _loc2_.colors = colors;
      this._characterManager.add(_loc2_);
   }
   function load()
   {
      this._characterManager.load();
   }
   function hideDetector()
   {
      this._detector.hide();
   }
   function loadDetector(container)
   {
      this._detector = new GhostDetector(container,"externalAssets/ghostMeter.swf");
      this._detector.x = 70;
      this._detector.y = 65;
      container.onEnterFrame = Delegate.create(this,this.update);
      this._detector.show();
   }
   function activateDetector(activate)
   {
      this._detector.activate(activate);
   }
   function release()
   {
      this.MIN_DISTANCE = 50;
      this._characterManager.applyToAll("show");
      this._characterManager.setElementsPropertyValue("state","flee");
      this.contained = false;
   }
   function updateMeter(distance)
   {
      if(distance < this.MAX_DISTANCE)
      {
         this._detector.total = 1 - distance / this.MAX_DISTANCE;
      }
      else
      {
         this._detector.total = 0;
      }
   }
   function update()
   {
      var _loc5_ = this._characterManager.getCharacters();
      var _loc2_;
      var _loc4_ = 100000;
      var _loc3_;
      for(var _loc6_ in _loc5_)
      {
         _loc2_ = _loc5_[_loc6_];
         _loc3_ = utils.SceneUtils.getDistanceBetweenClips(this._char,_loc2_.clip);
         if(_loc3_ < _loc4_)
         {
            _loc4_ = _loc3_;
         }
         if(!this._stateWait && !this.contained && this.active)
         {
            if(_loc2_.state == "init")
            {
               if(_loc3_ < this.GHOST_VISION_DISTANCE && !this.finale)
               {
                  this._stateWait = true;
                  this.ghostSeen(_loc2_);
               }
            }
            else if(_loc2_.state == "flee")
            {
               if(_loc3_ < this.MIN_DISTANCE && this._char.avatar.itemFrame == "Gpromo_net")
               {
                  this._stateWait = true;
                  this.ghostCaught(_loc2_);
               }
            }
         }
         _loc2_.update();
      }
      this.updateMeter(_loc4_);
   }
   function ghostSeen(ghost)
   {
      this._base.manualSay(ghost.clip,"Aha!  I see\nyou, mortal!");
      ghost.halt();
      _global.setTimeout(Delegate.create(this,this.moveGhostToNextState,ghost),3000);
      _global.setTimeout(Delegate.create(this,this.restorePlayerControl,ghost),4000);
      this._base.takeClick._visible = true;
      this._scene.panChar = ghost.clip;
   }
   function ghostCaught(ghost)
   {
      var _loc3_;
      if(this.finale)
      {
         ghost.target = this._char;
         this.moveGhostToNextState(ghost);
      }
      else
      {
         _loc3_ = ["Noo!!","I\'m not the one you should be after!","No, I\'m innocent!","You\'ll live to regret this!","Things are not as they seem, mortal!"];
         ghost.clip.sayFunction = Delegate.create(this,this.doneTalking,ghost);
         this._base.manualSay(ghost.clip,utils.Utils.addLineBreaks(utils.Utils.pickRandomElement(_loc3_)));
         ghost.halt();
         this._base.takeClick._visible = true;
         this._scene.panChar = ghost.clip;
         if(this._base.island != undefined)
         {
            this._base.char.avatar.completeEvent("Ghost_caughtGhost_" + this._base.island,"Ghost");
            this._base.trackCampaign(this._campaign,"CaughtGhost",this._base.island);
         }
      }
   }
   function doneTalking(ghost)
   {
      ghost.target = this._char;
      this.moveGhostToNextState(ghost);
      _global.setTimeout(Delegate.create(this,this.restorePlayerControl),1200);
   }
   function moveGhostToNextState(ghost)
   {
      ghost.nextState();
      this._stateWait = false;
   }
   function restorePlayerControl()
   {
      this._base.takeClick._visible = false;
      this._scene.panChar = this._char;
   }
   function loaded()
   {
      this.dispatchEvent({type:"Loaded"});
      var _loc2_;
      if(this.contained)
      {
         _loc2_ = this._characterManager.getCharacters();
         for(var _loc3_ in _loc2_)
         {
            Ghost(_loc2_[_loc3_]).hide();
         }
      }
   }
   function ghostHidden(event)
   {
      var _loc2_ = this._characterManager.getCharacter(event.id);
      this._eventManager.remove(_loc2_,_loc2_.clip._name,"Hidden");
      this._characterManager.remove(_loc2_);
      var _loc3_ = this._characterManager.getCharacters();
      if(_loc3_.length == 0)
      {
         this.activateDetector(false);
         this.dispatchEvent({type:"AllGhostsCaught"});
      }
      if(!this.finale)
      {
         this._base.manualSay(this._base.char,utils.Utils.pickRandomElement(["Gotcha!","All too easy!","I think I\'m getting\nthe hang of this.","I\'ll be a professional\nghost hunter in no time!","It\'s all in the reflexes"]));
      }
   }
}
