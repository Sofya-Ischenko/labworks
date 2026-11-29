	.file	"l7v2.c"
	.text
	.p2align 4
	.type	mul.constprop.0, @function
mul.constprop.0:
.LFB43:
	.cfi_startproc
	pushq	%rbp               // Сохраняем rbp на стек
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rdx, %r9          // r9 = rdx = C
	movq	%rsi, %rbp         // rbp = rsi = B
	movl	$16777216, %edx    // edx = 16 777 216 (это n*n*4 = 2048*2048*4)
	pushq	%rbx               // Сохраняем rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	xorl	%esi, %esi         // esi = 0 
	movq	%rdi, %rbx         // rbx = A
	movq	%r9, %rdi          // rdi = C (первый аргумент для memset)
	subq	$24, %rsp          // Выделяем 24 байта на стеке
	.cfi_def_cfa_offset 48
	movq	%fs:40, %rax
	movq	%rax, 8(%rsp)
	xorl	%eax, %eax
	call	memset@PLT         // Вызов memset(C, 0, 16777216) — обнуляем матрицу C
	movq	%rbx, %r10         // r10 = A (указатель на строку A, с которой работаем)
	leaq	4(%rsp), %rsi      // rsi = rsp + 4 (адрес, куда будем сохранять a_val)
	addq	$16777216, %rbx    // rbx = A + 16777216 (адрес конца матрицы A)
	movq	%rax, %r9          // r9 = rax (memset возвращает C, сохраняем)
	leaq	8192(%rbp), %r11   // r11 = B + 8192 (следующая строка B)
	.p2align 4,,10
	.p2align 3
.L2:
	movq	%r11, %rcx         // rcx = B + 8192 (указатель на 2-ю строку B)
	movq	%r10, %r8          // r8 = A (указатель на текущую строку A)
	xorl	%edi, %edi         // edi = 0 (счётчик k)
	.p2align 4,,10
	.p2align 3
.L4:
	movss	(%r8), %xmm0       // xmm0 = *r8 = A[i][k]
	leaq	-8192(%rcx), %rax  // rax = rcx - 8192 = адрес начала текущей строки B
	movq	%r9, %rdx          // rdx = C (указатель на текущую строку C)
	movss	%xmm0, 4(%rsp)     // сохраняем a_val в стек (по адресу rsp+4)
	.p2align 4,,10
	.p2align 3
.L3:
#APP
# 23 "l7v2.c" 1
	movups (%rax), %xmm1       // xmm1 = загружаем 4 элемента из B[k][j..j+3]
	movss (%rsi), %xmm2        // xmm2 = загружаем a_val (из стека, по адресу rsi)
	shufps $0, %xmm2, %xmm2    // размножаем a_val на все 4 позиции
	mulps %xmm2, %xmm1         // xmm1 = B * a_val
	movups (%rdx), %xmm0       // xmm0 = загружаем текущие 4 элемента из C
	addps %xmm1, %xmm0         // xmm0 = C + B * a_val
	movups %xmm0, (%rdx)       // сохраняем результат обратно в C
# 0 "" 2
#NO_APP
	addq	$16, %rax          // rax += 16 (следующие 4 элемента B)
	addq	$16, %rdx          // rdx += 16 (следующие 4 элемента C)
	cmpq	%rax, %rcx         // проверяем, не дошли ли до конца строки B
	jne	.L3                    // если нет, повторяем
    addl	$2048, %edi        // edi += 2048 (счётчик k)
	addq	$4, %r8            // r8 += 4 (следующий a_val в строке A)
	addq	$8192, %rcx        // rcx += 8192 (следующая строка B)
	cmpl	$4194304, %edi     // проверяем, прошли ли все элементы (2048*2048)
	jne	.L4                    // если нет, повторяем
	addq	$8192, %r10        // r10 += 8192 (следующая строка A)
	addq	$8192, %r9         // r9 += 8192 (следующая строка C)
	cmpq	%rbx, %r10         // проверяем, не прошли ли все строки
	jne	.L2                    // если нет, повторяем
	movq	8(%rsp), %rax    
	subq	%fs:40, %rax      
	jne	.L11                
	addq	$24, %rsp          // восстанавливаем стек
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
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
	movq	%rdx, %r10
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movl	%ecx, %ebx
	subq	$104, %rsp
	.cfi_def_cfa_offset 160
	movq	%fs:40, %rax
	movq	%rax, 88(%rsp)
	movl	%ecx, %eax
	imull	%ecx, %eax
	testl	%eax, %eax
	je	.L16
	movq	%r10, %rdi
	leaq	0(,%rax,4), %rdx
	xorl	%esi, %esi
	call	memset@PLT
	movq	%rax, %r10
