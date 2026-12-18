Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD0F6606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 07:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gANrwO9G;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=MFBsSSu+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Mime-Version:From:Cc:To:
	Content-Transfer-Encoding:Message-Id:Content-Type:Date:Subject:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Tni67DACMPxn0XCOMu/dCpmWqyrqWDx/GGEbAMCd5Pk=; b=gANrwO9GL33gqiiFjFdCEkq2q5
	3ujPmW6QQl1QOg7ojReoQ1mUB4bg+DUiJMjBKbD26+HAMkJzq58t19xPggAiofCOFX1OGZOt6LNQ4
	zmhOObDAKyvUbWlMSyG2xcu+hscO4MPstb806wACR+eKYlJn3uBpdZOv1Xeb+E0zZiCptqOLMuz/H
	Fd+OuCiktKu/d9vGTJ7NzAyGaxoVdppkFL7y2iMG0zV/GwcMduYmlGLgZfvMhJGOtcHfij2WVaP3R
	8O58GmlL+D24wRiBMi4nRju12pPzDg9Fo3Q/yDWdueSjYo/FDxThCgJHhDJHxn9HtJeu50V19ukga
	AUvjj6bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeS3h-00000001R60-0OPn;
	Fri, 18 Dec 2026 07:07:17 +0000
Received: from va-1-111.ptr.blmpb.com ([209.127.230.111])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeS3Y-00000001R3x-12H7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 07:07:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797577622; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Tni67DACMPxn0XCOMu/dCpmWqyrqWDx/GGEbAMCd5Pk=;
 b=MFBsSSu+WcAVPgvwB9iyhFROfJQR2knzFjF2jOVxI+N/rVWar0H2jwV1uECz4lbq7FcxJc
 y4bO0aeuwS2vZIBs5JrGi2RbOruwgA4wsgMr0sFU5mn1C/NA73x586EelMJQBHxYUACYnM
 p6PhvCKS5fNg+o7vk3PHRnFeS5GG9yyGBlDv6S5zJmU0EkBWxFUfZN9Rswk5NP2S+8QDlL
 Z7LSO8k3WCGDy0HRakHW+rxCUyN8AlKb4m/j10v88oRUMZ0kqoq9yE8TK8S8ArVxmxwggi
 tYVOjCyy07Nk95fvAmR20PeEUuCo3JdHHLG/koHJ2dcWQlddFoLxGEm9yydTAA==
Subject: [PATCH v2] ACPI: APEI: GHES: Cache EFI memory attributes
Date: Fri, 18 Dec 2026 15:06:19 +0800
X-Mailer: git-send-email 2.20.1
Content-Type: text/plain; charset=UTF-8
Message-Id: <20261218070619.2954249-1-qirui.001@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b24db94+79634a+lists.infradead.org+qirui.001@bytedance.com>
To: <rafael@kernel.org>
X-Original-From: Rui Qi <qirui.001@bytedance.com>
Cc: <rathodpriyank@google.com>, <catalin.marinas@arm.com>, <will@kernel.org>, 
	<mark.rutland@arm.com>, <tglx@kernel.org>, <mingo@redhat.com>, 
	<bp@alien8.de>, <dave.hansen@linux.intel.com>, <x86@kernel.org>, 
	<hpa@zytor.com>, <tony.luck@intel.com>, <guohanjun@huawei.com>, 
	<mchehab@kernel.org>, <xueshuai@linux.alibaba.com>, <lenb@kernel.org>, 
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>, 
	<linux-acpi@vger.kernel.org>, "Rui Qi" <qirui.001@bytedance.com>
