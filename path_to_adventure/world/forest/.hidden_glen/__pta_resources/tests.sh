# Avoid duplicate inclusion
if [[ -v __pta_glen_test_imported ]]; then
    return 0
fi
__pta_glen_test_imported="defined"

GLEN="$WORLD/forest/.hidden_glen"

function test_glen_treasure {
    CHEST="$WORLD/cottage/treasure_chest"
    mkdir -p "$CHEST"
    __pta_test_points_for 4 mv "$GLEN/.treasure_glen" "$CHEST"
}

function test_glen_frog {
    __pta_test_points_for 4 mv "$GLEN/frog" "$GLEN/elkimer"
}

__pta_test_add_test glen_treasure test_glen_treasure
__pta_test_add_test glen_frog test_glen_frog
