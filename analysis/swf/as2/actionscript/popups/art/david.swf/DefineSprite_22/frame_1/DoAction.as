function sizeBubbles()
{
   txtBox._width = fld._width + padding;
   txtBox._height = fld._height + padding;
   fld._y = txtBox._y - fld._height - padding / 2;
}
padding = 10;
fld.autoSize = "center";
