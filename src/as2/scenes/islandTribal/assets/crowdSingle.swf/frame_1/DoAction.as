skinFrame = Math.ceil(Math.random() * 3);
hairFrame = Math.ceil(Math.random() * 5);
shirtFrame = Math.ceil(Math.random() * 5);
hairColors = [0, 14919215, 4406061, 13196340, 7297337, 3746076];
hairColorIndex = Math.floor(Math.random() * hairColors.length);
if(skinFrame == 3)
{
   hairColorIndex = 0;
}
hairColor = hairColors[hairColorIndex];
framesArray = [1, 10, 19, 21, 31, 38];
