# Avoid duplicate inclusion
if [[ -v __pta_cottage_test_imported ]]; then
    return 0
fi
__pta_cottage_test_imported="defined"

COTTAGE="$WORLD/cottage"

function test_cottage_chest {
    __pta_test_points_for 1 mkdir "$COTTAGE/treasure_chest"
}

function test_cottage_name {
    __pta_test_points_for 1 touch "$COTTAGE/name.txt"
}

__pta_test_add_test 00_cottage_chest test_cottage_chest
__pta_test_add_test cottage_name test_cottage_name