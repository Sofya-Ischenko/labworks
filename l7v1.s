	.file	"l7v1.c"
	.text
	.p2align 4
	.globl	mul
	.type	mul, @function
mul:
.LFB39:
	.cfi_startproc
	endbr64
	movl	%ecx, %eax               // копирует 32-битное значение из ecx в eax (ecx — это четвёртый аргумент функции (int n))
	pushq	%r15                     // кладёт значение 64-битного регистра r15 на стек (уменьшает rsp на 8 и записывает туда r15)
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rdx, %r10               // копирует 64-битный указатель из rdx в r10 (rdx — это третий аргумент функции (float *C))
	pushq	%r14                     // кладёт значение 64-битного регистра r14 на стек (уменьшает rsp на 8 и записывает туда r14)
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	imull	%ecx, %eax               // целочисленное умножение: eax = eax * ecx (умножаем на n, получаем n * n (общее количество элементов матрицы))
	movq	%rdi, %r14               // r14 = rdi (rdi — первый аргумент функции (float *A))
	pushq	%r13                     // кладёт значение 64-битного регистра r13 на стек (уменьшает rsp на 8 и записывает туда r13)
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12                     // кладёт значение 64-битного регистра r12 на стек (уменьшает rsp на 8 и записывает туда r12)
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp                     // кладёт значение 64-битного регистра rbp на стек (уменьшает rsp на 8 и записывает туда rbp)
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movl	%ecx, %ebp               // ebp = ecx = n
	pushq	%rbx                     // кладёт значение 64-битного регистра rbx на стек (уменьшает rsp на 8 и записывает туда rbx)
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rsi, %rbx               // rbx = rsi (rsi — второй аргумент (float *B))
	subq	$72, %rsp                // rsp -= 72 (Выделяем 72 байта на стеке для локальных переменных)
	.cfi_def_cfa_offset 128
	testl	%eax, %eax               // побитовое И между eax и eax. Фактически проверяет, равно ли eax нулю (Проверяем, не пустая ли матрица (если n=0, то делать нечего))
	je	.L2                          // переход, если результат testl был ноль (ZF=1) 
	movq	%r10, %rdi               // rdi = r10 = C (1 аргумент memset)
	leaq	0(,%rax,4), %rdx         // вычисляет адрес и кладёт в rdx: rdx = rax * 4 + 0 (rax = n*n. Умножаем на 4, потому что размер float = 4 байта. Получаем общий размер матрицы в байтах) (3 аргумент memset)
	xorl	%esi, %esi               // esi = esi ^ esi = 0 (Обнуляем esi) (2 аргумент memset)
	call	memset@PLT               // вызов функции memset (memset(C, 0, n*n*4) — обнуляет всю матрицу C) 
	movq	%rax, %r10               // r10 = rax (memset возвращает указатель (тот же самый C), сохраняем его)
.L2:
	testl	%ebp, %ebp               // проверяем ebp (то есть n) на ноль
	jle	.L1                          // переходим, если n <= 0
	movslq	%ebp, %rax               // расширяет 32-битный ebp до 64-битного rax со знаком
	movl	%ebp, %r12d              // r12d = ebp = n
	movq	%r10, %rdx               // rdx = r10 = C
	xorl	%r13d, %r13d             // r13d = 0
	leaq	0(,%rax,4), %r15         // r15 = rax * 4 = n * 4 (Размер одной строки в байтах (n элементов по 4 байта))
	movq	%rax, 16(%rsp)           // сохраняем n (в rax) на стек по смещению 16
	shrl	$2, %r12d                // r12d = n >> 2, то есть n / 4 (Количество блоков по 4 элемента (векторов))
	xorl	%edi, %edi               // edi = 0 
	leaq	(%r14,%r15), %rax        // rax = r14 + r15 = A + n*4 (Адрес начала второй строки матрицы A (конец первой))
	leaq	(%r10,%r15), %rsi        // rsi = r10 + r15 = C + n*4 (Адрес начала второй строки матрицы C)
	salq	$4, %r12                 // r12 = r12 << 4 = (n/4) * 16 (Количество байт, которые занимает одна строка при векторизации (n/4 блоков * 16 байт в блоке))
	movq	$0, 24(%rsp)             // записываем 0 по адресу rsp + 24
	movq	%rax, 8(%rsp)            // сохраняем rax (A + n*4) на стек
	leal	-1(%rbp), %eax           // eax = n - 1
	movl	%eax, 40(%rsp)           // сохраняем n - 1 на стек
	movl	%ebp, %eax               // eax = ebp = n
	andl	$-4, %eax                // eax = n & 0xFFFFFFFC. Округляет n вниз до кратного 4
	movl	%eax, 44(%rsp)           // cохраняем округлённое n на стек
	movl	%ebp, %eax               // eax = ebp = n
	andl	$3, %eax                 // eax = n & 3 = n % 4. Остаток от деления на 4
	movl	%eax, 48(%rsp)           // cохраняем остаток на стек
	.p2align 4,,10
	.p2align 3
