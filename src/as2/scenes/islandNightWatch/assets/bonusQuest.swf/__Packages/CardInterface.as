class CardInterface extends MovieClip
{
   function CardInterface()
   {
      super();
   }
   function init()
   {
      this.cardIds = [];
      this.rollOverFunc = mx.utils.Delegate.create(this, this.cardRollOver);
      this.rollOutFunc = mx.utils.Delegate.create(this, this.cardRollOut);
      this.doEnable();
      this.scene = _root.camera.scene;
      this.char = this.scene.char;
      this.scene.sharedContent.getBonusInterface = mx.utils.Delegate.create(this, this.getSelf);
      this.initCardData();
      this.scene.onBonusQuestLoaded(this);
   }
   function initCardData()
   {
      this.cardIds = [];
      for(var _loc2_ = 1; _loc2_ <= 9; _loc2_++)
      {
         if(this.char.avatar.checkEvent("nightwatch_bonusCard" + _loc2_) == true)
         {
            this.cardIds.push(_loc2_);
         }
      }
      this.cardDisplay = new CardDisplay(this, this.cardIds, this.cardClick);
      this.cardDisplay.onCardAdded = mx.utils.Delegate.create(this, this.collectDone);
   }
   function collectCard(id, card)
   {
      card._visible = false;
      if(this.addCard(id) == false)
      {
         return;
      }
      _root.takeClick._visible = true;
      this.doDisable();
      this.cardDisplay.collectCard(id, card);
   }
   function collectDone()
   {
      _root.takeClick._visible = false;
      this.doEnable();
      this.scene.onBonusCardCollected();
   }
   function addCard(id)
   {
      for(var _loc2_ = this.cardIds.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(this.cardIds[_loc2_] == id)
         {
            return false;
         }
      }
      this.cardIds.push(id);
      this.char.avatar.completeEvent("nightwatch_bonusCard" + id);
      return true;
   }
   function hasCard(id)
   {
      for(var _loc2_ = this.cardIds.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(this.cardIds[_loc2_] == id)
         {
            return true;
         }
      }
      return false;
   }
   function getNumCards()
   {
      return this.cardIds.length;
   }
   function doHide()
   {
      this._visible = false;
   }
   function doShow()
   {
      this._visible = true;
   }
   function cardRollOver()
   {
      _root.useArrow();
      this.cardDisplay.doOpen();
   }
   function cardRollOut()
   {
      this.cardDisplay.doClose();
   }
   function doEnable()
   {
      this.cardClick.onRollOver = this.rollOverFunc;
      this.cardClick.onRollOut = this.rollOutFunc;
   }
   function doDisable()
   {
      delete this.cardClick.onRollOver;
      delete this.cardClick.onRollOut;
   }
   function getSelf()
   {
      return this;
   }
}
