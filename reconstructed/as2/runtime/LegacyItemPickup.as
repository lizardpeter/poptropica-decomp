// Reconstructed from the legacy AVM1 scene runtime embedded in sceneCity.swf.
// This is the generic AS2 world-item collision/pickup contract.

function itemHit(hitClip:MovieClip):Void {
    if (!_root.camera.scene._visible) {
        return;
    }

    if (!hitClip.hit.hitTest(player.hit)) {
        return;
    }

    // The retail guard is on the actor running itemHit(), not on the item.
    // NPC/character instances therefore cannot collect world inventory.
    if (this.npc || this.isChar) {
        return;
    }

    player.speed = 0;
    player.vSpeed = 0;

    var item:Number = hitClip.item;

    player.avatar.getItem(item);

    camera.scene.pickedItem = item;
    camera.scene.popup("getcard.swf");

    if (hitClip.getItemFunction != undefined) {
        hitClip.getItemFunction();
    }

    // Early Poptropica's item 5 is the Jet Pack. Retail equips it
    // immediately when the world pickup is collected.
    if (item == 5) {
        player.avatar.packFrame = "jet";
        player.avatar.setParts();
        player.avatar.savePartsToSO();
    }

    hitClip._visible = false;
    hitClip.id = undefined;
    hitClip.removeMovieClip();
}
