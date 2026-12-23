Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C05606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3AjO/RLa;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=bQhWDe62
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+iL17JV0fhOBqrYNjeBG5VGWIroOr63j1fFRSzT+PYc=; b=3AjO/RLamsbPr/b2k3BwLuHjow
	cl5oR2cLsR+YnsW3v7nmK2TGU6QaUV9NFUUvaSFemCeXqP+rtd0iu8v51e3E/Dr0AHl+xkzCYhbx4
	FjJZuO3bNTcMLTU0576xFFtnVdO+qaZL0kP6t6WxMW6NOgj0NDCG2Djy6up7dI2FH89du0OnFHPXc
	HRjEGNtf+c3mFJUxZzoap9aWkUZUWYsVR2FHg0OtBUAtBW1PPEEDr8Czr9BInKA5wzSOUfq+hKSeS
	k26JLZJmHeT1byYjdbl72wVpuN65ICiFz0aKARUKBxN3iQ09GVEULQGnMQo9Y8JydDRu29qwtDyL0
	UCHsuD9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDD4-0000000CBCD-2T7O;
	Wed, 23 Dec 2026 03:40:14 +0000
Received: from canpmsgout04.his.huawei.com ([113.46.200.219])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD6F-0000000C6aq-1Stg
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:33:12 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=+iL17JV0fhOBqrYNjeBG5VGWIroOr63j1fFRSzT+PYc=;
	b=bQhWDe62IqDw6TsNINICK8smLtySDNrtCJc8J9DlmFMYkOFJSjT+W4iHxRpz0JFMEjf1dJum7
	o8OEj/J7oTUhNCL68+fZTlrvdekJXMW8dW3NP90JE+mOHs37liDuqxwG/y2fBfJmOFBPSmSbZJF
	1pKHdO0pemtC39RxJfLLepY=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jvHbS70yTz1prM0;
	Wed, 23 Dec 2026 11:31:32 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 52BDD40561;
	Wed, 23 Dec 2026 11:33:09 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:33:07 +0800
From: Kunkun Jiang <jiangkunkun@huawei.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Fuad
 Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, Steffen Eiden
	<seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
	<yuzenghui@huawei.com>, Paolo Bonzini <pbonzini@redhat.com>, Sean
 Christopherson <seanjc@google.com>, Will Deacon <will@kernel.org>
CC: <kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<kvm@vger.kernel.org>, <xiexiaodong16@huawei.com>, <chenlijun42@huawei.com>,
	<liangjiechao@huawei.com>, <huyuyi1@huawei.com>, <lutong14@huawei.com>,
	<yangqinxiong@huawei.com>, <wanghaibin.wang@huawei.com>,
	<wangyanan55@huawei.com>, Kunkun Jiang <jiangkunkun@huawei.com>
Subject: [RFC PATCH 85/86] KVM: arm64: pvm: Batch targeted invalidation of kernel shadow ranges
Date: Wed, 23 Dec 2026 11:29:33 +0800
Message-ID: <20261223032939.2588-86-jiangkunkun@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261223032939.2588-1-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk300006.china.huawei.com (7.152.184.9)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_193311_722653_6757FF5E 
X-CRM114-Status: GOOD (  17.08  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A kernel shadow can be cached under several ASIDs. Flushing the
context once per batch, as for user ASID invalidations, would flush
the entire EL1 TLB.

Collect kernel leaves with the selective walker and reuse the
reverse-map code to merge adjacent addresses and invalidate them
across all ASIDs. Wait for completion before dropping references or
retiring tables.

Unmap the entire kernel shadow root if tlbi_broad is set. Otherwise
use the ordinary unmap path for a single page or if scratch
allocation fails.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/pgtable.c |  2 +-
 arch/arm64/kvm/pvm/mmu.c     | 15 ++++++++++++++-
 arch/arm64/kvm/pvm/tlbi.c    | 19 +++++++++++++++++++
 arch/arm64/kvm/pvm/tlbi.h    |  4 ++++
 4 files changed, 38 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index ad9aa951cdf1..581fd2fd9117 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -1448,7 +1448,7 @@ static void stage2_unmap_drain(struct stage2_unmap_selected_data *data)
 		return;
 
 	/* Complete invalidation before cleaning memory or dropping references. */
-	kvm_call_hyp(__kvm_tlb_flush_vmid, data->pgt->mmu);
+	kvm_pvm_flush_shadow_tlb_entries(data->pgt->mmu, data->batch, data->nr);
 	for (i = 0; i < data->nr; i++)
 		stage2_unmap_one(&data->batch[i], KVM_PGTABLE_WALK_LEAF, true);
 	data->nr = 0;
diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
index 92d72cb9ccf2..dc2a82d7890f 100644
--- a/arch/arm64/kvm/pvm/mmu.c
+++ b/arch/arm64/kvm/pvm/mmu.c
@@ -805,6 +805,7 @@ void kvm_pvm_unmap_shadows(struct kvm *kvm, bool may_block)
 void kvm_pvm_unmap_shadow_range(struct kvm *kvm, u64 addr, u64 size)
 {
 	struct kvm_arch *arch = &kvm->arch;
+	struct kvm_pgtable_visit_ctx *batch = NULL;
 	bool kernel = addr >= PVM_SHADOW_S1_KERNEL_BASE;
 	size_t i, nr = kernel ? arch->skern_mmus_size : arch->suser_mmus_size;
 
@@ -816,6 +817,9 @@ void kvm_pvm_unmap_shadow_range(struct kvm *kvm, u64 addr, u64 size)
 		kvm_pvm_unmap_shadows(kvm, true);
 		return;
 	}
+	if (kernel && size > PAGE_SIZE)
+		batch = kmalloc_array(KVM_PVM_UNMAP_BATCH_SIZE, sizeof(*batch),
+				      GFP_NOWAIT);
 	arch->invalidating++;
 	arch->invalidate_seq++;
 	for (i = 0; i < nr; i++) {
@@ -830,13 +834,22 @@ void kvm_pvm_unmap_shadow_range(struct kvm *kvm, u64 addr, u64 size)
 			pvm_unmap_mmu(mmu, false);
 		} else {
 			limit = BIT_ULL(mmu->mmu.pgt->ia_bits);
-			if (addr < limit)
+			if (addr < limit && batch) {
+				u64 range_size = min(size, limit - addr);
+				int ret;
+
+				ret = kvm_pvm_unmap_shadow_selected(mmu->mmu.pgt,
+								    addr, range_size, 0, batch);
+				if (ret)
+					pvm_unmap_mmu(mmu, false);
+			} else if (addr < limit)
 				kvm_stage2_unmap_range(&mmu->mmu, addr,
 						   min(size, limit - addr), false);
 		}
 	}
 	arch->invalidate_seq++;
 	arch->invalidating--;
