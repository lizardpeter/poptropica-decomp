onRollOver = _root.useArrow;
onRelease = function()
{
   _root.comicTitle = comicTitle;
   _root.comicFolder = comicFolder;
   _root.numComics = numComics;
   _root.popup("bignate_archive.swf", true);
};
