Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C66606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0S+bpYv9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTev6AYc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=74mHzsQjpQvHo/uiDMwY0xPHBHAF1B2cQmrxhongCEs=; b=0S+bpYv9ayT3Q8
	zQA3eh9AlHyMrmYgNJpIeUzliJuSTjimjPPdI4AH16mydX4djMrgjZudOtlpX1jqj4+daM5fTXX7G
	8Ixft0xkGRxVjN1ave13SEbjOva/5T64th+neQP4CDelHienOIYWkvedt1/yGMt/yjqTH3zHRvVsJ
	6qx6CrXaojvdJ7CndoURUjZGC0z7Y+cI1amAYNY08Uh6xdXQCsVBEIgM5tllEjVs+MHYk3GBbf2S0
	9pW2EznyG+QpYQ5bSEptktoUEnH3FJgKonf6yp30KhmtLHn7TEJe78sPpAPg0lxPu9jEb0bLaFJ+8
	wyeIMtA1JDS5c1c3bZ9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD4L-00000006ETD-13RS;
	Tue, 01 Dec 2026 01:54:09 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3j-00000006Dpf-1ZT0
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:37 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so115014155e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090010; x=1796694810; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=74mHzsQjpQvHo/uiDMwY0xPHBHAF1B2cQmrxhongCEs=;
        b=JTev6AYcB2mXf2VWNcfJtnS8f8bPscgY5+xcrsWVE2ksJaiOUngJzLqcdlcTajH1Xz
         We30tHPu1/6+fTee/j3hii5YALUZvtg/kh47SKTqaCpRVhE4zb55ssI7sPyvyPi1KXbJ
         1jNbLC/UB14MMYe9O+gmAPyibdhBzmeO3BrKlQ4N7lqIVpX8+EkXMHZsui8BazEHxG9A
         yLQcxq0oNBySNMCRUnUdtwLo/net+HDou4yYUVuy/52OlHaxFSH9yu1YOB/d0GSb2RBL
         geIhmdbHMGWBWn1300DJaATCRJfzcLXLL1TZ46t2nXVWHSJkNd3UTKDYyVUCPU8bvAm4
         4C3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090010; x=1796694810;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=74mHzsQjpQvHo/uiDMwY0xPHBHAF1B2cQmrxhongCEs=;
        b=ugxSHDHEIsSf6jHov96WTmshrgeCyyEJYdOeteJncUxSuItVy097DtnrDUrHHK5Rh6
         wqHaffU285yxAUe1rcfhp6drzjCJewd7qNgF7gyS72LYSpqArFEIZoU6/6BJ3aD4NYoA
         VgWujNilu/khOnQuqiCY4uPi1lpb++QeFyKUVH5hvpHnSrhQITYnieD+XBN0npLVPbvh
         JaHh6+72MCQQxUDlgSEKtBjhtYyllShF+r9vfK7qdt+XVmKSln+k7ByGrkV6ojTWUvYC
         Z3Jc3XXgk+El0w5G4yQ5QTOjzJ+RWwLY1fBgZMGdtXrKOZJjTHhG+CqvQtk9my0Pjja1
         im+Q==
X-Gm-Message-State: APuU4Z+aTm4AQj/jGnoIruQA/elzK2/cfpGuiSIcNPvt3F5Y4d99wJVO
	DHXubTLyom+7nNgiyoaOOY9qy92NTOjcGAhaJ6YVCPxolWxM0YA6VkDB34r5bz5BZiGCSrsA
