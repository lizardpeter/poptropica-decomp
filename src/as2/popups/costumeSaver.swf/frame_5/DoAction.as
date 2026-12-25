function costumize()
{
   _root.camera.scene.char.targetPlayer = this._parent["mod" + this.id];
   _root.popupBack._visible = false;
   _root.isModel = true;
   _root.modelLook = this._parent["mod" + this.id].avatar.getLook().split(",");
   this._parent.gotoAndStop(6);
}
function doConfirm()
{
   if(this._parent["mod" + this.id]._visible)
   {
      confirmBox._visible = true;
      confirmBox.btnAccept.id = this.id;
      confirmBox.btnAccept.onPress = function()
      {
         this._parent._parent.saveLook.call(this._parent._parent, this.id);
         this._parent._visible = false;
         this._parent._parent["mirror" + this.id].activate();
      };
      confirmBox.btnCancel.onPress = function()
      {
         this._parent._visible = false;
      };
   }
   else
   {
      this._parent.saveLook.call(this._parent, this.id);
      this._parent["mirror" + this.id].activate();
   }
}
function saveLook(id)
{
   this["btnCostumize" + id]._alpha = 100;
   this["btnCostumize" + id].enabled = true;
   var _loc4_ = this.char.avatar.getLook();
   this.cookie.userData["savedChar" + id] = [_loc4_];
   _root.camera.scene.char.avatar.setUserField("savedChar" + id, [_loc4_]);
   this["mod" + id].avatar.setLook(_loc4_.split(","));
   this["mod" + id].avatar.specialAbility = "none";
   this["mod" + id].avatar.specialAbilityParams = null;
   this["mod" + id].avatar.setParts();
   this["mod" + id]._visible = true;
}
stop();
mod1.onPress = mod1.onRelease = function()
{
};
mod2.onPress = mod2.onRelease = function()
{
};
mod3.onPress = mod3.onRelease = function()
{
};
mod1.setMask(mask1);
mod2.setMask(mask2);
mod3.setMask(mask3);
btnCostumize1.id = 1;
btnCostumize2.id = 2;
btnCostumize3.id = 3;
btnCostumize1.onPress = costumize;
btnCostumize2.onPress = costumize;
btnCostumize3.onPress = costumize;
btnSave1.id = 1;
btnSave2.id = 2;
btnSave3.id = 3;
btnSave1.onPress = doConfirm;
btnSave2.onPress = doConfirm;
btnSave3.onPress = doConfirm;
