# Avoid duplicate inclusion
if [[ -v __pta_forest_test_imported ]]; then
    return 0
fi
__pta_forest_test_imported="defined"

FOREST="$WORLD/forest"

function test_forest_bonus {
    __pta_test_points_for 4 mv "$FOREST/old_man" "$FOREST/odin"
}

__pta_test_add_test forest_bonus test_forest_bonus