X-Gm-Gg: AZFdTZddpsY9AawUjyvK7z7NKw9+u2VqyRMLHbha1lLNdm7LSS1Kda3nb4JoMlrCZtD
	sgNdl8gExVEKy7FAFvFBjA3nAARxVlf+b2J5WVPXKaY0rqEGSJTaAMRl6YFhcNLyezxg+gKAML1
	IzTGLnfkov1FKXK7X0qzFfCR5Rw0rKv9CcynF4yihgaVti/HyOP7y2swixOix220GrdhV5QbO1t
	2bRT/GzqbxSjaChX0tjuv3gOsRsJIigKyI4bgjUVod04R7RProxEWutOf0GwBkNzXWg8nu1ciW2
	F8Ev12YyH3aae8xfgfYw5mPEtD1c8T6rkw5C3ylOLYSjQQqzoLsru62UYOO6Gp/LTy0P9KZu/qa
	pR4Pdt037P37jPmdUX16NYETCL/+Yjx6Y3tAwtudlrd3CCoiOSyJLKBDwXd+bM9YL2vvwCVyKEa
	ktMU0SDOm7dmiooAWyOCgfF9/4k87kHmj2aCYBsSHfjBxf0EYT3OY34Z5Ezm1jGl7KvJoAYDZHM
	U6GJ0AC3zgjLzPzmqekILhQbkXzNee6wPvdwBMCW6M5Z5eFGugUsug8N2OOSDw64FYan15GU/zk
	y2aJ6dQ9tvV0aa6m4XmP/0kiqOQb4jm5yvWhTg==
X-Received: by 2002:a05:600c:3113:b0:4a2:267:25b3 with SMTP id 5b1f17b1804b1-4bb8882a4b9mr748164015e9.35.1796090009601;
        Mon, 30 Nov 2026 17:53:29 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:29 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	kvmarm@lists.linux.dev
Subject: [RFC PATCH v2 26/43] arm64: Convert KVM and hugetlb size switches to if/else
Date: Tue,  1 Dec 2026 01:51:58 +0000
Message-ID: <20261201015240.1017259-27-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175331_459461_0732885F 
X-CRM114-Status: GOOD (  13.77  )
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

With boot-time page size selection PMD_SHIFT, PUD_SHIFT, CONT_PTE_SHIFT
and the corresponding _SIZE macros are no longer compile-time constants,
so they cannot be used as case labels in a switch statement.

