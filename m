Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07915606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 06:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vLYuvboc;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=lr1sh7eW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wUzpQImNPspW7x7iA6DSfysso4CkTYFNg3Kuc9n6GwU=; b=vLYuvbocjGIRgkdy1colhURlln
	vCXUABeql+UDUjYformatrvO1sweki672F+94Oqs2YtPdPvDteAlrV1KjPlSnqy6yCVcFGOHNG297
	WggEhrfao0L6mKY9u46MwV311AUGRlMngc874igk02qiT93UQrKJ0yXQ0q1e6qPfAPnmsE9DbN981
	KIPiPjPTeNF6yjJP5UoKaH2EWbAdVyoANRSiFrPDa3jW7z0tVp+NDgIUnlAEOjUKo6zJuGUwgQ2Xt
	qGqLQI2YdZPMp4YEnBJQn2HrdOVkx570Oig+EIm+p/BioBTpKEUYiPvl4MBz2VqcKwagjuLtPCEr8
	hXdvfd8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczmK-00000006Mgo-36dz;
	Mon, 14 Dec 2026 06:43:20 +0000
Received: from canpmsgout02.his.huawei.com ([113.46.200.217])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczmH-00000006Mg3-3zrZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 06:43:19 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=wUzpQImNPspW7x7iA6DSfysso4CkTYFNg3Kuc9n6GwU=;
	b=lr1sh7eWSFt/d9oWFR7aH5gEvgT4uvwvRZl9pmcA05g5Sl6Y10o215eIDZN3pTpON2dKQoAuJ
	XNZrGNmf3Ei13BBfeDibxru4qDO26stmm/+V408narW2NAgMADzOk1KZwfNSkpE6Sp82TdDNxNP
	SCIKBAWTecILRYe9AjWRS4s=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jnrDm5SvDzcZyB;
	Mon, 14 Dec 2026 14:41:28 +0800 (CST)
Received: from kwepemr500001.china.huawei.com (unknown [7.202.194.229])
	by mail.maildlp.com (Postfix) with ESMTPS id 190004058B;
	Mon, 14 Dec 2026 14:43:09 +0800 (CST)
Received: from huawei.com (10.50.85.135) by kwepemr500001.china.huawei.com
 (7.202.194.229) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 14:43:08 +0800
From: Jinjiang Tu <tujinjiang@huawei.com>
To: <ying.huang@linux.alibaba.com>, <catalin.marinas@arm.com>,
	<will@kernel.org>, <mark.rutland@arm.com>, <david@kernel.org>,
	<liam@infradead.org>, <vbabka@kernel.org>, <rppt@kernel.org>,
	<mhocko@suse.com>, <akpm@linux-foundation.org>, <ryan.roberts@arm.com>,
	<andrew+kernel@donnellan.id.au>, <rmclure@linux.ibm.com>,
	<baolin.wang@linux.alibaba.com>, <kevin.brodsky@arm.com>, <tj@kernel.org>,
	<kas@kernel.org>, <anshuman.khandual@arm.com>, <linu.cherian@arm.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mm@kvack.org>
CC: <wangkefeng.wang@huawei.com>, <sunnanyong@huawei.com>,
	<tujinjiang@huawei.com>
Subject: [PATCH] mm: fix excessive TLB flush for spurious PMD faults
Date: Mon, 14 Dec 2026 14:43:07 +0800
Message-ID: <20261214064307.465223-1-tujinjiang@huawei.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemr500001.china.huawei.com (7.202.194.229)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_224318_180947_E49C09EE 
X-CRM114-Status: GOOD (  11.99  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On arm64, flush_tlb_fix_spurious_fault_pmd() is meant to flush the TLB for
the PMD containing vmf->address, but it may actually flush the TLB of the
nearby PMD as well.

vmf->address is guaranteed to be PAGE-aligned, but not necessarily
PMD-aligned. flush_tlb_fix_spurious_fault_pmd() flushes
[address, address + PMD_SIZE) with PMD_SIZE stride. __flush_tlb_range()
rounds the start down and rounds the end up to the stride, so the flush
covers two PMDs whenever the address is not PMD-aligned.

Pass vmf->address & PMD_MASK to flush_tlb_fix_spurious_fault_pmd() instead,
so the flush covers only the PMD that contains the faulting address.

Fixes: 752a0d1d483e ("arm64: mm: Provide level hint for flush_tlb_page()")
Signed-off-by: Jinjiang Tu <tujinjiang@huawei.com>
---
 arch/arm64/include/asm/pgtable.h | 2 +-
 mm/memory.c                      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index a474c9fb485a..5e2abdb2f370 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -104,7 +104,7 @@ static inline void arch_leave_lazy_mmu_mode(void)
 	__flush_tlb_page(vma, address, TLBF_NOBROADCAST | TLBF_NONOTIFY)
 
 #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp)			\
-	__flush_tlb_range(vma, address, address + PMD_SIZE, PMD_SIZE, 2,	\
+	__flush_tlb_range(vma, address, (address) + PMD_SIZE, PMD_SIZE, 2,	\
 			  TLBF_NOBROADCAST | TLBF_NONOTIFY | TLBF_NOWALKCACHE)
 
 #ifdef CONFIG_ARM64_PA_BITS_52
diff --git a/mm/memory.c b/mm/memory.c
index 7d09749c2676..981265266eaa 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -6625,7 +6625,7 @@ static void fix_spurious_fault(struct vm_fault *vmf,
 			flush_tlb_fix_spurious_fault(vmf->vma, vmf->address,
 						     vmf->pte);
 		else
-			flush_tlb_fix_spurious_fault_pmd(vmf->vma, vmf->address,
+			flush_tlb_fix_spurious_fault_pmd(vmf->vma, vmf->address & PMD_MASK,
 							 vmf->pmd);
 	}
 }
-- 
2.43.0


