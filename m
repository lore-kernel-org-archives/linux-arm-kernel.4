Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B70606A693
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IO59vCfO;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=j/mvnXAL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tghBN/jABryGGxiyZKrS68ghLHXO5CMAZqnOZUdrFyM=; b=IO59vCfOFjULGv7oXtuF/zhTAy
	z0YWLbXdDxzd5Z99pU0R6c/0+aWnGYUbu2pT7QZZtih6y7nfmdF4+Jz3u2VgYouW7m5bxoFF8TjjX
	+HwvE411kuIZFLu9mh7vHiFzvLeHvlex9eLpg56zO72xopVlQbmsnwhlA6rSiODfSiYRKnKVf6/aL
	t7GXHVd2vUXUgQF7eL6R3FKl0HQOejPTqcjN153Ngh1c9C/UB7xjxRAdAsnITR0ALZkZF/BmhNCzy
	9QvuXbwkAvYMsqYa+aTaFuZtkO0mEdbIjjU2TwCpVF32wmWARhOVW3al7dUbQchmqbGjtjvbmv65q
	PZHbKkQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD7O-0000000C7c6-367s;
	Wed, 23 Dec 2026 03:34:25 +0000
Received: from canpmsgout05.his.huawei.com ([113.46.200.220])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5C-0000000C68A-2Ye8
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:14 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=tghBN/jABryGGxiyZKrS68ghLHXO5CMAZqnOZUdrFyM=;
	b=j/mvnXALuPNXafR2RMVhn9mI+V1mC8zBGjPIO3yZncfGm34nqc1yOFlnzEPlO4ITj2rqe+mlv
	/dWDeg2sF69sKBD9BzZkAR2M6TnxJizVQPjjHFLfeiiVfYeu5lUayE/kjdHgirS/5RJLW7c/FD8
	LR0XHXlQu5TS+Dl7TBJ5LuY=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZG4sh6z12LDM;
	Wed, 23 Dec 2026 11:30:30 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 4A178202E6;
	Wed, 23 Dec 2026 11:32:04 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:02 +0800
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
Subject: [RFC PATCH 55/86] KVM: arm64: pvm: Write-protect shadow mappings after a dirty-log batch
Date: Wed, 23 Dec 2026 11:29:03 +0800
Message-ID: <20261223032939.2588-56-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193207_657554_47BFEB75 
X-CRM114-Status: GOOD (  20.13  )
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

One dirty bit can cover writable aliases of the same GFN in several
shadow roots. Protecting them as each bitmap word is cleared would
repeatedly walk every root.

Add a hook to write-protect the identity, user and kernel shadows
under the MMU lock after clearing the batch, then broadcast an EL1 TLB
invalidation. The hook defaults to a no-op on other architectures.

A write between clearing the bit and protecting the page could go
unrecorded. Userspace must pause all guest memory writers before reading
the bitmap and keep them paused until it has saved guest memory.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 Documentation/virt/kvm/api.rst    |  5 +++
 arch/arm64/include/asm/kvm_host.h |  5 +++
 arch/arm64/kvm/hyp/pgtable.c      |  5 +++
 arch/arm64/kvm/mmu.c              | 55 +++++++++++++++++++++++++++++--
 include/linux/kvm_host.h          | 11 +++++++
 virt/kvm/kvm_main.c               |  4 +++
 6 files changed, 83 insertions(+), 2 deletions(-)

diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.rst
index e95c9cda085d..d61b0777abe5 100644
--- a/Documentation/virt/kvm/api.rst
+++ b/Documentation/virt/kvm/api.rst
@@ -385,6 +385,11 @@ The bits in the dirty bitmap are cleared before the ioctl returns, unless
 KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2 is enabled.  For more information,
 see the description of the capability.
 
+Arm64 PVM supports dirty bitmap snapshots with the vCPUs and all other guest
+memory writers paused. Userspace must pause them before retrieving the bitmap
+and keep them paused while saving the guest memory. Dirty ring and manual dirty
+log protection are unavailable in this mode.
+
 Note that the Xen shared_info page, if configured, shall always be assumed
 to be dirty. KVM will not explicitly mark it such.
 
diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 2cae37ca6f11..06a6d639dadd 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -1604,6 +1604,11 @@ struct kvm *kvm_arch_alloc_vm(void);
 
 #define __KVM_HAVE_ARCH_FLUSH_REMOTE_TLBS_RANGE
 
+#define __KVM_HAVE_ARCH_FINISH_DIRTY_LOG
+struct kvm_memory_slot;
+void kvm_arch_finish_dirty_log(struct kvm *kvm,
+			       struct kvm_memory_slot *memslot);
+
 #ifdef __KVM_NVHE_HYPERVISOR__
 
 #define kvm_vm_is_protected(kvm)			\
diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index 70a4cea5b9ad..87671a34ebca 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -1361,6 +1361,11 @@ static int stage2_update_leaf_attrs(struct kvm_pgtable *pgt, u64 addr,
 
 int kvm_pgtable_stage2_wrprotect(struct kvm_pgtable *pgt, u64 addr, u64 size)
 {
+	if (is_pvm_mode())
+		return stage2_update_leaf_attrs(pgt, addr, size,
+					       KVM_PTE_LEAF_ATTR_LO_S1_AP2, 0,
+					       NULL, NULL, KVM_PGTABLE_WALK_IGNORE_EAGAIN);
+
 	return stage2_update_leaf_attrs(pgt, addr, size, 0,
 					KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W,
 					NULL, NULL,
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index d133b656c769..c7a9cd5fc553 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1394,6 +1394,50 @@ void kvm_stage2_wp_range(struct kvm_s2_mmu *mmu, phys_addr_t addr, phys_addr_t e
 	stage2_apply_range_resched(mmu, addr, end, KVM_PGT_FN(kvm_pgtable_stage2_wrprotect));
 }
 
+static void pvm_wp_all(struct kvm *kvm)
+{
+	struct kvm_arch *arch = &kvm->arch;
+	size_t i;
+
+	lockdep_assert_held_write(&kvm->mmu_lock);
+	arch->invalidating++;
+	arch->invalidate_seq++;
+	for (i = 0; i < arch->suser_mmus_size; i++) {
+		struct kvm_s2_mmu *mmu = &arch->suser_mmus[i]->mmu;
+
+		kvm_stage2_wp_range(mmu, 0, BIT_ULL(mmu->pgt->ia_bits));
+	}
+	for (i = 0; i < arch->skern_mmus_size; i++) {
+		struct kvm_s2_mmu *mmu = &arch->skern_mmus[i]->mmu;
+
+		kvm_stage2_wp_range(mmu, PVM_SHADOW_S1_KERNEL_BASE,
+				PVM_SHADOW_S1_KERNEL_BASE + BIT_ULL(PVM_GKERNEL_VA_BITS));
+	}
+	kvm_stage2_wp_range(&kvm->arch.mmu, 0,
+			min_t(u64, kvm_phys_size(&kvm->arch.mmu), PVM_SHADOW_S1_KERNEL_BASE));
+	/*
+	 * PVM's __kvm_tlb_flush_vmid() performs vmalle1is regardless of the
+	 * MMU passed in, so this also invalidates the user and kernel shadow
+	 * roots protected above.
+	 */
+	kvm_call_hyp(__kvm_tlb_flush_vmid, &kvm->arch.mmu);
+	arch->invalidate_seq++;
+	arch->invalidating--;
+}
+
+/*
+ * Re-arm dirty logging once the bitmap batch has been cleared.  PVM snapshot
+ * save and restore requires all vCPUs and other guest memory writers paused.
+ */
+void kvm_arch_finish_dirty_log(struct kvm *kvm,
+			       struct kvm_memory_slot *memslot)
+{
+	lockdep_assert_held_write(&kvm->mmu_lock);
+
+	if (is_pvm_mode())
+		pvm_wp_all(kvm);
+}
+
 /**
  * kvm_mmu_wp_memory_region() - write protect stage 2 entries for memory slot
  * @kvm:	The KVM pointer
@@ -1420,8 +1464,12 @@ static void kvm_mmu_wp_memory_region(struct kvm *kvm, int slot)
 	end = (memslot->base_gfn + memslot->npages) << PAGE_SHIFT;
 
 	write_lock(&kvm->mmu_lock);
-	kvm_stage2_wp_range(&kvm->arch.mmu, start, end);
-	kvm_nested_s2_wp(kvm);
+	if (is_pvm_mode())
+		pvm_wp_all(kvm);
+	else {
+		kvm_stage2_wp_range(&kvm->arch.mmu, start, end);
+		kvm_nested_s2_wp(kvm);
+	}
 	write_unlock(&kvm->mmu_lock);
 	kvm_flush_remote_tlbs_memslot(kvm, memslot);
 }
@@ -1475,6 +1523,9 @@ void kvm_arch_mmu_enable_log_dirty_pt_masked(struct kvm *kvm,
 
 	lockdep_assert_held_write(&kvm->mmu_lock);
 
+	if (is_pvm_mode())
+		return;
+
 	kvm_stage2_wp_range(&kvm->arch.mmu, start, end);
 
 	/*
diff --git a/include/linux/kvm_host.h b/include/linux/kvm_host.h
index e7fc94e2910a..fdd1b46861a7 100644
--- a/include/linux/kvm_host.h
+++ b/include/linux/kvm_host.h
@@ -1615,6 +1615,17 @@ void kvm_arch_mmu_enable_log_dirty_pt_masked(struct kvm *kvm,
 					unsigned long mask);
 void kvm_arch_sync_dirty_log(struct kvm *kvm, struct kvm_memory_slot *memslot);
 
+/*
+ * Finish deferred write protection after clearing a dirty-log batch. Called
+ * with mmu_lock held, before the final TLB flush.
+ */
+#ifndef __KVM_HAVE_ARCH_FINISH_DIRTY_LOG
+static inline void kvm_arch_finish_dirty_log(struct kvm *kvm,
+					     struct kvm_memory_slot *memslot)
+{
+}
+#endif
+
 #ifndef CONFIG_KVM_GENERIC_DIRTYLOG_READ_PROTECT
 int kvm_vm_ioctl_get_dirty_log(struct kvm *kvm, struct kvm_dirty_log *log);
 int kvm_get_dirty_log(struct kvm *kvm, struct kvm_dirty_log *log,
diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index cf4cb586f140..8f6fa9aef2c5 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -2324,6 +2324,8 @@ static int kvm_get_dirty_log_protect(struct kvm *kvm, struct kvm_dirty_log *log)
 			kvm_arch_mmu_enable_log_dirty_pt_masked(kvm, memslot,
 								offset, mask);
 		}
+		if (flush)
+			kvm_arch_finish_dirty_log(kvm, memslot);
 		KVM_MMU_UNLOCK(kvm);
 	}
 
@@ -2442,6 +2444,8 @@ static int kvm_clear_dirty_log_protect(struct kvm *kvm,
 								offset, mask);
 		}
 	}
+	if (flush)
+		kvm_arch_finish_dirty_log(kvm, memslot);
 	KVM_MMU_UNLOCK(kvm);
 
 	if (flush)

