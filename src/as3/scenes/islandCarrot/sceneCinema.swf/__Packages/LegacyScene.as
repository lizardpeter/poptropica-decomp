class LegacyScene extends Scene
{
   function LegacyScene(container, base) /*: 5 4 3 */
   {
      super(container, base);
      this._lso = SharedObject.getLocal("Char", "/");
      this._eventManager = new EventManager();
      this.create();
   }
   function destroy()
   {
      this._eventManager.destroy();
      this._eventManager = null;
      this._sceneContainer.initChars = null;
      this._sceneContainer.init = null;
      this._sceneContainer.init2 = null;
      this._sceneContainer.pauseGame = null;
      this._sceneContainer.unPauseGame = null;
      this._characterManager.destroy();
      this._characterManager = null;
      super.destroy();
   }
   function create()
   {
      if(this._container.scene != undefined)
      {
         this._sceneContainer = this._container.scene;
      }
      else
      {
         this._sceneContainer = this._container.createEmptyMovieClip("scene", this._container.getNextHighestDepth());
      }
      this._characterManager = new entity.character.CharacterManager(this._sceneContainer, super.__get__base());
      this._eventManager.add(this._characterManager, "characterManager", "Loaded", Delegate.create(this, this.initChars));
      this._timer = new FrameTimer(this._sceneContainer);
      this._sceneContainer.initChars = Delegate.create(this, this.initChars);
      this._sceneContainer.init = Delegate.create(this, this.init);
      this._sceneContainer.init2 = Delegate.create(this, this.init2);
      this._sceneContainer.pauseGame = Delegate.create(this, this.pauseGame);
      this._sceneContainer.unPauseGame = Delegate.create(this, this.unPauseGame);
   }
   function manualSay(clip, text, scale)
   {
      if(scale != undefined)
      {
         clip.charScale = scale;
      }
      super.__get__base().coordinate(clip);
      super.__get__base().manualSay(clip, text);
   }
   function popup(path, showBack, btnCloseOnTop, hideBtnClose) /*: 6 5 3 4 2 */
   {
      super.__get__base().popup(path, showBack, btnCloseOnTop, hideBtnClose);
   }
   function track(campaign, event, choice, subChoice)
   {
      this._base.trackCampaign(campaign, event, choice, subChoice);
   }
   function set blockInput(block)
   {
      this._base.takeClick._visible = block;
      if(block)
      {
         this._base.camera.scene.char.mouseFollow = false;
      }
   }
   function initChars()
   {
   }
   function init()
   {
   }
   function init2()
   {
   }
   function pauseGame()
   {
      this.__set__pausedGame(true);
   }
   function unPauseGame()
   {
      this.__set__pausedGame(false);
   }
   function getItems(items, island)
   {
      var _loc7_ = 2975;
      var _loc5_ = 1000;
      for(var _loc3_ = 0; _loc3_ < items.length; _loc3_++)
      {
         if(!utils.Utils.isNull(items[_loc3_]))
         {
            if(!this.__get__avatar().checkItem(items[_loc3_], island))
            {
               this.__set__blockInput(true);
               _global.setTimeout(Delegate.create(this, this.getItem, items[_loc3_], island), _loc5_);
               _loc5_ += _loc7_;
            }
         }
      }
   }
   function getItem(cardNum, island)
   {
      this.__set__blockInput(false);
      super.__get__base().pickedItem = cardNum;
      this.__get__avatar().getItem(cardNum, island);
      this.popup("getcard.swf");
   }
   function fnGetCampaignItem(campaignName, cardNum, cardName) /*: 6 5 3 4 */
   {
      if(!this.__get__avatar().checkItem(cardNum))
      {
         super.__get__base().takeClick._visible = false;
         super.__get__base().pickedItem = cardNum;
         this.__get__avatar().getItemForIslands(cardNum);
         this.popup("getcard.swf");
         this._base.trackCampaign(campaignName, "ObjectCollected", cardName);
      }
   }
   function gotoMap()
   {
      this.popup("travelmap.swf");
   }
   function get baseGround()
   {
      return this._sceneContainer.baseGround;
   }
   function set baseGround(baseGround)
   {
      this._sceneContainer.baseGround = baseGround;
   }
   function get gravity()
   {
      return this._sceneContainer.gravity;
   }
   function set gravity(gravity)
   {
      this._sceneContainer.gravity = gravity;
   }
   function get leftLimit()
   {
      return this._sceneContainer.leftLimit;
   }
   function set leftLimit(leftLimit)
   {
      this._sceneContainer.leftLimit = leftLimit;
   }
   function get rightLimit()
   {
      return this._sceneContainer.rightLimit;
   }
   function set rightLimit(rightLimit)
   {
      this._sceneContainer.rightLimit = rightLimit;
   }
   function get upLimit()
   {
      return this._sceneContainer.upLimit;
   }
   function set upLimit(upLimit)
   {
      this._sceneContainer.upLimit = upLimit;
   }
   function get downLimit()
   {
      return this._sceneContainer.downLimit;
   }
   function set downLimit(downLimit)
   {
      this._sceneContainer.downLimit = downLimit;
   }
   function get roomName()
   {
      return this._sceneContainer.roomName;
   }
   function set roomName(roomName)
   {
      this._sceneContainer.roomName = roomName;
   }
   function get roomNo()
   {
      return this._sceneContainer.roomNo;
   }
   function set roomNo(roomNo)
   {
      this._sceneContainer.roomNo = roomNo;
   }
   function get pausedGame()
   {
      return this._sceneContainer.pausedGame;
   }
   function set pausedGame(paused)
   {
      this._sceneContainer.pausedGame = paused;
   }
   function get pointer()
   {
      return this._base.pointer;
   }
   function get char()
   {
      return this._base.camera.scene.char;
   }
   function get avatar()
   {
      return this._base.camera.scene.char.avatar;
   }
   function get navBar()
   {
      return this._base.navBar;
   }
   function get lso()
   {
      return this._lso;
   }
   function get eventManager()
   {
      return this._eventManager;
   }
   function get timer()
   {
      return this._timer;
   }
   function get characterManager()
   {
      return this._characterManager;
   }
   function set cameraTarget(target)
   {
      if(target.clip != undefined)
      {
         super.__get__sceneContainer().panChar = target.clip;
      }
      else
      {
         super.__get__sceneContainer().panChar = target;
      }
   }
}