.L4:
	movq	24(%rsp), %rax           // rax = *(rsp + 24) (Загружаем текущее смещение столбца (которое увеличивается на 4 каждый раз, когда мы переходим к следующему блоку векторов))
	movl	%edi, 52(%rsp)           // сохраняем счётчик строк edi на стек
	movq	%rbx, %rcx               // rcx = B
	xorl	%r11d, %r11d             // r11d = 0
	movq	%r14, 56(%rsp)           // cохраняем r14 (A) на стек
	xorl	%r8d, %r8d               // r8d = 0
	leaq	(%r14,%rax,4), %r9       // r9 = A + rax * 4 (rax — смещение по столбцам. Умножаем на 4 (байты) и прибавляем к A. Получаем адрес начала текущего блока в строке A)
	.p2align 4,,10
	.p2align 3
.L13:
	movss	(%r9), %xmm1             // загружает одно 32-битное число с плавающей точкой из памяти по адресу r9 в младшие 32 бита xmm1 (Загружаем A[i][k] в регистр)
	cmpl	$1, %ebp                 // сравниваем n с 1
	je	.L14                         // если n == 1, идём в .L14
	leaq	4(%rcx), %rax            // rax = rcx + 4 (aдрес следующего элемента в B)
	movq	%rdx, %r14               // r14 = rdx
	movq	%rcx, %rdi               // rdi = rcx
	subq	%rax, %r14               // r14 = rdx - rax (Разница между концом строки C и началом следующего элемента)
	movq	%rdx, %rax               // rax = rdx
	cmpq	$8, %r14                 // сравниваем r14 с 8
	ja	.L30                         // если r14 > 8, идём в .L30 (Это значит, что до конца строки осталось больше 8 элементов, можно использовать векторизацию)
	.p2align 4,,10
	.p2align 3
.L11:
	movss	(%rdi), %xmm0            // xmm0 = B[k][j]
	addq	$4, %rax                 // сдвигаем указатели на 4 байта (следующий элемент)
	addq	$4, %rdi
	mulss	%xmm1, %xmm0             // xmm0 = xmm0 * xmm1 = B * A
	addss	-4(%rax), %xmm0          // xmm0 += *(rax - 4) (Прибавляем к накопленной сумме C[i][j]. Смещение -4 компенсирует предыдущий addq $4).
	movss	%xmm0, -4(%rax)          // записываем результат обратно в C[i][j]
	cmpq	%rsi, %rax               // сравниваем rax (текущий указатель в C) с rsi (конец строки)
	jne	.L11                         // если не дошли до конца, повторяем
	.p2align 4,,10
	.p2align 3
.L12:
	movq	16(%rsp), %rax           // rax = n (загружаем с стека)
	addq	$4, %r9                  // r9 += 4 (Переходим к следующему элементу в строке A (A[i][k+1]))
	addq	%r15, %rcx               // cx += r15 (rcx — указатель на B[k][j]. r15 = n * 4 (размер строки в байтах). Переходим к следующей строке B (B[k+1][j]))
	addl	%ebp, %r8d               // r8d += n
	addq	%rax, %r11               // r11 += rax
	movq	8(%rsp), %rax            // загружаем сохранённый адрес (A + n*4)
	cmpq	%rax, %r9                // сравниваем r9 (текущий указатель в A) с границей
	jne	.L13                         // если не дошли до конца строки, продолжаем цикл по k
	movl	52(%rsp), %edi           // восстанавливаем счётчик строк i
	movq	16(%rsp), %rcx           // rcx = n
	addq	%r15, %rdx               // rdx += r15 (Переходим к следующей строке C)
	addl	%ebp, %r13d              // r13d += n
	addq	%r15, 8(%rsp)            // обновляем сохранённую границу
	movq	56(%rsp), %r14           // восстанавливаем r14 (A)
	addq	%r15, %rsi               // rsi += r15 (Сдвигаем границу)
	addl	$1, %edi                 // edi += 1 (Следующая строка)
	addq	%rcx, 24(%rsp)           // обновляем смещение столбцов на стеке
	cmpl	%edi, %ebp               // сравниваем n с edi
	jne	.L4                          // если не все строки обработаны, переходим
.L1:
	addq	$72, %rsp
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
.L30:
	.cfi_restore_state
	cmpl	$2, 40(%rsp)             // сравниваем 2 с *(rsp+40) (которое равно n-1)
	jbe	.L16                         // если n-1 <= 2, идём в .L16 (обработка без векторизации, так как n слишком маленькое)
	movaps	%xmm1, %xmm2             // xmm2 = xmm1. Копируем скаляр A[i][k] в xmm2
	xorl	%eax, %eax               // eax = 0
	shufps	$0, %xmm2, %xmm2         // перемешивает элементы вектора по маске 0 (То есть xmm2 = [A, A, A, A]. Размножаем скаляр A[i][k] на все 4 позиции)
	.p2align 4,,10
	.p2align 3