.L16:
	testl	%ebx, %ebx
	jle	.L12
	movslq	%ebx, %rax
	movq	%r10, 24(%rsp)
	xorl	%r15d, %r15d
	leaq	84(%rsp), %rdx
	leaq	0(,%rax,4), %rdi
	movq	%rax, (%rsp)
	leaq	(%r12,%rdi), %rax
	movq	%r12, 72(%rsp)
	movq	%rax, 8(%rsp)
	leal	-4(%rbx), %eax
	movq	$0, 32(%rsp)
	shrl	$2, %eax
	leal	0(,%rax,4), %esi
	leal	4(,%rax,4), %eax
	movq	%rsi, 40(%rsp)
	leaq	16(%rbp), %rsi
	movq	%rsi, 48(%rsp)
	movl	%eax, 56(%rsp)
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L17:
	movq	72(%rsp), %rsi
	movq	32(%rsp), %rcx
	movl	%eax, 60(%rsp)
	xorl	%r9d, %r9d
	movq	%rdi, 64(%rsp)
	leaq	(%rsi,%rcx,4), %r8
	xorl	%esi, %esi
	.p2align 4,,10
	.p2align 3
.L21:
	movss	(%r8), %xmm0
	movss	%xmm0, 84(%rsp)
	cmpl	$3, %ebx
	jle	.L32
	movq	40(%rsp), %rdi
	leaq	0(%rbp,%rsi,4), %rax
	leaq	(%rsi,%rdi), %rcx
	movq	48(%rsp), %rdi
	leaq	(%rdi,%rcx,4), %rdi
	movq	24(%rsp), %rcx
	.p2align 4,,10
	.p2align 3
.L19:
#APP
# 23 "l7v2.c" 1
	movups (%rax), %xmm1
	movss (%rdx), %xmm2
	shufps $0, %xmm2, %xmm2
	mulps %xmm2, %xmm1
	movups (%rcx), %xmm0
	addps %xmm1, %xmm0
	movups %xmm0, (%rcx)
	
# 0 "" 2
#NO_APP
	addq	$16, %rax
	addq	$16, %rcx
	cmpq	%rax, %rdi
	jne	.L19
	movl	56(%rsp), %eax
	movss	84(%rsp), %xmm0
	cmpl	%eax, %ebx
	jle	.L27
.L18:
	movl	%ebx, %edi
	subl	%eax, %edi
	cmpl	$1, %edi
	je	.L23
	cmpl	%ebx, %eax
	jge	.L23
	movq	32(%rsp), %r14
	movslq	%eax, %rcx
	leaq	(%r14,%rcx), %r11
	addq	%rsi, %rcx
	leaq	4(,%rcx,4), %r14
	leaq	(%r10,%r11,4), %r12
	movq	%r14, 16(%rsp)
	movq	%r12, %r13
	addq	%rbp, %r14
	subq	%r14, %r13
	cmpq	$8, %r13
	ja	.L55
