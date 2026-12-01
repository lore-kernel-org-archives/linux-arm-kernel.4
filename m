Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2301F606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dvay3eqL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mN8tSObC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cCJy6hjuc2MX6F46UAefyOVgXKeFa+YOsptadbYVumg=; b=dvay3eqLEzpJTO
	l1SVUQviVMlEad1y/hA/gYKivR6X3gIR5UCaXBj1iuErYiPLb0x1J6w7iu+0lEmnjuJE92APmibww
	gy5XURi0YCfXk+1IltxPF0/OY/EHHAmbSF1AMxa7AA/AEaq/rl7fXJy9kLzwPRa/+y8Bv1/lr8kge
	kJWPc9eeQcKPETVzrHDmBRyAPVwOpg81FUTve6mlulxcm53O+RXowuIhzXrCrYCAQEUN64NV1lLcs
	MOqe6UmgDsZPaATODqO+O5vs5zQmSBpYmseDjPsjrecq5l/ojhBk1s5Zis3qSt1ApfZfWECaLiySV
	GxmwO9Scd785h9uLkJpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD4C-00000006EBE-08dz;
	Tue, 01 Dec 2026 01:54:00 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3Q-00000006DXx-0kSA
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:14 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4b467581b98so104135795e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089990; x=1796694790; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cCJy6hjuc2MX6F46UAefyOVgXKeFa+YOsptadbYVumg=;
        b=mN8tSObCaw5S9xX4q+YczNiu61zLKz2BTLdNKzKjuZCNSm2y4ihLU+bAAh4KVMJ2nU
         jEvVV66H8ytwQZW5yXHnPZSWlwV0XQDVwWpQaDybbDnm5LwS2c6OE84z+94nDhikBNJG
         /7bTEsTRocQMyjP/RZN1/9zSXE+2hb7F+MuBeUL7NWakFvF8XddTDKmRni2TxGm4E1t/
         Yu/uyvvXkF3LPIrA/qeexYZv4TETyDyXT+77DI098uycvzCP29Kk8gKdpv7X9GCrETKa
         dPJzP/0FCZ9I6PyPiF8cFoswvRQPIkeXlku2nHJtbsBubLMHFvp3n9IV8COo3TxeMCPM
         5gzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089990; x=1796694790;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cCJy6hjuc2MX6F46UAefyOVgXKeFa+YOsptadbYVumg=;
        b=FxpvBwnSKLnSkJgq75IPdGt8Do84U7F9QRxOt0OmHgoKrnOmMO1L+fovl0L76LdCTx
         o+AGoXnqILCLCMNe18DA3KMmrS9p1yyV/cZWwqrMlGeLsjfYSutx9u+y2KSf+WsaO8U5
         qD+Llv7NwKWlnhXEF2+uORmUH5tux6+TNkis0sDYefNpuYaOiwVzlFA47KUhFLbKQLu1
         IjyF0EYPdC7i84rlRUnfHqchb0G9IIljX8BSO6J4idwMwHGpMxmgwr9Uw2pjrFqa0vF2
         PAlDh+OmeQoHcBS30kGrJI5v7dyIxMpA25YNH4kBGFYhxTY4jdKVeRAnXQKZzT9oHucp
         v4tg==
X-Gm-Message-State: APuU4Z+LbfCIgo3nLsQ9V/jyff+B9CiTcftFYbjL6aMHZGSaxIkWQKiu
	7wiMA6a28NpB5sPeqP+jtIGXHoUQYAIYT5IdiNrd1ZYn6eklNt9NhpMS61cdRdHVgQIve680