.L7:
	movups	(%rcx,%rax), %xmm0       // загружает 4 числа из B по адресу rcx + rax в xmm0              Читает 16 байт
	movups	(%rdx,%rax), %xmm3       // загружает 4 числа из C по адресу rdx + rax в xmm3              Читает 16 байт
	mulps	%xmm2, %xmm0             // поэлементное умножение: xmm0 = xmm0 * xmm2 = B * A
	addps	%xmm3, %xmm0             // поэлементное сложение: xmm0 = xmm0 + xmm3
	movups	%xmm0, (%rdx,%rax)       // записываем результат обратно в C                               Записывает 16 байт
	addq	$16, %rax                // rax += 16. Сдвигаемся на 16 байт (4 числа по 4 байта)
	cmpq	%r12, %rax               // сравниваем rax с r12 (количество байт в векторизованной части строки)
	jne	.L7                          // если не дошли до конца, повторяем
	movl	44(%rsp), %edi           // копирует 32-битное значение с адреса rsp + 44 в регистр edi (edi теперь содержит количество элементов, которые уже обработаны векторизованно)
	cmpl	%ebp, %edi               // сравнивает edi и ebp (То есть сравнивает сколько обработано векторизованно с полным размером строки)
	je	.L12                         // если edi == ebp, то есть если количество обработанных векторизованно элементов равно n, переходим на метку .L12
	movl	48(%rsp), %r14d          // копирует 32-битное значение с адреса rsp + 48 в регистр r14d (сохранили в 48(%rsp) значение n % 4 (остаток от деления n на 4))
	movl	%r14d, %eax              // копирует r14d в eax. Теперь eax тоже содержит остаток от деления n % 4
	cmpl	$1, %r14d                // сравнивает r14d (остаток n % 4) с константой 1
	je	.L17                         // если r14d == 1 (то есть остался ровно один элемент), переходим на метку .L17
	movl	%edi, 36(%rsp)           // сохраняет значение edi (количество уже обработанных векторизованно элементов) в стек по смещению 36
.L6:
	movq	24(%rsp), %r14           // загружает 64-битное значение с адреса rsp + 24 в регистр r14 (В 24(%rsp) хранится текущее смещение столбца (сколько элементов уже обработано в строке, включая векторизованную часть))
	movaps	%xmm1, %xmm2             // копирует 128-битное значение из xmm1 в xmm2 (В начале цикла по k мы загрузили скаляр A[i][k] в xmm1)
	shufps	$0xe0, %xmm2, %xmm2      // перемешивает элементы вектора по маске 0xe0 (Маска 0xe0 в двоичном виде: 11 10 00 00)
	addq	%rdi, %r14               // r14 = r14 + rdi
	addq	%r11, %rdi               // rdi = rdi + r11
	movq	(%rbx,%rdi,4), %xmm0     // загружает 64 бита (2 числа float) из памяти по адресу rbx + rdi * 4 в регистр xmm0 (загружаем два элемента из B (B[k][j] и B[k][j+1]))
	leaq	(%r10,%r14,4), %r14      // r14 = r10 + r14 * 4
	mulps	%xmm2, %xmm0             // поэлементное умножение: xmm0 = xmm0 * xmm2
	movq	(%r14), %xmm2            // загружает 64 бита (2 числа float) из памяти по адресу r14 в xmm2
	addps	%xmm2, %xmm0             // поэлементное сложение: xmm0 = xmm0 + xmm2
	movlps	%xmm0, (%r14)            // записывает только младшие 64 бита (2 числа float) из xmm0 в память по адресу r14
	testb	$1, %al                  // побитовое И между al и 1. Проверяет младший бит. (В eax мы сохранили остаток n % 4. Если n % 4 нечётное (1 или 3), то младший бит равен 1.Если остаток был 1 или 3, то после обработки двух элементов ещё остался один. Его нужно обработать скалярно.)
	je	.L12                         // если младший бит равен 0 (то есть n % 4 было 0 или 2, и все элементы уже обработаны), идём в .L12
	movl	36(%rsp), %edi           // edi = *(rsp + 36)
	andl	$-2, %eax                // eax = eax & 0xFFFFFFFE (Округляет eax (который равен n % 4) вниз до чётного)
	addl	%edi, %eax               // eax = eax + edi (Теперь eax содержит индекс элемента, который остался для скалярной обработки)
