Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99505606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U1AnUe88
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=doLq2Xl0TNdPS3csn76h8YNWugFe65Wg3DK81kWCsS4=; b=U1AnUe8854GHk0
	oteITIapA1m9SnVLfLIfem0l3oQD7Hept2Jd+Q82/zlmA/89wNb9kbGExeRcUX24WPnrlfWNTNjhv
	OAK2e3BKuxrJG8dyLtq0Ll9h88QOirKDZmSjIAerYhbtATuBg9gQWWeA1X2Ee1V2hXQNa3Lbk2/SG
	dcyxcn6FTXNnlkLm9ICZHgM4/FJsuR4QfKK8P+43i9Cm6H7632WaHc6iXzDZcjMRekVB2ygzvrMfE
	jlKXzOuom42qAVGst8b6S8po1OqqvnouxB5lKF8pf79PYsM6HDLgVkODIaH8VUCmxItClmZ+BwOai
	JnYRL7fYngy2nYSfwKBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhSi-0000000G45M-2SQP;
	Thu, 10 Dec 2026 16:57:44 +0000
Received: from dggmsgout12.his.huawei.com ([124.71.93.112])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhSY-0000000G3xR-3DYJ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:57:36 +0000
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jlf4c0JHQz202N
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 00:56:48 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 093F240576
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 00:57:19 +0800 (CST)
Received: from localhost.huawei.com (unknown [10.67.174.243])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgD3LZXt2RprosU8Ag--.18013S4;
	Fri, 11 Dec 2026 00:57:18 +0800 (CST)
