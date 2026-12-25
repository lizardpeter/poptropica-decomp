stop();
if(filler)
{
   container.attachMovie("White", "white", 0);
   nextFrame();
}
else
{
   loader = new MovieClipLoader();
   loader.onLoadInit = function()
   {
      nextFrame();
   };
   loader.loadClip(imageURL, container);
}
