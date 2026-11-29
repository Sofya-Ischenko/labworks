	.file	"l7v2.c"
	.text
	.p2align 4
	.type	mul.constprop.0, @function
mul.constprop.0:
.LFB43:
	.cfi_startproc
	pushq	%rbx                      // Сохраняем регистр rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rsi, %rax                // rax = A (второй аргумент, rsi)
	movq	%rdi, %r9                 // r9 = B (первый аргумент, rdi)
	movq	%rdx, %r10                // r10 = C (третий аргумент, rdx)
	xorl	%r11d, %r11d              // r11d = 0 (счётчик обработанных элементов)
	leaq	16777216(%rax), %rbx      // rbx = A + 16777216 (адрес конца матрицы A) (16777216 = 2048 * 2048 * 4 (размер матрицы в байтах))
	pxor	%xmm3, %xmm3              // xmm3 = 0
	subq	$48, %rsp                 // 48 байт на стеке под временные s[4]
	.cfi_def_cfa_offset 64
	movq	%fs:40, %rcx             
	movq	%rcx, 40(%rsp)
	xorl	%ecx, %ecx
	leaq	16(%rsp), %rdi            // rdi = указатель на s[4] (результат)
	leaq	12(%rsp), %rsi            // rsi = указатель на a_val (скаляр)
	.p2align 4,,10 
	.p2align 3
.L2:
	movq	%rbx, %rcx                // rcx = адрес конца матрицы A
	xorl	%r8d, %r8d                // r8d = 0
	.p2align 4,,10
	.p2align 3
.L4:
	movaps	%xmm3, 16(%rsp)           // Обнуляем s[4] (записываем 4 нуля)
	leaq	-16777216(%rcx), %rax     // rax = rcx - 16777216 (адрес текущей строки A)
	movq	%r9, %rdx                 // rdx = B (указатель на матрицу B)
	.p2align 4,,10
	.p2align 3
.L3: 
	movss	(%rdx), %xmm0             // xmm0 = A[i][k]                                             Читает 4 байта
	movss	%xmm0, 12(%rsp)           // сохраняем A[i][k] в стек                                   Записывает 4 байта
#APP
# 18 "l7v2.c" 1
	movups (%rax), %xmm1              // xmm1 = 4 элемента из B                                     Читает 16 байт
	movss (%rsi), %xmm2               // xmm2 = A[i][k]                                             Читает 4 байта
	shufps $0, %xmm2, %xmm2           // размножаем A[i][k]
	movups (%rdi), %xmm0              // xmm0 = сумма s                                             Читает 16 байт
	mulps %xmm2, %xmm1                // xmm1 = B * A
	addps %xmm1, %xmm0                // xmm0 = s + B*A
	movups %xmm0, (%rdi)              // сохраняем s обратно в стек                                 Записывает 16 байт
	
# 0 "" 2
#NO_APP
	addq	$8192, %rax               // rax += 8192 (следующая строка B: 2048 * 4 = 8192)
	addq	$4, %rdx                  // rdx += 4 (следующий элемент A)
	cmpq	%rax, %rcx                // Проверяем, не конец ли
	jne	.L3                           // Повторяем цикл
	movaps	16(%rsp), %xmm1           // xmm1 = результат s[4]
	addq	$16, %rcx                 // rcx += 16 (следующие 4 столбца)
	movups	%xmm1, (%r10,%r8,4)       // C[j] = результат
	addq	$4, %r8                   // r8 += 4 (следующие 4 элемента в строке)
	cmpq	$2048, %r8                // Проверяем, не обработали ли всю строку
	jne	.L4                           // Повторяем для следующих 4 столбцов
	addl	$2048, %r11d              // r11d += 2048 (следующая строка A)
	addq	$8192, %r10               // r10 += 8192 (следующая строка C)
	addq	$8192, %r9                // r9 += 8192 (следующая строка B)
	cmpl	$4194304, %r11d           // r11d == 2048 * 2048? (конец матрицы)
	jne	.L2                           // Повторяем для следующих строк
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L11
	addq	$48, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
