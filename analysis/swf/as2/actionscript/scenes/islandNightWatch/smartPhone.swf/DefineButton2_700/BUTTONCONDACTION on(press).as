on(press){
   _root.trc("button_back");
   _root.trc(freezeControls);
   if(currentState != "alert" && freezeControls == false)
   {
      if(currentState == "contacts")
      {
         gotoState("home");
      }
      if(currentState != "home" && currentState != "securityCam")
      {
         gotoState(lastState);
      }
      else
      {
         gotoState("home");
      }
   }
}