.L9:
	leal	0(%r13,%rax), %edi       // edi = r13 + rax (r13 — накопленное смещение по строкам. rax — индекс элемента. Вместе дают позицию C[i][j])
	addl	%r8d, %eax               // eax = eax + r8d (r8d — счётчик k (или смещение). Сдвигаем eax для правильного индекса в B)
	movslq	%edi, %rdi               // расширяет 32-битный edi до 64-битного rdi со знаком
	cltq                             // расширяет eax до rax со знаком
	mulss	(%rbx,%rax,4), %xmm1     // xmm1 = xmm1 * *(rbx + rax * 4) (xmm1 содержит A[i][k], *(rbx + rax*4) — элемент B[k][j]. Перемножаем их)
	leaq	(%r10,%rdi,4), %rdi      // rdi = r10 + rdi * 4 (Вычисляем адрес C[i][j])
	addss	(%rdi), %xmm1            // xmm1 = xmm1 + *(rdi) (Прибавляем к произведению текущее значение C[i][j])
	movss	%xmm1, (%rdi)            // записываем результат обратно в C[i][j]
	jmp	.L12                         // Переход к концу итерации
	.p2align 4,,10
	.p2align 3

// Обработка случая n == 1. Устанавливаем указатели для скалярного цикла и прыгаем в .L11
.L14:
	movq	%rcx, %rdi
	movq	%rdx, %rax
	jmp	.L11

// Обработка случая n - 1 <= 2. Если n маленькое (2 или 3), векторизация не применяется. Обнуляем 36(%rsp) и прыгаем в .L6
.L16:
	movl	$0, 36(%rsp)
	movl	%ebp, %eax
	xorl	%edi, %edi
	jmp	.L6

// Если остаток n % 4 == 1, сразу идём в .L9 для скалярной обработки одного элемента
.L17:
	movl	%edi, %eax
	jmp	.L9
	.cfi_endproc


.LFE39:
	.size	mul, .-mul
	.p2align 4
	.globl	check_inverse
	.type	check_inverse, @function
check_inverse:
.LFB40:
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
	movl	%edx, %r12d
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	imull	%edx, %r12d
	movl	%edx, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rsi, %rbx
	subq	$120, %rsp
	.cfi_def_cfa_offset 176
	movq	%rdi, (%rsp)
	movslq	%r12d, %rdi
	salq	$2, %rdi
	call	malloc@PLT
	testl	%r12d, %r12d
	movq	(%rsp), %r9
	movq	%rax, %r14
	je	.L32
	movl	%r12d, %edx
	xorl	%esi, %esi
	movq	%rax, %rdi
	salq	$2, %rdx
	call	memset@PLT
	movq	(%rsp), %r9
.L32:
	pxor	%xmm2, %xmm2
	testl	%ebp, %ebp
	jle	.L34
	leal	-3(%rbp), %esi
	leal	(%rbp,%rbp), %eax
	movq	%r9, (%rsp)
	movslq	%ebp, %r13
	andl	$-2, %esi
	movl	%eax, 96(%rsp)
	cltq
	movl	%ebp, %r11d
	addl	$3, %esi
	movq	%rax, 88(%rsp)
	leal	-1(%rbp), %eax
	xorl	%r10d, %r10d
	movl	%esi, 60(%rsp)
	movl	%ebp, %esi
	xorl	%edx, %edx
	leaq	0(,%r13,4), %rcx
	movl	%eax, 16(%rsp)
	andl	$3, %esi
	movl	%ebp, %eax
	andl	$-4, %r11d
	shrl	$2, %eax
	movl	%esi, 100(%rsp)
	xorl	%r8d, %r8d
	xorl	%r12d, %r12d
	movq	%r14, 104(%rsp)
	salq	$4, %rax
	movl	%edx, %edi
	movq	%r9, 64(%rsp)
	movq	%rax, %r15
	movq	%r14, %rax
	movq	%r13, 8(%rsp)
	movq	%r10, %r13
	.p2align 4,,10
	.p2align 3
.L49:
	xorl	%esi, %esi
	cmpl	$2, %ebp
	jle	.L52
	leal	1(%r12), %esi
	movq	%rax, 32(%rsp)
	movl	%ebp, %r9d
	xorl	%r10d, %r10d
	movl	%esi, 20(%rsp)
	movl	60(%rsp), %esi
	movq	$0, 24(%rsp)
	addl	%r12d, %esi
	movq	%rcx, 72(%rsp)
	movl	%esi, 52(%rsp)
	movq	(%rsp), %rsi
	movl	%r8d, 84(%rsp)
	movq	%rsi, 40(%rsp)
	movl	%edi, 80(%rsp)
	movq	64(%rsp), %rdi
	movl	%ebp, 48(%rsp)
	movl	%r11d, %ebp