.L11:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE43:
	.size	mul.constprop.0, .-mul.constprop.0
	.p2align 4
	.globl	mul
	.type	mul, @function




mul:
.LFB39:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$200, %rsp
	.cfi_def_cfa_offset 256
	movq	%rdi, 40(%rsp)
	movq	%rsi, 56(%rsp)
	movq	%rdx, 128(%rsp)
	movq	%fs:40, %rax
	movq	%rax, 184(%rsp)
	xorl	%eax, %eax
	testl	%ecx, %ecx
	jle	.L12
	movl	%ecx, %r15d
	movq	%rdi, %rbx
	leal	-3(%rcx), %r12d
	movslq	%ecx, %rdi
	leal	-4(%rcx), %ecx
	movq	%rdx, %r9
	xorl	%r8d, %r8d
	movq	%rdi, %rbp
	shrl	$2, %ecx
	movl	%r8d, 32(%rsp)
	salq	$4, %rbp
	xorl	%r14d, %r14d
	leaq	0(,%rdi,4), %rax
	movl	$0, 52(%rsp)
	pxor	%xmm3, %xmm3
	leaq	160(%rsp), %rsi
	leaq	(%rax,%rbx), %rdx
	leal	4(,%rcx,4), %ebx
	movl	%r15d, %ecx
	movq	%rdi, 136(%rsp)
	movl	%ebx, 116(%rsp)
	leal	-1(%r15), %ebx
	shrl	$2, %ecx
	movl	%ebx, 28(%rsp)
	movl	%r15d, %ebx
	salq	$4, %rcx
	andl	$-4, %ebx
	movq	%rcx, 120(%rsp)
	leaq	(%rdi,%rdi,2), %rcx
	movl	%ebx, 48(%rsp)
	movl	%r15d, %ebx
	leaq	0(,%rcx,4), %r13
	leaq	156(%rsp), %rcx
	andl	$3, %ebx
	movl	%ebx, 36(%rsp)
	movq	%r9, %rbx
	.p2align 4,,10
	.p2align 3
.L14:
	movq	40(%rsp), %rdi
	movq	56(%rsp), %r11
	xorl	%r10d, %r10d
	addq	%r14, %rdi
	movq	%rdi, 8(%rsp)
	cmpl	$3, %r15d
	jle	.L37
	.p2align 4,,10
	.p2align 3
.L16:
	movaps	%xmm3, 160(%rsp)
	movq	%rdi, %r8
	movq	%r11, %r9
	.p2align 4,,10
	.p2align 3
.L15:
	movss	(%r8), %xmm0         
	movss	%xmm0, 156(%rsp)        
#APP
# 18 "l7v2.c" 1
	movups (%r9), %xmm1
	movss (%rcx), %xmm2
	shufps $0, %xmm2, %xmm2
	movups (%rsi), %xmm0
	mulps %xmm2, %xmm1
	addps %xmm1, %xmm0
	movups %xmm0, (%rsi)
	
# 0 "" 2
#NO_APP
	addq	$4, %r8
	addq	%rax, %r9
	cmpq	%rdx, %r8
	jne	.L15
	movaps	160(%rsp), %xmm6
	addq	$16, %r11
	movups	%xmm6, (%rbx,%r10,4)
	addq	$4, %r10
	cmpl	%r10d, %r12d
	jg	.L16
	movl	116(%rsp), %edi
	cmpl	%edi, %r15d
	jle	.L17
	movslq	%edi, %r11
.L24:
	movq	120(%rsp), %rdi
	movq	8(%rsp), %r10
	movq	%rax, 72(%rsp)
	movq	56(%rsp), %r8
	movq	%rdx, 80(%rsp)
	addq	%rdi, %r10
	movq	128(%rsp), %rdi
	movq	%rsi, 96(%rsp)
	movq	%rcx, 104(%rsp)
	leaq	(%r8,%r11,4), %r9
	addq	%r14, %rdi
	movq	%rbx, 64(%rsp)
	movl	52(%rsp), %ebx
	movq	%rdi, 16(%rsp)
	movq	136(%rsp), %rdi
	movl	%r12d, 112(%rsp)
	movq	40(%rsp), %r12
	movq	%r14, 88(%rsp)
	movq	%r8, %r14
