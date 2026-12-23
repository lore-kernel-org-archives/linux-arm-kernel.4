Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07719606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G+xeEori;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=owbluKyu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eGzR9oAu6VB+MHqwBTx4HWZtbmCOruLxUZ91vhaZj+s=; b=G+xeEoriTyHEzvrCQWvuDCtrEn
	CvlFhkFhZQ5WycyGw3Tue9B2SoJnQjhcZlbvV9nm55rCHlheewGoAxnHCD6BHRIA5by11LNXfD++D
	nV7TvthT5vC5uazv5Q/h8Y5be0RCR/JYhdNRb5nRbR+LY7YFQRMnAtApAOF/oXMXz9Ylz6Bm57yfH
	wgBHjCXzKF9snpms9GlcxzezzGUu4URcOO2SrpWkeXnTBPq8m7QuuI2gvnUXCSslTHW0cnJTkxuyh
	XASW7FgJKlMKOsTJfX1RUGpYM6fjIscuvCeuLUg73a7jicWStYD1qWYgjaw6DDH+YSJHHO/zLMr/n
	vzwpLwfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDD1-0000000CB3C-15Jj;
	Wed, 23 Dec 2026 03:40:11 +0000
Received: from canpmsgout04.his.huawei.com ([113.46.200.219])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD60-0000000C6Ws-0OcI
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:57 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=eGzR9oAu6VB+MHqwBTx4HWZtbmCOruLxUZ91vhaZj+s=;
	b=owbluKyuIRcCJw5LVsJ0wTf4SzBnimAwvSo4XxAdSCZKUO/6vv5vpwSEz6o6CD0GDwMXWg1/V
	CVxblkz+lpreMea/RUG/r3o4zukjbT6WHhP+q2D9XCsUvdLQTmFtrG3bXXIiqQuXs0Lmnxocu8z
	F3O9yqV60tAmhMhccR+QFwI=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jvHb95lTxz1prM0;
	Wed, 23 Dec 2026 11:31:17 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 27C174057D;
	Wed, 23 Dec 2026 11:32:54 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:51 +0800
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
Subject: [RFC PATCH 78/86] KVM: arm64: pvm: Invalidate shadow mappings through reverse indices
Date: Wed, 23 Dec 2026 11:29:26 +0800
Message-ID: <20261223032939.2588-79-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193256_481678_6F5896D5 
X-CRM114-Status: GOOD (  13.67  )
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

A change to one host backing page currently discards every shadow
mapping. Use the reverse indices for MMU notifier invalidations and
memslot removal to find both direct mappings and translations that
depend on a guest page-table page in the affected interval.

Unmapping a leaf can free its record and all its dependencies, so
repeat the lookup after each removal. Block new mappings while
dropping mmu_lock to reschedule. Treat the reverse map as untrusted if
the unmap fails or the VA remains indexed. Recover from an incomplete
or untrusted index by discarding all shadow mappings and verifying
that the roots are empty.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/mmu.c      |  9 ++++--
 arch/arm64/kvm/pvm/rmap.c | 66 +++++++++++++++++++++++++++++++++++++++
 arch/arm64/kvm/pvm/rmap.h |  3 ++
 3 files changed, 76 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 5453d3691ebc..7d3e8d9da6dd 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -3000,7 +3000,8 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
 		return false;
 
 	if (is_pvm_mode()) {
-		kvm_pvm_unmap_all(kvm, may_block);
+		if (!kvm_pvm_rmap_invalidate(kvm, range->start, range->end, may_block))
+			kvm_pvm_rmap_recover(kvm, may_block);
 		return false;
 	}
 
@@ -3327,7 +3328,11 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
 
 	write_lock(&kvm->mmu_lock);
 	if (is_pvm_mode()) {
-		kvm_pvm_unmap_all(kvm, true);
+		kvm->arch.rmap.blocked++;
+		if (!kvm_pvm_rmap_invalidate(kvm, slot->base_gfn,
+					     slot->base_gfn + slot->npages, true))
+			kvm_pvm_rmap_recover(kvm, true);
+		kvm->arch.rmap.blocked--;
 	} else {
 		kvm_stage2_unmap_range(&kvm->arch.mmu, gpa, size, true);
 		kvm_nested_unmap_cipa_range(kvm, gpa, size, true);
diff --git a/arch/arm64/kvm/pvm/rmap.c b/arch/arm64/kvm/pvm/rmap.c
index 3c4288dd96a9..ec433065690b 100644
--- a/arch/arm64/kvm/pvm/rmap.c
+++ b/arch/arm64/kvm/pvm/rmap.c
@@ -194,6 +194,26 @@ static struct pvm_rmap_entry *pvm_rmap_find_va(struct kvm_s2_mmu *mmu, u64 addr)
 	return NULL;
 }
 