X-Gm-Gg: AZFdTZdxOAEAZZfcv71f3T9tf9NQ2X64p1UOLhTGRQCLLhsNoj5sxm3vePKJvjXyhG1
	Fe5y2QJbKO94XqTF+gZdvFa5lML4c71c91lxVXyqhjbyMYHTqQ56NGmsjGTXIXYlkGorCoFKNEU
	oyyPfm+xyMdNl/fRvOJbNb3qFE8UebV0dGJnMa3eKW9CFERFobglk+zK1FY/GnJTqK3tiA994S0
	IC3utBgcQVFrSwzODeF8dXqXBna3E5jjEkxBxAL7bJTvRYmupbbmlIU9bLUwH+dOTsX04UXFqM9
	cNdgYxbE0B00i7pn3mLDG6jToJ15wB/QIirveirPvwYaP61W+9KDG4A/FkMfV/9SgilvzX/41Tc
	1LmrJmxgRaT8GUyrvSBC6RBkrxfA6KiPc6eeukuawiNVKmPWR42ikOjJvpu6YAquhQz3uPDoEad
	qrnIuLbrcZrRCOn291OD7fDDkogqL+NmhO2+MQgVRWOH8N/OsRNEY7DlCSxUfu0QgzU0oa8Ui1O
	zSjPw3QBGluj0Zcxpu4vt9FdRq2f0XKHOe9m2IkCZ6T3M+9ySAhIJu1QAEItkwo66dT5oTpV6A5
	IUaj1hSHr0QZ1URAsfe9+LNEXjHlGh40HbF/VA==
X-Received: by 2002:a05:600d:4:b0:4bb:abe2:bbd4 with SMTP id 5b1f17b1804b1-4bbabe2bcfdmr299755175e9.19.1796089990126;
        Mon, 30 Nov 2026 17:53:10 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:09 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Subject: [RFC PATCH v2 15/43] arm64: pi: Pass the early pgtable allocation limit to map_range()
Date: Tue,  1 Dec 2026 01:51:47 +0000
Message-ID: <20261201015240.1017259-16-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175312_332815_28F704AA 
X-CRM114-Status: GOOD (  25.33  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

The early page tables (init_idmap_pg_dir, init_pg_dir, the FDT ptes and
so on) are allocated from statically sized blocks in the kernel image.
The block sizes are calculated for the worst case, which with boot-time
page size selection has to cover every supported page size, but nothing
detects an overrun if that calculation is wrong.

Pass the end of the allocation block to map_range(), create_init_idmap()
and map_segment() as a new limit argument. When map_range() is about to
allocate a table that would run past the limit, it records the new
CPU_STUCK_REASON_NO_PGTABLE_MEM reason in __early_cpu_boot_status,
makes the update visible to the boot CPU and parks the CPU. Callers
that only remap existing entries pass a limit of 0, as they do not
allocate. __early_cpu_boot_status and the mmuoff data bounds are
exported to the PI code to support this.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 4fb3483f68c4a14585c018b1bf3d76a1154a96b0)
---
 arch/arm64/include/asm/smp.h      |  1 +
 arch/arm64/kernel/head.S          |  3 ++-
 arch/arm64/kernel/image-vars.h    |  3 +++
 arch/arm64/kernel/pi/map_kernel.c | 39 ++++++++++++++-------------
 arch/arm64/kernel/pi/map_range.c  | 45 ++++++++++++++++++++++++++-----
 arch/arm64/kernel/pi/pi.h         |  9 ++++---
 arch/arm64/mm/mmu.c               | 12 ++++++---
 7 files changed, 79 insertions(+), 33 deletions(-)

diff --git a/arch/arm64/include/asm/smp.h b/arch/arm64/include/asm/smp.h
index 10ea4f543069..ffd8206b557e 100644
--- a/arch/arm64/include/asm/smp.h
+++ b/arch/arm64/include/asm/smp.h
@@ -22,6 +22,7 @@
 
 #define CPU_STUCK_REASON_52_BIT_VA	(UL(1) << CPU_STUCK_REASON_SHIFT)
 #define CPU_STUCK_REASON_NO_GRAN	(UL(2) << CPU_STUCK_REASON_SHIFT)
+#define CPU_STUCK_REASON_NO_PGTABLE_MEM	(UL(3) << CPU_STUCK_REASON_SHIFT)
 
 #ifndef __ASSEMBLER__
 
diff --git a/arch/arm64/kernel/head.S b/arch/arm64/kernel/head.S
index d6ba3c0af811..2bdae5d0c5ef 100644
--- a/arch/arm64/kernel/head.S
+++ b/arch/arm64/kernel/head.S
@@ -90,7 +90,8 @@ SYM_CODE_START(primary_entry)
 	mov	sp, x1
 	mov	x29, xzr
 	adrp	x0, __pi_init_idmap_pg_dir
