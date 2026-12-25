onClipEvent(load){
   function clickMe()
   {
      if(_parent.havePig)
      {
         finish = true;
      }
   }
   function runFinish()
   {
      _parent.pig._visible = true;
      _parent.pig.play();
      completed = true;
      _parent.char.avatar.completeEvent("returnPig");
      _parent.char.avatar.deleteItem(6);
      _parent.checkShip();
   }
   itemNum = 6;
   walky = false;
   talkyText = "My precious pig!\nMy prize-winning porker!\nSnatched by that sneaky spider!";
   finishText = "Thank you for returning\nmy pig! I\'ll never let it\nout of my sight again.\nFinally, bacon for all!";
}