.L18:
	cmpl	$2, 28(%rsp)
	movl	%r11d, %esi
	jbe	.L26
	movq	8(%rsp), %rdx
	movq	%r9, %rax
	pxor	%xmm1, %xmm1
	.p2align 4,,10
	.p2align 3
.L20:
	movss	(%rax,%r13), %xmm0
	movss	(%rax,%rdi,8), %xmm2
	addq	$16, %rdx
	movss	(%rax,%rdi,4), %xmm4
	movups	-16(%rdx), %xmm5
	unpcklps	%xmm0, %xmm2
	movss	(%rax), %xmm0
	addq	%rbp, %rax
	unpcklps	%xmm4, %xmm0
	movlhps	%xmm2, %xmm0
	mulps	%xmm5, %xmm0
	addss	%xmm0, %xmm1
	movaps	%xmm0, %xmm2
	shufps	$85, %xmm0, %xmm2
	addss	%xmm1, %xmm2
	movaps	%xmm0, %xmm1
	unpckhps	%xmm0, %xmm1
	shufps	$255, %xmm0, %xmm0
	addss	%xmm2, %xmm1
	addss	%xmm0, %xmm1
	cmpq	%r10, %rdx
	jne	.L20
	movl	36(%rsp), %eax
	testl	%eax, %eax
	je	.L19
	movl	48(%rsp), %eax
.L22:
	movl	%r15d, %edx
	leal	(%rax,%rbx), %r8d
	imull	%eax, %edx
	movslq	%r8d, %r8
	movss	(%r12,%r8,4), %xmm0
	leal	(%rdx,%rsi), %ecx
	movslq	%ecx, %rcx
	mulss	(%r14,%rcx,4), %xmm0
	leal	1(%rax), %ecx
	addss	%xmm0, %xmm1
	cmpl	%ecx, %r15d
	jle	.L19
	addl	%r15d, %edx
	addl	%ebx, %ecx
	addl	$2, %eax
	leal	(%rsi,%rdx), %r8d
	movslq	%ecx, %rcx
	movslq	%r8d, %r8
	movss	(%r14,%r8,4), %xmm0
	mulss	(%r12,%rcx,4), %xmm0
	addss	%xmm0, %xmm1
	cmpl	%eax, %r15d
	jle	.L19
	addl	%r15d, %edx
	addl	%ebx, %eax
	addl	%esi, %edx
	cltq
	movslq	%edx, %rdx
	movss	(%r14,%rdx,4), %xmm0
	mulss	(%r12,%rax,4), %xmm0
	addss	%xmm0, %xmm1
.L19:
	movq	16(%rsp), %rax
	addq	$4, %r9
	movss	%xmm1, (%rax,%r11,4)
	addq	$1, %r11
	cmpl	%r11d, %r15d
	jg	.L18
	movq	64(%rsp), %rbx
	movl	112(%rsp), %r12d
	movq	72(%rsp), %rax
	movq	80(%rsp), %rdx
	movq	88(%rsp), %r14
	movq	96(%rsp), %rsi
	movq	104(%rsp), %rcx
.L17:
	addl	$1, 32(%rsp)
	movl	32(%rsp), %edi
	addq	%rax, %rbx
	addq	%rax, %rdx
	addl	%r15d, 52(%rsp)
	addq	%rax, %r14
	cmpl	%edi, %r15d
	jne	.L14
