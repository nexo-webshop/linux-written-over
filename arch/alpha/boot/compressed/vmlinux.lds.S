#include <asm-generic/vmlinux.lds.h>
#include <asm/page.h>
#include <asm/setup.h>

OUTPUT_FORMAT("elf64-alpha")
OUTPUT_ARCH(alpha)
ENTRY(__start)

SECTIONS
{

	. = START_ADDR;

	.head.text : {
		_head = .;
		HEAD_TEXT
		_ehead = .;
	}

	. = ALIGN(8);
	.rodata.compressed : {
		*(.rodata.compressed)
	}

	. = ALIGN(PAGE_SIZE);
	.text : {
		_text = .;
		*(.text)
		*(.text.*)
		_etext = .;
	}
	. = ALIGN(8);
	.rodata : {
		*(.rodata)
		*(.rodata.*)
	}
	. = ALIGN(8);
	.data : {
		*(.data)
		*(.data.*)
	}
	.got : {
		*(.got)
	}
	.sdata : {
		*(.sdata)
	}

	. = ALIGN(8);
	.bss : {
		_bss = .;
		*(.sbss)
		*(.scommon)
		*(.bss)
		*(.bss.*)
		*(COMMON)
		. = ALIGN(8);
		_ebss = .;
	}

	STABS_DEBUG
	DWARF_DEBUG
	ELF_DETAILS

	DISCARDS
	/DISCARD/ : {
		*(.eh_frame)
		*(.modinfo)
		*(.note)
		*(.note.*)
	}
}
