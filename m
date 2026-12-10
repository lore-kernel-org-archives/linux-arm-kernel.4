Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E57606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 20:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qoZtOKbl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wonosxXw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:References:In-Reply-To:To:From:Subject:Cc:
	Message-Id:Date:Content-Type:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZYfekXg7KcvefbU/NG6R3gARK50V3Jab/ox8G7rKm2w=; b=qoZtOKblwdy8UgFolkCk1D7K2L
	0c80pniqKx8kals7QczlY8YutyxHxgTJWhSw2iWOxyxAewpfWQw+zeP55sjOvLDIS6C/HiOaN04WU
	uGMBTmMNRllKVbEjlN2XCWNUrfU3PRcZsM6LalkjXzKflCpHk55hV+3GnnI+OzJBBxlQ3Pp6yCPl+
	c9filCEndrKzSYtAlrBu8Vj/yLaUb4W44LzvuEx2F7AzlqUCFWUJR9Py10/gCARpNIwOYVyx+kPAW
	m0skE8oe9T0cO0BRPEMwr/KMKC6gkJkJKNkgNzcllvmUmxCNXa5c3dTS+kNq4XBHuMCIjrBcg3cVi
	XFB0NADQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkzD-0000000GZdP-35ZJ;
	Thu, 10 Dec 2026 20:43:31 +0000
