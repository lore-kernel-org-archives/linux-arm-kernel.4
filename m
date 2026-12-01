Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D419606A331
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kyTZGMyc;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=lXnTC5ki;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AwZyDbtm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZtQl3iNbA/t6+k0iqSObjgY6IPVRuQVREJeFIc6SU+k=; b=kyTZGMyccE8SCE
	/HckNDDGWB6WmHqKfAlfDXfKIlT5GkWGKhQraium6wcD+wrj9f7jhb5AbxIux8/2K0a3nS19qLsq+
	uUoOcgTyyMQvRfA9fiutMVDwByDxLRgwhX9m6jCJBu8zWzHzXlX+csd1nTL18dFF+eE2tOhkcGaG0
	v/Kz4tsVqbN5Af6v9IbjjhYJ5lsfjTx70MEEu9OJVXTOxTWPs/JB2bimQ7j7irJccWcz7Hn9EoBM+
	djo0Vl9ImviT/xbeltI8/Pv3IQXH/wghCJyTzDL3+JeWgFh0n7DI52z4FrAl5KzqgzYWKuvrRAYiO
	V3N2K9/J04XdWfxT8KIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD4S-00000006Ekk-0KSf;
	Tue, 01 Dec 2026 01:54:16 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD43-00000006E3t-0EGv
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 01 Dec 2026 01:53:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=ZtQl3iNbA/t6+k0iqSObjgY6IPVRuQVREJeFIc6SU+k=; b=lXnTC5kiH64cnQPYy850e33qeX
	4+SLXkyGsyYJGAB9qOZKh3MxnRxtFm+YVSr1QWoEqt9PD1t/I+RsZH5JuGZQs4C6JQH/M4Cue5myo
	jpRcUVZg4suBgS6pdbnwCFnJMAXEzkLFMOgsyOpLGFzkjBdMyalmknnYrzD0IFl1khVWBRv9EICt7
	gq9vqfpaK22Y4lXAjP92I1fcYXRRGGOW3ze16MR/mb5oOYYQfgKAfVQuTY9/BCDSCQmXirzwW6Q0f
	2ndze/KzJ7gK7bg6uq8Nu51wMFQBT9skySZizOUFAbK4NQmJA1uFKzGksy2Yv6FLl6MMoOOXiWa4N
	nNJVPvAw==;
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3z-0000000AWoc-2sA0
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:49 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so67924015e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090026; x=1796694826; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZtQl3iNbA/t6+k0iqSObjgY6IPVRuQVREJeFIc6SU+k=;
        b=AwZyDbtmeTdA/pGPWjANq6BYcWTloKCslHKBio31IemcMIiAl72V957n9JkLVPVVy/
         LusrOjFskstgw2yaJKDPtpShNH4w+xr/CuwJXkVBpltBTMiQ91zEja77pkAlTXOW28k3
         NDTq3Aj6BaoRkdh1OxAelfkO8dZIE3x3d5h2lCvMTfhHIRi9wYv/Oexo7CZ8IvACqVE5
         97G7IhRN4KzbumDOs9wn6yqvIRe938TAxmmfORbAaWyXBH8rajskLixlMRNJr5mFBF5Q
         DzWGL9RuxAPkasL6sPko9gDyZYFIAwJ1RtbB2E6cm7In3l8yqqkiCA5vMcEsJT22Q5yD
         3KEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090026; x=1796694826;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZtQl3iNbA/t6+k0iqSObjgY6IPVRuQVREJeFIc6SU+k=;
        b=nhiHj6gvK1r/d3ZsgdV0ULDEFfxNyl93kLJFms3yL9yhqFXVWbQ7cKR3AIjUuBK8uI
         VAoSca5mYARpNZafFplaWBkYa64l/uCMMOYEg/Dl9NP1QZl2qgegttbzxDT/iRyNkU8X
         rhBwPB/MLXU1geQpB5xYfvZ4H+uD4SfgxJaUSJOnlemirr1MV0LlTh63ulyfjOON9xh3
         jCwlLI5GO2YL6Axhr3W3VpVn71wkaU8oeRRMaiZwgBUHrOG38ZjNpmS6AyiBLp3co5Ya
         hSEw2KmQ9cRJCdOmzFI10F4Iv+zFqsj0RIQ5lkOYiv9GZyeYWQSWl20Fayg8LlYWxF3Y
         MU/Q==
