function createNewPlayer(gend, col, norm) /*: 4 3 1 2 */
{
   avatar.FunBrain_so.clear();
   avatar.FunBrain_so.data.Registred = false;
   avatar.createRandomParts(gend, norm);
   if(col)
   {
      avatar.changeSkinColor(col);
   }
   avatar.savePartsToSO();
   avatar.saveVisited("0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0");
}
function createNPC(mLeft, mRight, mUp, mDown, type, gend, norm, skinCol, hairCol, eyesF, mouthF, marksF, facialF, hairF, shirtF, pantsF, packF, itemF, overshirtF, overpantsF) /*: 22 2 4 7 5 20 6 3 10 21 8 12 15 9 11 13 19 17 16 18 14 */
{
   this.npc = true;
   this.ground = this._y;
   if(mLeft == 0 && mRight == 0 && mUp == 0 && mDown == 0)
   {
      Static = true;
   }
   maxLeft = this._x - mLeft;
   maxRight = this._x + mRight;
   maxUp = this._y - mUp;
   maxDown = this._y + mDown;
   switch(type)
   {
      case "random":
         avatar.createRandomParts(gend, norm);
         break;
      case "specific":
         avatar.createSpecificParts(gend, norm, skinCol, hairCol, eyesF, mouthF, marksF, facialF, hairF, shirtF, pantsF, packF, itemF, overshirtF, overpantsF);
         break;
      default:
         avatar.mouthFrame = 1;
         break;
   }
}
function createBackPlayer()
{
   if(avatar.FunBrain_so.data.gender != 0 && avatar.FunBrain_so.data.gender != 1)
   {
      gLostLookCheckAttempts++;
      if(gLostLookCheckAttempts > MAX_LOST_LOOK_ATTEMPTS)
      {
         gLostLookCheckAttempts = 0;
         trace("Lost look timeout failed, resetting look.");
         _root.trackCampaign("", "Debugging", "Gender Lost");
         _root.popup("lostlook.swf", true);
      }
      else
      {
         trace("Trying lost look timeout...");
         gLostLookTimer = _global.setTimeout(Delegate.create(this, createBackPlayer), LOST_LOOK_WAITTIME);
      }
   }
   else
   {
      if(gLostLookCheckAttempts > 0)
      {
         _root.trackCampaign("", "Debugging", "Look Timeout Succeeded");
      }
      avatar.loadPartsFromSO();
      if(avatar.lineWidth != 4)
      {
         avatar.lineWidth = 4;
         avatar.savePartsToSO();
      }
   }
}
function createChoicePlayer(gend, col, norm) /*: 4 2 3 1 */
{
   avatar.createRandomParts(gend, norm);
   avatar.changeSkinColor(col);
}
function createMultiPlayer(look)
{
   avatar.setLook(look.split(","));
   if(avatar.packFrame == "jet")
   {
      avatar.packFrame = 1;
   }
   if(avatar.itemFrame == 2)
   {
      avatar.itemFrame = 1;
   }
}
function createMegaLSO()
{
   trace("CREATIN MEGA LSO!");
   var _loc3_ = undefined;
   for(var _loc2_ = 0; _loc2_ < 1000; _loc2_++)
   {
      _loc3_ = new Array();
      for(_loc1_ = 0; _loc1_ < 50; _loc1_++)
      {
         _loc3_.push(Math.random() * 1000);
      }
      avatar.FunBrain_so.data["testArray_" + _loc2_] = _loc3_;
      avatar.checkLSOStoreResult(avatar.FunBrain_so.flush());
   }
}
function createLongLSO()
{
   loadScene("GlobalDespicableMe_Entrance");
   for(var _loc1_ = 0; _loc1_ < 4500; _loc1_++)
   {
      avatar.FunBrain_so.data["testVar_" + _loc1_] = _loc1_;
   }
}
stop();
loadingFinished = true;
var gLostLookTimer;
var gLostLookCheckAttempts = 0;
var MAX_LOST_LOOK_ATTEMPTS = 1;
var LOST_LOOK_WAITTIME = 2500;
