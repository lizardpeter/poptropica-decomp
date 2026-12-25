function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGameShow/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   sharedContent.loadAsRobots([char2]);
   _root.loadSceneChars(2);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 16703704, 7489066, "squint", "mtTwain", "GSgiftShop", "mtCleveland", 1, 1, 10, 1, 1, "GSgiftShop", 1);
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 7292706, "0x0x999999", "squint", 1, 1, "GSrMatri", 1, "GSrMatri", 1, 1, 1, 1, 1);
   char2._xscale = char2._yscale = char2.charScale = 140;
   char2.talkHeight = 120;
   char2.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   char2.interaction = "phrase";
   char2.talkyText = "Hmph! I thought this museum was\nsupposed to be “robots only.”";
   if(char.avatar.checkItem(toolkitNum))
   {
      setHaveToolkit();
   }
   else if(char.avatar.checkEvent("gameshow_museumVideo"))
   {
      setVideoChat();
   }
   else
   {
      char1.interaction = "phrase";
      char1.talkyText = "You're new here. Watch the movie\nin the Hall of History, then\nI'll answer your questions.";
   }
   setVideo();
   lightsMC.string_mc.onRollOver = _root.useArrow;
   lightsMC.string_mc.onPress = function()
   {
      char.clickClipTarget(hitmc);
      this.gotoAndPlay(2);
   };
}
function setVideo()
{
   museumVideo.gotoAndStop(2);
   videoHit_mc.onRollOver = _root.useArrow;
   videoHit_mc.onRelease = function()
   {
      char.clickClipTarget(videoHit_mc);
   };
   videoHit_mc.targetFunction = function()
   {
      char._xscale = -char.charScale;
      museumVideo.nextFrame();
      museumVideo.movieContainer.gotoAndPlay(2);
      delete this.onRollOver;
      delete this.onRelease;
      if(!char.avatar.checkEvent("gameshow_museumVideo"))
      {
         char.avatar.completeEvent("gameshow_museumVideo");
         setVideoChat();
      }
   };
}
function setVideoChat()
{
   char1.interaction = "chat";
   char1.q1 = "What’s with this place?";
   char1.a1 = "We humans work for robots now.\nI hear the Inventor has a plan for\nsaving us, but he’s in hiding.";
   char1.q2 = "Maybe I can find him.";
   char1.a2 = "Yes, it would be nice to go back\nto my job as a handyman. My toolkit\nhasn’t been used in ages.";
   char1.q3 = "Would you mind if I\nborrowed your toolkit?";
   char1.a3 = "I hid it on a nearby rooftop\nto keep it from the robots.\nFind it and it's yours.";
}
function setHaveToolkit()
{
   char1.interaction = "phrase";
   char1.talkyText = "I hope that toolkit can\nhelp you find the inventor\nbefore the robots do.";
}
function init2()
{
}
baseGround = 1115;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Museum Interior";
roomNo = 512;
gogglesNum = 350;
toolkitNum = 351;
fanNum = 352;
nickelNum = 353;
jetRemoteNum = 354;
thumbDriveNum = 355;
brainiacsTicketNum = 356;
scaredyTicketNum = 357;
spinTicketNum = 358;
kerplunkTicketNum = 359;
yoshiTicketNum = 360;
medalNum = 1022;
loadSharedContent();
_root.makeBackground();
_root.makeForeground();