+	kfree(batch);
 }
 
 static bool pvm_asid_matches(struct kvm_pvm_mmu *mmu, u16 asid)
diff --git a/arch/arm64/kvm/pvm/tlbi.c b/arch/arm64/kvm/pvm/tlbi.c
index 4518f4ca9627..013dc816ae67 100644
--- a/arch/arm64/kvm/pvm/tlbi.c
+++ b/arch/arm64/kvm/pvm/tlbi.c
@@ -139,6 +139,25 @@ void kvm_pvm_flush_shadow_tlb(struct kvm_s2_mmu *mmu)
 	}
 }
 
+/* Complete leaf invalidation before the saved walk records are cleaned up. */
+void kvm_pvm_flush_shadow_tlb_entries(struct kvm_s2_mmu *mmu,
+				      struct kvm_pgtable_visit_ctx *entries,
+				      unsigned int nr)
+{
+	struct kvm_pvm_unmap_page pages[KVM_PVM_UNMAP_BATCH_SIZE];
+	unsigned int i;
+
+	if (!pvm_mmu_is_kernel(mmu)) {
+		kvm_pvm_flush_shadow_tlb(mmu);
+		return;
+	}
+	for (i = 0; i < nr; i++) {
+		pages[i].pgt = mmu->pgt;
+		pages[i].addr = entries[i].addr;
+	}
+	kvm_pvm_flush_shadow_tlb_batch(pages, nr);
+}
+
 /**
  * kvm_pvm_flush_shadow_tlb_ipa() - Invalidate a shadow mapping or subtree
  * @mmu: Shadow translation context owning the mapping.
diff --git a/arch/arm64/kvm/pvm/tlbi.h b/arch/arm64/kvm/pvm/tlbi.h
index f28573591433..05a54ef4302b 100644
--- a/arch/arm64/kvm/pvm/tlbi.h
+++ b/arch/arm64/kvm/pvm/tlbi.h
@@ -12,6 +12,7 @@
 struct kvm_vcpu;
 
 struct kvm_s2_mmu;
+struct kvm_pgtable_visit_ctx;
 struct kvm_pvm_unmap_page;
 
 void kvm_pvm_note_shadow_leaf(struct kvm_s2_mmu *mmu, u64 pte);
@@ -19,6 +20,9 @@ void kvm_pvm_flush_tlb_asid(u16 asid);
 void kvm_pvm_flush_shadow_tlb_batch(struct kvm_pvm_unmap_page *pages,
 				    unsigned int nr);
 void kvm_pvm_flush_shadow_tlb(struct kvm_s2_mmu *mmu);
+void kvm_pvm_flush_shadow_tlb_entries(struct kvm_s2_mmu *mmu,
+				      struct kvm_pgtable_visit_ctx *entries,
+				      unsigned int nr);
 void kvm_pvm_flush_shadow_tlb_ipa(struct kvm_s2_mmu *mmu, u64 addr, int level);
 void kvm_pvm_flush_shadow_tlb_ipa_nsh(struct kvm_s2_mmu *mmu, u64 addr, int level);
 