.L38:
	movq	40(%rsp), %r8
	cmpl	$2, 16(%rsp)
	movss	(%r8), %xmm4
	je	.L59
	movq	24(%rsp), %rax
	movss	4(%r8), %xmm2
	movslq	%r9d, %r11
	xorl	%edx, %edx
	movaps	%xmm4, %xmm3
	leaq	(%rbx,%r11,4), %rcx
	leaq	(%rbx,%rax,4), %rsi
	movq	32(%rsp), %rax
	shufps	$0, %xmm3, %xmm3
	shufps	$0, %xmm2, %xmm2
	.p2align 4,,10
	.p2align 3
.L47:
	movups	(%rsi,%rdx), %xmm0
	movups	(%rcx,%rdx), %xmm1
	movups	(%rax,%rdx), %xmm6
	mulps	%xmm3, %xmm0
	mulps	%xmm2, %xmm1
	addps	%xmm6, %xmm0
	addps	%xmm1, %xmm0
	movups	%xmm0, (%rax,%rdx)
	addq	$16, %rdx
	cmpq	%rdx, %r15
	jne	.L47
	movq	%rax, 32(%rsp)
	cmpl	%ebp, 48(%rsp)
	je	.L35
	movl	100(%rsp), %eax
	movl	%eax, %edx
	cmpl	$1, %eax
	je	.L56
	movl	%ebp, 56(%rsp)
	movl	%ebp, %ecx
.L46:
	movq	24(%rsp), %rax
	leaq	0(%r13,%rcx), %rsi
	movaps	%xmm4, %xmm2
	leaq	(%r14,%rsi,4), %r8
	movslq	20(%rsp), %rsi
	shufps	$0xe0, %xmm2, %xmm2
	addq	%rcx, %rax
	addq	%r11, %rcx
	movq	(%rbx,%rax,4), %xmm0
	movss	(%rdi,%rsi,4), %xmm3
	movq	(%rbx,%rcx,4), %xmm1
	mulps	%xmm2, %xmm0
	shufps	$0xe0, %xmm3, %xmm3
	movq	(%r8), %xmm2
	mulps	%xmm3, %xmm1
	addps	%xmm2, %xmm0
	addps	%xmm1, %xmm0
	movlps	%xmm0, (%r8)
	testb	$1, %dl
	je	.L35
	movl	56(%rsp), %eax
	andl	$-2, %edx
	addl	%eax, %edx
.L36:
	leal	(%r12,%rdx), %ecx
	movslq	%ecx, %rcx
	leaq	(%r14,%rcx,4), %r8
	leal	(%r9,%rdx), %ecx
	addl	%r10d, %edx
	movslq	%edx, %rdx
	movslq	%ecx, %rcx
	movss	(%r8), %xmm1
	mulss	(%rbx,%rdx,4), %xmm4
	movss	(%rbx,%rcx,4), %xmm0
	mulss	(%rdi,%rsi,4), %xmm0
	addss	%xmm4, %xmm1
	addss	%xmm1, %xmm0
	movss	%xmm0, (%r8)
.L35:
	movl	96(%rsp), %eax
	movq	88(%rsp), %rsi
	addq	$8, 40(%rsp)
	addl	%eax, %r9d
	addl	%eax, %r10d
	movl	20(%rsp), %eax
	addq	%rsi, 24(%rsp)
	leal	2(%rax), %edx
	movl	52(%rsp), %eax
	cmpl	%eax, %edx
	je	.L85
	movl	%edx, 20(%rsp)
	jmp	.L38
.L85:
	movl	84(%rsp), %r8d
	movl	20(%rsp), %esi
	movl	%ebp, %r11d
	movq	32(%rsp), %rax
	movl	80(%rsp), %edi
	movq	72(%rsp), %rcx
	movl	48(%rsp), %ebp
	leal	1(%rsi,%r8), %esi
.L52:
	movslq	%esi, %r10
	imull	%ebp, %esi
	movl	%edi, 20(%rsp)
	movq	%rcx, 24(%rsp)
	movl	%r8d, 32(%rsp)
	movslq	%esi, %r9
	.p2align 4,,10
	.p2align 3
.L44:
	movq	(%rsp), %rdi
	cmpl	$2, 16(%rsp)
	movss	(%rdi,%r10,4), %xmm3
	jbe	.L58
	movaps	%xmm3, %xmm1
	leaq	(%rbx,%r9,4), %rcx
	xorl	%edx, %edx
	shufps	$0, %xmm1, %xmm1
	.p2align 4,,10
	.p2align 3
.L40:
	movups	(%rcx,%rdx), %xmm0
	movups	(%rax,%rdx), %xmm5
	mulps	%xmm1, %xmm0
	addps	%xmm5, %xmm0
	movups	%xmm0, (%rax,%rdx)
	addq	$16, %rdx
	cmpq	%r15, %rdx
	jne	.L40
	cmpl	%r11d, %ebp
	je	.L41
	movl	%r11d, %ecx
	movl	%r11d, %edx
