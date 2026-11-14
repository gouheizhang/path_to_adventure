# Avoid duplicate inclusion
if [[ -v __pta_desert_test_imported ]]; then
    return 0
fi
__pta_desert_test_imported="defined"

DESERT="$WORLD/desert"

function __pta_touch_wateringhole {
    touch $(ls -t "$DESERT/wateringhole"* | tail -n1)
}

function test_desert_wateringhole {
    __pta_test_points_for 4 __pta_touch_wateringhole
}

__pta_test_add_test desert_wateringhole test_desert_wateringhole