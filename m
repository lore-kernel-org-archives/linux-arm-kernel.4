Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 528BC606A686
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T7xo3swH;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=DQ/GP9VU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YMnTsiDwgFW8/mN1Kfwv58PYoKRLgP8b6dhjBNOLAz8=; b=T7xo3swH3qQpWH5HhBbpe1kCBO
	YebwMp5OilodvXgE7d6kyctdEeNmZKQ01iiGLqx1q6tYIfU0n9enjw/KRcbIe6brjCLDeYV9oZ8sj
	umD7z6+/Q3fBrOMvnfSw/TZjQsv6Ch2oJsSJYdVHY0B1mnXTfDpZJoWiV/ejQxZLQTIms67UHTe+f
	oL+hMDmOYUZ46ZmWGsjOILoiSPoEYXSD4wMIVu7wgGLy+X7VbGVbT6W8z5OjQrT96MtR+70c7nbrc
	fpbKry0pKKSsdXKXeb6OX/bWSC2x3lqEOAvLzBswmaQlDtkbGlVI14yXpKhCU56Vhcr0eRGDopaC4
	qRIzj/2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDD3-0000000CB96-2fTs;
	Wed, 23 Dec 2026 03:40:13 +0000
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD6B-0000000C6ZE-3Qtq
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:33:10 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=YMnTsiDwgFW8/mN1Kfwv58PYoKRLgP8b6dhjBNOLAz8=;
	b=DQ/GP9VUIUKQ/+h/zLOadTu2I/CBfYPvs+eW7uq54CWktEcrwJd3h5VmILvkafvbKjshPMnJz
	DduuGVNTOUzny6hFBmlsg7cgtioxhMqclpM3HE8M3DrduH2YVek34UOQUpGySzmJGn1uSO/fU9e
	gOv/sF04LYnzyCsmcNVSngA=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jvHb50vGyzpSvt;
	Wed, 23 Dec 2026 11:31:13 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id E0973202E6;
	Wed, 23 Dec 2026 11:33:04 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:33:02 +0800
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
Subject: [RFC PATCH 83/86] KVM: arm64: pvm: Batch TLB maintenance when removing ASID mappings
Date: Wed, 23 Dec 2026 11:29:31 +0800
Message-ID: <20261223032939.2588-84-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193308_195635_B7C8FEBA 
X-CRM114-Status: GOOD (  17.85  )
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

A guest ASID invalidation repeats the TLBI barriers for every leaf
removed from a matching user shadow root. All those leaves share
one hardware ASID.

Clear their PTEs in batches and hold the page-table references until a
single ASID flush completes for the batch. Drain the batch before
reusing its storage or reclaiming a child table. Fall back to
per-entry invalidation if scratch allocation fails.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_pgtable.h |  9 ++++++--
 arch/arm64/kvm/hyp/pgtable.c         | 34 +++++++++++++++++++++++++++-
 arch/arm64/kvm/pvm/mmu.c             | 18 +++++++++++----
 3 files changed, 53 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_pgtable.h b/arch/arm64/include/asm/kvm_pgtable.h
index d2476b320391..f4d983d134af 100644
--- a/arch/arm64/include/asm/kvm_pgtable.h
+++ b/arch/arm64/include/asm/kvm_pgtable.h
@@ -725,17 +725,22 @@ int kvm_pgtable_stage2_unmap(struct kvm_pgtable *pgt, u64 addr, u64 size);
  * @addr:	Folded shadow virtual address at which to start unmapping.
  * @size:	Size of the range, with the same rounding as stage2_unmap().
  * @keep_mask:	PVM_GLOBAL and/or PVM_NONGLOBAL proof bits to preserve.
+ * @batch:	Optional scratch array of KVM_PVM_UNMAP_BATCH_SIZE contexts.
  *
  * Only valid 4KiB shadow leaves carrying a bit in @keep_mask are preserved.
  * Unknown leaves are removed; a zero mask removes all leaves. Cleared entries
  * use the ordinary unmap path, including TLB maintenance and page references.
