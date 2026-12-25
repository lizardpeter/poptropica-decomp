class character.Audience
{
   var _base;
   var _characters;
   var _container;
   var _eventManager;
   var dispatchEvent;
   var _charactersLoaded = 0;
   var _maxDepth = 0;
   var _animationWait = 20;
   var SEAT_BACK_ASSET = "seatBack";
   var SEAT_FRONT_ASSET = "seatFront";
   var HUMAN_ASSET_PREFIX = "human";
   var ROBOT_ASSET_PREFIX = "robot";
   var SPECTATOR_TYPES = 5;
   var LEFT_SECTION_X = -330;
   var RIGHT_SECTION_X = 1077;
   var ROW_OFFSET_X = 45;
   var ROW_OFFSET_Y = 93;
   var ROWS_PER_SECTION = 6;
   var SPECTATORS_PER_ROW = 5;
   var SPECTATOR_SPACE = 100;
   var SECTION_Y = 453;
   function Audience(container, base)
   {
      this._container = container;
      this._base = base;
      this._characters = new GroupManager();
      this._eventManager = new EventManager();
      mx.events.EventDispatcher.initialize(this);
      this.createSection(this.LEFT_SECTION_X,this.SECTION_Y);
      this.createSection(this.RIGHT_SECTION_X,this.SECTION_Y,true);
   }
   function destroy()
   {
      this._eventManager.destroy();
      this._eventManager = null;
      this._characters = null;
      this._base = null;
      this._characters.applyToAll("destroy");
      this._characters.deleteAllElements();
      this._characters = null;
   }
   function create(container, x, y, tint, rowNumber, isRobot)
   {
      var _loc3_ = utils.Utils.getRandomNumber(1,this.SPECTATOR_TYPES + 1,Math.floor);
      var _loc4_ = this.HUMAN_ASSET_PREFIX + _loc3_;
      if(isRobot)
      {
         _loc4_ = this.ROBOT_ASSET_PREFIX + _loc3_;
      }
      var _loc2_ = new character.Spectator(container,x,y,_loc4_,tint,rowNumber,isRobot);
      this.add(_loc2_);
      return _loc2_;
   }
   function update()
   {
      if(this._animationWait <= 0)
      {
         this.animateSpectators();
         this._animationWait = 20;
      }
      else
      {
         this._animationWait = this._animationWait - 1;
      }
   }
   function add(character)
   {
      if(character.clip.getDepth() > this._maxDepth)
      {
         this._maxDepth = character.clip.getDepth();
      }
      character.id = this._characters.addElement(character);
   }
   function remove(character)
   {
      this._eventManager.removeAll(character,character.clip);
      character.destroy();
      this._characters.removeElement(character.id);
   }
   function removeAll()
   {
      var _loc3_ = this._characters.getAllElements();
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         this.remove(_loc3_[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
      this._characters.deleteAllElements();
   }
   function load()
   {
      this._charactersLoaded = 0;
      this._characters.applyToAll("load");
   }
   function setEmotion(emotion, robot)
   {
      var _loc2_ = this._characters.getGroupWithPropertyValue(0,"robot",robot);
      _loc2_.setElementsPropertyValue(0,"emotion",emotion);
   }
   function animateSpectators()
   {
      var _loc3_ = this._characters.getAllElements();
      var _loc2_;
      for(var _loc4_ in _loc3_)
      {
         _loc2_ = _loc3_[_loc4_];
         if(utils.Rnd.bool(_loc2_.row / 10))
         {
            _loc2_.animate(character.Spectator.IDLE);
         }
      }
   }
   function createSection(x, y, flip)
   {
      var _loc3_ = x;
      var _loc4_ = y;
      var _loc2_ = 0;
      while(_loc2_ <= this.ROWS_PER_SECTION)
      {
         this.createRow(_loc3_,_loc4_,flip,_loc2_);
         if(flip)
         {
            _loc3_ -= this.ROW_OFFSET_X;
         }
         else
         {
            _loc3_ += this.ROW_OFFSET_X;
         }
         _loc4_ += this.ROW_OFFSET_Y;
         _loc2_ = _loc2_ + 1;
      }
   }
   function createRow(x, y, isRobot, rowNumber)
   {
      var _loc12_ = this._container.getNextHighestDepth();
      var _loc6_ = this._container.createEmptyMovieClip("row" + _loc12_,_loc12_);
      var _loc5_ = x;
      var _loc8_ = y;
      var _loc3_ = 17;
      var _loc2_ = 10;
      var _loc10_ = _loc6_.attachMovie(this.SEAT_BACK_ASSET,this.SEAT_BACK_ASSET,_loc6_.getNextHighestDepth(),{_x:x,_y:y});
      if(isRobot)
      {
         _loc10_._xscale = -100;
         _loc10_._x += _loc10_._width;
      }
      _loc5_ += 25;
      _loc8_ += _loc10_._height - 40;
      if(isRobot)
      {
         _loc5_ += 75;
      }
      var _loc4_ = 0;
      while(_loc4_ <= this.SPECTATORS_PER_ROW)
      {
         this.create(_loc6_,_loc5_ + utils.Utils.getRandomNumber(- _loc3_,_loc3_),_loc8_ + utils.Utils.getRandomNumber(- _loc2_,_loc2_) - 50,true,rowNumber,isRobot);
         this.create(_loc6_,_loc5_ + utils.Utils.getRandomNumber(- _loc3_,_loc3_),_loc8_ + utils.Utils.getRandomNumber(- _loc2_,_loc2_),false,rowNumber,isRobot);
         _loc5_ += this.SPECTATOR_SPACE;
         _loc4_ = _loc4_ + 1;
      }
      var _loc11_ = _loc6_.attachMovie(this.SEAT_FRONT_ASSET,this.SEAT_FRONT_ASSET,_loc6_.getNextHighestDepth(),{_x:x,_y:y});
      if(isRobot)
      {
         _loc11_._xscale = -100;
         _loc11_._x += _loc11_._width;
      }
      utils.ImageUtils.convertToBitmap(_loc10_);
      utils.ImageUtils.convertToBitmap(_loc11_);
   }
   function characterLoaded(event)
   {
      var _loc2_ = this._characters.getElementByID(event.id,0);
      this._eventManager.remove(_loc2_,_loc2_.clip,"Loaded");
      this._charactersLoaded = this._charactersLoaded + 1;
      if(this._charactersLoaded == this._characters.getTotalGroupElements(0))
      {
         this.dispatchEvent({type:"Loaded"});
      }
   }
   function removeCharacterById(id)
   {
      this.remove(this._characters.getElementByID(id,0));
   }
   function get maxDepth()
   {
      return this._maxDepth;
   }
}
