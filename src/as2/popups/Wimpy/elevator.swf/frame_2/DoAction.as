function selectFloor()
{
   _root.char.avatar.FunBrain_so.data.WimpyFloor = this.num;
   if(this.num == 0)
   {
      _root.char.loadScene("LeisureLobby", 1042, 424, "Wimpy");
   }
   else
   {
      _root.char.loadScene("LeisureHallways", 292, 370, "Wimpy");
   }
}
_root.popupBack.bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
w = 640;
h = 480;
border = 90;
size = 50;
numFloors = 34;
numColumns = 7;
spacing = (w - border * 2 - size * numColumns) / (numColumns - 1);
curColumn = 0;
curRow = 0;
for(i = 0; i <= numFloors; i++)
{
   btn = attachMovie("Button", "btn" + i, i);
   btn._width = btn._height = size;
   btn._x = border + size / 2 + curColumn * (size + spacing);
   btn._y = h - border * 0.9 - size / 2 - curRow * (size + spacing);
   curColumn++;
   if(curColumn >= numColumns)
   {
      curColumn = 0;
      curRow++;
   }
   btn.onRollOver = _root.useArrow;
   btn.onRollOut = function()
   {
      _root.pointer.gotoAndStop("arrow");
   };
   btn.num = i;
   btn.fldFloor.text = i;
   if(i == 0)
   {
      btn.fldFloor.text = "L";
   }
   btn.onRelease = selectFloor;
}
