Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9AF6606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 21:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B+MLd3Oa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9cMtXV2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QQ4mmJPkvwGwNEXnb1tmkv1ueSMw8Aj3pdVHPTaVx8w=; b=B+MLd3OaXne5eU
	o79dYQb1+NGlb9n0Kyid1ZX4mvemQuucC+qsqw5r3BCJx5p3+J+V52FgoQybxMe6agDdNeWT9ogUe
	xnc2c91oO2A5mNJD8UtFnpFB0AulmIKgHEtoT26RdzgWwxNhyzh+mPoibw3jE4Vs0YJMgxyORWU0T
	GkI9HKySH5QVyn6LAN5YJ8McIQXFC/eIc6zNaMB+qqmwlsCFX7E/fSb7JVq3BW+85aDl0Rk4vi52q
	5bV5UCkWOAkgYQc1BzlgkTPlRZlW59MBJ6vc6t8ZBqpzghzEYLeggDNBff0Ei8mHIPJgEZKS0Y3uM
	XwnkfDLPo5lVF1+0Mu+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2eo-0000000APE1-09o8;
	Tue, 08 Dec 2026 21:23:30 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2eX-0000000AP3x-1kOk
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 21:23:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D8BAE62754;
	Tue,  8 Dec 2026 21:23:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A1DD1F0092B;
	Tue,  8 Dec 2026 21:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764992;
	bh=QQ4mmJPkvwGwNEXnb1tmkv1ueSMw8Aj3pdVHPTaVx8w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E9cMtXV2NecygcYlozSmBTIRFJLVt7D0A5/E1lIv0KQnntcRZRzOrqloqLU1SL4tx
	 UG4fYwLOK0RtF/hUBRIBdX/3W9DI6Py1aRyCDNEAc82Ic0EBCrZJ40DmCflfQlXR6y
	 7nHBjhIkE/crgJ/zBPNpiZkBfHTMm9G24SalZ0OUq7bsKmrrf1QFm4z03hlv1Rv7Cy
	 1ibD1U5ZuS8XKTYTYaJEfvf4LBJPsj2TS6zLNXW2ca8XKjsw3gol/hYKyh2i4e4Hk7
	 GbIr68Cm9M1u+h8KsrSJbNnPlLFqim2LgNJWTMgsu/r7AF2NkXHswZc2CVQqIHydj3
	 99zYonYNzYajQ==
From: Song Liu <song@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org,
	live-patching@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	peterz@infradead.org,
	ojeda@kernel.org,
	david.laight.linux@gmail.com,
	kernel-team@meta.com,
	Song Liu <song@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v4 28/31] arm64: Make the stack unwinder helpers __always_inline
