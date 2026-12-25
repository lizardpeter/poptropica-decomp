function action()
{
   sceneRef.clapBoardItemStep++;
   if(sceneRef.clapBoardItemStep > 3)
   {
      sceneRef.clapBoardItemStep = 1;
   }
   _root.manualSay(charRef, "Take " + sceneRef.clapBoardItemStep + "!");
   charRef.action("clapboard");
}
var itemRef = _parent;
var charRef = itemRef._parent._parent;
var sceneRef = charRef._parent;
sceneRef.clapBoardItemStep = 0;
onEnterFrame = function()
{
   if(!itemRef._visible && charRef.charState != "action")
   {
      itemRef._visible = true;
   }
};