From: "Rui Qi" <qirui.001@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_230714_116635_C9500D0F 
X-CRM114-Status: GOOD (  22.80  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GHES copies error status blocks through a fixmap because the physical
address of the firmware buffer may only be known from IRQ, timer or
other atomic notification contexts. On arm64, each fixmap update asks
the architecture code to derive the mapping attributes from the EFI
memory map.

efi_mem_desc_lookup() scans the EFI descriptor map. A multi-page CPER
record can therefore repeat the same descriptor search for adjacent
pages while ghes_notify_lock_irq is held and interrupts are disabled.
GHES records are bounded, so this is not normally a hot path, but
corrected error storms on systems with fragmented EFI memory maps can
amplify that latency.

Return the end of the matching EFI descriptor through the APEI memory
attribute hook and let GHES reuse the computed page protection while
copying pages covered by the same descriptor.

Signed-off-by: Rui Qi <qirui.001@bytedance.com>
---

Changes since v1 [1]:

  - Drop the RISC-V hunk. arch_apei_get_mem_attribute() is not yet
    upstream on RISC-V (it comes from a separate "RISC-V: Enable ACPI
    APEI support" series still in flight); the 2-arg definition will
    travel with that series instead. The core of this patch
    (arm64 + x86 + ghes.c) is self-contained on mainline.

  - Bound *end on the arm64 failed-EFI-lookup path at the current page
    end, (addr & PAGE_MASK) + PAGE_SIZE, instead of leaving it
    unwritten. The helper still returns a usable fallback prot and
    ghes_copy_tofrom_phys() consumes one kernel page per fixmap and
    re-queries at each page boundary, so this is the maximal value that
    never carries the cached prot into the next page. This is correct on
    all page sizes and lets the ghes.c fallback ("if (prot_end <= paddr)
    prot_end = paddr + PAGE_SIZE") be dropped entirely.  (Suggested by
    Priyank; the value 0 he proposed would contradict the prot the
    function returns.)

x86 and the RISC-V definition already write *end unconditionally, so
only arm64 and ghes.c change in this respect.

[1] https://lore.kernel.org/all/20261022115218.1937861-1-qirui.001@bytedance.com/

 arch/arm64/include/asm/acpi.h |  7 ++++---
 arch/arm64/kernel/acpi.c      | 14 +++++++++++---
 arch/x86/include/asm/acpi.h   |  5 ++++-
 drivers/acpi/apei/ghes.c      | 16 ++++++++++++----
 4 files changed, 31 insertions(+), 11 deletions(-)

diff --git a/arch/arm64/include/asm/acpi.h b/arch/arm64/include/asm/acpi.h
index 8a54ca6ba602..055205f52f9f 100644
--- a/arch/arm64/include/asm/acpi.h
+++ b/arch/arm64/include/asm/acpi.h
@@ -66,7 +66,7 @@ static inline unsigned int arch_get_idle_state_flags(u32 arch_flags)
 
 /* Basic configuration for ACPI */
 #ifdef	CONFIG_ACPI
-pgprot_t __acpi_get_mem_attribute(phys_addr_t addr);
+pgprot_t __acpi_get_mem_attribute(phys_addr_t addr, phys_addr_t *end);
 
 /* ACPI table mapping after acpi_permanent_mmap is set */
 void __iomem *acpi_os_ioremap(acpi_physical_address phys, acpi_size size);
@@ -155,9 +155,10 @@ static __always_inline const char *acpi_get_enable_method(int cpu)
  * for compatibility.
  */
 #define acpi_disable_cmcff 1
-static inline pgprot_t arch_apei_get_mem_attribute(phys_addr_t addr)
+static inline pgprot_t arch_apei_get_mem_attribute(phys_addr_t addr,
+						   phys_addr_t *end)
 {
-	return __acpi_get_mem_attribute(addr);
+	return __acpi_get_mem_attribute(addr, end);
 }
 #endif /* CONFIG_ACPI_APEI */
 
diff --git a/arch/arm64/kernel/acpi.c b/arch/arm64/kernel/acpi.c
index 681aa2bbc399..04d4deee6bec 100644
--- a/arch/arm64/kernel/acpi.c
+++ b/arch/arm64/kernel/acpi.c
@@ -270,7 +270,7 @@ static pgprot_t __acpi_get_writethrough_mem_attribute(void)
 	return __pgprot(PROT_NORMAL_NC);
 }
 
-pgprot_t __acpi_get_mem_attribute(phys_addr_t addr)
+pgprot_t __acpi_get_mem_attribute(phys_addr_t addr, phys_addr_t *end)
 {
 	/*
 	 * According to "Table 8 Map: EFI memory types to AArch64 memory
@@ -280,9 +280,17 @@ pgprot_t __acpi_get_mem_attribute(phys_addr_t addr)
 	 * of a memory region.
 	 */
 
-	u64 attr;
+	efi_memory_desc_t md;
+	u64 attr = 0;
 
-	attr = efi_mem_attributes(addr);
+	if (!efi_mem_desc_lookup(addr, &md)) {
+		attr = md.attribute;
+		if (end)
+			*end = md.phys_addr + (md.num_pages << EFI_PAGE_SHIFT);
+	} else if (end) {
+		/* No matching descriptor: bound the fallback prot to this page. */
+		*end = (addr & PAGE_MASK) + PAGE_SIZE;
+	}
 	if (attr & EFI_MEMORY_WB)
 		return PAGE_KERNEL;
 	if (attr & EFI_MEMORY_WC)
diff --git a/arch/x86/include/asm/acpi.h b/arch/x86/include/asm/acpi.h
index c4e6459bd56b..a3f1f1b0a9f7 100644
--- a/arch/x86/include/asm/acpi.h
+++ b/arch/x86/include/asm/acpi.h
@@ -227,7 +227,8 @@ extern int x86_acpi_numa_init(void);
 struct cper_ia_proc_ctx;
 
 #ifdef CONFIG_ACPI_APEI
-static inline pgprot_t arch_apei_get_mem_attribute(phys_addr_t addr)
+static inline pgprot_t arch_apei_get_mem_attribute(phys_addr_t addr,
+						   phys_addr_t *end)
 {
 	/*
 	 * We currently have no way to look up the EFI memory map
@@ -242,6 +243,8 @@ static inline pgprot_t arch_apei_get_mem_attribute(phys_addr_t addr)
 	 * is active, the ACPI information will not be encrypted,
 	 * so return PAGE_KERNEL_NOENC until we know differently.
 	 */
+	if (end)
+		*end = (phys_addr_t)-1;
 	return PAGE_KERNEL_NOENC;
 }
 
diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index 5d888c82efea..e6783ef62cfa 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -176,13 +176,12 @@ static struct gen_pool *ghes_estatus_pool;
 static struct ghes_estatus_cache __rcu *ghes_estatus_caches[GHES_ESTATUS_CACHES_SIZE];
 static atomic_t ghes_estatus_cache_alloced;
 
-static void __iomem *ghes_map(u64 pfn, enum fixed_addresses fixmap_idx)
+static void __iomem *ghes_map(u64 pfn, enum fixed_addresses fixmap_idx,
+			      pgprot_t prot)
 {
 	phys_addr_t paddr;
-	pgprot_t prot;
 
 	paddr = PFN_PHYS(pfn);
-	prot = arch_apei_get_mem_attribute(paddr);
 	__set_fixmap(fixmap_idx, paddr, prot);
 
 	return (void __iomem *) __fix_to_virt(fixmap_idx);
@@ -345,10 +344,19 @@ static void ghes_copy_tofrom_phys(void *buffer, u64 paddr, u32 len,
 	void __iomem *vaddr;
 	u64 offset;
 	u32 trunk;
+	phys_addr_t prot_end = 0;
+	pgprot_t prot = __pgprot(0);
 
 	while (len > 0) {
 		offset = paddr - (paddr & PAGE_MASK);
-		vaddr = ghes_map(PHYS_PFN(paddr), fixmap_idx);
+		/*
+		 * Cache the page protection to avoid an EFI descriptor
+		 * lookup on every page.  prot is valid for all addresses
+		 * below prot_end.
+		 */
+		if (paddr >= prot_end)
+			prot = arch_apei_get_mem_attribute(paddr, &prot_end);
+		vaddr = ghes_map(PHYS_PFN(paddr), fixmap_idx, prot);
 		trunk = PAGE_SIZE - offset;
 		trunk = min(trunk, len);
 		if (from_phys)
-- 
2.20.1

