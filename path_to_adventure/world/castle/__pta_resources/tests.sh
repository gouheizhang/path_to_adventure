# Avoid duplicate inclusion
if [[ -v __pta_castle_test_imported ]]; then
    return 0
fi
__pta_castle_test_imported="defined"

CASTLE="$WORLD/castle"

function test_library_door {
    __pta_test_points_for 3 sudo chmod +rwx "$CASTLE/library"
}

function test_catacomb_riddle {
    CHEST="$WORLD/cottage/treasure_chest"
    mkdir -p "$CHEST"
    local answer=$(grep Mimir $CASTLE/library/*txt* | wc -l)
    __pta_test_points_for 6 mv "$CASTLE/library/catacombs/$answer/treasure_$answer" "$CHEST/"
}

__pta_test_add_test castle_library_0_door test_library_door
__pta_test_add_test castle_library_catacomb_riddle test_catacomb_riddle