Convert the switches that use them to if/else chains: the vma_shift
handling in kvm_s2_resolve_vma_size(), and __hugetlb_valid_size(),
num_contig_ptes(), hugetlb_mask_last_page() and arch_make_huge_pte() in
hugetlbpage.c. The decisions made are intended to stay the same as with
the switch statements.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 1cd569027d7d41ba43eedde8d483618ac38e2426)
---
 arch/arm64/kvm/mmu.c        | 29 +++++++++------------
 arch/arm64/mm/hugetlbpage.c | 50 ++++++++++++-------------------------
 2 files changed, 28 insertions(+), 51 deletions(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 86aa0b6fa8b5..c3a5ee486ae8 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1929,29 +1929,24 @@ static short kvm_s2_resolve_vma_size(const struct kvm_s2_fault_desc *s2fd,
 		vma_shift = get_vma_page_shift(vma);
 	}
 
-	switch (vma_shift) {
 #ifndef __PAGETABLE_PMD_FOLDED
-	case PUD_SHIFT:
-		if (fault_supports_stage2_huge_mapping(s2fd, PUD_SIZE))
-			break;
-		fallthrough;
+	if (vma_shift == PUD_SHIFT) {
+		if (!fault_supports_stage2_huge_mapping(s2fd, PUD_SIZE))
+			vma_shift = PMD_SHIFT;
+	}
 #endif
-	case CONT_PMD_SHIFT:
+	if (vma_shift == CONT_PMD_SHIFT) {
 		vma_shift = PMD_SHIFT;
-		fallthrough;
-	case PMD_SHIFT:
-		if (fault_supports_stage2_huge_mapping(s2fd, PMD_SIZE))
-			break;
-		fallthrough;
-	case CONT_PTE_SHIFT:
+	if ((vma_shift == PMD_SHIFT &&
+	     !fault_supports_stage2_huge_mapping(s2fd, PMD_SIZE)) ||
+	    vma_shift == CONT_PTE_SHIFT) {
 		vma_shift = PAGE_SHIFT;
 		s2vi->max_map_size = PAGE_SIZE;
-		fallthrough;
-	case PAGE_SHIFT:
-		break;
-	default:
-		WARN_ONCE(1, "Unknown vma_shift %d", vma_shift);
 	}
+	if (vma_shift != PUD_SHIFT &&
+	    vma_shift != PMD_SHIFT &&
+	    vma_shift != PAGE_SHIFT)
+		WARN_ONCE(1, "Unknown vma_shift %d", vma_shift);
 
 	if (s2fd->nested) {
 		unsigned long max_map_size;
diff --git a/arch/arm64/mm/hugetlbpage.c b/arch/arm64/mm/hugetlbpage.c
index ff1f53e435e1..447e832ad512 100644
--- a/arch/arm64/mm/hugetlbpage.c
+++ b/arch/arm64/mm/hugetlbpage.c
@@ -47,16 +47,12 @@ unsigned int arch_hugetlb_cma_order(void)
 
 static bool __hugetlb_valid_size(unsigned long size)
 {
-	switch (size) {
 #ifndef __PAGETABLE_PMD_FOLDED
-	case PUD_SIZE:
+	if (size == PUD_SIZE)
 		return pud_sect_supported();
 #endif
-	case CONT_PMD_SIZE:
-	case PMD_SIZE:
-	case CONT_PTE_SIZE:
+	if (size == CONT_PMD_SIZE || size == PMD_SIZE || size == CONT_PTE_SIZE)
 		return true;
-	}
 
 	return false;
 }
@@ -100,16 +96,13 @@ static inline int num_contig_ptes(unsigned long size, size_t *pgsize)
 
 	*pgsize = size;
 
-	switch (size) {
-	case CONT_PMD_SIZE:
+	if (size == CONT_PMD_SIZE) {
 		*pgsize = PMD_SIZE;
 		contig_ptes = CONT_PMDS;
-		break;
-	case CONT_PTE_SIZE:
+	} else if (size == CONT_PTE_SIZE) {
 		*pgsize = PAGE_SIZE;
 		contig_ptes = CONT_PTES;
-		break;
-	default:
+	} else {
 		WARN_ON(!__hugetlb_valid_size(size));
 	}
 
@@ -321,22 +314,16 @@ unsigned long hugetlb_mask_last_page(struct hstate *h)
 {
 	unsigned long hp_size = huge_page_size(h);
 
-	switch (hp_size) {
 #ifndef __PAGETABLE_PMD_FOLDED
-	case PUD_SIZE:
-		if (pud_sect_supported())
-			return PGDIR_SIZE - PUD_SIZE;
-		break;
+	if (hp_size == PUD_SIZE && pud_sect_supported())
+		return PGDIR_SIZE - PUD_SIZE;
 #endif
-	case CONT_PMD_SIZE:
+	if (hp_size == CONT_PMD_SIZE)
 		return PUD_SIZE - CONT_PMD_SIZE;
-	case PMD_SIZE:
+	if (hp_size == PMD_SIZE)
 		return PUD_SIZE - PMD_SIZE;
-	case CONT_PTE_SIZE:
+	if (hp_size == CONT_PTE_SIZE)
 		return PMD_SIZE - CONT_PTE_SIZE;
-	default:
-		break;
-	}
 
 	return 0UL;
 }
@@ -345,22 +332,17 @@ pte_t arch_make_huge_pte(pte_t entry, unsigned int shift, vm_flags_t flags)
 {
 	size_t pagesize = 1UL << shift;
 
-	switch (pagesize) {
 #ifndef __PAGETABLE_PMD_FOLDED
-	case PUD_SIZE:
-		if (pud_sect_supported())
-			return pud_pte(pud_mkhuge(pte_pud(entry)));
-		break;
+	if (pagesize == PUD_SIZE && pud_sect_supported())
+		return pud_pte(pud_mkhuge(pte_pud(entry)));
 #endif
-	case CONT_PMD_SIZE:
+	if (pagesize == CONT_PMD_SIZE)
 		return pmd_pte(pmd_mkhuge(pmd_mkcont(pte_pmd(entry))));
-	case PMD_SIZE:
+	if (pagesize == PMD_SIZE)
 		return pmd_pte(pmd_mkhuge(pte_pmd(entry)));
-	case CONT_PTE_SIZE:
+	if (pagesize == CONT_PTE_SIZE)
 		return pte_mkcont(entry);
-	default:
-		break;
-	}
+
 	pr_warn("%s: unrecognized huge page size 0x%lx\n",
 		__func__, pagesize);
 	return entry;

