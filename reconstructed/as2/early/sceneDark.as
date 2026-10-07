// Reconstructed from preserved AVM1 bytecode in sceneDark.swf.
// Semantic reconstruction. The Glow Stick branch and avatar blackout behavior
// below follow the recovered AVM1 action order.

var lighted:Boolean = false;

function init():Void {
    char.avatar.hideObtainedItems();

    if (char.avatar.checkItem(4)) {
        lighted = true;
    }

    if (lighted) {
        black._visible = false;
        ground1.id = undefined;

        // Retail uses avatar item frame 2 while the Glow Stick is active.
        char.avatar.itemFrame = 2;
        char.avatar.setParts();
        return;
    }

    black._visible = true;
    ground1.id = "hit";

    light._visible = false;
    fg._visible = false;

    rope1.id = undefined;
    rope2.id = undefined;
    rope3.id = undefined;

    // The unlit room silhouettes the avatar completely.
    char.avatar.skinColor = "0x000000";
    char.avatar.lineColor = "0x000000";
    char.avatar.head.mouth._visible = false;
    char.avatar.setParts();

    setBlack = new Color(char.avatar.hair);
    setBlack.setRGB(0);

    setBlack = new Color(char.avatar.body.shirt);
    setBlack.setRGB(0);

    setBlack = new Color(char.avatar.body.pants);
    setBlack.setRGB(0);

    setBlack = new Color(char.avatar.pack);
    setBlack.setRGB(0);

    setBlack = new Color(char.avatar.item);
    setBlack.setRGB(0);

    setBlack = new Color(char.avatar.head.marks);
    setBlack.setRGB(0);

    setBlack = new Color(char.avatar.head.mouth);
    setBlack.setRGB(0);

    setBlack = new Color(char.avatar.head.facial);
    setBlack.setRGB(0);

    setBlack = new Color(char.avatar.body.overshirt);
    setBlack.setRGB(0);

    setBlack = new Color(char.avatar.body.overpants);
    setBlack.setRGB(0);
}

function initChars():Void {
    char.createBackPlayer();
    char.avatar.nextFrame();
    nextFrame();
}

baseGround = 2156;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2400;
upLimit = 0;
downLimit = 2200;
roomName = "Dark Room";
roomNo = 6;
hasItems = false;

_root.makeBackground();
_root.makeBackdrop();
