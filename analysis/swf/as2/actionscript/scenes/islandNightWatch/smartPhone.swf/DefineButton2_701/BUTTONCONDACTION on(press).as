on(press){
   _root.trc("button_home");
   _root.trc(freezeControls);
   if(freezeControls == false)
   {
      gotoState("home");
   }
}