.L39:
	movl	%ebp, %edi
	subl	%ecx, %edi
	cmpl	$1, %edi
	je	.L42
	leaq	(%rcx,%r13), %r8
	addq	%r9, %rcx
	movaps	%xmm3, %xmm2
	movq	(%rbx,%rcx,4), %xmm0
	shufps	$0xe0, %xmm2, %xmm2
	leaq	(%r14,%r8,4), %r8
	mulps	%xmm2, %xmm0
	movq	(%r8), %xmm2
	addps	%xmm2, %xmm0
	movlps	%xmm0, (%r8)
	testb	$1, %dil
	je	.L41
	andl	$-2, %edi
	addl	%edi, %edx
.L42:
	leal	(%r12,%rdx), %ecx
	addl	%esi, %edx
	movslq	%edx, %rdx
	movslq	%ecx, %rcx
	mulss	(%rbx,%rdx,4), %xmm3
	leaq	(%r14,%rcx,4), %rcx
	movss	(%rcx), %xmm0
	addss	%xmm3, %xmm0
	movss	%xmm0, (%rcx)
.L41:
	movq	8(%rsp), %rdi
	addq	$1, %r10
	addl	%ebp, %esi
	addq	%rdi, %r9
	cmpl	%r10d, %ebp
	jg	.L44
	movq	%rdi, %rsi
	movl	20(%rsp), %edi
	movq	24(%rsp), %rcx
	addl	%ebp, %r12d
	movl	32(%rsp), %r8d
	addq	%rcx, (%rsp)
	addq	%rsi, %r13
	leal	1(%rdi), %edx
	addq	%rcx, %rax
	subl	%ebp, %r8d
	cmpl	%edx, %ebp
	je	.L86
	movl	%edx, %edi
	jmp	.L49
	.p2align 4,,10
	.p2align 3
.L58:
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	jmp	.L39
.L34:
	movq	%r14, %rdi
	movss	%xmm2, (%rsp)
	call	free@PLT
	movss	(%rsp), %xmm2
	addq	$120, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	movaps	%xmm2, %xmm0
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
.L59:
	.cfi_restore_state
	movl	$0, 56(%rsp)
	movl	$3, %edx
	xorl	%ecx, %ecx
	movslq	%r9d, %r11
	jmp	.L46
.L56:
	movslq	20(%rsp), %rsi
	movl	%ebp, %edx
	jmp	.L36
.L86:
	movl	%edi, %edx
	movq	104(%rsp), %rdi
	movq	%rsi, %r13
	pxor	%xmm2, %xmm2
	movss	.LC1(%rip), %xmm4
	xorl	%esi, %esi
	movss	.LC2(%rip), %xmm3
	.p2align 4,,10
	.p2align 3
.L50:
	xorl	%eax, %eax
	jmp	.L55
	.p2align 4,,10
	.p2align 3
.L53:
	movss	(%rdi,%rax,4), %xmm0
	addq	$1, %rax
	subss	%xmm1, %xmm0
	andps	%xmm3, %xmm0
	maxss	%xmm2, %xmm0
	movaps	%xmm0, %xmm2
	cmpq	%r13, %rax
	je	.L87
.L55:
	pxor	%xmm1, %xmm1
	cmpl	%eax, %esi
	jne	.L53
	movaps	%xmm4, %xmm1
	jmp	.L53
	.p2align 4,,10
	.p2align 3
.L87:
	leal	1(%rsi), %eax
	addq	%rcx, %rdi
	cmpl	%edx, %esi
	je	.L34
	movl	%eax, %esi
	jmp	.L50
	.cfi_endproc
.LFE40:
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
.LFB41:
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
	movq	%rax, %r15
	call	malloc@PLT
	movl	$16777216, %edi
	movq	%rax, 8(%rsp)
	call	malloc@PLT
	movl	$16777216, %edi
	movq	%rax, %r12
	call	malloc@PLT
	movl	$16777216, %edi
	leaq	16777216(%r12), %rbp
	movq	%rax, %r14
	call	malloc@PLT
	movl	$16777216, %edi
	movq	%rax, %r13
	call	malloc@PLT
	movsd	.LC4(%rip), %xmm0
	movl	$5, 36(%rsp)
	leaq	16777216(%r15), %rcx
	movq	%rax, %rbx
	leaq	16785408(%r15), %rax
	movss	.LC1(%rip), %xmm4
	movss	.LC6(%rip), %xmm6
	movq	%rax, 16(%rsp)
	leaq	80(%rsp), %rax
	movq	%rax, 48(%rsp)
	leaq	8192(%r15), %rax
	shufps	$0, %xmm4, %xmm4
	movq	%rax, 40(%rsp)
	leaq	96(%rsp), %rax
	movq	%rax, 56(%rsp)
	movsd	%xmm0, 24(%rsp)
.L89:
	movq	%rcx, %rdx
	movq	%r15, %rax
	subq	%r15, %rdx
	andl	$16, %edx
	je	.L90
	leaq	16(%r15), %rax
	movups	%xmm4, (%r15)
	cmpq	%rax, %rcx
	je	.L147