From: Xu Kuohai <xukuohai@huaweicloud.com>
To: bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Puranjay Mohan <puranjay@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Barry Song <baohua@kernel.org>
Subject: [PATCH bpf-next v2 2/3] bpf, arm64: Batch instruction sync IPI for prog and trampoline images
Date: Thu, 10 Dec 2026 16:29:58 +0000
Message-ID: <06d6c777e54e085abbe328749c39e7914c0c2522.1796919881.git.xukuohai@huaweicloud.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796919881.git.xukuohai@huaweicloud.com>
References: <cover.1796919881.git.xukuohai@huaweicloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: cCh0CgD3LZXt2RprosU8Ag--.18013S4
X-Coremail-Antispam: 1UD129KBjvJXoWfGFy8tw4kZF4DKr1DCr1xZrb_yoWkXr47pF
	nakr1fAr4kWF4UAry7Jw4UXr1fGws3Xa47J39rG340vw15Zryqqrn5KF10vFZ5C34Y9F4a
	vrWqqFZxuF1UAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPIb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUXw
	A2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	WxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ew
	Av7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY
	6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14
	v26r4a6rW5MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8C
	rVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVW8ZVWrXw
	CIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x02
	67AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r
	1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jI
	sjbUUUUU=
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_085735_163687_1F652298 
X-CRM114-Status: GOOD (  26.05  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xu Kuohai <xukuohai@huawei.com>

On arm64, instruction sync broadcasts IPIs to all online CPUs. A BPF
program with multiple subprograms can trigger this synchronization
once for every subprogram during loading. Populating a struct_ops map
triggers one broadcast per callback.

For prog loading, batch the multiple subprog IPIs into one IPI after
every subprog is JITed. For struct_ops, change the per-callback IPI to
a per-page IPI, since a struct_ops map has at most 8 trampoline image
pages.

IPI broadcasts before and after this patch:

                                before  after
  ----------------------------  ------  ------
  load a prog with N subprogs   N       1
  free it                       N       N
  struct_ops map with M progs   M       1 per image page
  update of a trampoline        1       1

N includes the main function.

Benchmarked the following cases on arm64 KVM guests with 16, 32 and 64
vCPUs, latency in usecs,

- prog load: load and close a socket-filter program with 64 subprogs in a
  in a loop for 20 sec. Measure the bpf_prog_load() syscall latency.

avg (us), lower is better:

              before  after
  ----------  ------  ------
  16 vCPU      10464    6702
  32 vCPU      15305    7328
  64 vCPU      24725    7454

p99 (us):

              before  after
  ----------  ------  ------
  16 vCPU      19552   15964
  32 vCPU      26080   17398
  64 vCPU      35146   17317

- struct_ops: create and destroy a struct_ops map with 4 callbacks in a
  loop for 20 sec. Measure the bpf_map__attach_struct_ops() latency.

avg (us):

              before  after
  ----------  ------  ------
  16 vCPU        356     168
  32 vCPU        620     231
  64 vCPU       1373     395

p99 (us):

              before  after
  ----------  ------  ------
  16 vCPU        451     260
  32 vCPU        789     319
  64 vCPU       1593     493

Signed-off-by: Xu Kuohai <xukuohai@huawei.com>
---
 arch/arm64/include/asm/cacheflush.h    | 37 ++++++++++++++++----------
 arch/arm64/include/asm/text-patching.h |  1 +
 arch/arm64/kernel/patching.c           | 30 ++++++++++++++++++---
 arch/arm64/net/bpf_jit_comp.c          | 18 ++++++++++++-
 include/linux/bpf.h                    |  7 +++++
 kernel/bpf/core.c                      |  8 ++++++
 kernel/bpf/dispatcher.c                |  1 +
 7 files changed, 83 insertions(+), 19 deletions(-)

diff --git a/arch/arm64/include/asm/cacheflush.h b/arch/arm64/include/asm/cacheflush.h
index bacbda9e4afc..22dbe694a265 100644
--- a/arch/arm64/include/asm/cacheflush.h
+++ b/arch/arm64/include/asm/cacheflush.h
@@ -82,21 +82,12 @@ extern void dcache_clean_pou(unsigned long start, unsigned long end);
 extern long caches_clean_inval_user_pou(unsigned long start, unsigned long end);
 extern void sync_icache_aliases(unsigned long start, unsigned long end);
 
-static inline void flush_icache_range(unsigned long start, unsigned long end)
+/*
+ * Synchronize instruction fetch on remote CPUs after updating instructions.
+ * The caller is responsible for synchronizing the local CPU.
+ */
+static inline void sync_remote_cpus(void)
 {
-	/*
-	 * Disable migration so the CPU sending the IPIs is the one that
-	 * executes the local ISB. Migration between writing instructions and
-	 * calling flush_icache_range() is safe: D-cache coherency ensures
-	 * the dirty line is cleaned to the PoU, and the I-cache invalidation
-	 * makes the new instructions visible to all CPUs, so it does not
-	 * matter if the CPU that performs the maintenance differs from the
-	 * CPU that wrote the text.
-	 */
-	migrate_disable();
-
-	caches_clean_inval_pou(start, end);
-
 	/*
 	 * IPI all online CPUs so that they undergo a context synchronization
 	 * event and are forced to refetch the new instructions.
@@ -113,6 +104,24 @@ static inline void flush_icache_range(unsigned long start, unsigned long end)
 	 */
 	if (!in_dbg_master())
 		kick_all_cpus_sync();
+}
+
+static inline void flush_icache_range(unsigned long start, unsigned long end)
+{
+	/*
+	 * Disable migration so the CPU sending the IPIs is the one that
+	 * executes the local ISB. Migration between writing instructions and
+	 * calling flush_icache_range() is safe: D-cache coherency ensures
+	 * the dirty line is cleaned to the PoU, and the I-cache invalidation
+	 * makes the new instructions visible to all CPUs, so it does not
+	 * matter if the CPU that performs the maintenance differs from the
+	 * CPU that wrote the text.
+	 */
+	migrate_disable();
+
+	caches_clean_inval_pou(start, end);
+
+	sync_remote_cpus();
 
 	migrate_enable();
 }
diff --git a/arch/arm64/include/asm/text-patching.h b/arch/arm64/include/asm/text-patching.h
index 587bdb91ab7a..cdec93e57377 100644
--- a/arch/arm64/include/asm/text-patching.h
+++ b/arch/arm64/include/asm/text-patching.h
@@ -10,6 +10,7 @@ int aarch64_insn_write(void *addr, u32 insn);
 int aarch64_insn_write_literal_u64(void *addr, u64 val);
 void *aarch64_insn_set(void *dst, u32 insn, size_t len);
 void *aarch64_insn_copy(void *dst, void *src, size_t len);
+void *aarch64_insn_copy_nosync(void *dst, void *src, size_t len);
 
 int aarch64_insn_patch_text_nosync(void *addr, u32 insn);
 int aarch64_insn_patch_text(void *addrs[], u32 insns[], int cnt);
diff --git a/arch/arm64/kernel/patching.c b/arch/arm64/kernel/patching.c
index 09f019c6547a..82706c6e4b3a 100644
--- a/arch/arm64/kernel/patching.c
+++ b/arch/arm64/kernel/patching.c
@@ -104,7 +104,8 @@ noinstr int aarch64_insn_write_literal_u64(void *addr, u64 val)
 
 typedef void text_poke_f(void *dst, void *src, size_t patched, size_t len);
 
-static void *__text_poke(text_poke_f func, void *addr, void *src, size_t len)
+static void *__text_poke(text_poke_f func, void *addr, void *src, size_t len,
+			 bool sync)
 {
 	unsigned long flags;
 	size_t patched = 0;
@@ -126,7 +127,10 @@ static void *__text_poke(text_poke_f func, void *addr, void *src, size_t len)
 	}
 	raw_spin_unlock_irqrestore(&patch_lock, flags);
 
-	flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
+	if (sync)
+		flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
+	else
+		caches_clean_inval_pou((uintptr_t)addr, (uintptr_t)addr + len);
 
 	return addr;
 }