X-Gm-Message-State: APuU4Z/gwnaO+JywvfkH9vRLiyaGleoguetCaZ4m7I7dLzxOIL7hpxao
	5Rtbgn/4meF1fGD7Yn2ylDCmVk41K570lsObt5uPqEXvEx6oQVbeuQ7cPbHpEREo5gGotmrk
X-Gm-Gg: AZFdTZcqvPYQizztA0cpAT/9qMQhPlabfooCfllhJaQM5VaqNrJTPCd6I5rfQeXjPFo
	O3ftusftZLSaOnKt5Suli8/oMKYpUXRBMVARxiRW4ZC3phi5BTYNuVAbrhCbw8kwOLCzl9Yvnz3
	QQ5r1DUn3Hw5zVm10CMP8mFFraPDc6oPyGbP5CYQU0+YiiJ6BJ9PmBkn3iQKgnphbbdSOVa9WZN
	xPPVsEB4GPzo1CDp0VxVyh9IpXj8L/b61Q2oXMYsUREklaCsB2wbTOaUs41rlxuN5tutII/J45b
	KosgAXkUuHO+EJT51jZduPn+l6Iu/DkBMRERD0IYTAMox9vcM3BE7nbBCQvffa2bQqtZe0huk7H
	lR30wNsIMu2A0a5MAm7CBLtN+7+6mJ7uCQawlC0gYifad0bELVqYWe7MSOEog0YGY2xjoFgWRlf
	A+2zflh0jmoftacBi4d07If+aqWkvAkH5egFfRDB6PupUdZZHlOWy6TF159e3cu7OuQP/UcydAL
	v9eysf2TUXHKtC3JKygCKyk9BfTCjt2IABNhKaNGej7dYtkzVHPo9S6ylB09TcpHqunc3pPQVwl
	tqFBZpSxSwr0fWTBPLy6IDyZLuKJOLN+xKv8Uw==
X-Received: by 2002:a05:600c:e553:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bb94573c9amr489521835e9.2.1796090025583;
        Mon, 30 Nov 2026 17:53:45 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:45 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	kvmarm@lists.linux.dev
Subject: [RFC PATCH v2 36/43] arm64: Convert remaining page-size switches to if/else
Date: Tue,  1 Dec 2026 01:52:08 +0000
Message-ID: <20261201015240.1017259-37-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_015348_085076_462F3464 
X-CRM114-Status: GOOD (  18.85  )
X-Spam-Score: 0.1 (/)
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

From: Eric Curtin <eric.curtin@docker.com>

With boot-time page size selection PMD_SIZE, PUD_SIZE, PAGE_SIZE and the
CONT_*_SIZE values are not constants, so they cannot be case labels in a
switch statement, and PAGE_SHIFT cannot be used in a preprocessor
conditional.

Convert the remaining switches on those sizes to if/else chains in
__flush_hugetlb_tlb_range(), __set_ptes_anysz(),
__ptep_get_and_clear_anysz() and __ptep_set_access_flags_anysz(). In the
nVHE hypervisor, replace the "#if PAGE_SHIFT < 16" selection of the
fixblock slot with a HAS_FIXBLOCK C expression, so that
create_fixblock() and hyp_fixblock_map()/unmap() choose at run time
between the fixblock and the fixmap. Align __bss_pgtbl to PAGE_SIZE_MAX
so that statically allocated page tables are aligned for any selectable
page size.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit e39ee24baa88970efb2d8cc4f088715f28a6001f)
---
 arch/arm64/include/asm/hugetlb.h | 15 ++++++---------
 arch/arm64/include/asm/linkage.h |  2 +-
 arch/arm64/include/asm/pgtable.h | 24 ++++++++----------------
 arch/arm64/kvm/hyp/nvhe/mm.c     | 30 ++++++++++++++----------------
 arch/arm64/mm/fault.c            | 12 ++++--------
 5 files changed, 33 insertions(+), 50 deletions(-)

