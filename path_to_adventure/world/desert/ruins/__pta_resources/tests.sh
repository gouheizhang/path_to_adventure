# Avoid duplicate inclusion
if [[ -v __pta_ruins_test_imported ]]; then
    return 0
fi
__pta_ruins_test_imported="defined"

RUINS="$WORLD/desert/ruins"

function __pta_touch_wateringhole {
    touch $(ls -t "$ruins/wateringhole"* | tail -n1)
}

function test_ruins_treasure {
    CHEST="$WORLD/cottage/treasure_chest"
    mkdir -p "$CHEST"
    __pta_test_points_for 2 mv "$RUINS/.treasure_ruins" "$CHEST/"
}

function test_ruins_skeletons_removed {
    __pta_test_points_for 2 rm "$RUINS"/*skeleton*
}

__pta_test_add_test ruins_treasure test_ruins_treasure
__pta_test_add_test ruins_skeletons test_ruins_skeletons_removed