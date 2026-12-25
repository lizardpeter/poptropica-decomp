function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandWimpy/assets/sharedContent.swf");
}
function loadWimpyChars(charList)
{
   var numChars = charList.length;
   var _loc4_ = new MovieClipLoader();
   for(var _loc2_ = 0; _loc2_ < charList.length; _loc2_++)
   {
      _loc3_ = "scenes/islandWimpy/assets/" + charList[_loc2_]._name + ".swf";
      _loc4_.loadClip(_loc3_, charList[_loc2_]);
   }
   this.createEmptyMovieClip("WimpyLoadCheck", getNextHighestDepth());
   WimpyLoadCheck.onEnterFrame = function()
   {
      for(var _loc2_ = 0; _loc2_ < charList.length; _loc2_++)
      {
         if(charList[_loc2_].loadingFinished)
         {
            charList[_loc2_].setFace = function()
            {
               if(this.curMouth)
               {
                  changeWimpyMouth(this, this.curMouth);
               }
               if(this.curEyes)
               {
                  changeWimpyEyes(this, this.curEyes);
               }
            };
            charList[_loc2_] = null;
            numChars--;
         }
      }
      if(numChars == 0)
      {
         delete this.onEnterFrame;
         initWimpyChars();
         this.removeMovieClip();
      }
   };
}
function changeWimpyAvatar(clip, newAvatar)
{
   var _loc5_ = clip.avatar._x;
   var _loc4_ = clip.avatar._y;
   var _loc6_ = clip.avatar._xscale;
   var _loc7_ = clip.avatar.getDepth();
   var _loc2_ = clip.attachMovie(newAvatar, "avatar", _loc7_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   _loc2_.mouthFrame = 1;
   _loc2_.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      this.gotoAndPlay("stand");
   };
}
function changeWimpyMouth(clip, newMouth)
{
   var _loc5_ = clip.avatar.head.mouth._x;
   var _loc4_ = clip.avatar.head.mouth._y;
   var _loc6_ = clip.avatar.head.mouth._xscale;
   var _loc7_ = clip.avatar.head.mouth.getDepth();
   var _loc2_ = clip.avatar.head.attachMovie(newMouth, "mouth", _loc7_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   clip.curMouth = newMouth;
   _loc2_.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      if(this._parent._parent._parent.talking)
      {
         this.gotoAndStop("talk");
      }
   };
}
function changeWimpyEyes(clip, newEyes)
{
   var _loc5_ = clip.avatar.head.eyes._x;
   var _loc4_ = clip.avatar.head.eyes._y;
   var _loc6_ = clip.avatar.head.eyes._xscale;
   var _loc3_ = clip.avatar.head.eyes.getDepth();
   var _loc2_ = clip.avatar.head.attachMovie(newEyes, "eyes", _loc3_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   clip.curEyes = newEyes;
}
function enterScene(scene, x, y) /*: 4 1 3 2 */
{
   char.loadScene(scene, x, y);
}
function charResponse(response, charTarget, sayFunction, approachPlayer)
{
   if(charTarget == undefined)
   {
      charTarget = char;
   }
   if(approachPlayer && Math.abs(char._x - charTarget._x) > FOLLOW_DISTANCE)
   {
      charTarget.reachedTargetFunction = Delegate.create(this, charResponse, response, charTarget, sayFunction, false);
      npcFollow(charTarget, char, true);
   }
   else
   {
      _root.manualSay(charTarget, response);
      if(sayFunction)
      {
         delete charTarget.sayFunction;
      }
      delete charTarget.reachedTargetFunction;
   }
}
function npcFollow(npc, target, singleMove) /*: 9 4 3 8 */
{
   if(target == undefined)
   {
      target = char;
   }
   if(target && npc)
   {
      if(Math.abs(npc._x - target._x) > FOLLOW_DISTANCE && Math.abs(npc._y - target._y) < FOLLOW_DISTANCE)
      {
         _loc5_ = target._x - FOLLOW_DISTANCE;
         if(npc._x > target._x)
         {
            _loc5_ = target._x + FOLLOW_DISTANCE;
         }
         npc.clickClipTarget({_x: _loc5_, _y: npc._y});
      }
      if(!singleMove)
      {
         gFollowTimer = _global.setTimeout(Delegate.create(this, npcFollow, npc, target), FOLLOW_UPDATE_TIME);
      }
   }
}
function stopFollow()
{
   _global.clearTimeout(gFollowTimer);
}
function setupSceneState()
{
   trace("setting up scene : " + gSceneStates.__get__state());
   switch(gSceneStates.__get__state())
   {
      case gSceneStates.GAME_COMPLETE:
      case gSceneStates.SCOOTER_STOLEN:
      case gSceneStates.INIT:
         showOldWalker();
         showScooter();
         setupClimbButton();
         checkForWhirleyEncounter();
         break;
   }
}
function checkForWhirleyEncounter()
{
   if(_root.char._x > 3000 && _root.char.avatar.checkItem(shovelNum))
   {
      _root.manualSay(char, "Whew! those Whirley kids\nare too much for me!");
   }
}
function showOldWalker()
{
   OldPersonWalker.interaction = "phrase";
   OldPersonWalker.talkyText = "Out of my way, sonny!";
   if(_root.avatar.gender == 0)
   {
      OldPersonWalker.talkyText = "Out of my way, little lady!";
   }
}
function showScooter()
{
   if(gSceneStates.__get__state() >= gSceneStates.SCOOTER_STOLEN)
   {
      OldManScooter.interaction = "phrase";
      OldManScooter.talkyText = "My ride got hijacked by\na little whippersnapper!";
      OldManScooter.Static = true;
   }
   else
   {
      changeWimpyAvatar(OldManScooter, "AvatarScooter");
      OldManScooter.interaction = "phrase";
      OldManScooter.talkyText = "This is a sweet ride, huh?";
   }
}
function setupClimbButton()
{
   climbButton.onRelease = function()
   {
      if(char.avatar.checkEvent("wimpy_enteredSchool"))
      {
         if(char.avatar.checkItem(addressBookNum))
         {
            enterScene("Climber", 320, 7000);
         }
         else
         {
            _root.manualSay(char, "I don't know anyone\nwho lives up there.");
         }
      }
      else
      {
         _root.manualSay(char, "I should check inside\nthe school for Manny\nbefore looking up here.");
      }
   };
   climbButton.onRollOver = function()
   {
      _root.pointer.gotoAndStop("exit");
      _root.pointer.exit._rotation = 90;
      _root.pointer.labelFld.text = "GO UP";
   };
}
function startup()
{
   isOutdoor = true;
   sizeGuide._visible = false;
   _root.makeBackdrop();
   _root.makeBackground();
   _root.makeForeground();
   _root.loadSceneChars(0);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadWimpyChars([OldManScooter, OldPersonWalker]);
}
function initWimpyChars()
{
   OldManScooter.createNPC(200, 200, 0, 0);
   OldManScooter.avatar.nextFrame();
   OldPersonWalker.createNPC(100, 100, 0, 0);
   OldPersonWalker.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
}
function init2()
{
   gSceneStates = new SceneStates(_root.char.avatar);
   gSceneStates.update();
   setupSceneState();
}
var baseGround = 834;
var gravity = 1.5;
var leftLimit = sizeGuide._x;
var rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
var upLimit = sizeGuide._y;
var downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
var roomName = "Leisure Towers";
var roomNo = 427;
var gSceneStates;
addressBookNum = 280;
journalPageNum = 281;
comboPaperNum = 282;
carrotNum = 283;
gameGuideNum = 284;
wiperFluidNum = 285;
shovelNum = 286;
joshieCardNum = 287;
leafBlowerNum = 288;
bingoTrollNum = 289;
classicalMusicNum = 290;
liquidContainerNum = 291;
bigWheelNum = 292;
twistedGameNum = 293;
medallionNum = 1018;
var gFollowTimer;
var FOLLOW_UPDATE_TIME = 1500;
var FOLLOW_DISTANCE = 150;
startup();
