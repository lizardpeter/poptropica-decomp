if(_root.island != "Japan" || _root.desc == "Treehouse")
{
   btnUse._visible = false;
}
btnUse.onRelease = function() /*: 7 */
{
   var _loc3_ = function() /*: 5 */
   {
      var _loc2_ = ["Treehouse", 288, 480];
      _root.camera.scene.char.exitRoom({desc: _loc2_, island: "Japan"});
   };
   _root.camera.scene.char.warp(false, Delegate.create(this, _loc3_));
   _root.closePopup();
};
interactive = true;
