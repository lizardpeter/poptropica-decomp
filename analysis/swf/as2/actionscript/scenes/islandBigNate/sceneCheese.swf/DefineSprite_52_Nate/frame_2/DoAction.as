function createNewPlayer(gend, col, norm)
{
   avatar.FunBrain_so.clear();
   avatar.FunBrain_so.data.Registred = false;
   avatar.createRandomParts(gend,norm);
   if(col)
   {
      avatar.changeSkinColor(col);
   }
   avatar.savePartsToSO();
   avatar.saveVisited("0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0");
   avatar.saveGames("7,8,9,17,37,501,502,503");
   if(_root.island == "FactMonster")
   {
      avatar.saveGames("7,8");
   }
}
function createNPC(mLeft, mRight, mUp, mDown, type, gend, norm, skinCol, hairCol, eyesF, mouthF, marksF, facialF, hairF, shirtF, pantsF, packF, itemF, overshirtF, overpantsF)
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
         avatar.createRandomParts(gend,norm);
         return;
      case "specific":
         avatar.createSpecificParts(gend,norm,skinCol,hairCol,eyesF,mouthF,marksF,facialF,hairF,shirtF,pantsF,packF,itemF,overshirtF,overpantsF);
         return;
      default:
         avatar.mouthFrame = 1;
         return;
   }
}
function createBackPlayer()
{
   if(avatar.FunBrain_so.data.gender == undefined)
   {
      createNewPlayer();
   }
   else
   {
      avatar.loadPartsFromSO();
      avatar.saveGames("7,8,9,17,37,501,502,503");
      if(_root.island == "FactMonster")
      {
         avatar.saveGames("7,8");
      }
   }
}
function createChoicePlayer(gend, col, norm)
{
   avatar.createRandomParts(gend,norm);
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
stop();
loadingFinished = true;
