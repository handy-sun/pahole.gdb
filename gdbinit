#
# C++ related beautifiers (optional)
#

set print pretty on
set print object on
set print static-members on
set print vtbl on
set print demangle on
set demangle-style gnu-v3
set print sevenbit-strings off
set python print-stack full

python
import posixpath
import os
import sys
abs_path=''
if posixpath.islink(__file__):
    result = os.readlink(__file__)
    combine_path = os.path.join(os.path.dirname(__file__), result)
    normal_path = os.path.normpath(combine_path)
    print("normal_path:", normal_path)
    # print('final_dir:', os.path.dirname(normal_path))
    abs_path = os.path.dirname(normal_path)
else:
    abs_path = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, abs_path)
import offsets
import pahole
end