.L12:
	movq	184(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L38
	addq	$200, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
.L26:
	.cfi_restore_state
	xorl	%eax, %eax
	pxor	%xmm1, %xmm1
	jmp	.L22
.L37:
	xorl	%r11d, %r11d
	jmp	.L24
.L38:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE39:
	.size	mul, .-mul
	.p2align 4
	.globl	add_matrix
	.type	add_matrix, @function





add_matrix:
.LFB40:
	.cfi_startproc
	endbr64
	movq	%rsi, %r8
	movl	%edx, %esi
	imull	%edx, %esi
	cmpl	$3, %esi
	jle	.L65
	leal	-4(%rsi), %r9d
	movq	%rdi, %rax
	movq	%r8, %rdx
	shrl	$2, %r9d
	movl	%r9d, %ecx
	salq	$4, %rcx
	leaq	16(%rdi,%rcx), %rcx
	.p2align 4,,10
	.p2align 3
.L43:
#APP
# 54 "l7v2.c" 1
	movups (%rax), %xmm0
	movups (%rdx), %xmm1
	addps %xmm1, %xmm0
	movups %xmm0, (%rax)
	
# 0 "" 2
#NO_APP
	addq	$16, %rax
	addq	$16, %rdx
	cmpq	%rcx, %rax
	jne	.L43
	leal	4(,%r9,4), %eax
	cmpl	%eax, %esi
	jle	.L39
	movl	%esi, %edx
	movslq	%eax, %r9
	subl	%eax, %edx
	cmpl	$1, %edx
	je	.L41
	leaq	0(,%r9,4), %rcx
	leaq	(%rdi,%rcx), %r10
	leaq	4(%r8,%rcx), %r11
	movq	%r10, %rcx
	subq	%r11, %rcx
	cmpq	$8, %rcx
	ja	.L66
.L41:
	leaq	0(,%r9,4), %rdx
	leaq	(%rdi,%rdx), %rcx
	movss	(%rcx), %xmm0
	addss	(%r8,%r9,4), %xmm0
	movss	%xmm0, (%rcx)
	leal	1(%rax), %ecx
	cmpl	%ecx, %esi
	jle	.L39
	leaq	4(%rdi,%rdx), %rcx
	movss	(%rcx), %xmm0
	addss	4(%r8,%rdx), %xmm0
	movss	%xmm0, (%rcx)
	leal	2(%rax), %ecx
	cmpl	%ecx, %esi
	jle	.L39
	leaq	8(%rdi,%rdx), %rcx
	addl	$3, %eax
	movss	(%rcx), %xmm0
	addss	8(%r8,%rdx), %xmm0
	movss	%xmm0, (%rcx)
	cmpl	%eax, %esi
	jle	.L39
	leaq	12(%rdi,%rdx), %rax
	movss	(%rax), %xmm0
	addss	12(%r8,%rdx), %xmm0
	movss	%xmm0, (%rax)
.L39:
	ret
	.p2align 4,,10
	.p2align 3
.L66:
	leal	-1(%rdx), %ecx
	cmpl	$2, %ecx
	jbe	.L50
	movups	(%r8,%r9,4), %xmm0
	movups	(%r10), %xmm2
	movl	%edx, %ecx
	andl	$-4, %ecx
	addps	%xmm2, %xmm0
	addl	%ecx, %eax
	movups	%xmm0, (%r10)
	testb	$3, %dl
	je	.L39
	subl	%ecx, %edx
	cmpl	$1, %edx
	je	.L46
.L44:
	addq	%r9, %rcx
	leaq	(%rdi,%rcx,4), %rsi
	movq	(%r8,%rcx,4), %xmm0
	movq	(%rsi), %xmm1
	addps	%xmm1, %xmm0
	movlps	%xmm0, (%rsi)
	testb	$1, %dl
	je	.L39
	andl	$-2, %edx
	addl	%edx, %eax
.L46:
	cltq
	leaq	(%rdi,%rax,4), %rdx
	movss	(%rdx), %xmm0
	addss	(%r8,%rax,4), %xmm0
	movss	%xmm0, (%rdx)
	ret
	.p2align 4,,10
	.p2align 3
.L65:
	xorl	%eax, %eax
	xorl	%r9d, %r9d
	cmpl	$1, %esi
	je	.L41
	ret
.L50:
	xorl	%ecx, %ecx
	jmp	.L44
	.cfi_endproc
.LFE40:
	.size	add_matrix, .-add_matrix
	.p2align 4
	.globl	check_inverse
	.type	check_inverse, @function






check_inverse:
.LFB41:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rsi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdi, %r12
	movl	%edx, %edi
	imull	%edx, %edi
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	movl	%edx, %ebx
	movslq	%edi, %rdi
	salq	$2, %rdi
	subq	$24, %rsp
	.cfi_def_cfa_offset 64
	call	malloc@PLT
	movl	%ebx, %ecx
	movq	%r13, %rsi
	movq	%r12, %rdi
	movq	%rax, %rdx
	movq	%rax, %rbp
	call	mul
	testl	%ebx, %ebx
	jle	.L73
	movslq	%ebx, %rdi
	movss	.LC2(%rip), %xmm4
	movq	%rbp, %rsi
	xorl	%ecx, %ecx
	leaq	0(,%rdi,4), %r8
	pxor	%xmm2, %xmm2
	movss	.LC3(%rip), %xmm3
	.p2align 4,,10
	.p2align 3
.L72:
	xorl	%edx, %edx
	jmp	.L71
	.p2align 4,,10
	.p2align 3
.L69:
	movss	(%rsi,%rdx,4), %xmm0
	addq	$1, %rdx
	subss	%xmm1, %xmm0
	andps	%xmm3, %xmm0
	maxss	%xmm2, %xmm0
	movaps	%xmm0, %xmm2
	cmpq	%rdx, %rdi
	je	.L79
.L71:
	pxor	%xmm1, %xmm1
	cmpl	%edx, %ecx
	jne	.L69
	movaps	%xmm4, %xmm1
	jmp	.L69
	.p2align 4,,10
	.p2align 3
.L79:
	addl	$1, %ecx
	addq	%r8, %rsi
	cmpl	%ecx, %ebx
	jne	.L72
.L68:
	movq	%rbp, %rdi
	movss	%xmm2, 12(%rsp)
	call	free@PLT
	movss	12(%rsp), %xmm2
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	movaps	%xmm2, %xmm0
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
.L73:
	.cfi_restore_state
	pxor	%xmm2, %xmm2
	jmp	.L68
	.cfi_endproc
.LFE41:
	.size	check_inverse, .-check_inverse
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC9:
	.string	"\320\234\320\270\320\275\320\270\320\274\320\260\320\273\321\214\320\275\320\276\320\265 \320\262\321\200\320\265\320\274\321\217 (\320\270\320\267 5 \320\267\320\260\320\277\321\203\321\201\320\272\320\276\320\262): %.6f \321\201\320\265\320\272\n"
	.align 8
.LC10:
	.string	"\320\234\320\260\320\272\321\201\320\270\320\274\320\260\320\273\321\214\320\275\320\260\321\217 \320\277\320\276\320\263\321\200\320\265\321\210\320\275\320\276\321\201\321\202\321\214 (M=%d): %e\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB42:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movl	$16777216, %edi
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$136, %rsp
	.cfi_def_cfa_offset 192
	movq	%fs:40, %rax
	movq	%rax, 120(%rsp)
	xorl	%eax, %eax
	call	malloc@PLT
	movl	$16777216, %edi
	movq	%rax, %rbp
	call	malloc@PLT
	movl	$16777216, %edi
	leaq	16785408(%rbp), %r14
	movq	%rax, %r12
	movq	%r14, %r15
	call	malloc@PLT
	movl	$16777216, %edi
	movq	%rax, 16(%rsp)
	call	malloc@PLT
	movl	$16777216, %edi
	movq	%rax, 8(%rsp)
	call	malloc@PLT
	movl	$16777216, %edi
	movq	%rax, (%rsp)
	call	malloc@PLT
	movsd	.LC5(%rip), %xmm0
	movl	$5, 44(%rsp)
	movq	%rax, %rbx
	leaq	80(%rsp), %rax
	movss	.LC2(%rip), %xmm5
	movss	.LC7(%rip), %xmm7
	movq	%rax, 48(%rsp)
	leaq	8192(%rbp), %rax
	leaq	16777216(%rbx), %r13
	movq	%rbx, %r14
	movq	%rax, 56(%rsp)
	leaq	96(%rsp), %rax
	movq	%rbp, %rbx
	shufps	$0, %xmm5, %xmm5
	movq	%rax, 64(%rsp)
	leaq	16777216(%rbp), %rax
	movq	%rax, 24(%rsp)
	movsd	%xmm0, 32(%rsp)
.L81:
	movq	24(%rsp), %rdx
	movq	%rbx, %r9
	movq	%rbx, %rax
	movq	%rdx, %rbp
	subq	%rbx, %rdx
	andl	$16, %edx
	je	.L82
	movups	%xmm5, (%rbx)
	leaq	16(%rbx), %rax
	cmpq	%rax, 24(%rsp)
	je	.L123
.L82:
	movups	%xmm5, (%rax)
	addq	$32, %rax
	movups	%xmm5, -16(%rax)
	cmpq	%rax, 24(%rsp)
	jne	.L82
.L123:
	movq	%r15, %rdx
	movq	%rbx, %rax
	subq	%rbx, %rdx
	andl	$4, %edx
	je	.L83
	leaq	8196(%rbx), %rax
	movss	%xmm7, (%rbx)
	cmpq	%r15, %rax
	je	.L122
.L83:
	movss	%xmm7, (%rax)
	addq	$16392, %rax
	movss	%xmm7, -8196(%rax)
	cmpq	%r15, %rax
	jne	.L83
.L122:
	movq	48(%rsp), %rsi
	movl	$1, %edi
	movq	%r9, 72(%rsp)
	call	clock_gettime@PLT
	pxor	%xmm9, %xmm9
	movq	56(%rsp), %rsi
	xorl	%edi, %edi
	movq	72(%rsp), %r9
	movaps	%xmm9, %xmm8
	movss	.LC3(%rip), %xmm4
	.p2align 4,,10
	.p2align 3
.L84:
	pxor	%xmm3, %xmm3
	leaq	-8192(%rsi), %rax
	movq	%r9, %rdx
	movaps	%xmm3, %xmm2
	.p2align 4,,10
	.p2align 3
.L85:
	movss	(%rdx), %xmm1
	addq	$4, %rax
	addq	$8192, %rdx
	andps	%xmm4, %xmm1
	addss	%xmm1, %xmm2
	movss	-4(%rax), %xmm1
	andps	%xmm4, %xmm1
	addss	%xmm1, %xmm3
	cmpq	%rax, %rsi
	jne	.L85
	maxss	%xmm8, %xmm2
	maxss	%xmm9, %xmm3
	addl	$1, %edi
	addq	$4, %r9
	addq	$8192, %rsi
	movaps	%xmm2, %xmm8
	movaps	%xmm3, %xmm9
	cmpl	$2048, %edi
	jne	.L84
	mulss	%xmm3, %xmm2
	movq	%r12, %rdi
	xorl	%esi, %esi
	.p2align 4,,10
	.p2align 3
.L89:
	leaq	-16777216(%rbp), %rax
	movq	%rdi, %rdx
	.p2align 4,,10
	.p2align 3
.L90:
	movss	(%rax), %xmm1
	addq	$8192, %rax
	addq	$4, %rdx
	divss	%xmm2, %xmm1
	movss	%xmm1, -4(%rdx)
	cmpq	%rax, %rbp
	jne	.L90
	addl	$1, %esi
	addq	$8192, %rdi
	addq	$4, %rbp
	cmpl	$2048, %esi
	jne	.L89
	movq	(%rsp), %rbp
	movq	%rbx, %rsi
	movq	%r12, %rdi
	movq	%rbp, %rdx
	call	mul.constprop.0
	movq	16(%rsp), %rsi
	movq	%rbp, %rdx
	xorl	%edi, %edi
	movdqa	.LC8(%rip), %xmm6
	movaps	.LC6(%rip), %xmm5
	.p2align 4,,10
	.p2align 3
.L93:
	movd	%edi, %xmm0
	movdqa	.LC4(%rip), %xmm2
	xorl	%eax, %eax
	pshufd	$0, %xmm0, %xmm3
	.p2align 4,,10
	.p2align 3
.L92:
	movdqa	%xmm2, %xmm1
	movups	(%rdx,%rax), %xmm0
	paddd	%xmm6, %xmm2
	pcmpeqd	%xmm3, %xmm1
	andps	%xmm5, %xmm1
	subps	%xmm0, %xmm1
	movups	%xmm1, (%rsi,%rax)
	addq	$16, %rax
	cmpq	$8192, %rax
	jne	.L92
	addl	$1, %edi
	addq	$8192, %rdx
	addq	$8192, %rsi
	cmpl	$2048, %edi
	jne	.L93
	movq	8(%rsp), %rdx
	xorl	%eax, %eax
.L94:
	movups	(%r12,%rax), %xmm1
	movups	%xmm1, (%r14,%rax)
	movups	%xmm1, (%rdx,%rax)
	addq	$16, %rax
	cmpq	$16777216, %rax
	jne	.L94
	movl	$9, %ebp
.L96:
	movq	(%rsp), %rdx
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdi
	call	mul.constprop.0
	movq	(%rsp), %rdx
	movq	%r14, %rax
.L95:
#APP
# 54 "l7v2.c" 1
	movups (%rax), %xmm0
	movups (%rdx), %xmm1
	addps %xmm1, %xmm0
	movups %xmm0, (%rax)
	
# 0 "" 2
#NO_APP
	addq	$16, %rax
	addq	$16, %rdx
	cmpq	%rax, %r13
	jne	.L95
	movq	(%rsp), %rsi
	movq	8(%rsp), %rdi
	movl	$16777216, %edx
	call	memcpy@PLT
	subl	$1, %ebp
	jne	.L96
	movq	64(%rsp), %rsi
	movl	$1, %edi
	call	clock_gettime@PLT
	movq	104(%rsp), %rax
	pxor	%xmm1, %xmm1
	subq	88(%rsp), %rax
	cvtsi2sdq	%rax, %xmm1
	pxor	%xmm2, %xmm2
	movq	96(%rsp), %rax
	subq	80(%rsp), %rax
	cvtsi2sdq	%rax, %xmm2
	subl	$1, 44(%rsp)
	divsd	.LC5(%rip), %xmm1
	movaps	.LC6(%rip), %xmm5
	movss	.LC7(%rip), %xmm7
	addsd	%xmm2, %xmm1
	minsd	32(%rsp), %xmm1
	movsd	%xmm1, 32(%rsp)
	jne	.L81
	movapd	%xmm1, %xmm0
	movl	$2, %edi
	movl	$1, %eax
	leaq	.LC9(%rip), %rsi
	call	__printf_chk@PLT
	movl	$2048, %edx
	movq	%r14, %rsi
	movq	%rbx, %rdi
	call	check_inverse
	movl	$10, %edx
	movl	$2, %edi
	leaq	.LC10(%rip), %rsi
	movl	$1, %eax
	cvtss2sd	%xmm0, %xmm0
	call	__printf_chk@PLT
	movq	%rbx, %rdi
	call	free@PLT
	movq	%r12, %rdi
	call	free@PLT
	movq	16(%rsp), %rdi
	call	free@PLT
	movq	8(%rsp), %rdi
	call	free@PLT
	movq	(%rsp), %rdi
	call	free@PLT
	movq	%r14, %rdi
	call	free@PLT
	movq	120(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L128
	addq	$136, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
.L128:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE42:
	.size	main, .-main
	.set	.LC2,.LC6
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC3:
	.long	2147483647
	.long	0
	.long	0
	.long	0
	.align 16
.LC4:
	.long	0
	.long	1
	.long	2
	.long	3
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC5:
	.long	0
	.long	1104006501
	.section	.rodata.cst16
	.align 16
.LC6:
	.long	1065353216
	.long	1065353216
	.long	1065353216
	.long	1065353216
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC7:
	.long	1157636096
	.section	.rodata.cst16
	.align 16
.LC8:
	.long	4
	.long	4
	.long	4
	.long	4
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