.L23:
	leal	(%r15,%rax), %ecx
	movslq	%ecx, %rcx
	leaq	(%r10,%rcx,4), %rdi
	leal	(%rax,%r9), %ecx
	movslq	%ecx, %rcx
	movss	0(%rbp,%rcx,4), %xmm1
	leal	1(%rax), %ecx
	mulss	%xmm0, %xmm1
	addss	(%rdi), %xmm1
	movss	%xmm1, (%rdi)
	cmpl	%ecx, %ebx
	jle	.L27
	leal	(%r15,%rcx), %edi
	addl	%r9d, %ecx
	movslq	%ecx, %rcx
	movslq	%edi, %rdi
	movss	0(%rbp,%rcx,4), %xmm1
	leaq	(%r10,%rdi,4), %rdi
	leal	2(%rax), %ecx
	mulss	%xmm0, %xmm1
	addss	(%rdi), %xmm1
	movss	%xmm1, (%rdi)
	cmpl	%ecx, %ebx
	jle	.L27
	leal	(%r15,%rcx), %edi
	addl	%r9d, %ecx
	addl	$3, %eax
	movslq	%ecx, %rcx
	movslq	%edi, %rdi
	movss	0(%rbp,%rcx,4), %xmm1
	leaq	(%r10,%rdi,4), %rdi
	mulss	%xmm0, %xmm1
	addss	(%rdi), %xmm1
	movss	%xmm1, (%rdi)
	cmpl	%eax, %ebx
	jle	.L27
.L54:
	leal	(%r15,%rax), %ecx
	addl	%r9d, %eax
	movslq	%ecx, %rcx
	cltq
	mulss	0(%rbp,%rax,4), %xmm0
	leaq	(%r10,%rcx,4), %rcx
	addss	(%rcx), %xmm0
	movss	%xmm0, (%rcx)
.L27:
	movq	(%rsp), %rax
	addq	$4, %r8
	addl	%ebx, %r9d
	addq	%rax, %rsi
	cmpq	%r8, 8(%rsp)
	jne	.L21
	movq	%rax, %rcx
	movl	60(%rsp), %eax
	movq	64(%rsp), %rdi
	addl	%ebx, %r15d
	addq	%rdi, 8(%rsp)
	addl	$1, %eax
	addq	%rcx, 32(%rsp)
	addq	%rdi, 24(%rsp)
	cmpl	%eax, %ebx
	jne	.L17
