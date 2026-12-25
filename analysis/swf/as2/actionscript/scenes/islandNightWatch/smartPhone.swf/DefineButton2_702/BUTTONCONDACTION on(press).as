on(press){
   _root.trc("button_help");
   _root.trc(freezeControls);
   if(freezeControls == false)
   {
      gotoState("home");
      homeScreen.showHelp();
   }
}