@@ -157,7 +161,25 @@ noinstr void *aarch64_insn_copy(void *dst, void *src, size_t len)
 	if ((uintptr_t)dst & 0x3)
 		return NULL;
 
-	return __text_poke(text_poke_memcpy, dst, src, len);
+	return __text_poke(text_poke_memcpy, dst, src, len, true);
+}
+
+/**
+ * aarch64_insn_copy_nosync - Copy instructions into RX memory, no sync
+ * @dst: address to modify
+ * @src: source of the copy
+ * @len: length to copy
+ *
+ * Same as aarch64_insn_copy(), but does not IPI other CPUs to refetch
+ * the new instructions.
+ */
+noinstr void *aarch64_insn_copy_nosync(void *dst, void *src, size_t len)
+{
+	/* A64 instructions must be word aligned */
+	if ((uintptr_t)dst & 0x3)
+		return NULL;
+
+	return __text_poke(text_poke_memcpy, dst, src, len, false);
 }
 
 /**
@@ -173,7 +195,7 @@ noinstr void *aarch64_insn_set(void *dst, u32 insn, size_t len)
 	if ((uintptr_t)dst & 0x3)
 		return NULL;
 
-	return __text_poke(text_poke_memset, dst, &insn, len);
+	return __text_poke(text_poke_memset, dst, &insn, len, true);
 }
 
 int __kprobes aarch64_insn_patch_text_nosync(void *addr, u32 insn)
diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index 0b4c2d5601ea..cf95f6e74411 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -20,6 +20,7 @@
 
 #include <asm/asm-extable.h>
 #include <asm/byteorder.h>
+#include <asm/cacheflush.h>
 #include <asm/cpufeature.h>
 #include <asm/debug-monitors.h>
 #include <asm/insn.h>
@@ -3440,11 +3441,23 @@ bool bpf_jit_supports_arena_args(void)
 
 void *bpf_arch_text_copy(void *dst, void *src, size_t len)
 {
-	if (!aarch64_insn_copy(dst, src, len))
+	if (!aarch64_insn_copy_nosync(dst, src, len))
 		return ERR_PTR(-EINVAL);
 	return dst;
 }
 
+void bpf_arch_text_synchronize(void)
+{
+	/*
+	 * The task may have migrated since the last text copy. Issue an ISB
+	 * here and stay on this CPU so the IPI skips the CPU that ran the ISB.
+	 */
+	migrate_disable();
+	isb();
+	sync_remote_cpus();
+	migrate_enable();
+}
+
 u64 bpf_jit_alloc_exec_limit(void)
 {
 	return VMALLOC_END - VMALLOC_START;
@@ -4114,6 +4127,7 @@ void arch_free_bpf_trampoline(void *image, unsigned int size)
 
 int arch_protect_bpf_trampoline(void *image, unsigned int size)
 {
+	bpf_arch_text_synchronize();
 	return 0;
 }
 
@@ -4147,6 +4161,8 @@ int arch_prepare_bpf_trampoline(struct bpf_tramp_image *im, void *ro_image,
 	if (ret)
 		goto out;
 	ret = prepare_trampoline(&ctx, im, tnodes, func_addr, m, &aaux, flags);
+	if (ret < 0)
+		goto out;
 
 	if (ret > 0 && validate_code(&ctx) < 0) {
 		ret = -EINVAL;
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index f475e4fe0aca..9d30e7c7f5f0 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1412,6 +1412,7 @@ int arch_prepare_bpf_trampoline(struct bpf_tramp_image *im, void *image, void *i
 				void *func_addr);
 void *arch_alloc_bpf_trampoline(unsigned int size);
 void arch_free_bpf_trampoline(void *image, unsigned int size);
+/* On success, the instruction sync is done here if the copy did not. */
 int __must_check arch_protect_bpf_trampoline(void *image, unsigned int size);
 int arch_bpf_trampoline_skip(void *nop, void *target);
 int arch_bpf_trampoline_size(const struct btf_func_model *m, u32 flags,
@@ -4525,7 +4526,13 @@ int bpf_arch_text_poke(void *ip, enum bpf_text_poke_type old_t,
 void bpf_arch_poke_desc_update(struct bpf_jit_poke_descriptor *poke,
 			       struct bpf_prog *new, struct bpf_prog *old);
 
+/*
+ * bpf_arch_text_copy() may copy text without synchronizing instructions.
+ * In that case, bpf_arch_text_synchronize() should be called before any
+ * of the copied text is executed, if a synchronization is needed.
+ */
 void *bpf_arch_text_copy(void *dst, void *src, size_t len);
+void bpf_arch_text_synchronize(void);
 int bpf_arch_text_invalidate(void *dst, size_t len);
 
 struct btf_id_set;
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 29a5dc200028..5dfd05b2c4db 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -194,6 +194,10 @@ void bpf_prog_jit_attempt_done(struct bpf_prog *prog)
 
 	bpf_free_kfunc_tab(prog->aux->kfunc_tab);
 	prog->aux->kfunc_tab = NULL;
+
+	/* Synchronize instructions for all online CPUs */
+	if (prog->jited)
+		bpf_arch_text_synchronize();
 }
 
 /* The jit engine is responsible to provide an array
@@ -4099,6 +4103,10 @@ void * __weak bpf_arch_text_copy(void *dst, void *src, size_t len)
 	return ERR_PTR(-ENOTSUPP);
 }
 
+void __weak bpf_arch_text_synchronize(void)
+{
+}
+
 int __weak bpf_arch_text_invalidate(void *dst, size_t len)
 {
 	return -ENOTSUPP;
diff --git a/kernel/bpf/dispatcher.c b/kernel/bpf/dispatcher.c
index 79f0c222c583..a49c3d3a1bcd 100644
--- a/kernel/bpf/dispatcher.c
+++ b/kernel/bpf/dispatcher.c
@@ -121,6 +121,7 @@ static void bpf_dispatcher_update(struct bpf_dispatcher *d, int prev_num_progs)
 			return;
 		if (IS_ERR(bpf_arch_text_copy(new, tmp, PAGE_SIZE / 2)))
 			return;
+		bpf_arch_text_synchronize();
 	}
 
 	__BPF_DISPATCHER_UPDATE(d, new ?: (void *)&bpf_dispatcher_nop_func);
-- 
2.43.0