diff --git a/arch/arm64/include/asm/hugetlb.h b/arch/arm64/include/asm/hugetlb.h
index d038ff14d16c..b8487e8c9cf8 100644
--- a/arch/arm64/include/asm/hugetlb.h
+++ b/arch/arm64/include/asm/hugetlb.h
@@ -73,20 +73,17 @@ static inline void __flush_hugetlb_tlb_range(struct vm_area_struct *vma,
 					     unsigned long stride,
 					     tlbf_t flags)
 {
-	switch (stride) {
 #ifndef __PAGETABLE_PMD_FOLDED
-	case PUD_SIZE:
+	if (stride == PUD_SIZE) {
 		__flush_tlb_range(vma, start, end, PUD_SIZE, 1, flags);
-		break;
+		return;
+	}
 #endif
-	case CONT_PMD_SIZE:
-	case PMD_SIZE:
+	if (stride == CONT_PMD_SIZE || stride == PMD_SIZE) {
 		__flush_tlb_range(vma, start, end, PMD_SIZE, 2, flags);
-		break;
-	case CONT_PTE_SIZE:
+	} else if (stride == CONT_PTE_SIZE) {
 		__flush_tlb_range(vma, start, end, PAGE_SIZE, 3, flags);
-		break;
-	default:
+	} else {
 		__flush_tlb_range(vma, start, end, PAGE_SIZE, TLBI_TTL_UNKNOWN, flags);
 	}
 }
diff --git a/arch/arm64/include/asm/linkage.h b/arch/arm64/include/asm/linkage.h
index d1f7a16729d2..2eb3c0f933e3 100644
--- a/arch/arm64/include/asm/linkage.h
+++ b/arch/arm64/include/asm/linkage.h
@@ -45,6 +45,6 @@
 
 #define _THIS_IP_ ({ unsigned long __ip; asm volatile("adr %0, ." : "=r" (__ip)); __ip; })
 
-#define __bss_pgtbl __section(".bss..pgtbl") __aligned(PAGE_SIZE)
+#define __bss_pgtbl __section(".bss..pgtbl") __aligned(PAGE_SIZE_MAX)
 
 #endif
diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index c625fe7f8452..7cdff90a3b7e 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -635,21 +635,17 @@ static inline void __set_ptes_anysz(struct mm_struct *mm, unsigned long addr,
 {
 	unsigned long stride = pgsize >> PAGE_SHIFT;
 
-	switch (pgsize) {
-	case PAGE_SIZE:
+	if (pgsize == PAGE_SIZE) {
 		page_table_check_ptes_set(mm, addr, ptep, pte, nr);
-		break;
-	case PMD_SIZE:
+	} else if (pgsize == PMD_SIZE) {
 		page_table_check_pmds_set(mm, addr, (pmd_t *)ptep,
 					  pte_pmd(pte), nr);
-		break;
 #ifndef __PAGETABLE_PMD_FOLDED
-	case PUD_SIZE:
+	} else if (pgsize == PUD_SIZE) {
 		page_table_check_puds_set(mm, addr, (pud_t *)ptep,
 					  pte_pud(pte), nr);
-		break;
 #endif
-	default:
+	} else {
 		VM_WARN_ON(1);
 	}
 
@@ -1360,19 +1356,15 @@ static inline pte_t __ptep_get_and_clear_anysz(struct mm_struct *mm,
 {
 	pte_t pte = __pte(xchg_relaxed(&pte_val(*ptep), 0));
 
-	switch (pgsize) {
-	case PAGE_SIZE:
+	if (pgsize == PAGE_SIZE) {
 		page_table_check_pte_clear(mm, address, pte);
-		break;
-	case PMD_SIZE:
+	} else if (pgsize == PMD_SIZE) {
 		page_table_check_pmd_clear(mm, address, pte_pmd(pte));
-		break;
 #ifndef __PAGETABLE_PMD_FOLDED
-	case PUD_SIZE:
+	} else if (pgsize == PUD_SIZE) {
 		page_table_check_pud_clear(mm, address, pte_pud(pte));
-		break;
 #endif
-	default:
+	} else {
 		VM_WARN_ON(1);
 	}
 
diff --git a/arch/arm64/kvm/hyp/nvhe/mm.c b/arch/arm64/kvm/hyp/nvhe/mm.c
index 83b74c5223c3..ede688d8a5f1 100644
--- a/arch/arm64/kvm/hyp/nvhe/mm.c
+++ b/arch/arm64/kvm/hyp/nvhe/mm.c
@@ -391,15 +391,12 @@ static int create_fixmap_slot(u64 addr, u64 cpu)
 	return kvm_pgtable_walk(&pkvm_pgtable, addr, PAGE_SIZE, &walker);
 }
 
-#if PAGE_SHIFT < 16
-#define HAS_FIXBLOCK
+#define HAS_FIXBLOCK	(PAGE_SHIFT < 16)
 static struct hyp_fixmap_slot hyp_fixblock_slot;
 static DEFINE_HYP_SPINLOCK(hyp_fixblock_lock);
-#endif
 
 static int create_fixblock(void)
 {
-#ifdef HAS_FIXBLOCK
 	struct kvm_pgtable_walker walker = {
 		.cb	= __create_fixmap_slot_cb,
 		.flags	= KVM_PGTABLE_WALK_LEAF,
@@ -409,6 +406,9 @@ static int create_fixblock(void)
 	phys_addr_t phys;
 	int ret, i;
 
+	if (!HAS_FIXBLOCK)
+		return 0;
+
 	/* Find a RAM phys address, PMD aligned */
 	for (i = 0; i < hyp_memblock_nr; i++) {
 		phys = ALIGN(hyp_memory[i].base, PMD_SIZE);
@@ -435,31 +435,29 @@ static int create_fixblock(void)
 	hyp_spin_unlock(&pkvm_pgd_lock);
 
 	return ret;
-#else
-	return 0;
-#endif
 }
 
 void *hyp_fixblock_map(phys_addr_t phys, size_t *size)
 {
-#ifdef HAS_FIXBLOCK
+	if (!HAS_FIXBLOCK) {
+		*size = PAGE_SIZE;
+		return hyp_fixmap_map(phys);
+	}
+
 	*size = PMD_SIZE;
 	hyp_spin_lock(&hyp_fixblock_lock);
 	return fixmap_map_slot(&hyp_fixblock_slot, phys) + offset_in_page(phys);
-#else
-	*size = PAGE_SIZE;
-	return hyp_fixmap_map(phys);
-#endif
 }
 
 void hyp_fixblock_unmap(void)
 {
-#ifdef HAS_FIXBLOCK
+	if (!HAS_FIXBLOCK) {
+		hyp_fixmap_unmap();
+		return;
+	}
+
 	fixmap_clear_slot(&hyp_fixblock_slot);
 	hyp_spin_unlock(&hyp_fixblock_lock);
-#else
-	hyp_fixmap_unmap();
-#endif
 }
 
 int hyp_create_fixmap(void)
diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index b22736853fcd..0880f6456b49 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -253,19 +253,15 @@ int __ptep_set_access_flags_anysz(struct vm_area_struct *vma,
 	 * flush_tlb_fix_spurious_fault().
 	 */
 	if (dirty) {
-		switch (pgsize) {
-		case PAGE_SIZE:
+		if (pgsize == PAGE_SIZE) {
 			level = 3;
-			break;
-		case PMD_SIZE:
+		} else if (pgsize == PMD_SIZE) {
 			level = 2;
-			break;
 #ifndef __PAGETABLE_PMD_FOLDED
-		case PUD_SIZE:
+		} else if (pgsize == PUD_SIZE) {
 			level = 1;
-			break;
 #endif
-		default:
+		} else {
 			level = TLBI_TTL_UNKNOWN;
 			WARN_ON(1);
 		}

