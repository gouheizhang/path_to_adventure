# Avoid duplicate inclusion
if [[ -v __pta_cave_test_imported ]]; then
    return 0
fi
__pta_cave_test_imported="defined"

CAVE="$WORLD/forest/cave"

function test_cave_treasure {
    CHEST="$WORLD/cottage/treasure_chest"
    mkdir -p "$CHEST"
    __pta_test_points_for 2 mv "$CAVE/treasure_cave" "$CHEST"
}

function test_cave_collapse {
    __pta_test_points_for 2 rm -rf "${CAVE}"
}

__pta_test_add_test cave_0_treasure test_cave_treasure
__pta_test_add_test cave_collapse test_cave_collapse
