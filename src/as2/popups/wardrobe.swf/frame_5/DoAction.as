function doBtnCancel() /*: 5 */
{
   _root.useWardrobe = false;
   _root.accessCharOutfit = false;
   _root.modelLook = null;
   this.dispatchEvent({type: "close", target: this});
   if(this._name == "costumeClip" && this._parent._name == "costumeCloset")
   {
      this.removeMovieClip();
   }
}
function doBtnAccept() /*: 7 */
{
   trace("[wardrobe_frame5.as] doBtnAccept");
   _root.unPauseGame();
   if(_root.camera.scene.char.targetPlayer.campaign != undefined)
   {
      if(!_root.camera.scene.char.targetPlayer.choice)
      {
         Choice = "Mannequin";
      }
      else
      {
         Choice = _root.camera.scene.char.targetPlayer.choice;
      }
      Campaign = _root.camera.scene.char.targetPlayer.campaign;
   }
   else if(char1.avatar.eyesFrame == "mannequin")
   {
      Campaign = "";
      Choice = "Mannequin";
   }
   else if(isModel)
   {
      Campaign = "";
      Choice = "Card";
   }
   else
   {
      Campaign = "";
      Choice = "Costumizer";
   }
   _root.trackCampaign(Campaign, "CostumeChanged", Choice);
   char.avatar.lineWidth = startLineWidth;
   var _loc3_ = char.avatar.getLook().split(",");
   if(_loc3_[5] == "Mannequin")
   {
      _loc3_[5] == "casual";
   }
   _root.camera.scene.char.avatar.setLook(_loc3_);
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   _root.useWardrobe = false;
   _root.accessCharOutfit = false;
   _root.modelLook = null;
   this.dispatchEvent({type: "playerLookChanged", look: _loc3_});
   com.poptropica.sections.friendsHub.FriendsModel.getInstance().dispatchPlayerLookChanged();
   trace("[wardrobe_frame5.as] doBtnAccept. char:" + char + "," + char.avatar + "," + char.avatar.getLook());
   trace("      _root.camera.scene.char.avatar.getLook():" + _root.camera.scene.char.avatar.getLook());
   this.dispatchEvent({type: "close", target: this});
   if(context == "gamePlay")
   {
      _root.closePopup();
   }
   if(this._name == "costumeClip" && this._parent._name == "costumeCloset")
   {
      this.removeMovieClip();
   }
}
function saveCompleted()
{
   clearInterval(my_int);
   flash.external.ExternalInterface.call("dbug", "Save Completed");
   saveLookBtn._alpha = 100;
   savingText._alpha = 0;
   closetFull._visible = false;
   com.poptropica.util.FeedItemManager.getInstance().saveFeedItem(12004);
}
function showClosetFullPopup(lookStr) /*: 5 4 */
{
   closetFull.delete_char.avatar.setLook(lookStr.split(","));
   closetFull.delete_char.avatar.setParts();
   closetFull.delete_char.avatar.nextFrame();
   closetFull._visible = true;
   closetFull.btnClose.onPress = function()
   {
      this._parent._parent.saveLookBtn._alpha = 100;
      this._parent._parent.savingText._alpha = 0;
      this._parent._visible = false;
   };
   closetFull.btnGoToCloset.onPress = function()
   {
      var _loc2_ = com.poptropica.models.PopModel.getInstance();
      if(_loc2_.path == "friendshub")
      {
         this._parent._parent.btnCancel.onPress();
      }
      else
      {
         _loc3_ = com.poptropica.controllers.PopController.getInstance(_loc2_);
         com.poptropica.sections.friendsHub.FriendsModel.getInstance().__set__initialQuidgetToOpen("closet");
         _loc3_.link("pop://friendshub");
      }
   };
   closetFull.btnReplace.onPress = function()
   {
      this._parent._parent.deletePrevLook();
   };
}
function deletePrevLook()
{
   flash.external.ExternalInterface.call("dbug", "Deleting: " + this.lastLookID);
   var target = this;
   var _loc2_ = new LoadVars();
   var receiver = new LoadVars();
   receiver.onLoad = function(success)
   {
      if(receiver.answer == "ok")
      {
         target.saveNewLook();
      }
      else
      {
         flash.external.ExternalInterface.call("dbug", "Error During Delete");
      }
   };
   var _loc3_ = com.poptropica.models.PopModel.getInstance();
   _loc2_.login = _loc3_.poptropica_user.login;
   _loc2_.pass_hash = _loc3_.poptropica_user.password_hash;
   _loc2_.dbid = parseInt(_loc3_.db_id);
   _loc2_.look_item_id = this.lastLookID;
   _loc2_.sendAndLoad(com.poptropica.models.PopModelConst.prefix + "/lookCloset/delete_user_look.php", receiver, "POST");
}
function saveNewLook()
{
   saveLookBtn.onPress();
}
function checkMembership()
{
   trace("************ CHECKING MEMBERSHIP ****************");
   if(com.poptropica.models.PopModelConst.avatar.isRegistred())
   {
      _loc2_ = new LoadVars();
      _loc3_ = new LoadVars();
      _loc3_.onLoad = function(success)
      {
         com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.mem_status = this.memstatus;
      };
      _loc2_.login = com.poptropica.models.PopModelConst.avatar.loadLogin();
      _loc2_.pass_hash = com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.password;
      _loc2_.dbid = com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.dbid;
      _loc2_.sendAndLoad(com.poptropica.models.PopModelConst.prefix + "/get_mem_status.php", _loc3_, "POST");
   }
}
stop();
var clientID = 0;
_root.pointer.gotoAndStop("arrow");
delete char1.onPress;
delete char1.onRollOver;
delete char1.onRollOut;
selectPart(char1.avatar.hair, "hair");
selectPart(char1.avatar.body.shirt, "shirt");
selectPart(char1.avatar.body.pants, "pants");
selectPart(char1.avatar.head.facial, "facial");
selectPart(char1.avatar.head.marks, "marks");
selectPart(char1.avatar.item, "item");
selectPart(char1.avatar.pack, "pack");
selectPart(char1.avatar.body.overshirt, "overshirt");
selectPart(char1.avatar.body.overpants, "overpants");
selectPart(char1.avatar.head.mouth, "mouth");
checkPart(char1.avatar.head.facial, "facial");
checkPart(char1.avatar.head.marks, "marks");
checkPart(char1.avatar.item, "item");
checkPart(char1.avatar.hair, "hair");
checkPart(char1.avatar.body.overshirt, "overshirt");
checkPart(char1.avatar.body.overpants, "overpants");
checkPart(char1.avatar.body.shirt, "shirt");
checkPart(char1.avatar.body.pants, "pants");
checkPart(char1.avatar.pack, "pack");
checkPart(char1.avatar.head.mouth, "mouth");
startHairFrame = char.avatar.hairFrame;
startMouthFrame = char.avatar.mouthFrame;
startShirtFrame = char.avatar.shirtFrame;
startPantsFrame = char.avatar.pantsFrame;
startFacialFrame = char.avatar.facialFrame;
startMarksFrame = char.avatar.marksFrame;
startItemFrame = char.avatar.itemFrame;
startPackFrame = char.avatar.packFrame;
startOvershirtFrame = char.avatar.overshirtFrame;
startOverpantsFrame = char.avatar.overpantsFrame;
startLineWidth = char.avatar.lineWidth;
delete char.onPress;
delete char.onRollOver;
delete char.onRollOut;
removePart(char.avatar.hair, startHairFrame, "hair");
removePart(char.avatar.body.shirt, startShirtFrame, "shirt");
removePart(char.avatar.body.pants, startPantsFrame, "pants");
removePart(char.avatar.head.facial, startFacialFrame, "facial", true);
removePart(char.avatar.head.marks, startMarksFrame, "marks", true);
removePart(char.avatar.item, startItemFrame, "item", true);
removePart(char.avatar.pack, startPackFrame, "pack", true);
removePart(char.avatar.body.overshirt, startOvershirtFrame, "overshirt", true);
removePart(char.avatar.body.overpants, startOverpantsFrame, "overpants", true);
removePart(char.avatar.head.mouth, startMouthFrame, "mouth");
nullPart(char1.avatar.head.headSkin);
nullPart(char1.avatar.head.eyes);
nullPart(char1.avatar.body.shape);
nullPart(char.avatar.head.headSkin);
nullPart(char.avatar.head.eyes);
nullPart(char.avatar.body.shape);
char1.avatar.leg1.onRollOver = char1.avatar.leg2.onRollOver = function()
{
   char1.avatar.body.pants.onRollOver();
};
char1.avatar.leg1.onRollOut = char1.avatar.leg2.onRollOut = function()
{
   char1.avatar.body.pants.onRollOut();
};
char1.avatar.leg1.onPress = char1.avatar.leg2.onPress = function()
{
   char1.avatar.body.pants.onPress();
};
char.avatar.leg1.onRollOver = char.avatar.leg2.onRollOver = function()
{
   char.avatar.body.pants.onRollOver();
};
char.avatar.leg1.onRollOut = char.avatar.leg2.onRollOut = function()
{
   char.avatar.body.pants.onRollOut();
};
char.avatar.leg1.onPress = char.avatar.leg2.onPress = function()
{
   char.avatar.body.pants.onPress();
};
btnAccept.onRollOver = btnCancel.onRollOver = _root.useArrow;
btnAccept.onRollOut = btnCancel.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
btnCancel.onPress = function()
{
   doBtnCancel();
   _root.unPauseGame();
   if(context == "gamePlay")
   {
      _root.closePopup();
   }
};
btnAccept.onPress = Delegate.create(this, doBtnAccept);
char._visible = true;
char1._visible = true;
char._alpha = 100;
char1._alpha = 100;
savingText._alpha = 0;
saveLookBtn.onRollOver = function()
{
   _root.useArrow();
};
saveLookBtn.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
my_int;
saveLookBtn.onPress = function() /*: 15 */
{
   var target = this._parent;
   var _loc5_ = com.poptropica.models.PopModel.getInstance();
   flash.external.ExternalInterface.call("dbug", "ISMEMBER: " + _loc5_.isActiveMember());
   if(_loc5_.isActiveMember())
   {
      _loc3_ = char.avatar.getLook();
      _loc4_ = new LoadVars();
      var receiver = new LoadVars();
      receiver.onLoad = function(success) /*: 6 0 */
      {
         if(receiver.answer == "ok")
         {
            savingText.gotoAndStop(26);
            target.my_int = setInterval(target, "saveCompleted", 3000);
            target.dispatchEvent({type: "savecomplete", target: target});
         }
         else if(receiver.answer == "no-available-item")
         {
            _loc4_ = new asLib.JSON();
            _loc1_ = _loc4_.parse(receiver.json);
            _loc2_ = undefined;
            for(var _loc3_ in _loc1_)
            {
               _loc2_ = _loc1_[_loc3_][0];
               target.lastLookID = _loc3_;
            }
            flash.external.ExternalInterface.call("dbug", "LASTLOOK: " + _loc2_);
            target.showClosetFullPopup(_loc2_);
         }
         else
         {
            flash.external.ExternalInterface.call("dbug", "ERROR SAVING: " + receiver.answer);
         }
      };
      _loc4_.login = _loc5_.poptropica_user.login;
      _loc4_.pass_hash = _loc5_.poptropica_user.password_hash;
      _loc4_.dbid = parseInt(_loc5_.db_id);
      _loc4_.look = _loc3_;
      _loc4_.look_type = 5020;
      _loc4_.sendAndLoad(com.poptropica.models.PopModelConst.prefix + "/lookCloset/save_user_look.php", receiver, "POST");
      saveLookBtn._alpha = 0;
      savingText._alpha = 100;
      savingText.gotoAndPlay(1);
   }
   else
   {
      target.membershipPopup._xscale = target.membershipPopup._yscale = 0;
      target.membershipPopup._visible = true;
      target.membershipPopup.learnBtn.onRollOver = function()
      {
         this.gotoAndStop(2);
      };
      target.membershipPopup.learnBtn.onRollOut = function()
      {
         this.gotoAndStop(1);
      };
      target.membershipPopup.learnBtn.onPress = function() /*: 8 */
      {
         var _loc2_ = this._parent.createEmptyMovieClip("send_mc", 1);
         _loc2_.login = com.poptropica.models.PopModelConst.avatar.loadLogin();
         _loc2_.pass_hash = com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.password;
         _loc2_.logged_in = com.poptropica.models.PopModelConst.avatar.isRegistred() ? 1 : 0;
         _loc2_.getURL(com.poptropica.models.PopModelConst.prefix + "/store/buy-membership.html", "_blank", "POST");
         caurina.transitions.Tweener.addTween(this._parent, {_xscale: 0, _yscale: 0, _alpha: 0, time: 0.4, transition: "easeInBack"});
      };
      target.membershipPopup.btnClose.onPress = function() /*: 7 */
      {
         caurina.transitions.Tweener.addTween(this._parent, {_xscale: 0, _yscale: 0, _alpha: 0, time: 0.4, transition: "easeInBack"});
      };
      caurina.transitions.Tweener.addTween(target.membershipPopup, {_xscale: 100, _yscale: 100, _alpha: 100, time: 0.6, transition: "easeOutBack"});
   }
};
checkMembership();
