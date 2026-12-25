class game.SceneManager
{
   var _totalSeats = 0;
   var _seatWidth = 100;
   var SOAP_BUBBLE_ASSET = "soapBubble";
   var FIRST_SEAT_X = 830;
   var SEAT_PADDING = 70;
   var INIT_SEATS = 1;
   var SEAT_Y = 475;
   var COUNTER_Y = 425;
   var MAX_SEATS = 5;
   function SceneManager(container, base)
   {
      this._container = container;
      this._base = base;
      this._locations = new Array();
      this._seats = new GroupManager();
      this.createBubbles(container);
      this.hidePortraits();
      mx.events.EventDispatcher.initialize(this);
   }
   function addUniqueLocation(location)
   {
      this._locations[location.__get__type()] = location;
      if(<game.scene.location.InputLocation>(location).__get__superType() == game.scene.location.LocationType.INPUT_LOCATION)
      {
         <game.scene.location.InputLocation>(location).addEventListener("RollOver", Delegate.create(this, this.locationRollOver));
         <game.scene.location.InputLocation>(location).addEventListener("Press", Delegate.create(this, this.locationPress));
         <game.scene.location.InputLocation>(location).addEventListener("Release", Delegate.create(this, this.locationRelease));
         <game.scene.location.InputLocation>(location).addEventListener("Ready", Delegate.create(this, this.locationReady));
         <game.scene.location.InputLocation>(location).createActivationBar(location.__get__x(), location.__get__y() - 100);
         if(location.__get__type() == game.scene.location.LocationType.BEER_TAP || location.__get__type() == game.scene.location.LocationType.SODA_MACHINE)
         {
            this._container["animation_" + <game.scene.location.InputLocation>(location).__get__orderType()].stop();
            location.__set__animationClip(this._container["animation_" + <game.scene.location.InputLocation>(location).__get__orderType()]);
         }
      }
   }
   function showVipPortrait(type) /*: 5 4 */
   {
      if(this._container["portrait" + type]._alpha != 100)
      {
         caurina.transitions.Tweener.addTween(this._container["portrait" + type], {_alpha: 100, time: 0.5});
      }
   }
   function createBubbles(container)
   {
      this._soapBubbles = new fx.Bubbles();
      this._soapBubbles.__set__asset(this.SOAP_BUBBLE_ASSET);
      var _loc3_ = this._soapBubbles.add(container.bubbleContainer2);
      _loc3_.setRate(0.5);
      _loc3_.setLifeSpan(1.4);
      var _loc2_ = this._soapBubbles.add(container.bubbleContainer3);
      _loc2_.setRate(0.75);
      _loc2_.setLifeSpan(2);
      container.bubbleContainer3.onEnterFrame = Delegate.create(this, this.updateBubbles);
   }
   function hidePortraits()
   {
      for(var _loc2_ in game.character.VipType)
      {
         this._container["portrait" + game.character.VipType[_loc2_]]._alpha = 0;
      }
   }
   function updateBubbles()
   {
      this._soapBubbles.update();
   }
   function locationRollOver(event)
   {
      this._base.pointer.gotoAndStop("exit3D");
      this._base.pointer.labelFld.text = String(event.label).toUpperCase();
   }
   function locationPress(event) /*: 7 2 */
   {
      this.dispatchEvent({type: "InputLocationInteraction", locationType: event.locationType, orderType: event.orderType, x: <game.scene.location.Location>(this._locations[event.locationType]).__get__x()});
   }
   function engageInputLocation(type)
   {
      <game.scene.location.InputLocation>(this._locations[type]).begin();
   }
   function locationRelease(event)
   {
      <game.scene.location.InputLocation>(this._locations[event.locationType]).end();
   }
   function resetLocations()
   {
      for(var _loc2_ in this._locations)
      {
         <game.scene.location.InputLocation>(this._locations[_loc2_]).reset();
      }
   }
   function locationReady(event) /*: 6 2 */
   {
      this.dispatchEvent({type: "InputLocationReady", locationType: event.locationType, orderType: event.orderType});
   }
   function addSeat(seat)
   {
      seat.__set__id(this._seats.addElement(seat));
   }
   function getRandomSeat()
   {
      var _loc2_ = this._seats.getElementsWithPropertyValue(0, "occupied", false);
      if(_loc2_.length > 0)
      {
         _loc3_ = utils.Utils.pickRandomElement(_loc2_);
         _loc3_.__set__occupied(true);
         return _loc3_;
      }
      else
      {
         return null;
      }
   }
   function openSeat(id)
   {
      var _loc2_ = this._seats.getElementByID(id, 0);
      _loc2_.__set__occupied(false);
   }
   function cleanSeat(id)
   {
      var _loc2_ = this._seats.getElementByID(id, 0);
      _loc2_.__get__dirtyClip().onRollOver = null;
      _loc2_.__get__dirtyClip().onPress = null;
      _loc2_.__get__dirtyClip().removeMovieClip();
      _loc2_.__set__dirtyClip(null);
      this.openSeat(id);
   }
   function dirtySeat(id) /*: 8 5 */
   {
      var _loc2_ = this._seats.getElementByID(id, 0);
      var _loc4_ = this._orderContainer.getNextHighestDepth();
      var _loc3_ = this._orderContainer.attachMovie(game.character.OrderType.DIRTY, game.character.OrderType.DIRTY + _loc4_, _loc4_, {_x: _loc2_.__get__x(), _y: this.COUNTER_Y});
      _loc2_.__get__orderClip().removeMovieClip();
      _loc2_.__set__orderClip(null);
      _loc2_.__set__dirtyClip(_loc3_);
      _loc3_.onRollOver = Delegate.create(this, this.dirtySeatRollOver, id);
      _loc3_.onPress = Delegate.create(this, this.dirtySeatPress, id);
   }
   function serveSeat(id, orderType) /*: 9 8 7 */
   {
      var _loc2_ = this._seats.getElementByID(id, 0);
      var _loc3_ = this._orderContainer.getNextHighestDepth();
      var _loc4_ = this._orderContainer.attachMovie(orderType, orderType + _loc3_, _loc3_, {_x: _loc2_.__get__x(), _y: this.COUNTER_Y});
      _loc2_.__get__orderClip().removeMovieClip();
      _loc2_.__set__orderClip(_loc4_);
   }
   function restart(shift)
   {
      this.resetLocations();
      this._seats.applyToAll("destroy");
      this._seats.deleteAllElements();
      this.start(shift);
   }
   function start(shift)
   {
      if(this.INIT_SEATS + shift <= this.MAX_SEATS)
      {
         this._totalSeats = this.INIT_SEATS + shift;
      }
      else
      {
         this._totalSeats = this.MAX_SEATS;
      }
      this._counterContainer.counter._width = this._totalSeats * this._seatWidth + this.SEAT_PADDING;
      if(this._activeUpgrades[game.UpgradeType.DRINK])
      {
         <game.scene.location.InputLocation>(this._locations[game.scene.location.LocationType.COFFEE_MAKER]).__set__activationTime(30);
         <game.scene.location.InputLocation>(this._locations[game.scene.location.LocationType.SODA_MACHINE]).__set__activationTime(30);
         <game.scene.location.InputLocation>(this._locations[game.scene.location.LocationType.BEER_TAP]).__set__activationTime(30);
      }
      else
      {
         <game.scene.location.InputLocation>(this._locations[game.scene.location.LocationType.COFFEE_MAKER]).__set__activationTime(100);
         <game.scene.location.InputLocation>(this._locations[game.scene.location.LocationType.SODA_MACHINE]).__set__activationTime(100);
         <game.scene.location.InputLocation>(this._locations[game.scene.location.LocationType.BEER_TAP]).__set__activationTime(100);
      }
      if(this._activeUpgrades[game.UpgradeType.BUSBOY])
      {
         <game.scene.location.InputLocation>(this._locations[game.scene.location.LocationType.DISHWASHER]).__set__activationTime(0);
      }
      else
      {
         <game.scene.location.InputLocation>(this._locations[game.scene.location.LocationType.DISHWASHER]).__set__activationTime(100);
      }
      this.createSeats();
   }
   function createSeats()
   {
      var _loc3_ = undefined;
      var _loc4_ = this.FIRST_SEAT_X + this.SEAT_PADDING;
      for(var _loc2_ = 0; _loc2_ < this._totalSeats; _loc2_++)
      {
         _loc3_ = new game.scene.location.Seat(_loc4_ + this._seatWidth * _loc2_, this.SEAT_Y);
         this.addSeat(_loc3_);
      }
   }
   function dirtySeatPress(id) /*: 4 2 */
   {
      this.dispatchEvent({type: "DirtySeatInteraction", id: id});
   }
   function dirtySeatRollOver(id)
   {
      this._base.pointer.gotoAndStop("exit3D");
      this._base.pointer.labelFld.text = "PICK UP";
   }
   function get totalDirtySeats()
   {
      var _loc2_ = this._seats.getElementsWithPropertyValue(0, "dirtyClip", null);
      return this._totalSeats - _loc2_.length;
   }
   function set counterContainer(clip)
   {
      this._counterContainer = clip;
   }
   function set orderContainer(clip)
   {
      this._orderContainer = clip;
   }
   function set activeUpgrades(activeUpgrades)
   {
      this._activeUpgrades = activeUpgrades;
   }
}
