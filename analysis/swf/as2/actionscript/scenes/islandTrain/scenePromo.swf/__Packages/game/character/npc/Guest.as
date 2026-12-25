class game.character.npc.Guest extends game.character.npc.Npc
{
   var _bubble;
   var _chewTimer;
   var _currentOrder;
   var _eatTimer;
   var _eatingStates;
   var _id;
   var _looks;
   var _queuePosition;
   var _seat;
   var _seatedStateCycleTimer;
   var _standingY;
   var _state;
   var clip;
   var dispatchEvent;
   var _totalSeatCycles = 0;
   var MIN_EAT_TIME = 4000;
   var MAX_EAT_TIME = 7000;
   var MIN_SEAT_CYCLE_TIME = 2500;
   var MAX_SEAT_CYCLE_TIME = 5000;
   var MAX_SEAT_CYCLES = 4;
   var MIN_SEAT_CYCLES = 2;
   var INIT_MOUTH_FRAME = 0;
   var CHEW_FRAME = "pGum1";
   function Guest(clip)
   {
      super(clip);
      super.type = game.character.CharacterType.GUEST;
      delete clip.onPress;
      delete clip.onRelease;
      delete clip.onRollOver;
      this.createEatingStates();
      this._looks = new Array();
      this._looks.push([0,"undefined",16703704,15127808,"open","skullNavigator",0,0,"MTtownie01","MTtownie01","MTtownie01",1,0,1,1]);
      this._looks.push([1,"undefined",13806194,2497557,"squint","teethGrin2",0,"MTtownie02","MTtownie02","MTtownie02","MTtownie02",1,"briefcase01",1,1]);
      this._looks.push([0,"undefined",16441545,7489066,"squint","skullChinaMerch",0,0,"Mttownie03","MTtownie03","MTtownie03",1,0,1,1]);
      this._looks.push([1,"undefined",13806194,196852667,"squint","magician","beardHippie","Rich01","Mtrich01","Mtrich01","MTrich01",1,"caneDiamond","Mtrich01",1]);
      this._looks.push([0,"undefined",16703704,6695936,"squint","MTrich02",0,1,"Rich02","MTrich02","Mtrich02",1,0,"MTrich02",1]);
      this._looks.push([0,"undefined",16703704,5257770,"squint","MTrich03",0,"MTrich03","Rich02","Mtrich03","MTrich03",1,0,1,1]);
      this._looks.push([1,"undefined",16703704,4470824,"squint","skiMask","wwBanker","franklin","wwBanker","wwBanker","wwBanker",1,1,1,1]);
      super.look = utils.Utils.pickRandomElement(this._looks);
   }
   function destroy()
   {
      _global.clearTimeout(this._seatedStateCycleTimer);
      _global.clearTimeout(this._eatTimer);
      _global.clearTimeout(this._chewTimer);
      this._bubble.destroy();
      this._bubble = null;
      super.destroy();
      this._seat = null;
      this._eatingStates = null;
   }
   function showBubble(icon)
   {
      this._bubble.show(icon);
   }
   function set state(state)
   {
      if(state != this._state)
      {
         this._state = state;
         switch(state)
         {
            case game.character.GuestState.READY_TO_SIT:
               this.showBubble("wait");
               break;
            case game.character.GuestState.READING_MENU:
               this.showBubble("menu");
               break;
            case game.character.GuestState.READY_TO_ORDER:
               this.dispatchEvent({type:"ReadyToOrder",id:this._id,orderType:this._currentOrder});
               this.showBubble(this._currentOrder);
               break;
            case game.character.GuestState.EATING:
               this._eatTimer = _global.setTimeout(Delegate.create(this,this.finishOrder),utils.Utils.getRandomNumber(this.MIN_EAT_TIME,this.MAX_EAT_TIME));
               this._bubble.hide();
               this.chew();
               break;
            case game.character.GuestState.READY_TO_LEAVE:
               super.y = this._standingY;
               this._bubble.hide();
               this.resetMouth();
               this.dispatchEvent({type:"ReadyToLeave",id:this._id,seatID:this._seat.id});
         }
      }
   }
   function chew()
   {
      if(this._state == game.character.GuestState.EATING)
      {
         this.clip.avatar.head.mouth.gotoAndStop(this.CHEW_FRAME);
         this._chewTimer = _global.setTimeout(Delegate.create(this,this.chew),utils.Utils.getRandomNumber(500,2200));
      }
   }
   function resetMouth()
   {
      this.clip.avatar.head.mouth.gotoAndStop(this.INIT_MOUTH_FRAME);
   }
   function reachedFinalPoint()
   {
      super.reachedFinalPoint();
   }
   function finishOrder()
   {
      this._totalSeatCycles++;
      if(this._totalSeatCycles < this.MAX_SEAT_CYCLES && (utils.Utils.pickRandomNumber([0,1,2]) != 1 || this._totalSeatCycles < this.MIN_SEAT_CYCLES))
      {
         this.state = game.character.GuestState.READING_MENU;
      }
      else
      {
         this.state = game.character.GuestState.READY_TO_LEAVE;
      }
   }
   function createEatingStates()
   {
      this._eatingStates = new Array();
      var _loc3_ = utils.Utils.pickRandomElement(game.character.OrderType.drinkTypes);
      var _loc2_ = 0;
      while(_loc2_ < this.MAX_SEAT_CYCLES)
      {
         if(_loc2_ % 2 == 0)
         {
            this._eatingStates.push(_loc3_);
         }
         else if(_loc2_ == this.MAX_SEAT_CYCLES - 1)
         {
            this._eatingStates.push(game.character.OrderType.DESSERT);
         }
         else
         {
            this._eatingStates.push(utils.Utils.pickRandomElement([game.character.OrderType.BURGER,game.character.OrderType.CHICKEN]));
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function reachedPoint()
   {
      super.reachedPoint();
      var _loc0_;
      if((_loc0_ = this._state) === game.character.GuestState.TAKING_SEAT)
      {
         this.state = game.character.GuestState.READING_MENU;
         this._standingY = super.y;
         super.y = this._seat.y;
         this.cycleSeatedState(true);
      }
   }
   function rollOverEvent(event)
   {
      if(this._state == game.character.GuestState.READY_TO_SIT || this._state == game.character.GuestState.READY_TO_ORDER)
      {
         this.dispatchEvent({type:"RollOver",id:this._id});
      }
   }
   function clickEvent(event)
   {
      switch(this._state)
      {
         case game.character.GuestState.READY_TO_SIT:
            this.dispatchEvent({type:"ReadyToSit",id:this._id});
            break;
         case game.character.GuestState.READY_TO_ORDER:
            this.dispatchEvent({type:"CheckForOrder",order:this._currentOrder,id:this._id});
         default:
            return;
      }
   }
   function setup()
   {
      super.setup();
      this.INIT_MOUTH_FRAME = this.clip.avatar.head.mouth._currentframe;
      this._bubble = new game.character.Bubble(this.clip,this.clip._parent);
      this._bubble.addEventListener("RollOver",Delegate.create(this,this.rollOverEvent));
      this._bubble.addEventListener("Click",Delegate.create(this,this.clickEvent));
   }
   function cycleSeatedState(init)
   {
      if(this._state == game.character.GuestState.READING_MENU && !init)
      {
         this._currentOrder = this._eatingStates[this._totalSeatCycles];
         this.state = game.character.GuestState.READY_TO_ORDER;
      }
      this._seatedStateCycleTimer = _global.setTimeout(Delegate.create(this,this.cycleSeatedState),utils.Utils.getRandomNumber(this.MIN_SEAT_CYCLE_TIME,this.MAX_SEAT_CYCLE_TIME));
   }
   function takeSeat(seat)
   {
      this._seat = seat;
      this._bubble.hide();
      this.state = game.character.GuestState.TAKING_SEAT;
      super.moveToPoint(new flash.geom.Point(seat.x,super.y));
   }
   function leave(exitX)
   {
      this.state = game.character.GuestState.BUSY;
      super.moveToPoint(new flash.geom.Point(exitX,super.y));
   }
   function get seat()
   {
      return this._seat;
   }
   function get state()
   {
      return this._state;
   }
   function get queuePosition()
   {
      return this._queuePosition;
   }
   function set queuePosition(position)
   {
      this._queuePosition = position;
   }
}
