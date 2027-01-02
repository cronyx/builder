#!/bin/sh

# The reset button's pad 60: function 0 is SADC_XAIN1, 1 is GPIO 27.
devmem 0xf0000170 32 $(( ($(devmem 0xf0000170) & ~0x0f000000) | 0x01000000 ))
