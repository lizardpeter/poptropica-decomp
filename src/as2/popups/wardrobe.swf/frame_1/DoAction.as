function initChars()
{
   char._visible = false;
   char1._visible = false;
   char.createBackPlayer();
   char.avatar.lineWidth = 4;
   char.avatar.nextFrame();
   if(context == "gamePlay" || context == "friendsHub")
   {
      char.nextFrame();
   }
   trace("[wardrobe_frame1.as] isModel:" + isModel);
   if(isModel || _root.modelLook)
   {
      trace("      _root.modelLook:" + _root.modelLook);
      char1.avatar.setLook(_root.modelLook);
   }
   else if(_root.camera.scene.char.targetPlayer)
   {
      char1.avatar.setLook(_root.camera.scene.char.targetPlayer.avatar.getLook().split(","));
   }
   else
   {
      char1._visible = false;
      char1Shadow._visible = false;
   }
   fldTrace.text = "targetPlayer: " + _root.camera.scene.char.targetPlayer;
   char1.avatar.lineWidth = 4;
   char1.avatar.nextFrame();
   if(context == "gamePlay" || context == "friendsHub")
   {
      char1.nextFrame();
   }
   char1._xscale *= -1;
   setTimeout(checkPartsLoaded, 250);
}
function checkPartsLoaded()
{
   if(char.avatar.partsLoading <= 0 && char1.avatar.partsLoading <= 0)
   {
      play();
      if(char1.avatar.eyesFrame != "mannequin" && !isModel && !_root.costumizeItems)
      {
         char1.avatar.item._visible = false;
      }
   }
   else
   {
      setTimeout(checkPartsLoaded, 100);
   }
}
function selectPart(part, partName)
{
   trace("_root.accessCharOutfit : " + _root.accessCharOutfit);
   if(_root.accessCharOutfit && isModel)
   {
      if(char.avatar.gender == 0 && partName == "bare")
      {
         return;
      }
   }
   if(!isModel && part.questOnly && char1.avatar.eyesFrame != "mannequin")
   {
      return;
   }
   else
   {
      part.onRollOver = function()
      {
         _root.useArrow();
         onEnterFrame = function()
         {
            part.filters = [glow];
         };
      };
      part.onRollOut = function()
      {
         _root.pointer.gotoAndStop("arrow");
         part.filters = null;
         delete onEnterFrame;
      };
      part.onPress = function()
      {
         saveLookBtn._visible = true;
         char.avatar[partName + "Frame"] = char1.avatar[partName + "Frame"];
         char.avatar.loadPart(partName, char1.avatar[partName + "Frame"], Delegate.create(this, swapPart, char, char.avatar.convertToPartClip(partName), undefined, partName));
      };
   }
}
function checkPart(part, partName)
{
   if(part.campaignItemID && !branding)
   {
      if(part.gCampaignName)
      {
         brandTrack(part);
      }
      if(part.showLogo)
      {
         clientID = part.campaignItemID;
         _loc3_ = "ads/logos/" + clientID + ".swf";
         _loc2_ = new MovieClipLoader();
         _loc2_.loadClip(_loc3_, logoContainer);
         logoContainer._x = 48.5;
         logoContainer._y = 76.95;
      }
   }
}
function brandTrack(part)
{
   var _loc2_ = part.gCampaignName;
   branding = true;
   _root.trackCampaign(_loc2_, "Costumizer Seen");
}
function swapPart(charClip, part, startFrame, partName, removable)
{
   charClip.action("pop2");
   removePart(part, startFrame, partName, removable);
}
function removePart(part, startFrame, partName, removable)
{
   if(startFrame == undefined)
   {
      startFrame = charStartFrame[partName];
   }
   else
   {
      charStartFrame[partName] = startFrame;
   }
   part.onRollOver = function()
   {
      if(startFrame != char.avatar[partName + "Frame"] || removable)
      {
         _root.useArrow();
         onEnterFrame = function()
         {
            part.filters = [glow2];
         };
      }
   };
   part.onRollOut = function()
   {
      if(startFrame != char.avatar[partName + "Frame"] || removable)
      {
         _root.pointer.gotoAndStop("arrow");
         part.filters = null;
         delete onEnterFrame;
      }
   };
   part.onPress = function()
   {
      if(startFrame != char.avatar[partName + "Frame"] || removable)
      {
         if(startFrame == char.avatar[partName + "Frame"] && removable)
         {
            char.avatar[partName + "Frame"] = 1;
         }
         else
         {
            char.avatar[partName + "Frame"] = startFrame;
         }
         char.avatar.loadPart(partName, char.avatar[partName + "Frame"]);
         char.action("pop2");
         part.filters = null;
         delete onEnterFrame;
      }
   };
}
function nullPart(part)
{
   part.onRollOver = function()
   {
      _root.pointer.gotoAndStop("arrow");
   };
}
function dispatchEvent()
{
}
function addEventListener()
{
}
function removeEventListener()
{
}
mx.events.EventDispatcher.initialize(this);
stop();
membershipPopup._visible = closetFull._visible = promoBanner._visible = false;
var model = com.poptropica.models.PopModel.getInstance();
var branding = false;
var glow = new flash.filters.GlowFilter(16777215, 0.7, 8, 8, 6, 1);
var glow2 = new flash.filters.GlowFilter(16777215, 0.7, 8, 8, 6, 1);
baseGround = char._y;
gravity = 1.5;
var context = "gamePlay";
var isModel = _root.isModel;
_root.isModel = false;
bg.onRollOver = function()
{
};
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);
var loader2 = new MovieClipLoader();
loader2.loadClip("char.swf", closetFull.delete_char);
char._visible = false;
char1._visible = false;
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   for(var _loc2_ = 0; _loc2_ < Chars.length; _loc2_++)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_, 1);
      }
   }
};
var charStartFrame = new Object();