.L12:
	movq	88(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L56
	addq	$104, %rsp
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
	.p2align 4,,10
	.p2align 3
.L55:
	.cfi_restore_state
	leal	-1(%rdi), %r14d
	cmpl	$2, %r14d
	jbe	.L33
	movq	16(%rsp), %r14
	movaps	%xmm0, %xmm2
	movups	(%r12), %xmm3
	shufps	$0, %xmm2, %xmm2
	movups	-4(%rbp,%r14), %xmm1
	mulps	%xmm2, %xmm1
	addps	%xmm3, %xmm1
	movups	%xmm1, (%r12)
	movl	%edi, %r12d
	andl	$-4, %r12d
	addl	%r12d, %eax
	testb	$3, %dil
	je	.L27
	subl	%r12d, %edi
	cmpl	$1, %edi
	je	.L54
.L24:
	addq	%r12, %rcx
	movaps	%xmm0, %xmm2
	addq	%r12, %r11
	movq	0(%rbp,%rcx,4), %xmm1
	shufps	$0xe0, %xmm2, %xmm2
	leaq	(%r10,%r11,4), %r11
	mulps	%xmm2, %xmm1
	movq	(%r11), %xmm2
	addps	%xmm2, %xmm1
	movlps	%xmm1, (%r11)
	testb	$1, %dil
	je	.L27
	andl	$-2, %edi
	addl	%edi, %eax
	jmp	.L54
	.p2align 4,,10
	.p2align 3
.L32:
	xorl	%eax, %eax
	jmp	.L18
.L33:
	xorl	%r12d, %r12d
	jmp	.L24
.L56:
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
	jle	.L83
	leal	-4(%rsi), %r9d
	movq	%rdi, %rax
	movq	%r8, %rdx
	shrl	$2, %r9d
	movl	%r9d, %ecx
	salq	$4, %rcx
	leaq	16(%rdi,%rcx), %rcx
	.p2align 4,,10
	.p2align 3
.L61:
#APP
# 50 "l7v2.c" 1
	movups (%rax), %xmm0
	movups (%rdx), %xmm1
	addps %xmm1, %xmm0
	movups %xmm0, (%rax)
	
# 0 "" 2
#NO_APP
	addq	$16, %rax
	addq	$16, %rdx
	cmpq	%rcx, %rax
	jne	.L61
	leal	4(,%r9,4), %eax
	cmpl	%eax, %esi
	jle	.L57
	movl	%esi, %edx
	movslq	%eax, %r9
	subl	%eax, %edx
	cmpl	$1, %edx
	je	.L59
	leaq	0(,%r9,4), %rcx
	leaq	(%rdi,%rcx), %r10
	leaq	4(%r8,%rcx), %r11
	movq	%r10, %rcx
	subq	%r11, %rcx
	cmpq	$8, %rcx
	ja	.L84
.L59:
	leaq	0(,%r9,4), %rdx
	leaq	(%rdi,%rdx), %rcx
	movss	(%rcx), %xmm0
	addss	(%r8,%r9,4), %xmm0
	movss	%xmm0, (%rcx)
	leal	1(%rax), %ecx
	cmpl	%ecx, %esi
	jle	.L57
	leaq	4(%rdi,%rdx), %rcx
	movss	(%rcx), %xmm0
	addss	4(%r8,%rdx), %xmm0
	movss	%xmm0, (%rcx)
	leal	2(%rax), %ecx
	cmpl	%ecx, %esi
	jle	.L57
	leaq	8(%rdi,%rdx), %rcx
	addl	$3, %eax
	movss	(%rcx), %xmm0
	addss	8(%r8,%rdx), %xmm0
	movss	%xmm0, (%rcx)
	cmpl	%eax, %esi
	jle	.L57
	leaq	12(%rdi,%rdx), %rax
	movss	(%rax), %xmm0
	addss	12(%r8,%rdx), %xmm0
	movss	%xmm0, (%rax)
.L57:
	ret
	.p2align 4,,10
	.p2align 3
.L84:
	leal	-1(%rdx), %ecx
	cmpl	$2, %ecx
	jbe	.L68
	movups	(%r8,%r9,4), %xmm0
	movups	(%r10), %xmm2
	movl	%edx, %ecx
	andl	$-4, %ecx
	addps	%xmm2, %xmm0
	addl	%ecx, %eax
	movups	%xmm0, (%r10)
	testb	$3, %dl
	je	.L57
	subl	%ecx, %edx
	cmpl	$1, %edx
	je	.L64
.L62:
	addq	%r9, %rcx
	leaq	(%rdi,%rcx,4), %rsi
	movq	(%r8,%rcx,4), %xmm0
	movq	(%rsi), %xmm1
	addps	%xmm1, %xmm0
	movlps	%xmm0, (%rsi)
	testb	$1, %dl
	je	.L57
	andl	$-2, %edx
	addl	%edx, %eax
.L64:
	cltq
	leaq	(%rdi,%rax,4), %rdx
	movss	(%rdx), %xmm0
	addss	(%r8,%rax,4), %xmm0
	movss	%xmm0, (%rdx)
	ret
	.p2align 4,,10
	.p2align 3
.L83:
	xorl	%eax, %eax
	xorl	%r9d, %r9d
	cmpl	$1, %esi
	je	.L59
	ret
.L68:
	xorl	%ecx, %ecx
	jmp	.L62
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
	jle	.L91
	movslq	%ebx, %rdi
	movss	.LC1(%rip), %xmm4
	movq	%rbp, %rsi
	xorl	%ecx, %ecx
	leaq	0(,%rdi,4), %r8
	pxor	%xmm2, %xmm2
	movss	.LC2(%rip), %xmm3
	.p2align 4,,10
	.p2align 3
.L90:
	xorl	%edx, %edx
	jmp	.L89
	.p2align 4,,10
	.p2align 3
.L87:
	movss	(%rsi,%rdx,4), %xmm0
	addq	$1, %rdx
	subss	%xmm1, %xmm0
	andps	%xmm3, %xmm0
	maxss	%xmm2, %xmm0
	movaps	%xmm0, %xmm2
	cmpq	%rdx, %rdi
	je	.L97
.L89:
	pxor	%xmm1, %xmm1
	cmpl	%edx, %ecx
	jne	.L87
	movaps	%xmm4, %xmm1
	jmp	.L87
	.p2align 4,,10
	.p2align 3
.L97:
	addl	$1, %ecx
	addq	%r8, %rsi
	cmpl	%ecx, %ebx
	jne	.L90
.L86:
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
.L91:
	.cfi_restore_state
	pxor	%xmm2, %xmm2
	jmp	.L86
	.cfi_endproc
.LFE41:
	.size	check_inverse, .-check_inverse
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC8:
	.string	"\320\234\320\270\320\275\320\270\320\274\320\260\320\273\321\214\320\275\320\276\320\265 \320\262\321\200\320\265\320\274\321\217 (\320\270\320\267 5 \320\267\320\260\320\277\321\203\321\201\320\272\320\276\320\262): %.6f \321\201\320\265\320\272\n"
	.align 8
.LC9:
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
	movsd	.LC4(%rip), %xmm0
	movl	$5, 44(%rsp)
	movq	%rax, %rbx
	leaq	80(%rsp), %rax
	movss	.LC1(%rip), %xmm5
	movss	.LC6(%rip), %xmm7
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
.L99:
	movq	24(%rsp), %rdx
	movq	%rbx, %r9
	movq	%rbx, %rax
	movq	%rdx, %rbp
	subq	%rbx, %rdx
	andl	$16, %edx
	je	.L100
	movups	%xmm5, (%rbx)
	leaq	16(%rbx), %rax
	cmpq	%rax, 24(%rsp)
	je	.L141
.L100:
	movups	%xmm5, (%rax)
	addq	$32, %rax
	movups	%xmm5, -16(%rax)
	cmpq	%rax, 24(%rsp)
	jne	.L100
.L141:
	movq	%r15, %rdx
	movq	%rbx, %rax
	subq	%rbx, %rdx
	andl	$4, %edx
	je	.L101
	leaq	8196(%rbx), %rax
	movss	%xmm7, (%rbx)
	cmpq	%r15, %rax
	je	.L140
.L101:
	movss	%xmm7, (%rax)
	addq	$16392, %rax
	movss	%xmm7, -8196(%rax)
	cmpq	%r15, %rax
	jne	.L101
.L140:
	movq	48(%rsp), %rsi
	movl	$1, %edi
	movq	%r9, 72(%rsp)
	call	clock_gettime@PLT
	pxor	%xmm9, %xmm9
	movq	56(%rsp), %rsi
	xorl	%edi, %edi
	movq	72(%rsp), %r9
	movaps	%xmm9, %xmm8
	movss	.LC2(%rip), %xmm4
	.p2align 4,,10
	.p2align 3
.L102:
	pxor	%xmm3, %xmm3
	leaq	-8192(%rsi), %rax
	movq	%r9, %rdx
	movaps	%xmm3, %xmm2
	.p2align 4,,10
	.p2align 3
.L103:
	movss	(%rdx), %xmm1
	addq	$4, %rax
	addq	$8192, %rdx
	andps	%xmm4, %xmm1
	addss	%xmm1, %xmm2
	movss	-4(%rax), %xmm1
	andps	%xmm4, %xmm1
	addss	%xmm1, %xmm3
	cmpq	%rax, %rsi
	jne	.L103
	maxss	%xmm8, %xmm2
	maxss	%xmm9, %xmm3
	addl	$1, %edi
	addq	$4, %r9
	addq	$8192, %rsi
	movaps	%xmm2, %xmm8
	movaps	%xmm3, %xmm9
	cmpl	$2048, %edi
	jne	.L102
	mulss	%xmm3, %xmm2
	movq	%r12, %rdi
	xorl	%esi, %esi
	.p2align 4,,10
	.p2align 3
.L107:
	leaq	-16777216(%rbp), %rax
	movq	%rdi, %rdx
	.p2align 4,,10
	.p2align 3
.L108:
	movss	(%rax), %xmm1
	addq	$8192, %rax
	addq	$4, %rdx
	divss	%xmm2, %xmm1
	movss	%xmm1, -4(%rdx)
	cmpq	%rax, %rbp
	jne	.L108
	addl	$1, %esi
	addq	$8192, %rdi
	addq	$4, %rbp
	cmpl	$2048, %esi
	jne	.L107
	movq	(%rsp), %rbp
	movq	%rbx, %rsi
	movq	%r12, %rdi
	movq	%rbp, %rdx
	call	mul.constprop.0
	movq	16(%rsp), %rsi
	movq	%rbp, %rdx
	xorl	%edi, %edi
	movdqa	.LC7(%rip), %xmm6
	movaps	.LC5(%rip), %xmm5
	.p2align 4,,10
	.p2align 3
.L111:
	movd	%edi, %xmm0
	movdqa	.LC3(%rip), %xmm2
	xorl	%eax, %eax
	pshufd	$0, %xmm0, %xmm3
	.p2align 4,,10
	.p2align 3
.L110:
	movdqa	%xmm2, %xmm1
	movups	(%rdx,%rax), %xmm0
	paddd	%xmm6, %xmm2
	pcmpeqd	%xmm3, %xmm1
	andps	%xmm5, %xmm1
	subps	%xmm0, %xmm1
	movups	%xmm1, (%rsi,%rax)
	addq	$16, %rax
	cmpq	$8192, %rax
	jne	.L110
	addl	$1, %edi
	addq	$8192, %rdx
	addq	$8192, %rsi
	cmpl	$2048, %edi
	jne	.L111
	movq	8(%rsp), %rdx
	xorl	%eax, %eax
.L112:
	movups	(%r12,%rax), %xmm1
	movups	%xmm1, (%r14,%rax)
	movups	%xmm1, (%rdx,%rax)
	addq	$16, %rax
	cmpq	$16777216, %rax
	jne	.L112
	movl	$9, %ebp
.L114:
	movq	(%rsp), %rdx
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdi
	call	mul.constprop.0
	movq	(%rsp), %rdx
	movq	%r14, %rax
.L113:
#APP
# 50 "l7v2.c" 1
	movups (%rax), %xmm0
	movups (%rdx), %xmm1
	addps %xmm1, %xmm0
	movups %xmm0, (%rax)
	
# 0 "" 2
#NO_APP
	addq	$16, %rax
	addq	$16, %rdx
	cmpq	%rax, %r13
	jne	.L113
	movq	(%rsp), %rsi
	movq	8(%rsp), %rdi
	movl	$16777216, %edx
	call	memcpy@PLT
	subl	$1, %ebp
	jne	.L114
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
	divsd	.LC4(%rip), %xmm1
	movaps	.LC5(%rip), %xmm5
	movss	.LC6(%rip), %xmm7
	addsd	%xmm2, %xmm1
	minsd	32(%rsp), %xmm1
	movsd	%xmm1, 32(%rsp)
	jne	.L99
	movapd	%xmm1, %xmm0
	movl	$2, %edi
	movl	$1, %eax
	leaq	.LC8(%rip), %rsi
	call	__printf_chk@PLT
	movl	$2048, %edx
	movq	%r14, %rsi
	movq	%rbx, %rdi
	call	check_inverse
	movl	$10, %edx
	movl	$2, %edi
	leaq	.LC9(%rip), %rsi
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
	jne	.L146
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
.L146:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE42:
	.size	main, .-main
	.set	.LC1,.LC5
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC2:
	.long	2147483647
	.long	0
	.long	0
	.long	0
	.align 16
.LC3:
	.long	0
	.long	1
	.long	2
	.long	3
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC4:
	.long	0
	.long	1104006501
	.section	.rodata.cst16
	.align 16
.LC5:
	.long	1065353216
	.long	1065353216
	.long	1065353216
	.long	1065353216
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC6:
	.long	1157636096
	.section	.rodata.cst16
	.align 16
.LC7:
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