.L90:
	movups	%xmm4, (%rax)
	addq	$32, %rax
	movups	%xmm4, -16(%rax)
	cmpq	%rax, %rcx
	jne	.L90
.L147:
	movq	16(%rsp), %rdi
	movq	%r15, %rax
	movq	%rdi, %rdx
	subq	%r15, %rdx
	andl	$4, %edx
	je	.L149
	leaq	8196(%r15), %rax
	movss	%xmm6, (%r15)
	cmpq	%rdi, %rax
	je	.L146
.L149:
	movq	%rdi, %rdx
.L91:
	movss	%xmm6, (%rax)
	addq	$16392, %rax
	movss	%xmm6, -8196(%rax)
	cmpq	%rdx, %rax
	jne	.L91
.L146:
	movq	48(%rsp), %rsi
	movl	$4, %edi
	movq	%rcx, 64(%rsp)
	call	clock_gettime@PLT
	pxor	%xmm10, %xmm10
	movq	%r15, %r9
	xorl	%edi, %edi
	movq	40(%rsp), %rsi
	movq	64(%rsp), %rcx
	movaps	%xmm10, %xmm9
	movss	.LC2(%rip), %xmm3
	.p2align 4,,10
	.p2align 3
.L92:
	pxor	%xmm8, %xmm8
	leaq	-8192(%rsi), %rax
	movq	%r9, %rdx
	movaps	%xmm8, %xmm2
	.p2align 4,,10
	.p2align 3
.L93:
	movss	(%rdx), %xmm1
	addq	$4, %rax
	addq	$8192, %rdx
	andps	%xmm3, %xmm1
	addss	%xmm1, %xmm2
	movss	-4(%rax), %xmm1
	andps	%xmm3, %xmm1
	addss	%xmm1, %xmm8
	cmpq	%rax, %rsi
	jne	.L93
	maxss	%xmm9, %xmm2
	maxss	%xmm10, %xmm8
	addl	$1, %edi
	addq	$4, %r9
	addq	$8192, %rsi
	movaps	%xmm2, %xmm9
	movaps	%xmm8, %xmm10
	cmpl	$2048, %edi
	jne	.L92
	mulss	%xmm8, %xmm2
	movq	8(%rsp), %r10
	movq	%rcx, %rsi
	xorl	%edi, %edi
	movq	%r10, %r9
	.p2align 4,,10
	.p2align 3
.L97:
	leaq	-16777216(%rsi), %rax
	movq	%r10, %rdx
	.p2align 4,,10
	.p2align 3
.L98:
	movss	(%rax), %xmm1
	addq	$8192, %rax
	addq	$4, %rdx
	divss	%xmm2, %xmm1
	movss	%xmm1, -4(%rdx)
	cmpq	%rsi, %rax
	jne	.L98
	addl	$1, %edi
	addq	$8192, %r10
	leaq	4(%rax), %rsi
	cmpl	$2048, %edi
	jne	.L97
	movl	$16777216, %edx
	movq	%r13, %rdi
	xorl	%esi, %esi
	movq	%r9, 72(%rsp)
	movq	%rcx, 64(%rsp)
	call	memset@PLT
	movq	72(%rsp), %r9
	movq	%r13, %rdx
	xorl	%edi, %edi
	movq	64(%rsp), %rcx
	movaps	.LC5(%rip), %xmm4
	movdqa	.LC3(%rip), %xmm7
	movdqa	.LC7(%rip), %xmm5
.L100:
	movq	%r15, %rsi
	movq	%r9, %r10
.L105:
	movss	(%r10), %xmm9
	movss	4(%r10), %xmm8
	leaq	8192(%rsi), %r8
	xorl	%eax, %eax
	shufps	$0, %xmm9, %xmm9
	shufps	$0, %xmm8, %xmm8
	.p2align 4,,10
	.p2align 3
.L102:
	movups	(%rsi,%rax), %xmm1
	movups	(%r8,%rax), %xmm2
	movups	(%rdx,%rax), %xmm0
	mulps	%xmm9, %xmm1
	mulps	%xmm8, %xmm2
	addps	%xmm0, %xmm1
	addps	%xmm2, %xmm1
	movups	%xmm1, (%rdx,%rax)
	addq	$16, %rax
	cmpq	$8192, %rax
	jne	.L102
	addq	$16384, %rsi
	addq	$8, %r10
	cmpq	%rcx, %rsi
	jne	.L105
	addq	$2048, %rdi
	addq	$8192, %rdx
	addq	$8192, %r9
	cmpq	$4194304, %rdi
	jne	.L100
	movq	%r12, %rsi
	movq	%r13, %rdx
	xorl	%edi, %edi