-	mov	x1, xzr
+	adrp	x1, __pi_init_idmap_pg_end
+	mov	x2, xzr
 	bl	__pi_create_init_idmap
 
 	/*
diff --git a/arch/arm64/kernel/image-vars.h b/arch/arm64/kernel/image-vars.h
index 19d602e45523..9c9215847d26 100644
--- a/arch/arm64/kernel/image-vars.h
+++ b/arch/arm64/kernel/image-vars.h
@@ -59,6 +59,7 @@ PI_EXPORT_SYM(id_aa64zfr0_override);
 PI_EXPORT_SYM(arm64_sw_feature_override);
 PI_EXPORT_SYM(arm64_use_ng_mappings);
 PI_EXPORT_SYM(_ctype);
+PI_EXPORT_SYM(__early_cpu_boot_status);
 
 PI_EXPORT_SYM(swapper_pg_dir);
 
@@ -71,6 +72,8 @@ PI_EXPORT_SYM(__inittext_end);
 PI_EXPORT_SYM(__initdata_begin);
 PI_EXPORT_SYM(__initdata_end);
 PI_EXPORT_SYM(_data);
+PI_EXPORT_SYM(__mmuoff_data_start);
+PI_EXPORT_SYM(__mmuoff_data_end);
 
 #ifdef CONFIG_KVM
 
diff --git a/arch/arm64/kernel/pi/map_kernel.c b/arch/arm64/kernel/pi/map_kernel.c
index f9338257adb7..88850c98597e 100644
--- a/arch/arm64/kernel/pi/map_kernel.c
+++ b/arch/arm64/kernel/pi/map_kernel.c
@@ -20,11 +20,11 @@ extern const u8 __eh_frame_start[], __eh_frame_end[];
 
 extern void idmap_cpu_replace_ttbr1(phys_addr_t pgdir);
 
-static void __init map_segment(pgd_t *pg_dir, phys_addr_t *pgd, u64 va_offset,
-			       void *start, void *end, pgprot_t prot,
-			       bool may_use_cont, int root_level)
+static void __init map_segment(pgd_t *pg_dir, phys_addr_t *pgd, u64 limit,
+			       u64 va_offset, void *start, void *end,
+			       pgprot_t prot, bool may_use_cont, int root_level)
 {
-	map_range(pgd, ((u64)start + va_offset) & ~PAGE_OFFSET,
+	map_range(pgd, limit, ((u64)start + va_offset) & ~PAGE_OFFSET,
 		  ((u64)end + va_offset) & ~PAGE_OFFSET, (u64)start,
 		  prot, root_level, (pte_t *)pg_dir, may_use_cont, 0);
 }
@@ -32,7 +32,7 @@ static void __init map_segment(pgd_t *pg_dir, phys_addr_t *pgd, u64 va_offset,
 static void __init unmap_segment(pgd_t *pg_dir, u64 va_offset, void *start,
 				 void *end, int root_level)
 {
-	map_segment(pg_dir, NULL, va_offset, start, end, __pgprot(0),
+	map_segment(pg_dir, NULL, 0, va_offset, start, end, __pgprot(0),
 		    false, root_level);
 }
 
@@ -41,6 +41,7 @@ static void __init map_kernel(u64 kaslr_offset, u64 va_offset, int root_level)
 	bool enable_scs = IS_ENABLED(CONFIG_UNWIND_PATCH_PAC_INTO_SCS);
 	bool twopass = IS_ENABLED(CONFIG_RELOCATABLE);
 	phys_addr_t pgdp = (phys_addr_t)init_pg_dir + PAGE_SIZE;
+	u64 limit = (u64)init_pg_end;
 	pgprot_t text_prot = PAGE_KERNEL_ROX;
 	pgprot_t data_prot = PAGE_KERNEL;
 	pgprot_t prot;
@@ -82,18 +83,18 @@ static void __init map_kernel(u64 kaslr_offset, u64 va_offset, int root_level)
 	 * [_stext, _text) isn't executed after boot and contains some
 	 * non-executable, unpredictable data, so map it non-executable.
 	 */
