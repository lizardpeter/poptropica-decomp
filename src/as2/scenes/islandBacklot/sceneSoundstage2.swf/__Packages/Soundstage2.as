class Soundstage2 extends BacklotScene
{
   var _waterFlow = 0;
   var _dropNum = 0;
   var _hairDrierOn = false;
   var _startedActing = false;
   var _finishedActing = false;
   var _pausedActing = false;
   var _take = 0;
   function Soundstage2(container, base) /*: 4 3 2 */
   {
      super(container, base);
   }
   function destroy()
   {
      super.destroy();
   }
   function create()
   {
      super.create();
      var _loc3_ = super.__get__sceneContainer().panBoundingBox;
      super.__set__baseGround(996);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("Soundstage 2");
      super.__set__roomNo(792);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToBitmap(super.__get__sceneContainer().top_mc, false);
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      this._sophia = super.__get__characterManager().addNpc(super.__get__sceneContainer().char1, new entity.character.NpcLook(1, 13806194, 4536617, 1, 272, "astroprincess", "bl_sofia", "sears1", "bl_sofia", "bl_sofia", 1, "clipboard", 1, 1), [0, 0, 0, 0]);
      this._gracie = super.__get__characterManager().addNpc(super.__get__sceneContainer().char2, new entity.character.NpcLook(1, 13806194, 16442803, "casual", 9, "mthbonsaiwoman", "oldpilot", "bl_gracie", "oldpilot", "oldpilot", 1, 1, "oldpilot", 1), [0, 0, 0, 0]);
      this._conrad = super.__get__characterManager().addNpc(super.__get__sceneContainer().char3, new entity.character.NpcLook(1, 13806194, 4536617, "casual", 66, "goat6", 1, "bartenderpub", "wlgoon", "huntergiveup", 1, 1, 1, 1), [0, 0, 0, 0]);
      this._carson = super.__get__characterManager().addNpc(super.__get__sceneContainer().char4, new entity.character.NpcLook(1, 16441545, 6710886, "squint", 69, "bl_carson", 1, "bl_carson", "bl_carson", "bl_carson", 1, 1, 1, 1), [0, 0, 0, 0]);
      super.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      super.__get__base().nextFrame();
   }
   function init()
   {
      this._lever = super.__get__sceneContainer().lever;
      this._lever.onRollOver = _root.useArrow;
      this._lever.onRelease = Delegate.create(this, this.onLeverRelease);
      this._gull1 = super.__get__sceneContainer().gull1;
      this._gull1.onRollOver = _root.useArrow;
      this._gull1.onRelease = Delegate.create(this, this.onGull1Release);
      this._gull2 = super.__get__sceneContainer().cage;
      this._gull2.onRollOver = _root.useArrow;
      this._gull2.onRelease = Delegate.create(this, this.onGull2Release);
      this._balloonCover = super.__get__sceneContainer().balloonCover;
      this._balloonCover._visible = false;
      this._balloonHit = super.__get__sceneContainer().balloonHit;
      this._balloonHit._x = this._balloonCover._x;
      this._balloonHit._y = this._balloonCover._y + 10;
      this._balloonHit.id = null;
      this._balloonHit.funcName = null;
      this._bound1 = super.__get__sceneContainer().bound1;
      this._bound2 = super.__get__sceneContainer().bound2;
      this._bound3 = super.__get__sceneContainer().bound3;
      if(this._player.__get__clip().avatar.gender == 0)
      {
         this._mirror = super.__get__sceneContainer().mirror;
         this._mirror.onRollOver = _root.useArrow;
         this._mirror.onRelease = Delegate.create(this, this.onMirrorRelease);
      }
      this._hairDrier = super.__get__sceneContainer().hairDrier;
      this._hairDrier.onRollOver = _root.useArrow;
      this._hairDrier.onRelease = Delegate.create(this, this.onHairdrierRelease);
      this._hairSpray = super.__get__sceneContainer().hairSpray;
      this._hairSpray.onRollOver = _root.useArrow;
      this._hairSpray.onRelease = Delegate.create(this, this.onHairSprayRelease);
      this._balloonSmall = super.__get__sceneContainer().balloonSmall;
      this._leverPoint = new flash.geom.Point(super.__get__sceneContainer().leverPoint._x, super.__get__sceneContainer().leverPoint._y);
      this._dressPoint = new flash.geom.Point(super.__get__sceneContainer().dressingRoom._x, super.__get__sceneContainer().dressingRoom._y);
      this._actPoint1 = new flash.geom.Point(super.__get__sceneContainer().actPoint1._x, super.__get__sceneContainer().actPoint1._y);
      this._actPoint2 = new flash.geom.Point(super.__get__sceneContainer().balloonCover._x, super.__get__sceneContainer().balloonCover._y);
      this._char2Point = new flash.geom.Point(this._gracie.__get__clip()._x, this._gracie.__get__clip()._y);
      this._conrad.__get__clip()._xscale = -100;
      this._gracie.__get__clip()._xscale = -100;
      this._sophia.__get__clip()._xscale = -100;
      if(!super.__get__avatar().checkEvent("backlot_completeSoundstage2"))
      {
         this._conrad.__get__clip()._visible = false;
         this._gracie.__get__clip()._visible = false;
         this._carson.__get__clip()._visible = false;
         if(!super.__get__avatar().checkEvent("backlot_gotPage1") || !super.__get__avatar().checkEvent("backlot_gotPage2") || !super.__get__avatar().checkEvent("backlot_gotPage3") || !super.__get__avatar().checkEvent("backlot_gotPage4"))
         {
            this._sophia.__get__clip().interaction = "phrase";
            this._sophia.__get__clip().talkyText = "Where is Goldie\nwith the script?";
            this._sophia.__get__clip().targetFunction = Delegate.create(this, this.sophiaPhrase);
         }
         else if(!super.__get__avatar().checkEvent("backlot_usedHeadshot"))
         {
            this._sophia.__get__clip().interaction = "phrase";
            this._sophia.__get__clip().talkyText = "Thank goodness,\nyou found the script!";
            this._sophia.__get__clip().targetFunction = Delegate.create(this, this.sophiaPhrase2);
         }
         else
         {
            this._sophia.__get__clip().interaction = "phrase";
            this._sophia.__get__clip().talkyText = "We need you to act\nthe role of the navigator.";
            this._sophia.__get__clip().targetFunction = Delegate.create(this, this.sophiaPhrase3);
            this._gracie.__get__clip()._visible = true;
            this._gracie.__get__clip().interaction = "phrase";
            this._gracie.__get__clip().talkyText = "So you are going to\nbe my supporting actor?";
            this._gracie.__get__clip().targetFunction = Delegate.create(this, this.graciePhrase);
            this._carson.__get__clip()._visible = true;
            this._carson.__get__clip().interaction = "phrase";
            this._carson.__get__clip().talkyText = "Sofia, I haven't\ngot all day.";
            this._carson.__get__clip().targetFunction = Delegate.create(this, this.carsonPhrase);
            this._conrad.__get__clip()._visible = true;
            this._conrad.__get__clip().onPress = Delegate.create(this, this.conradPhrase);
            this._dressingRoom = super.__get__sceneContainer().dressingRoom;
            this._dressingRoom.onRollOver = _root.exitClickRollOver;
            this._dressingRoom.angle = 360;
            this._dressingRoom.labelText = "GET DRESSED";
            this._dressingRoom.onPress = Delegate.create(this, this.useDressingRoom);
         }
      }
      else
      {
         this._sophia.__get__clip().interaction = "phrase";
         this._sophia.__get__clip().talkyText = "Nice work!";
         this._carson.__get__clip()._visible = true;
         this._carson.__get__clip().interaction = "phrase";
         this._carson.__get__clip().talkyText = "You were sublime!";
         this._gracie.__get__clip().interaction = "phrase";
         this._gracie.__get__clip().talkyText = "It's such a thrill\nto be back in\nfront of the camera!";
         this._conrad.__get__clip()._visible = true;
         this._conrad.__get__clip().onPress = Delegate.create(this, this.conradPhrase);
      }
      this._rainEmitter = super.__get__sceneContainer().rainEmitter;
      this._rainEmitter.onEnterFrame = Delegate.create(this, this.createRain);
   }
   function createRain() /*: 9 */
   {
      if(this._waterFlow > 0)
      {
         for(_loc4_ = 0; _loc4_ < this._waterFlow; _loc4_++)
         {
            this._dropNum++;
            _loc3_ = super.__get__sceneContainer().attachMovie("Droplet", "rainDrop" + this._dropNum, (this._dropNum += 20));
            _loc3_._y = this._rainEmitter._y;
            _loc3_._x = this._rainEmitter._x + random(this._rainEmitter._width);
            com.greensock.TweenLite.to(_loc3_, 1.4, {_y: 870, ease: com.greensock.easing.Linear.easeNone, onComplete: this.destroyDroplet, onCompleteParams: [super.__get__sceneContainer(), _loc3_]});
         }
      }
   }
   function destroyDroplet($scene, $droplet)
   {
      $droplet.removeMovieClip();
   }
   function changeWaterFlow()
   {
      if(this._waterFlow == 0)
      {
         this._waterFlow = 1;
         super.__get__sceneContainer().waterHose.play();
         super.__get__sceneContainer().waterBubbles.play();
         if(this._gracie.__get__clip()._visible == true)
         {
            this.gracieWet();
         }
      }
      else if(this._waterFlow == 1)
      {
         this._waterFlow = 3;
         super.__get__sceneContainer().waterHose.gotoAndPlay("faster");
         if(this._gracie.__get__clip()._visible == true)
         {
            this.gracieWet2();
         }
      }
      else
      {
         this._waterFlow = 0;
         super.__get__sceneContainer().waterHose.gotoAndStop(1);
         super.__get__sceneContainer().waterBubbles.gotoAndStop(1);
      }
   }
   function onGull1Release()
   {
      this._gull1.gotoAndPlay("gullSquawk");
   }
   function onGull2Release()
   {
      this._gull2.gull.gotoAndPlay("gullSquawk");
   }
   function onLeverRelease()
   {
      function onLeverReached()
      {
         super.eventManager.remove(this._player, "player", "ReachedPoint");
         this._lever.play();
      }
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
      this._player.moveToPoint(this._leverPoint);
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, onLeverReached));
   }
   function onMirrorRelease()
   {
      function onMirrorReached()
      {
         super.eventManager.remove(this._player, "player", "ReachedPoint");
         _root.popup("Backlot/makeupStation.swf", true, false, false);
      }
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
      this._player.moveToPoint(new flash.geom.Point(this._mirror._x, this._mirror._y));
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, onMirrorReached));
   }
   function onHairdrierRelease()
   {
      if(!this._hairDrierOn)
      {
         this._hairDrierOn = true;
         this._hairDrier.gotoAndPlay(2);
      }
      else
      {
         this._hairDrierOn = false;
         this._hairDrier.gotoAndStop(1);
      }
   }
   function onHairSprayRelease()
   {
      this._hairSpray.play();
   }
   function sophiaPhrase()
   {
      function sophiaSay1()
      {
         function sophiaSay2()
         {
            function sophiaSay3()
            {
               function sophiaSay4()
               {
                  delete this._sophia.clip.sayFunction;
                  _root.takeClick._visible = false;
               }
               if(!super.avatar.checkEvent("backlot_screenplayMissing"))
               {
                  super.avatar.completeEvent("backlot_screenplayMissing");
               }
               _root.manualSay(this._sophia.clip, "Find him and\nget that script!");
               this._sophia.clip.sayFunction = Delegate.create(this, sophiaSay4);
            }
            _root.manualSay(this._sophia.clip, "He's probably in\nhis usual spot,\nhead in the clouds.");
            this._sophia.clip.sayFunction = Delegate.create(this, sophiaSay3);
         }
         _root.manualSay(this._sophia.clip, "We told him\nit was due yesterday!");
         this._sophia.clip.sayFunction = Delegate.create(this, sophiaSay2);
      }
      super.__set__blockInput(true);
      this._sophia.__get__clip().sayFunction = Delegate.create(this, sophiaSay1);
   }
   function sophiaPhrase2()
   {
      function sophiaSay1()
      {
         function sophiaSay1b()
         {
            function sophiaSay2()
            {
               function sophiaSay3()
               {
                  if(!super.avatar.checkItem(this.headshotNum))
                  {
                     super.avatar.getItem(this.headshotNum);
                     _root.pickedItem = this.headshotNum;
                     super.popup("getcard.swf");
                  }
                  delete this._sophia.clip.sayFunction;
                  _root.takeClick._visible = false;
               }
               this.sophiaFacePlayer();
               _root.manualSay(this._sophia.clip, "We need a Lacey Williams type.\nGet us someone like her!");
               this._sophia.clip.sayFunction = Delegate.create(this, sophiaSay3);
            }
            _root.manualSay(this._sophia.clip, "But we've got another problem.\nOur lead actress never showed up.");
            this._sophia.clip.sayFunction = Delegate.create(this, sophiaSay2);
         }
         function sophiaSay2b()
         {
            function sophiaSay3b()
            {
               delete this._sophia.clip.sayFunction;
               _root.takeClick._visible = false;
            }
            _root.manualSay(this._sophia.clip, "You'll need to get the script\npages in the right order\nbefore we can get started.");
            this._sophia.clip.sayFunction = Delegate.create(this, sophiaSay3b);
         }
         if(_root.avatar.checkEvent("backlot_orderedScriptPages"))
         {
            _root.manualSay(this._sophia.clip, "...and they are in\nthe right order!");
            this._sophia.clip.sayFunction = Delegate.create(this, sophiaSay1b);
         }
         else
         {
            _root.manualSay(this._sophia.clip, "But they are not\nin the correct order.");
            this._sophia.clip.sayFunction = Delegate.create(this, sophiaSay2b);
         }
      }
      super.__set__blockInput(true);
      this._sophia.__get__clip().sayFunction = Delegate.create(this, sophiaSay1);
   }
   function sophiaPhrase3()
   {
      function sophiaSay1()
      {
         function sophiaSay2()
         {
            delete this._sophia.clip.sayFunction;
            _root.takeClick._visible = false;
         }
         _root.manualSay(this._sophia.clip, "Hurry up and get\nchanged and get on stage!");
         this._sophia.clip.sayFunction = Delegate.create(this, sophiaSay2);
      }
      super.__set__blockInput(true);
      this._sophia.__get__clip().sayFunction = Delegate.create(this, sophiaSay1);
   }
   function carsonPhrase()
   {
      function carsonSay1()
      {
         function sophiaSay1()
         {
            this.sophiaFacePlayer();
            _root.manualSay(this._sophia.clip, "You heard him!\nGet changed and\nget on stage!");
            delete this._sophia.clip.sayFunction;
            this._carson.clip._xscale = 100;
         }
         _root.manualSay(this._sophia.clip, "Right!");
         delete this._carson.clip.sayFunction;
         this._sophia.clip.sayFunction = Delegate.create(this, sophiaSay1);
      }
      this._carson.__get__clip()._xscale = -100;
      this._carson.__get__clip().sayFunction = Delegate.create(this, carsonSay1);
      this._sophia.__get__clip()._xscale = 100;
   }
   function graciePhrase()
   {
      function gracieSay1()
      {
         function gracieSay2()
         {
            function gracieSay3()
            {
               _root.takeClick._visible = false;
               this._gracie.clip._xscale = -100;
               delete this._gracie.clip.sayFunction;
            }
            this._gracie.clip._xscale = 100;
            _root.manualSay(this._gracie.clip, "Head on up to the\ndressing room up there.");
            this._gracie.clip.sayFunction = Delegate.create(this, gracieSay3);
         }
         _root.manualSay(this._gracie.clip, "You'd best get dressed\nfor this role.");
         this._gracie.clip.sayFunction = Delegate.create(this, gracieSay2);
      }
      super.__set__blockInput(true);
      this._gracie.__get__clip().sayFunction = Delegate.create(this, gracieSay1);
   }
   function gracieWet()
   {
      super.__set__cameraTarget(this._gracie);
      this._gracie.__get__clip().action("grief");
      this._conrad.__get__clip().action("laugh");
      _root.manualSay(this._gracie.__get__clip(), "Agh!\nNot yet!\nYou will ruin my make-up!");
      this._gracie.__get__clip().sayFunction = Delegate.create(this, this.resetGracie);
   }
   function gracieWet2()
   {
      super.__set__cameraTarget(this._gracie);
      this._gracie.__get__clip().action("grief");
      this._conrad.__get__clip().action("laugh");
      _root.manualSay(this._gracie.__get__clip(), "Agh!\nTurn it off!\nTurn it off!");
      this._gracie.__get__clip().sayFunction = Delegate.create(this, this.resetGracie);
   }
   function resetGracie()
   {
      super.__set__cameraTarget(this._player);
      delete this._gracie.__get__clip().sayFunction;
   }
   function conradPhrase()
   {
      _root.manualSay(this._conrad.__get__clip(), "Story of my life man...\nstory of my life.");
   }
   function sophiaFacePlayer()
   {
      if(this._sophia.__get__clip()._x < this._player.__get__clip()._x)
      {
         this._sophia.__get__clip()._xscale = -100;
      }
      else
      {
         this._sophia.__get__clip()._xscale = 100;
      }
   }
   function useDressingRoom()
   {
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
      _root.takeClick._visible = true;
      this._player.moveToPoint(this._dressPoint);
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, this.fadeOut));
   }
   function fadeOut()
   {
      this._player.__get__clip()._visible = false;
      this._player.moveToPoint(this._actPoint1);
      this._player.__get__clip().airControl = false;
      this._player.__get__clip()._x = this._actPoint1.x;
      this._player.__get__clip()._y = this._actPoint1.y;
      this._player.__get__clip().x = this._actPoint1.x;
      this._player.__get__clip().y = this._actPoint1.y;
      this._player.__get__clip()._xscale = 100;
      if(this._savedLook == undefined)
      {
         this._savedLook = this._player.look;
      }
      this._player.updateLook(new entity.character.NpcLook(this._player.__get__clip().avatar.gender, this._player.__get__clip().avatar.skinColor, this._player.__get__clip().avatar.hairColor, this._player.__get__clip().avatar.clip.avatar.eyesFrame, this._player.__get__clip().avatar.mouthFrame, 1, "oldpilot2", this._player.__get__clip().avatar.hairFrame, "sponsorfarmmom", "frankenstein", 1, "scroll", "shadycop", 1));
      super.__set__cameraTarget(this._dressPoint);
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
      super.__get__sceneContainer().fade.gotoAndPlay("fadeOut");
   }
   function fadedOut()
   {
      if(!this._finishedActing)
      {
         if(!this._pausedActing)
         {
            this._player.moveToPoint(this._actPoint1);
            this._player.__get__clip().airControl = false;
            this._player.__get__clip()._x = this._player.__get__clip().x = this._actPoint1.x;
            this._player.__get__clip()._y = this._player.__get__clip().y = this._actPoint1.y;
            this._player.__get__clip()._xscale = 100;
         }
         else
         {
            this._player.updateLook(this._savedLook);
            this._player.moveToPoint(this._dressPoint);
            this._player.__get__clip().airControl = false;
            this._player.__get__clip()._x = this._player.__get__clip().x = this._dressPoint.x;
            this._player.__get__clip()._y = this._player.__get__clip().y = this._dressPoint.y;
         }
         this._balloonCover._visible = false;
         this._balloonCover._x = 919.4;
         this._balloonCover._y = 649.15;
         super.__get__sceneContainer().balloon.gotoAndStop(1);
         super.__get__sceneContainer().balloon._visible = true;
         this._balloonHit.id = null;
         this._balloonHit.funcName = null;
         this._balloonHit._x = 919;
         this._balloonHit._y = 678;
         this._gracie.moveToPoint(this._char2Point);
         super.__set__cameraTarget(this._player);
         this._player.__get__clip()._visible = true;
      }
      else
      {
         this._player.__get__clip().airControl = true;
         this._player.__get__clip()._x = this._player.__get__clip().x = this._dressPoint.x;
         this._player.__get__clip()._y = this._player.__get__clip().y = this._dressPoint.y;
         this._player.updateLook(this._savedLook);
         this._balloonCover._visible = false;
         super.__get__sceneContainer().balloon.gotoAndStop(1);
         this._balloonHit.id = null;
         this._balloonHit.funcName = null;
         super.__set__cameraTarget(this._player);
         this._player.__get__clip()._visible = true;
         this._gracie.moveToPoint(this._char2Point);
         this._gracie.__get__clip().interaction = "phrase";
         this._gracie.__get__clip().talkyText = "It's such a thrill\nto be back in\nfront of the camera!";
         delete this._gracie.__get__clip().targetFunction;
         delete this._gracie.__get__clip().sayFunction;
         this._sophia.__get__clip().interaction = "phrase";
         this._sophia.__get__clip().talkyText = "Nice work!";
         delete this._sophia.__get__clip().targetFunction;
         delete this._sophia.__get__clip().sayFunction;
         this._carson.__get__clip().interaction = "phrase";
         this._carson.__get__clip().talkyText = "You were sublime!";
         delete this._carson.__get__clip().targetFunction;
         delete this._carson.__get__clip().sayFunction;
         this._dressingRoom._visible = false;
      }
      super.__get__sceneContainer().fade.gotoAndPlay("fadeIn");
   }
   function startActing()
   {
      function carsonSay1()
      {
         function carsonSay2()
         {
            _root.manualSay(this._carson.clip, "Action!");
            this._carson.clip.sayFunction = Delegate.create(this, this.showClapBoard);
         }
         _root.manualSay(this._carson.clip, "Ready...");
         this._carson.clip.sayFunction = Delegate.create(this, carsonSay2);
      }
      if(!this._pausedActing)
      {
         delete this._gracie.__get__clip().targetFunction;
         if(!this._startedActing)
         {
            this._sophia.__get__clip()._xscale = 100;
            super.__set__cameraTarget(this._carson);
            _root.manualSay(this._carson.__get__clip(), "Quiet on the set!");
            this._carson.__get__clip().sayFunction = Delegate.create(this, carsonSay1);
         }
         else
         {
            this.showClapBoard();
         }
         super.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.checkOutOfBounds);
      }
      else
      {
         _root.takeClick._visible = false;
         this._pausedActing = false;
      }
   }
   function resetActing()
   {
      this._waterFlow = 0;
      delete this._carson.__get__clip().sayFunction;
      super.__get__sceneContainer().fade.gotoAndPlay("fadeOut");
   }
   function showClapBoard()
   {
      this._take++;
      super.__set__cameraTarget(this._player);
      this.clapboard = super.__get__sceneContainer().attachMovie("Clapboard", "clapboard", super.__get__sceneContainer().getNextHighestDepth());
      this.clapboard._x = this._player.__get__clip()._x;
      this.clapboard._y = this._player.__get__clip()._y - 100;
      this.clapboard.init(1, Delegate.create(this, this.startAction));
      this.clapboard.animateIn();
   }
   function startAction()
   {
      function gracieSay1()
      {
         _root.manualSay(this._gracie.clip, "It is time for us\nto say goodbye.");
         this._gracie.clip.sayFunction = Delegate.create(this, this.challenge1);
      }
      this.clapboard.removeMovieClip();
      delete this._carson.__get__clip().sayFunction;
      this._startedActing = true;
      this._gracie.__get__clip()._xscale = -100;
      _root.manualSay(this._gracie.__get__clip(), "This is it, \nmy friend.");
      this._gracie.__get__clip().sayFunction = Delegate.create(this, gracieSay1);
   }
   function challenge1()
   {
      delete this._player.__get__clip().sayFunction;
      delete this._gracie.__get__clip().sayFunction;
      _root.takeClick._visible = false;
      delete this._gracie.__get__clip().sayFunction;
      this._gracie.__get__clip().interaction = "chat";
      this._gracie.__get__clip().q1 = "Later, alligator!";
      this._gracie.__get__clip().q2 = "See you.";
      this._gracie.__get__clip().q3 = "But-";
      this._player.__get__clip().sayFunction = Delegate.create(this, this.answer1);
      _root.showChat(this._player.__get__clip());
      _root.loadChat(this._gracie.__get__clip());
   }
   function answer1()
   {
      function carsonSay1()
      {
         _root.manualSay(this._carson.clip, "Let's try that again.");
         this._carson.clip.sayFunction = Delegate.create(this, this.resetActing);
      }
      function gracieSay1()
      {
         function playerSay1()
         {
            function playerSay2()
            {
               function gracieSay2()
               {
                  delete this._gracie.clip.sayFunction;
                  this._waterFlow = 1;
                  _root.manualSay(this._player.clip, "Take this to\nremember me by.");
                  this._player.clip.sayFunction = Delegate.create(this, this.challenge2);
               }
               delete this._player.clip.sayFunction;
               _root.manualSay(this._gracie.clip, "I'm sorry,\nbut the journey from\nhere is too dangerous!");
               this._gracie.clip.sayFunction = Delegate.create(this, gracieSay2);
            }
            _root.manualSay(this._player.clip, "You can't leave\nme behind now!");
            this._player.clip.sayFunction = Delegate.create(this, playerSay2);
         }
         delete this._gracie.clip.sayFunction;
         _root.manualSay(this._player.clip, "But we've come so far!");
         this._player.clip.action("grief");
         this._player.clip.sayFunction = Delegate.create(this, playerSay1);
      }
      _root.takeClick._visible = true;
      if(_root.say.fld.length == 5)
      {
         _root.manualSay(this._gracie.__get__clip(), "I know what you're\nthinking. You can't\ncome with me!");
         this._gracie.__get__clip().sayFunction = Delegate.create(this, gracieSay1);
      }
      else
      {
         super.__set__cameraTarget(this._carson);
         _root.manualSay(this._carson.__get__clip(), "Cut!\nThat's the wrong line!");
         this._carson.__get__clip().sayFunction = Delegate.create(this, carsonSay1);
      }
   }
   function challenge2()
   {
      _root.takeClick._visible = false;
      delete this._player.__get__clip().sayFunction;
      this._gracie.__get__clip().interaction = "chat";
      this._gracie.__get__clip().q1 = "(Offer her a compass)";
      this._gracie.__get__clip().q2 = "(Offer her a kiss)";
      this._gracie.__get__clip().q3 = "(Offer her a flower)";
      this._player.__get__clip().avatar.onEnterFrame = Delegate.create(this, this.checkAction);
      _root.showChat(this._player.__get__clip());
      _root.loadChat(this._gracie.__get__clip());
   }
   function checkAction()
   {
      if(_root.chat._visible != true)
      {
         _root.takeClick._visible = true;
         _root["say" + this._player.__get__clip().sayDepth]._visible = false;
         _root.hideSay(this._player.__get__clip());
         delete this._player.__get__clip().avatar.onEnterFrame;
         switch(_root.say.fld.length)
         {
            case 22:
               this._action2 = "compass";
               this._player.__get__clip().action("salute");
               break;
            case 19:
               this._action2 = "kiss";
               this._player.__get__clip().action("kissStart");
               break;
            case 21:
               this._action2 = "flower";
               this._player.__get__clip().action("place");
               break;
         }
         this._player.__get__clip().avatar.onEnterFrame = Delegate.create(this, this.checkAction2);
      }
   }
   function checkAction2()
   {
      function carsonSay1()
      {
         _root.manualSay(this._carson.clip, "Let's try that again.");
         this._carson.clip.sayFunction = Delegate.create(this, this.resetActing);
      }
      function gracieSay1()
      {
         function playerSay1()
         {
            delete this._player.clip.sayFunction;
            _root.manualSay(this._gracie.clip, "Thank you,\nmy friend.");
            this._gracie.clip.sayFunction = Delegate.create(this, this.jumpInBalloon);
            _root.camera.scene.balloon.play();
         }
         delete this._gracie.clip.sayFunction;
         _root.manualSay(this._player.clip, "It's my compass.\nFor when you're\nlost in stormy skies.");
         this._player.clip.sayFunction = Delegate.create(this, playerSay1);
      }
      _root.trc(this._player.__get__clip().charState);
      if(this._player.__get__clip().charState == "stand")
      {
         delete this._player.__get__clip().avatar.onEnterFrame;
         if(this._action2 == "compass")
         {
            _root.manualSay(this._gracie.__get__clip(), "What is it?");
            this._gracie.__get__clip().sayFunction = Delegate.create(this, gracieSay1);
         }
         else
         {
            super.__set__cameraTarget(this._carson);
            this._waterFlow = 0;
            _root.manualSay(this._carson.__get__clip(), "Cut! Cut!\nThat's not right!");
            this._carson.__get__clip().sayFunction = Delegate.create(this, carsonSay1);
         }
      }
   }
   function jumpInBalloon()
   {
      this._balloonHit.id = "hit";
      this._balloonHit.funcName = "platformHit";
      delete this._gracie.__get__clip().sayFunction;
      this._gracie.__get__clip().checkHits = true;
      this._gracie.__get__clip().baseGround = super.baseGround;
      this._gracie.moveToPoint(this._actPoint2);
      super.__get__eventManager().add(this._gracie, "npc", "ReachedPoint", Delegate.create(this, this.inBalloon));
   }
   function inBalloon()
   {
      this._balloonCover._visible = true;
      super.__get__sceneContainer().balloon._visible = false;
      super.__get__eventManager().remove(this._gracie, "npc", "ReachedPoint");
      this._gracie.__get__clip()._xscale = -100;
      _root.takeClick._visible = false;
      this._gracie.__get__clip().interaction = "chat";
      this._gracie.__get__clip().q1 = "Safe journeys!\nI'll never forget you!";
      this._gracie.__get__clip().q2 = "Hurry up and go!\nI've got somewhere\nto be.";
      this._gracie.__get__clip().q3 = "You'd better not\nlose my compass.";
      this._player.__get__clip().sayFunction = Delegate.create(this, this.answer2);
      _root.showChat(this._player.__get__clip());
      _root.loadChat(this._gracie.__get__clip());
   }
   function answer2()
   {
      function carsonSay1()
      {
         _root.manualSay(this._carson.clip, "Let's try that again.");
         this._carson.clip.sayFunction = Delegate.create(this, this.resetActing);
      }
      function balloonGone()
      {
         this.enterSmallBalloon();
      }
      delete this._player.__get__clip().sayFunction;
      _root.takeClick._visible = true;
      if(_root.say.fld.length == 38)
      {
         _root.manualSay(this._gracie.__get__clip(), "So long!");
         this._gracie.__get__clip().sayFunction = Delegate.create(this, this.flyAway);
      }
      else
      {
         super.__set__cameraTarget(this._carson);
         this._waterFlow = 0;
         _root.manualSay(this._carson.__get__clip(), "Cut!\nThat's the wrong line!");
         this._carson.__get__clip().sayFunction = Delegate.create(this, carsonSay1);
      }
   }
   function flyAway() /*: 6 */
   {
      this._waterFlow = 3;
      this._player.__get__clip().action("wave");
      com.greensock.TweenLite.to(this._balloonCover, 6, {_y: -100, ease: com.greensock.easing.Cubic.easeIn, onComplete: this.enterSmallBalloon, onCompleteParams: [this]});
      com.greensock.TweenLite.to(this._balloonHit, 6, {_y: -100, ease: com.greensock.easing.Cubic.easeIn});
   }
   function enterSmallBalloon($instance)
   {
      $instance._player.clip._xscale = -100;
      $instance._balloonSmall.play();
   }
   function struckBalloon()
   {
      delete this._player.__get__clip().sayFunction;
      _root.takeClick._visible = false;
      this._gracie.__get__clip().interaction = "chat";
      this._gracie.__get__clip().q1 = "Gotcha!";
      this._gracie.__get__clip().q2 = "Darn it!\nMy compass!";
      this._gracie.__get__clip().q3 = "NOOOOO0!";
      this._player.__get__clip().sayFunction = Delegate.create(this, this.answer3);
      this._player.__get__clip().avatar.onEnterFrame = Delegate.create(this, this.checkAction3);
      _root.showChat(this._player.__get__clip());
      _root.loadChat(this._gracie.__get__clip());
   }
   function checkAction3()
   {
      if(_root.chat._visible != true)
      {
         delete this._player.__get__clip().avatar.onEnterFrame;
         if(_root.say.fld.length == 9)
         {
            this._player.__get__clip().action("grief");
         }
         else if(_root.say.fld.length == 8)
         {
            this._player.__get__clip().action("score");
         }
         else
         {
            this._player.__get__clip().action("grief");
         }
      }
   }
   function answer3()
   {
      function carsonSay1()
      {
         _root.manualSay(this._carson.clip, "Let's try that again.");
         this._carson.clip.sayFunction = Delegate.create(this, this.resetActing);
      }
      delete this._player.__get__clip().sayFunction;
      _root.takeClick._visible = true;
      if(_root.say.fld.length == 9)
      {
         _root.takeClick._visible = true;
         _root.manualSay(this._player.__get__clip(), "Guess I shouldn't have\ngiven her that metal\ncompass in a lightning storm.");
         this._player.__get__clip().sayFunction = Delegate.create(this, this.wrapUp);
      }
      else
      {
         super.__set__cameraTarget(this._carson);
         this._waterFlow = 0;
         _root.manualSay(this._carson.__get__clip(), "Cut!\nThat's the wrong line!");
         this._carson.__get__clip().sayFunction = Delegate.create(this, carsonSay1);
      }
   }
   function wrapUp()
   {
      delete this._player.__get__clip().sayFunction;
      super.__set__cameraTarget(this._carson);
      super.__get__avatar().completeEvent("backlot_completeSoundstage2");
      this._waterFlow = 0;
      _root.manualSay(this._carson.__get__clip(), "Print it!\nThat's a wrap!");
      delete super.__get__sceneContainer().onEnterFrame;
      this._carson.__get__clip().action("score");
      this._finishedActing = true;
      this._carson.__get__clip().sayFunction = Delegate.create(this, this.finishActing);
   }
   function checkOutOfBounds()
   {
      function carsonSay1()
      {
         _root.manualSay(this._carson.clip, "Everyone,\ntake five.");
         this._carson.clip.sayFunction = Delegate.create(this, carsonSay2);
      }
      function carsonSay2()
      {
         delete this._carson.clip.sayFunction;
         delete this._carson.clip.targetFunction;
         delete this._sophia.clip.targetFunction;
         this._carson.clip.talkyText = "When you are ready\ngo back to the dressing room\nand we'll try again.";
         this._sophia.clip.talkyText = "Head back to\nthe dressing room\nwhen you are ready.";
         this._gracie.clip.interaction = "phrase";
         this._gracie.clip.talkyText = "Don't worry,\neveryone's nervous\non their first debut.";
         this._pausedActing = true;
         this.resetActing();
      }
      if(this._player.__get__clip().hitTest(this._bound1) || this._player.__get__clip().hitTest(this._bound2))
      {
         _root.takeClick._visible = true;
         delete super.__get__sceneContainer().onEnterFrame;
         super.__set__cameraTarget(this._carson);
         this._waterFlow = 0;
         _root.manualSay(this._carson.__get__clip(), "Cut!\nLooks like our new\nnavigator needs a break!");
         this._carson.__get__clip().sayFunction = Delegate.create(this, carsonSay1);
      }
   }
   function finishActing()
   {
      super.__get__sceneContainer().fade.gotoAndPlay(2);
   }
   function postReady()
   {
      this._sophia.__get__clip().interaction = "phrase";
      this._sophia.__get__clip().talkyText = "Nice work!";
      this._carson.__get__clip().interaction = "phrase";
      this._carson.__get__clip().talkyText = "You were sublime!";
      _root.takeClick._visible = false;
   }
   function holdPlayer()
   {
      super.__set__blockInput(true);
   }
   function useScreenplay()
   {
      _root.closePopup();
      _root.popup("Backlot/movieScript.swf", true, false, false);
   }
}