Date: Tue,  8 Dec 2026 13:20:20 -0800
Message-ID: <20261208212023.2149318-29-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208212023.2149318-1-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 0fbcd8abf337 ("arm64: Prohibit instrumentation on
arch_stack_walk()") made arch_stack_walk() noinstr, and made the inline
functions it calls __always_inline, so that it cannot be instrumented:
lockdep calls it through return_address(), and a kprobe on it crashed
the kernel. The helpers in <asm/stacktrace.h> and
<asm/stacktrace/common.h>, such as stackinfo_get_irq(), on_task_stack()
and unwind_consume_stack(), are still plain inline functions. With
clang, an arm64 defconfig build has out-of-line copies of several of
them, called from arch_stack_walk(), arch_stack_walk_reliable() and
arch_bpf_stack_walk(). The copies are untraced only because inline
implies notrace.

Make these helpers __always_inline, which implies notrace, as the
helpers in stacktrace.c already are. Do the same for
unwind_find_stack(), a plain static function in the same header: if
the compiler emits it out of line, it is traceable even today.

Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Will Deacon <will@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/arm64/include/asm/stacktrace.h        | 18 ++++++++--------
 arch/arm64/include/asm/stacktrace/common.h | 24 +++++++++++-----------
 2 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/arch/arm64/include/asm/stacktrace.h b/arch/arm64/include/asm/stacktrace.h
index 6d3280932bf5..571192b02b38 100644
--- a/arch/arm64/include/asm/stacktrace.h
+++ b/arch/arm64/include/asm/stacktrace.h
@@ -22,7 +22,7 @@ extern void dump_backtrace(struct pt_regs *regs, struct task_struct *tsk,
 
 DECLARE_PER_CPU(unsigned long *, irq_stack_ptr);
 
-static inline struct stack_info stackinfo_get_irq(void)
+static __always_inline struct stack_info stackinfo_get_irq(void)
 {
 	unsigned long low = (unsigned long)raw_cpu_read(irq_stack_ptr);
 	unsigned long high = low + IRQ_STACK_SIZE;
@@ -33,13 +33,13 @@ static inline struct stack_info stackinfo_get_irq(void)
 	};
 }
 
-static inline bool on_irq_stack(unsigned long sp, unsigned long size)
+static __always_inline bool on_irq_stack(unsigned long sp, unsigned long size)
 {
 	struct stack_info info = stackinfo_get_irq();
 	return stackinfo_on_stack(&info, sp, size);
 }
 
-static inline struct stack_info stackinfo_get_task(const struct task_struct *tsk)
+static __always_inline struct stack_info stackinfo_get_task(const struct task_struct *tsk)
 {
 	unsigned long low = (unsigned long)task_stack_page(tsk);
 	unsigned long high = low + THREAD_SIZE;
@@ -50,8 +50,8 @@ static inline struct stack_info stackinfo_get_task(const struct task_struct *tsk
 	};
 }
 
-static inline bool on_task_stack(const struct task_struct *tsk,
-				 unsigned long sp, unsigned long size)
+static __always_inline bool on_task_stack(const struct task_struct *tsk,
+					  unsigned long sp, unsigned long size)
 {
 	struct stack_info info = stackinfo_get_task(tsk);
 	return stackinfo_on_stack(&info, sp, size);
@@ -61,7 +61,7 @@ static inline bool on_task_stack(const struct task_struct *tsk,
 
 DECLARE_PER_CPU(unsigned long [OVERFLOW_STACK_SIZE/sizeof(long)], overflow_stack);
 
-static inline struct stack_info stackinfo_get_overflow(void)
+static __always_inline struct stack_info stackinfo_get_overflow(void)
 {
 	unsigned long low = (unsigned long)raw_cpu_ptr(overflow_stack);
 	unsigned long high = low + OVERFLOW_STACK_SIZE;
@@ -76,7 +76,7 @@ static inline struct stack_info stackinfo_get_overflow(void)
 DECLARE_PER_CPU(unsigned long *, sdei_stack_normal_ptr);
 DECLARE_PER_CPU(unsigned long *, sdei_stack_critical_ptr);
 
-static inline struct stack_info stackinfo_get_sdei_normal(void)
+static __always_inline struct stack_info stackinfo_get_sdei_normal(void)
 {
 	unsigned long low = (unsigned long)raw_cpu_read(sdei_stack_normal_ptr);
 	unsigned long high = low + SDEI_STACK_SIZE;
@@ -87,7 +87,7 @@ static inline struct stack_info stackinfo_get_sdei_normal(void)
 	};
 }
 
-static inline struct stack_info stackinfo_get_sdei_critical(void)
+static __always_inline struct stack_info stackinfo_get_sdei_critical(void)
 {
 	unsigned long low = (unsigned long)raw_cpu_read(sdei_stack_critical_ptr);
 	unsigned long high = low + SDEI_STACK_SIZE;
@@ -105,7 +105,7 @@ static inline struct stack_info stackinfo_get_sdei_critical(void)
 #ifdef CONFIG_EFI
 extern u64 *efi_rt_stack_top;
 
-static inline struct stack_info stackinfo_get_efi(void)
+static __always_inline struct stack_info stackinfo_get_efi(void)
 {
 	unsigned long high = (u64)efi_rt_stack_top;
 	unsigned long low = high - THREAD_SIZE;
diff --git a/arch/arm64/include/asm/stacktrace/common.h b/arch/arm64/include/asm/stacktrace/common.h
index 821a8fdd31af..80a614db9263 100644
--- a/arch/arm64/include/asm/stacktrace/common.h
+++ b/arch/arm64/include/asm/stacktrace/common.h
@@ -35,7 +35,7 @@ struct unwind_state {
 	int nr_stacks;
 };
 
-static inline struct stack_info stackinfo_get_unknown(void)
+static __always_inline struct stack_info stackinfo_get_unknown(void)
 {
 	return (struct stack_info) {
 		.low = 0,
@@ -43,8 +43,8 @@ static inline struct stack_info stackinfo_get_unknown(void)
 	};
 }
 
-static inline bool stackinfo_on_stack(const struct stack_info *info,
-				      unsigned long sp, unsigned long size)
+static __always_inline bool stackinfo_on_stack(const struct stack_info *info,
+					       unsigned long sp, unsigned long size)
 {
 	if (!info->low)
 		return false;
@@ -55,7 +55,7 @@ static inline bool stackinfo_on_stack(const struct stack_info *info,
 	return true;
 }
 
-static inline void unwind_init_common(struct unwind_state *state)
+static __always_inline void unwind_init_common(struct unwind_state *state)
 {
 	state->stack = stackinfo_get_unknown();
 }
@@ -70,9 +70,9 @@ static inline void unwind_init_common(struct unwind_state *state)
  *
  * Return: a pointer to the relevant stack_info if found; NULL otherwise.
  */
-static struct stack_info *unwind_find_stack(struct unwind_state *state,
-					    unsigned long sp,
-					    unsigned long size)
+static __always_inline struct stack_info *unwind_find_stack(struct unwind_state *state,
+							    unsigned long sp,
+							    unsigned long size)
 {
 	struct stack_info *info = &state->stack;
 
@@ -99,10 +99,10 @@ static struct stack_info *unwind_find_stack(struct unwind_state *state,
  *
  * Return: 0 upon success, an error code otherwise.
  */
-static inline void unwind_consume_stack(struct unwind_state *state,
-					struct stack_info *info,
-					unsigned long sp,
-					unsigned long size)
+static __always_inline void unwind_consume_stack(struct unwind_state *state,
+						 struct stack_info *info,
+						 unsigned long sp,
+						 unsigned long size)
 {
 	struct stack_info tmp;
 
@@ -142,7 +142,7 @@ static inline void unwind_consume_stack(struct unwind_state *state,
  *
  * Return: 0 upon success, an error code otherwise.
  */
-static inline int
+static __always_inline int
 unwind_next_frame_record(struct unwind_state *state)
 {
 	struct stack_info *info;
-- 
2.53.1-Meta