-	map_segment(init_pg_dir, &pgdp, va_offset, _text, _stext, data_prot,
-		    false, root_level);
-	map_segment(init_pg_dir, &pgdp, va_offset, _stext, _etext, prot,
+	map_segment(init_pg_dir, &pgdp, limit, va_offset, _text, _stext,
+		    data_prot, false, root_level);
+	map_segment(init_pg_dir, &pgdp, limit, va_offset, _stext, _etext, prot,
 		    !twopass, root_level);
-	map_segment(init_pg_dir, &pgdp, va_offset, __start_rodata,
+	map_segment(init_pg_dir, &pgdp, limit, va_offset, __start_rodata,
 		    __inittext_begin, data_prot, false, root_level);
-	map_segment(init_pg_dir, &pgdp, va_offset, __inittext_begin,
+	map_segment(init_pg_dir, &pgdp, limit, va_offset, __inittext_begin,
 		    __inittext_end, prot, false, root_level);
-	map_segment(init_pg_dir, &pgdp, va_offset, __initdata_begin,
+	map_segment(init_pg_dir, &pgdp, limit, va_offset, __initdata_begin,
 		    __initdata_end, data_prot, false, root_level);
-	map_segment(init_pg_dir, &pgdp, va_offset, _data, _end, data_prot,
-		    true, root_level);
+	map_segment(init_pg_dir, &pgdp, limit, va_offset, _data, _end,
+		    data_prot, true, root_level);
 	dsb(ishst);
 
 	idmap_cpu_replace_ttbr1((phys_addr_t)init_pg_dir);
@@ -126,9 +127,9 @@ static void __init map_kernel(u64 kaslr_offset, u64 va_offset, int root_level)
 		 * Remap these segments with different permissions
 		 * No new page table allocations should be needed
 		 */
-		map_segment(init_pg_dir, NULL, va_offset, _stext, _etext,
+		map_segment(init_pg_dir, NULL, 0, va_offset, _stext, _etext,
 			    text_prot, true, root_level);
-		map_segment(init_pg_dir, NULL, va_offset, __inittext_begin,
+		map_segment(init_pg_dir, NULL, 0, va_offset, __inittext_begin,
 			    __inittext_end, text_prot, false, root_level);
 	}
 
@@ -176,7 +177,7 @@ static void __init remap_idmap_for_lpa2(void)
 	 * LPA2 compatible fashion, and update the initial ID map while running
 	 * from that.
 	 */
-	create_init_idmap(init_pg_dir, mask);
+	create_init_idmap(init_pg_dir, init_pg_end, mask);
 	dsb(ishst);
 	set_ttbr0_for_lpa2((phys_addr_t)init_pg_dir);
 
@@ -187,7 +188,7 @@ static void __init remap_idmap_for_lpa2(void)
 	memset(init_idmap_pg_dir, 0,
 	       (char *)init_idmap_pg_end - (char *)init_idmap_pg_dir);
 
-	create_init_idmap(init_idmap_pg_dir, mask);
+	create_init_idmap(init_idmap_pg_dir, init_idmap_pg_end, mask);
 	dsb(ishst);
 
 	/* switch back to the updated initial ID map */
@@ -200,6 +201,7 @@ static void __init remap_idmap_for_lpa2(void)
 static void *__init map_fdt(phys_addr_t fdt)
 {
 	static u8 ptes[INIT_IDMAP_FDT_SIZE] __initdata __aligned(PAGE_SIZE);
+	u64 limit = (u64)&ptes[INIT_IDMAP_FDT_SIZE];
 	phys_addr_t efdt = fdt + MAX_FDT_SIZE;
 	phys_addr_t ptep = (phys_addr_t)ptes; /* We're idmapped when called */
 
@@ -207,7 +209,8 @@ static void *__init map_fdt(phys_addr_t fdt)
 	 * Map up to MAX_FDT_SIZE bytes, but avoid overlap with
 	 * the kernel image.
 	 */
-	map_range(&ptep, fdt, (u64)_text > fdt ? min((u64)_text, efdt) : efdt,
+	map_range(&ptep, limit, fdt,
+		  (u64)_text > fdt ? min((u64)_text, efdt) : efdt,
 		  fdt, PAGE_KERNEL, IDMAP_ROOT_LEVEL,
 		  (pte_t *)init_idmap_pg_dir, false, 0);
 	dsb(ishst);
diff --git a/arch/arm64/kernel/pi/map_range.c b/arch/arm64/kernel/pi/map_range.c
index 761b14893f74..20289f9683b8 100644
--- a/arch/arm64/kernel/pi/map_range.c
+++ b/arch/arm64/kernel/pi/map_range.c
@@ -11,11 +11,36 @@
 
 #include "pi.h"
 
+static void __init mmuoff_data_clean(void)
+{
+	bool cache_ena = !!(read_sysreg(sctlr_el1) & SCTLR_ELx_C);
+
+	if (cache_ena)
+		dcache_clean_poc((unsigned long)__mmuoff_data_start,
+				 (unsigned long)__mmuoff_data_end);
+	else
+		dcache_inval_poc((unsigned long)__mmuoff_data_start,
+				 (unsigned long)__mmuoff_data_end);
+}
+
+static void __init __noreturn report_cpu_stuck(long val)
+{
+	val |= CPU_STUCK_IN_KERNEL;
+	WRITE_ONCE(__early_cpu_boot_status, val);
+
+	/* Ensure the visibility of the status update */
+	dsb(ishst);
+	mmuoff_data_clean();
+
+	cpu_park_loop();
+}
+
 /**
  * map_range - Map a contiguous range of physical pages into virtual memory
  *
  * @pte:		Address of physical pointer to array of pages to
  *			allocate page tables from
+ * @limit:		Physical address of end of page allocation array
  * @start:		Virtual address of the start of the range
  * @end:		Virtual address of the end of the range (exclusive)
  * @pa:			Physical address of the start of the range
@@ -26,7 +51,8 @@
  * @va_offset:		Offset between a physical page and its current mapping
  * 			in the VA space
  */
-void __init map_range(phys_addr_t *pte, u64 start, u64 end, phys_addr_t pa,
+void __init map_range(phys_addr_t *pte, u64 limit, u64 start, u64 end,
+		      phys_addr_t pa,
 		      pgprot_t prot, int level, pte_t *tbl, bool may_use_cont,
 		      u64 va_offset)
 {
@@ -57,11 +83,17 @@ void __init map_range(phys_addr_t *pte, u64 start, u64 end, phys_addr_t pa,
 			 * table mapping if necessary and recurse.
 			 */
 			if (pte_none(*tbl)) {
+				u64 size = PTRS_PER_PTE * sizeof(pte_t);
+
+				if (*pte + size > limit)
+					report_cpu_stuck(
+						CPU_STUCK_REASON_NO_PGTABLE_MEM);
+
 				*tbl = __pte(__phys_to_pte_val(*pte) |
 					     PMD_TYPE_TABLE | PMD_TABLE_UXN);
-				*pte += PTRS_PER_PTE * sizeof(pte_t);
+				*pte += size;
 			}
-			map_range(pte, start, next, pa, prot, level + 1,
+			map_range(pte, limit, start, next, pa, prot, level + 1,
 				  (pte_t *)(__pte_to_phys(*tbl) + va_offset),
 				  may_use_cont, va_offset);
 		} else {
@@ -88,7 +120,8 @@ void __init map_range(phys_addr_t *pte, u64 start, u64 end, phys_addr_t pa,
 	}
 }
 
-asmlinkage phys_addr_t __init create_init_idmap(pgd_t *pg_dir, ptval_t clrmask)
+asmlinkage phys_addr_t __init create_init_idmap(pgd_t *pg_dir, pgd_t *pg_end,
+						 ptval_t clrmask)
 {
 	phys_addr_t ptep = (phys_addr_t)pg_dir + PAGE_SIZE; /* MMU is off */
 	pgprot_t text_prot = PAGE_KERNEL_ROX;
@@ -98,10 +131,10 @@ asmlinkage phys_addr_t __init create_init_idmap(pgd_t *pg_dir, ptval_t clrmask)
 	pgprot_val(data_prot) &= ~clrmask;
 
 	/* MMU is off; pointer casts to phys_addr_t are safe */
-	map_range(&ptep, (u64)_stext, (u64)__initdata_begin,
+	map_range(&ptep, (u64)pg_end, (u64)_stext, (u64)__initdata_begin,
 		  (phys_addr_t)_stext, text_prot, IDMAP_ROOT_LEVEL,
 		  (pte_t *)pg_dir, false, 0);
-	map_range(&ptep, (u64)__initdata_begin, (u64)_end,
+	map_range(&ptep, (u64)pg_end, (u64)__initdata_begin, (u64)_end,
 		  (phys_addr_t)__initdata_begin, data_prot, IDMAP_ROOT_LEVEL,
 		  (pte_t *)pg_dir, false, 0);
 
diff --git a/arch/arm64/kernel/pi/pi.h b/arch/arm64/kernel/pi/pi.h
index 5dfd8484d200..ce07cdc3445d 100644
--- a/arch/arm64/kernel/pi/pi.h
+++ b/arch/arm64/kernel/pi/pi.h
@@ -29,10 +29,11 @@ u64 kaslr_early_init(void *fdt, int chosen);
 void relocate_kernel(u64 offset);
 int scs_patch(const u8 eh_frame[], int size, bool skip_dry_run);
 
-void map_range(phys_addr_t *pte, u64 start, u64 end, phys_addr_t pa,
-	       pgprot_t prot, int level, pte_t *tbl, bool may_use_cont,
-	       u64 va_offset);
+void map_range(phys_addr_t *pte, u64 limit, u64 start, u64 end,
+	       phys_addr_t pa, pgprot_t prot, int level, pte_t *tbl,
+	       bool may_use_cont, u64 va_offset);
 
 asmlinkage void early_map_kernel(u64 boot_status, phys_addr_t fdt);
 
-asmlinkage phys_addr_t create_init_idmap(pgd_t *pgd, ptval_t clrmask);
+asmlinkage phys_addr_t create_init_idmap(pgd_t *pgd, pgd_t *pg_end,
+					 ptval_t clrmask);
diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index 19459a4a870a..4127db9fb645 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -1437,7 +1437,8 @@ static void __init declare_kernel_vmas(void)
 	declare_vma(&vmlinux_seg[4], _data, _end, 0);
 }
 
-void __pi_map_range(phys_addr_t *pte, u64 start, u64 end, phys_addr_t pa,
+void __pi_map_range(phys_addr_t *pte, u64 limit, u64 start, u64 end,
+		    phys_addr_t pa,
 		    pgprot_t prot, int level, pte_t *tbl, bool may_use_cont,
 		    u64 va_offset);
 
@@ -1449,8 +1450,9 @@ static void __init create_idmap(void)
 	phys_addr_t start = __pa_symbol(__idmap_text_start);
 	phys_addr_t end   = __pa_symbol(__idmap_text_end);
 	phys_addr_t ptep  = __pa_symbol(idmap_ptes);
+	u64 limit = __pa_symbol(&idmap_ptes[IDMAP_LEVELS - 1][0]);
 
-	__pi_map_range(&ptep, start, end, start, PAGE_KERNEL_ROX,
+	__pi_map_range(&ptep, limit, start, end, start, PAGE_KERNEL_ROX,
 		       IDMAP_ROOT_LEVEL, (pte_t *)idmap_pg_dir, false,
 		       __phys_to_virt(ptep) - ptep);
 
@@ -1465,8 +1467,10 @@ static void __init create_idmap(void)
 		 * doesn't support bbml3.
 		 */
 		ptep = __pa_symbol(kpti_bbml3_ptes);
-		__pi_map_range(&ptep, pa, pa + sizeof(u32), pa, PAGE_KERNEL,
-			       IDMAP_ROOT_LEVEL, (pte_t *)idmap_pg_dir, false,
+		limit = __pa_symbol(&kpti_bbml3_ptes[IDMAP_LEVELS - 1][0]);
+		__pi_map_range(&ptep, limit, pa, pa + sizeof(u32), pa,
+			       PAGE_KERNEL, IDMAP_ROOT_LEVEL,
+			       (pte_t *)idmap_pg_dir, false,
 			       __phys_to_virt(ptep) - ptep);
 	}
 }