- * The caller must serialize against page-table updates, as for stage2_unmap().
+ * With @batch, removed leaves are invalidated in bounded batches before their
+ * backing memory is cleaned. The scratch array must remain live for the walk.
+ * A NULL @batch retains per-entry invalidation. The caller must serialize
+ * against page-table updates, as for stage2_unmap().
  *
  * Return: 0 on success, negative error code on failure. Non-PVM mode, a host
  * granule other than 4KiB, or unsupported @keep_mask bits return -EINVAL.
  */
 int kvm_pvm_unmap_shadow_selected(struct kvm_pgtable *pgt, u64 addr,
-				  u64 size, kvm_pte_t keep_mask);
+				  u64 size, kvm_pte_t keep_mask,
+				  struct kvm_pgtable_visit_ctx *batch);
 
 /**
  * kvm_pgtable_stage2_wrprotect() - Write-protect guest stage-2 address range
diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index ca529e583f13..ad9aa951cdf1 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -1436,8 +1436,24 @@ int kvm_pvm_unmap_shadow_pages(struct kvm_pvm_unmap_page *pages,
 struct stage2_unmap_selected_data {
 	struct kvm_pgtable *pgt;
 	kvm_pte_t keep_mask;
+	struct kvm_pgtable_visit_ctx *batch;
+	unsigned int nr;
 };
 
+static void stage2_unmap_drain(struct stage2_unmap_selected_data *data)
+{
+	unsigned int i;
+
+	if (!data->nr)
+		return;
+
+	/* Complete invalidation before cleaning memory or dropping references. */
+	kvm_call_hyp(__kvm_tlb_flush_vmid, data->pgt->mmu);
+	for (i = 0; i < data->nr; i++)
+		stage2_unmap_one(&data->batch[i], KVM_PGTABLE_WALK_LEAF, true);
+	data->nr = 0;
+}
+
 static int stage2_unmap_selected_walker(const struct kvm_pgtable_visit_ctx *ctx,
 					enum kvm_pgtable_walk_flags visit)
 {
@@ -1451,15 +1467,30 @@ static int stage2_unmap_selected_walker(const struct kvm_pgtable_visit_ctx *ctx,
 
 	/* Preserve the ordinary walker and its rmap/borrowed-parent hooks. */
 	unmap_ctx.arg = data->pgt;
+	if (data->batch) {
+		if (kvm_pte_valid(ctx->old) &&
+		    ctx->level == KVM_PGTABLE_LAST_LEVEL) {
+			data->batch[data->nr++] = unmap_ctx;
+			kvm_clear_pte(ctx->ptep);
+			if (data->nr == KVM_PVM_UNMAP_BATCH_SIZE)
+				stage2_unmap_drain(data);
+			return 0;
+		}
+
+		/* Drop leaf references before checking or freeing a child table. */
+		stage2_unmap_drain(data);
+	}
 	return stage2_unmap_walker(&unmap_ctx, visit);
 }
 
 int kvm_pvm_unmap_shadow_selected(struct kvm_pgtable *pgt, u64 addr,
-				  u64 size, kvm_pte_t keep_mask)
+				  u64 size, kvm_pte_t keep_mask,
+				  struct kvm_pgtable_visit_ctx *batch)
 {
 	struct stage2_unmap_selected_data data = {
 		.pgt = pgt,
 		.keep_mask = keep_mask,
+		.batch = batch,
 	};
 	struct kvm_pgtable_walker walker = {
 		.cb = stage2_unmap_selected_walker,
@@ -1473,6 +1504,7 @@ int kvm_pvm_unmap_shadow_selected(struct kvm_pgtable *pgt, u64 addr,
 		return -EINVAL;
 
 	ret = kvm_pgtable_walk(pgt, addr, size, &walker);
+	stage2_unmap_drain(&data);
 
 	return ret;
 }
diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
index 487bd2685861..1e617834f919 100644
--- a/arch/arm64/kvm/pvm/mmu.c
+++ b/arch/arm64/kvm/pvm/mmu.c
@@ -10,6 +10,7 @@
 #include <linux/mm.h>
 #include <linux/memory_hotplug.h>
 #include <linux/module.h>
+#include <linux/slab.h>
 #include <linux/sysfs.h>
 
 #include <asm/kvm_mmu.h>
@@ -844,7 +845,8 @@ static bool pvm_asid_matches(struct kvm_pvm_mmu *mmu, u16 asid)
 }
 
 static void pvm_unmap_selected(struct kvm_pvm_mmu *mmu, u64 addr, u64 size,
-			       enum kvm_pgtable_prot keep)
+			       enum kvm_pgtable_prot keep,
+			       struct kvm_pgtable_visit_ctx *batch)
 {
 	u64 limit;
 	int ret;
@@ -859,7 +861,8 @@ static void pvm_unmap_selected(struct kvm_pvm_mmu *mmu, u64 addr, u64 size,
 	if (addr >= limit)
 		return;
 	size = min(size, limit - addr);
-	ret = kvm_pvm_unmap_shadow_selected(mmu->mmu.pgt, addr, size, keep);
+	ret = kvm_pvm_unmap_shadow_selected(mmu->mmu.pgt, addr, size, keep,
+					    batch);
 	if (ret)
 		pvm_unmap_mmu(mmu, false);
 }
@@ -867,9 +870,13 @@ static void pvm_unmap_selected(struct kvm_pvm_mmu *mmu, u64 addr, u64 size,
 void kvm_pvm_unmap_shadow_asid(struct kvm *kvm, u16 asid)
 {
 	struct kvm_arch *arch = &kvm->arch;
+	struct kvm_pgtable_visit_ctx *batch;
 	size_t i;
 
 	lockdep_assert_held_write(&kvm->mmu_lock);
+	/* Optional scratch space: allocation failure keeps per-entry TLBI. */
+	batch = kmalloc_array(KVM_PVM_UNMAP_BATCH_SIZE, sizeof(*batch),
+			      GFP_NOWAIT);
 	arch->invalidating++;
 	arch->invalidate_seq++;
 	for (i = 0; i < arch->suser_mmus_size; i++) {
@@ -877,7 +884,7 @@ void kvm_pvm_unmap_shadow_asid(struct kvm *kvm, u16 asid)
 
 		if (pvm_asid_matches(user, asid) && user->mmu.pgt)
 			pvm_unmap_selected(user, 0, BIT_ULL(user->mmu.pgt->ia_bits),
-					   KVM_PGTABLE_PROT_PVM_GLOBAL);
+					   KVM_PGTABLE_PROT_PVM_GLOBAL, batch);
 	}
 	/*
 	 * Scan all kernel roots conservatively. Skip roots whose mappings
@@ -891,10 +898,11 @@ void kvm_pvm_unmap_shadow_asid(struct kvm *kvm, u16 asid)
 
 		pvm_unmap_selected(kernel, PVM_SHADOW_S1_KERNEL_BASE,
 				   BIT_ULL(PVM_GKERNEL_VA_BITS),
-				   KVM_PGTABLE_PROT_PVM_GLOBAL);
+				   KVM_PGTABLE_PROT_PVM_GLOBAL, NULL);
 	}
 	arch->invalidate_seq++;
 	arch->invalidating--;
+	kfree(batch);
 }
 
 void kvm_pvm_unmap_shadow_va(struct kvm *kvm, u64 addr, u16 asid)
@@ -914,7 +922,7 @@ void kvm_pvm_unmap_shadow_va(struct kvm *kvm, u64 addr, u16 asid)
 		enum kvm_pgtable_prot keep = pvm_asid_matches(user, asid) ? 0 :
 						 KVM_PGTABLE_PROT_PVM_NONGLOBAL;
 
-		pvm_unmap_selected(user, addr, PAGE_SIZE, keep);
+		pvm_unmap_selected(user, addr, PAGE_SIZE, keep, NULL);
 	}
 	arch->invalidate_seq++;
 	arch->invalidating--;

