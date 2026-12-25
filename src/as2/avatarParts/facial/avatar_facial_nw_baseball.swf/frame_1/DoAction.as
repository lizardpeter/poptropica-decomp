var lso = SharedObject.getLocal("Char", "/");
var _tribeId = lso.data.userData.Tribe;
var _frm;
if(_tribeId != undefined)
{
   _frm = _tribeId - 4000;
}
else
{
   _frm = 9;
}
hat.gotoAndStop(_frm);