+static struct pvm_rmap_entry *pvm_rmap_find_gfn(struct kvm_pvm_rmap *rmap,
+						gfn_t start, gfn_t end)
+{
+	struct rb_node *node = rmap->gfns.rb_node;
+	struct pvm_rmap_entry *first = NULL;
+
+	while (node) {
+		struct pvm_rmap_entry *entry;
+
+		entry = rb_entry(node, struct pvm_rmap_entry, gfn_node);
+		if (entry->gfn >= start) {
+			first = entry;
+			node = node->rb_left;
+		} else {
+			node = node->rb_right;
+		}
+	}
+	return first && first->gfn < end ? first : NULL;
+}
+
 static struct pvm_rmap_bucket *pvm_rmap_find_bucket(struct kvm_pvm_rmap *rmap,
 						    gfn_t start, gfn_t end)
 {
@@ -549,3 +569,49 @@ void kvm_pvm_rmap_reclaim_leaf(struct kvm_s2_mmu *mmu, u64 addr)
 	}
 	arch->rmap.blocked--;
 }
+
+bool kvm_pvm_rmap_invalidate(struct kvm *kvm, gfn_t start, gfn_t end,
+			     bool may_block)
+{
+	struct kvm_pvm_rmap *rmap = &kvm->arch.rmap;
+
+	lockdep_assert_held_write(&kvm->mmu_lock);
+	if (start >= end)
+		return true;
+	kvm->arch.invalidate_seq++;
+	if (rmap->state != PVM_RMAP_COMPLETE)
+		return false;
+	for (;;) {
+		struct pvm_rmap_entry *entry;
+		struct pvm_rmap_bucket *bucket;
+		struct kvm_s2_mmu *mmu;
+		u64 addr;
+		int ret;
+
+		entry = pvm_rmap_find_gfn(rmap, start, end);
+		if (!entry) {
+			bucket = pvm_rmap_find_bucket(rmap, start, end);
+			if (!bucket)
+				break;
+			entry = hlist_entry(bucket->deps.first, struct pvm_rmap_dep,
+					    bucket_link)->entry;
+		}
+		mmu = entry->mmu;
+		addr = entry->addr;
+		/* The walker must revoke borrowed kernel roots before freeing tables. */
+		ret = mmu->pgt ? kvm_pgtable_stage2_unmap(mmu->pgt, addr, PAGE_SIZE) :
+				 -EINVAL;
+		/* The helper can free entry and every associated dependency. */
+		if (ret || pvm_rmap_find_va(mmu, addr) ||
+		    rmap->state != PVM_RMAP_COMPLETE)
+			rmap->state = PVM_RMAP_UNTRUSTED;
+		if (rmap->state != PVM_RMAP_COMPLETE)
+			return false;
+		if (may_block)
+			cond_resched_rwlock_write(&kvm->mmu_lock);
+		/* Re-query after every removal and after any MMU teardown. */
+		if (rmap->state != PVM_RMAP_COMPLETE)
+			return false;
+	}
+	return true;
+}
diff --git a/arch/arm64/kvm/pvm/rmap.h b/arch/arm64/kvm/pvm/rmap.h
index 656697d55f41..267e95ec6477 100644
--- a/arch/arm64/kvm/pvm/rmap.h
+++ b/arch/arm64/kvm/pvm/rmap.h
@@ -43,6 +43,9 @@ void kvm_pvm_rmap_end(struct kvm_s2_mmu *mmu);
 void kvm_pvm_rmap_check(struct kvm_s2_mmu *mmu, u64 addr, gfn_t gfn);
 int kvm_pvm_rmap_map(struct kvm_s2_mmu *mmu, u64 addr, u64 size);
 void kvm_pvm_rmap_unmap(struct kvm_s2_mmu *mmu, u64 addr, u64 size);
+/* Write-locked caller must block publication across any rescheduling. */
+bool kvm_pvm_rmap_invalidate(struct kvm *kvm, gfn_t start, gfn_t end,
+			     bool may_block);
 bool kvm_pvm_rmap_recover(struct kvm *kvm, bool may_block);
 void kvm_pvm_rmap_reclaim_leaf(struct kvm_s2_mmu *mmu, u64 addr);
 

