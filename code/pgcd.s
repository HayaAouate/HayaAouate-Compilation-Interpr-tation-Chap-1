	.file	"pgcd.c"
	.text
	.globl	pgcd
	.type	pgcd, @function
pgcd:
.LFB0:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	subl	$16, %esp
	call	__x86.get_pc_thunk.ax
	addl	$_GLOBAL_OFFSET_TABLE_, %eax
	jmp	.L2
.L4:
	movl	8(%ebp), %eax
	cmpl	12(%ebp), %eax
	jge	.L3
	movl	12(%ebp), %eax
	movl	%eax, -4(%ebp)
	movl	8(%ebp), %eax
	movl	%eax, 12(%ebp)
	movl	-4(%ebp), %eax
	movl	%eax, 8(%ebp)
.L3:
	movl	12(%ebp), %eax
	subl	%eax, 8(%ebp)
.L2:
	cmpl	$0, 8(%ebp)
	jne	.L4
	movl	12(%ebp), %eax
	leave
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE0:
	.size	pgcd, .-pgcd
	.section	.text.__x86.get_pc_thunk.ax,"axG",@progbits,__x86.get_pc_thunk.ax,comdat
	.globl	__x86.get_pc_thunk.ax
	.hidden	__x86.get_pc_thunk.ax
	.type	__x86.get_pc_thunk.ax, @function
__x86.get_pc_thunk.ax:
.LFB1:
	.cfi_startproc
	movl	(%esp), %eax
	ret
	.cfi_endproc
.LFE1:
	.ident	"GCC: (Debian 14.3.0-5) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
