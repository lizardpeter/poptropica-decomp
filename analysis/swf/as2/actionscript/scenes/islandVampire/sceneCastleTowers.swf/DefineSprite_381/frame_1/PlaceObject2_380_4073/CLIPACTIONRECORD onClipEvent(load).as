onClipEvent(load){
   this.onRollOver = function()
   {
      _root.trc("rollOver");
   };
   this.onPress = function()
   {
      _parent.sharedContent.fireCrossbow();
   };
}