.L104:
	movd	%edi, %xmm0
	xorl	%eax, %eax
	movdqa	%xmm7, %xmm2
	pshufd	$0, %xmm0, %xmm8
	.p2align 4,,10
	.p2align 3
.L106:
	movdqa	%xmm2, %xmm1
	movups	(%rdx,%rax), %xmm0
	paddd	%xmm5, %xmm2
	pcmpeqd	%xmm8, %xmm1
	andps	%xmm4, %xmm1
	subps	%xmm0, %xmm1
	movups	%xmm1, (%rsi,%rax)
	addq	$16, %rax
	cmpq	$8192, %rax
	jne	.L106
	addl	$1, %edi
	addq	$8192, %rdx
	addq	$8192, %rsi
	cmpl	$2048, %edi
	jne	.L104
	movq	8(%rsp), %rdx
	xorl	%eax, %eax
.L107:
	movups	(%rdx,%rax), %xmm1
	movups	%xmm1, (%rbx,%rax)
	movups	%xmm1, (%r14,%rax)
	addq	$16, %rax
	cmpq	$16777216, %rax
	jne	.L107
	movl	$9, %r11d
	movq	%r13, %rdi
	movl	%r11d, %r13d
.L108:
	movl	$16777216, %edx
	xorl	%esi, %esi
	movq	%rcx, 64(%rsp)
	call	memset@PLT
	movq	64(%rsp), %rcx
	movq	%r14, %r10
	xorl	%r9d, %r9d
	movq	%rax, %rdi
	movq	%rax, %rdx
.L115:
	movq	%r12, %rsi
	movq	%r10, %r11
	.p2align 4,,10
	.p2align 3
.L113:
	movss	(%r11), %xmm9
	movss	4(%r11), %xmm8
	leaq	8192(%rsi), %r8
	xorl	%eax, %eax
	shufps	$0, %xmm9, %xmm9
	shufps	$0, %xmm8, %xmm8
	.p2align 4,,10
	.p2align 3
.L110:
	movups	(%rsi,%rax), %xmm1
	movups	(%r8,%rax), %xmm2
	movups	(%rdx,%rax), %xmm0
	mulps	%xmm9, %xmm1
	mulps	%xmm8, %xmm2
	addps	%xmm0, %xmm1
	addps	%xmm2, %xmm1
	movups	%xmm1, (%rdx,%rax)
	addq	$16, %rax
	cmpq	$8192, %rax
	jne	.L110
	addq	$16384, %rsi
	addq	$8, %r11
	cmpq	%rbp, %rsi
	jne	.L113
	addq	$2048, %r9
	addq	$8192, %rdx
	addq	$8192, %r10
	cmpq	$4194304, %r9
	jne	.L115
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L112:
	movups	(%rdi,%rax), %xmm0
	movups	(%rbx,%rax), %xmm1
	addps	%xmm0, %xmm1
	movups	%xmm0, (%r14,%rax)
	movups	%xmm1, (%rbx,%rax)
	addq	$16, %rax
	cmpq	$16777216, %rax
	jne	.L112
	subl	$1, %r13d
	jne	.L108
	movq	56(%rsp), %rsi
	movq	%rdi, %r13
	movl	$4, %edi
	movq	%rcx, 64(%rsp)
	call	clock_gettime@PLT
	movq	104(%rsp), %rax
	pxor	%xmm1, %xmm1
	subq	88(%rsp), %rax
	cvtsi2sdq	%rax, %xmm1
	pxor	%xmm2, %xmm2
	movq	96(%rsp), %rax
	subq	80(%rsp), %rax
	cvtsi2sdq	%rax, %xmm2
	subl	$1, 36(%rsp)
	divsd	.LC4(%rip), %xmm1
	movq	64(%rsp), %rcx
	movaps	.LC5(%rip), %xmm4
	movss	.LC6(%rip), %xmm6
	addsd	%xmm2, %xmm1
	minsd	24(%rsp), %xmm1
	movsd	%xmm1, 24(%rsp)
	jne	.L89
	movapd	%xmm1, %xmm0
	movl	$2, %edi
	movl	$1, %eax
	leaq	.LC8(%rip), %rsi
	call	__printf_chk@PLT
	movl	$2048, %edx
	movq	%rbx, %rsi
	movq	%r15, %rdi
	call	check_inverse
	movl	$10, %edx
	movl	$2, %edi
	leaq	.LC9(%rip), %rsi
	movl	$1, %eax
	cvtss2sd	%xmm0, %xmm0
	call	__printf_chk@PLT
	movq	%r15, %rdi
	call	free@PLT
	movq	8(%rsp), %rdi
	call	free@PLT
	movq	%r12, %rdi
	call	free@PLT
	movq	%r14, %rdi
	call	free@PLT
	movq	%r13, %rdi
	call	free@PLT
	movq	%rbx, %rdi
	call	free@PLT
	movq	120(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L152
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
.L152:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE41:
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