Received: from mail-vk1-xa2e.google.com ([2607:f8b0:4864:20::a2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkz9-0000000GZcK-1sym
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 20:43:30 +0000
Received: by mail-vk1-xa2e.google.com with SMTP id 71dfb90a1353d-5f026820b37so88710e0c.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796935406; x=1797540206; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZYfekXg7KcvefbU/NG6R3gARK50V3Jab/ox8G7rKm2w=;
        b=wonosxXwlKF2YYd3rBWaGLoZhHErM/SWX3p/8aVgutF8TTKHfokeDijZdl8JRkIKMQ
         eai+iTygZVt/j3zQAK+wIQiq165G2qFicPNBk/P1Zzk4iymCSAKSrcXbxVJ832KdG4lZ
         TWVjVfA3hx0BycZN2mlBVrFjvBUd7/B/8BPS8rJPfhqX4cRCTmcCjGyXqIbCxSUoIhWE
         L2F068v+p107Gq/7CUAPAR1BF5fuQQj/xw1RS2RhIDCHURYPn7IRUXpBut4qgGa1aOsU
         uj/7+Gs6zh16hJ+q6wk4GpmvXBCH76iPn+6/w1wUvb0jZGT5S+od5RtQ3XhP5sx3YCUn
         UV4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935406; x=1797540206;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYfekXg7KcvefbU/NG6R3gARK50V3Jab/ox8G7rKm2w=;
        b=ife6BLd8KFS8vGAu4INklmjG9hTKNt2eUnka8U4xxMieC+sdq63WgnN2F54NqjZ857
         f/1l+GL8fm/9K9p0jmFLV6a+9rVd/ca/X9vd9vAzEhT2o9ydj2sXlWvaYeylsvQOb5kr
         HD1QHd6OAqOoFHu1sXhOhVIC4UMhN6Wec1eqvjBXTgBhmOYls4NFgGjefSEga6toy7cY
         4Hrv9lloJTljXvI4+Z3aQ60IG3kDok3oZGMnoqUq626ao2xTI6Dwgr1CGAvPr16+gOpj
         ya9BHTGRW1rsWGw6iJJ5OhxQJcd3X64vLYSDqQkytDJwfSxCpI5srB8541yl2StFY4y6
         VGPA==
X-Forwarded-Encrypted: i=1; AL+hErFONHlRzrYEmuL/3m6ZTM/JOzF0k6WXt5umOdwWY043dD9F/nE0ocLx/w40Sor6SPhqYwT5Eh83utYF5oGlqCoI@lists.infradead.org
X-Gm-Message-State: AB4q+uEZSXmD5EEV9neErXQqHrTh15Q+TBB0JhzAdF3e/aDHAsFDgrOU
	1xyA98KCoBZUEmLU3ATVXzvdzDECbLetwS0c11zojyyC78lBD18x1C8Y
X-Gm-Gg: AZFdTZfsIwiC1DjEQU2u7y4jMS4t1rP9YX9kJHimN1CWMOrCUlk8nnUVqco5C53T3Fa
	AtZ65bS/RPymO/Lg/jIjk1f5uDuRUCkwWkdsKsv1mKd2Cl7r2XmXtwZF7Lmjqe1O0L5M+QFtosM
	KFbZWFoi9+AhFQNfbgejQMKyxtkwY/2P3c3C8rwneg0Vl9ijYQKz9c97SfWAW9zbIddKQQnKPib
	fFWiUHW2yS1NrkwQcCYo7uSEcHLHFHQs8mueelam8wJ9NTqjitnRiJ2UTk7vd5PtybuZZu7k6qN
	Ok0VeBUMeXSLHT8Nr/uYPExFhKx4/lt68oOkGU+uXRd9yTE18neGuvmrUoBKjgO8NFogW9/bY84
	m5aHyx/GblNom4EoD9vCNHavJ95tlXl5WhrFw8qm9HrmkxWbMX+aYdIRXoAsJ/D/CRr6DbZExNi
	V+NDmShhjwqQyiXohqZq8O0254b4yst1T9F7j0+9gEBhEYE2INkCwTYLgSbHlDJE450pMj9DTCz
	rCMAetU+s8fNxS1sxKyb5y5wvcIDiwq0u7U1V/kZz/QN+OwnSS04ldVgfog45dkuyCiPHANRkPk
	QwF0NeZZPrKHvNtUUtUzil33bdvwGQL7A/qCEqBOX3Iq4lD0CAWzCmBfQk7IMIrOfxipqT1RgGM
	DfzP2mY/i9blM2+qOh7YWDknfm77M1CZ1Yw==
X-Received: by 2002:a05:6122:328a:b0:5f0:3994:62e9 with SMTP id 71dfb90a1353d-5f067628e79mr584071e0c.11.1796935405781;
        Thu, 10 Dec 2026 12:43:25 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2a46a7sm252520241.3.2026.12.10.12.43.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:43:25 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 12:43:23 -0800
Message-Id: <DNHCFS3DPRQU.3DI5EUGH2CH87@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "John Fastabend"
 <john.fastabend@gmail.com>, "Puranjay Mohan" <puranjay@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon"
 <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Barry Song" <baohua@kernel.org>
Subject: Re: [PATCH bpf-next v2 2/3] bpf, arm64: Batch instruction sync IPI
 for prog and trampoline images
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Xu Kuohai" <xukuohai@huaweicloud.com>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
In-Reply-To: <06d6c777e54e085abbe328749c39e7914c0c2522.1796919881.git.xukuohai@huaweicloud.com>
References: <cover.1796919881.git.xukuohai@huaweicloud.com> <06d6c777e54e085abbe328749c39e7914c0c2522.1796919881.git.xukuohai@huaweicloud.com>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_124327_526894_A92AD966 
X-CRM114-Status: GOOD (  21.90  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 08:29 AM Xu Kuohai <xukuohai@huaweicloud.com> wrote:
> -static void *__text_poke(text_poke_f func, void *addr, void *src, size_t len)
> +static void *__text_poke(text_poke_f func, void *addr, void *src, size_t len,
> +			 bool sync)

'bool sync' is still here. Pls drop it.
After patch 3 only aarch64_insn_copy() passes true.
It can call kick_all_cpus_sync() itself.

> +void bpf_arch_text_synchronize(void)
> +{
> +	/*
> +	 * The task may have migrated since the last text copy. Issue an ISB
> +	 * here and stay on this CPU so the IPI skips the CPU that ran the ISB.
> +	 */
> +	migrate_disable();
> +	isb();
> +	sync_remote_cpus();
> +	migrate_enable();
> +}

Keep isb(), since the task can sleep after the copy.
I think this is enough:

  isb();
  kick_all_cpus_sync();

The new CPU syncs without migrate_disable():

  the task migrates          what syncs the new CPU
  -------------------------  ---------------------------------
  before isb()               isb()
  between isb() and the IPI  eret of the irq that preempted it
  after it sends the IPI     the IPI

sync_remote_cpus() only adds the kgdb check. kgdb never gets here.
Then no need for patch 1 and the rest of the changes in cacheflush.h.

Pls respin patches 2 and 3 with the diff below. It's the one from the
v1 thread plus your isb(). It builds for arm64, but I didn't boot it:

diff --git a/arch/arm64/include/asm/text-patching.h b/arch/arm64/include/asm/text-patching.h
index 587bdb9..33d4ebe 100644
--- a/arch/arm64/include/asm/text-patching.h
+++ b/arch/arm64/include/asm/text-patching.h
@@ -8,8 +8,9 @@ int aarch64_insn_read(void *addr, u32 *insnp);
 int aarch64_insn_write(void *addr, u32 insn);
 
 int aarch64_insn_write_literal_u64(void *addr, u64 val);
-void *aarch64_insn_set(void *dst, u32 insn, size_t len);
+void *aarch64_insn_set_nosync(void *dst, u32 insn, size_t len);
 void *aarch64_insn_copy(void *dst, void *src, size_t len);
+void *aarch64_insn_copy_nosync(void *dst, void *src, size_t len);
 
 int aarch64_insn_patch_text_nosync(void *addr, u32 insn);
 int aarch64_insn_patch_text(void *addrs[], u32 insns[], int cnt);
diff --git a/arch/arm64/kernel/patching.c b/arch/arm64/kernel/patching.c
index 09f019c..ab49656 100644
--- a/arch/arm64/kernel/patching.c
+++ b/arch/arm64/kernel/patching.c
@@ -126,7 +126,7 @@ static void *__text_poke(text_poke_f func, void *addr, void *src, size_t len)
 	}
 	raw_spin_unlock_irqrestore(&patch_lock, flags);
 
-	flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
+	caches_clean_inval_pou((uintptr_t)addr, (uintptr_t)addr + len);
 
 	return addr;
 }
@@ -144,14 +144,15 @@ static void text_poke_memset(void *dst, void *src, size_t patched, size_t len)
 }
 
 /**
- * aarch64_insn_copy - Copy instructions into (an unused part of) RX memory
+ * aarch64_insn_copy_nosync - Copy instructions into (an unused part of) RX memory
  * @dst: address to modify
  * @src: source of the copy
  * @len: length to copy
  *
  * Useful for JITs to dump new code blocks into unused regions of RX memory.
+ * The caller has to sync all CPUs before the new instructions can run.
  */
-noinstr void *aarch64_insn_copy(void *dst, void *src, size_t len)
+noinstr void *aarch64_insn_copy_nosync(void *dst, void *src, size_t len)
 {
 	/* A64 instructions must be word aligned */
 	if ((uintptr_t)dst & 0x3)
@@ -160,15 +161,24 @@ noinstr void *aarch64_insn_copy(void *dst, void *src, size_t len)
 	return __text_poke(text_poke_memcpy, dst, src, len);
 }
 
+noinstr void *aarch64_insn_copy(void *dst, void *src, size_t len)
+{
+	dst = aarch64_insn_copy_nosync(dst, src, len);
+	if (dst)
+		kick_all_cpus_sync();
+	return dst;
+}
+
 /**
- * aarch64_insn_set - memset for RX memory regions.
+ * aarch64_insn_set_nosync - memset for RX memory regions.
  * @dst: address to modify
  * @insn: value to set
  * @len: length of memory region.
  *
  * Useful for JITs to fill regions of RX memory with illegal instructions.
+ * Other CPUs are not forced to refetch. Nothing is supposed to run there.
  */
-noinstr void *aarch64_insn_set(void *dst, u32 insn, size_t len)
+noinstr void *aarch64_insn_set_nosync(void *dst, u32 insn, size_t len)
 {
 	if ((uintptr_t)dst & 0x3)
 		return NULL;
diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index 0b4c2d5..ad3db00 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -355,7 +355,7 @@ static void jit_fill_hole(void *area, unsigned int size)
 
 int bpf_arch_text_invalidate(void *dst, size_t len)
 {
-	if (!aarch64_insn_set(dst, AARCH64_BREAK_FAULT, len))
+	if (!aarch64_insn_set_nosync(dst, AARCH64_BREAK_FAULT, len))
 		return -EINVAL;
 
 	return 0;
@@ -3440,11 +3440,18 @@ bool bpf_jit_supports_arena_args(void)
 
 void *bpf_arch_text_copy(void *dst, void *src, size_t len)
 {
-	if (!aarch64_insn_copy(dst, src, len))
+	if (!aarch64_insn_copy_nosync(dst, src, len))
 		return ERR_PTR(-EINVAL);
 	return dst;
 }
 
+void bpf_arch_text_synchronize(void)
+{
+	/* The task may have migrated since the last text copy */
+	isb();
+	kick_all_cpus_sync();
+}
+
 u64 bpf_jit_alloc_exec_limit(void)
 {
 	return VMALLOC_END - VMALLOC_START;
@@ -4114,6 +4121,8 @@ void arch_free_bpf_trampoline(void *image, unsigned int size)
 
 int arch_protect_bpf_trampoline(void *image, unsigned int size)
 {
+	/* All trampolines of the image are copied and none of them runs yet */
+	bpf_arch_text_synchronize();
 	return 0;
 }
 
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index f475e4f..20af961 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -4525,7 +4525,12 @@ int bpf_arch_text_poke(void *ip, enum bpf_text_poke_type old_t,
 void bpf_arch_poke_desc_update(struct bpf_jit_poke_descriptor *poke,
 			       struct bpf_prog *new, struct bpf_prog *old);
 
+/*
+ * Other CPUs may still hold old insns after bpf_arch_text_copy().
+ * Call bpf_arch_text_synchronize() once before the new text can run.
+ */
 void *bpf_arch_text_copy(void *dst, void *src, size_t len);
+void bpf_arch_text_synchronize(void);
 int bpf_arch_text_invalidate(void *dst, size_t len);
 
 struct btf_id_set;
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 29a5dc2..3304c5d 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -194,6 +194,10 @@ void bpf_prog_jit_attempt_done(struct bpf_prog *prog)
 
 	bpf_free_kfunc_tab(prog->aux->kfunc_tab);
 	prog->aux->kfunc_tab = NULL;
+
+	/* Once for the images of all subprogs */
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
index 79f0c22..a49c3d3 100644
--- a/kernel/bpf/dispatcher.c
+++ b/kernel/bpf/dispatcher.c
@@ -121,6 +121,7 @@ static void bpf_dispatcher_update(struct bpf_dispatcher *d, int prev_num_progs)
 			return;
 		if (IS_ERR(bpf_arch_text_copy(new, tmp, PAGE_SIZE / 2)))
 			return;
+		bpf_arch_text_synchronize();
 	}
 
 	__BPF_DISPATCHER_UPDATE(d, new ?: (void *)&bpf_dispatcher_nop_func);

pw-bot: cr

