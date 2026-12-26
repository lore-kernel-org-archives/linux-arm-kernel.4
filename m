Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F65606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=whiEXfta;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ZHFITzx7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O9n3sV4eX5L8ah7og+KFGzc1sY1Ohjp1xrEvC8ipMNo=; b=whiEXftakfEU6GjvlHEq/4hket
	oz0B7/7PSe0n2O7WcQ8TYyWzb4Jj3PxjiLnR7EiJ/iYuVnlprRKBKnWDOLpNTCd8DSWMzimHl8ZQy
	nNraa0D13OgLGCrepC+D3ewa7Vx19yM6DDsH6CGlRvA6m2jzXR06jzqjlUJvjsU1Cl76SWwmqQwML
	U5C+9Bt18RRCOxRgTnlDCFvNBKcMIKtCqJIaWRoMLp7Zmg12+OT4q3eBHigDxNJAR1RgFSsVaJB+n
	aLxHv1Yww7DgMAoCHjeG9crfzNnoOWvr+Ktg8+mm6PomrSnRDy7OWDnzrB1aklRsXmn2Obgwl0V1L
	GmxFmaUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMkD-0000000H7Ms-49DD;
	Sat, 26 Dec 2026 08:03:14 +0000
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMjh-0000000H70D-01qh
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:02:57 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=O9n3sV4eX5L8ah7og+KFGzc1sY1Ohjp1xrEvC8ipMNo=;
	b=ZHFITzx7GSqen5dBfRoCUi1JhBrsP3kiM5h0s4DYdA3yyaJulB7TolbtP/Np1/XPUlUWLoz/O
	v9ZE6ndNuYznZBx5N/f7eEeYe3uNIZSmGjwzPUX64+492/esUAQa+vYgkpc06t4I4OiWGDtstGg
	4wwAtXdK7RmlRX/sZtlsOJQ=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jxFQQ1fZXzpSy2;
	Sat, 26 Dec 2026 16:00:30 +0800 (CST)
Received: from kwepemr100010.china.huawei.com (unknown [7.202.195.125])
	by mail.maildlp.com (Postfix) with ESMTPS id AC2BB40579;
	Sat, 26 Dec 2026 16:02:27 +0800 (CST)
Received: from huawei.com (10.50.163.32) by kwepemr100010.china.huawei.com
 (7.202.195.125) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sat, 26 Dec
 2026 16:02:26 +0800
From: Tian Zheng <zhengtian10@huawei.com>
To: <pbonzini@redhat.com>, <corbet@lwn.net>, <catalin.marinas@arm.com>,
	<will@kernel.org>, <maz@kernel.org>, <oupton@kernel.org>,
	<zhengtian10@huawei.com>
CC: <seanjc@google.com>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<mark.rutland@arm.com>, <fuad.tabba@linux.dev>, <joey.gouly@arm.com>,
	<seiden@linux.ibm.com>, <suzuki.poulose@arm.com>, <yuzenghui@huawei.com>,
	<kvm@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<linuxarm@huawei.com>, <wangzhou1@hisilicon.com>, <yangjinqian1@huawei.com>,
	<caijian18@h-partners.com>, <chenxuebin4@huawei.com>,
	<tangchengchang@huawei.com>, <liuyonglong@huawei.com>,
	<yezhenyu2@huawei.com>, <yubihong@huawei.com>, <leo.bras@arm.com>
Subject: [PATCH v6 02/13] KVM: arm64: pgtables: Select the write bit by FEAT_HAFDBS
Date: Sat, 26 Dec 2026 16:02:12 +0800
Message-ID: <20261226080223.1666764-3-zhengtian10@huawei.com>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <20261226080223.1666764-1-zhengtian10@huawei.com>
References: <20261226080223.1666764-1-zhengtian10@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemr100010.china.huawei.com (7.202.195.125)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_000242_224866_5C8B4190 
X-CRM114-Status: GOOD (  25.99  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Leonardo Bras <leo.bras@arm.com>

Switch the stage-2 write bit from S2AP[1] to DBM, selected per
system FEAT_HAFDBS support like the HVHE AP encoding for the hyp
stage-1 page tables.  On a host with FEAT_HAFDBS, DBM carries the
write permission and S2AP[1] the dirty state; without it, both
KVM_PGTABLE_PROT_W and KVM_PGTABLE_PROT_DIRTY alias to S2AP[1].

  with FEAT_HAFDBS:    PROT_W -> DBM,       PROT_DIRTY -> S2AP[1]
  without:             PROT_W -> S2AP[1],   PROT_DIRTY -> S2AP[1]

On a host with FEAT_HAFDBS, the descriptor encodes three states,
valid whether or not the VM runs with HD set.

  RO (DBM=0, S2AP[1]=0)  read-only, write -> permission fault
  WC (DBM=1, S2AP[1]=0)  writable-clean, with HD=1 hardware promotes
                         it to dirty on write with no fault, with
                         HD=0 the write faults and software installs
                         it dirty
  WD (DBM=1, S2AP[1]=1)  writable-dirty, writes do not fault

On the fault path kvm_release_faultin_page() marks the host folio
dirty whenever the mapping is writable, as hardware can promote WC
to WD with no VM exit and a clean folio would lose that write at
reclaim.  mark_page_dirty_in_slot() only fills the dirty bitmap for
WD mappings, since marking WC mappings as well would feed pre-copy
every writable page.

L1 descriptors keep the legacy encoding, where S2AP[1] is the write
permission and DBM is RES0 (the L1-visible HAFDBS is limited to
AF-only).

Link: https://lore.kernel.org/all/20260901171558.2674031-2-leo.bras@arm.com/
Link: https://lore.kernel.org/all/20260901171558.2674031-3-leo.bras@arm.com/
Suggested-by: Oliver Upton <oupton@kernel.org>
Signed-off-by: Leonardo Bras <leo.bras@arm.com>
[zhengtian: select the write bit per system support, gate via
 cpucap_is_possible, document the VHE-only reasoning, reword the message]
Signed-off-by: Tian Zheng <zhengtian10@huawei.com>
---
 arch/arm64/include/asm/cpucaps.h     |  2 ++
 arch/arm64/include/asm/kvm_pgtable.h | 20 ++++++++++++++++++++
 arch/arm64/kvm/hyp/pgtable.c         | 14 +++++++++++---
 arch/arm64/kvm/mmu.c                 | 28 +++++++++++++++++++---------
 arch/arm64/kvm/nested.c              |  1 +
 arch/arm64/kvm/ptdump.c              | 27 +++++++++++++++++++++++----
 6 files changed, 76 insertions(+), 16 deletions(-)

diff --git a/arch/arm64/include/asm/cpucaps.h b/arch/arm64/include/asm/cpucaps.h
index 0c3bfbe99aad..3235a162aeed 100644
--- a/arch/arm64/include/asm/cpucaps.h
+++ b/arch/arm64/include/asm/cpucaps.h
@@ -46,6 +46,8 @@ cpucap_is_possible(const unsigned int cap)
 		return IS_ENABLED(CONFIG_ARM64_GCS);
 	case ARM64_HAFT:
 		return IS_ENABLED(CONFIG_ARM64_HAFT);
+	case ARM64_HW_DBM:
+		return IS_ENABLED(CONFIG_ARM64_HW_AFDBM);
 	case ARM64_UNMAP_KERNEL_AT_EL0:
 		return IS_ENABLED(CONFIG_UNMAP_KERNEL_AT_EL0);
 	case ARM64_WORKAROUND_843419:
diff --git a/arch/arm64/include/asm/kvm_pgtable.h b/arch/arm64/include/asm/kvm_pgtable.h
index 808cdec41d8a..922086844166 100644
--- a/arch/arm64/include/asm/kvm_pgtable.h
+++ b/arch/arm64/include/asm/kvm_pgtable.h
@@ -101,12 +101,32 @@ typedef u64 kvm_pte_t;

 #define KVM_PTE_LEAF_ATTR_HI_S2_XN	GENMASK(54, 53)

+#define KVM_PTE_LEAF_ATTR_HI_S2_DBM	BIT(51)
+
 #define KVM_PTE_LEAF_ATTR_HI_S1_GP	BIT(50)

 #define KVM_PTE_LEAF_ATTR_S2_PERMS	(KVM_PTE_LEAF_ATTR_LO_S2_S2AP_R | \
 					 KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W | \
+					 KVM_PTE_LEAF_ATTR_HI_S2_DBM | \
 					 KVM_PTE_LEAF_ATTR_HI_S2_XN)

+static inline bool kvm_supports_hafdbs(void)
+{
+	/*
+	 * VHE only, as the dirty-mode update and the HDBSS paths are
+	 * implemented in host context, which is EL2 only on VHE.
+	 */
+	return cpucap_is_possible(ARM64_HW_DBM) && has_vhe() &&
+		!cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC03_CPU_38) &&
+		cpus_have_final_cap(ARM64_HW_DBM);
+}
+
+static inline kvm_pte_t kvm_pgtable_stage2_write_attr(void)
+{
+	return kvm_supports_hafdbs() ? KVM_PTE_LEAF_ATTR_HI_S2_DBM :
+	       KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W;
+}
+
 /* pKVM invalid pte encodings */
 #define KVM_INVALID_PTE_TYPE_MASK	GENMASK(63, 60)
 #define KVM_INVALID_PTE_ANNOT_MASK	~(KVM_PTE_VALID | \
diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index 48a275eea53c..d568eba9e69c 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -754,7 +754,10 @@ static int stage2_set_prot_attr(struct kvm_pgtable *pgt, enum kvm_pgtable_prot p
 	if (prot & KVM_PGTABLE_PROT_R)
 		attr |= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_R;

-	if (prot & (KVM_PGTABLE_PROT_W | KVM_PGTABLE_PROT_DIRTY))
+	if (prot & KVM_PGTABLE_PROT_W)
+		attr |= kvm_pgtable_stage2_write_attr();
+
+	if (prot & KVM_PGTABLE_PROT_DIRTY)
 		attr |= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W;

 	if (!kvm_lpa2_is_enabled())
@@ -776,8 +779,10 @@ enum kvm_pgtable_prot kvm_pgtable_stage2_pte_prot(kvm_pte_t pte)

 	if (pte & KVM_PTE_LEAF_ATTR_LO_S2_S2AP_R)
 		prot |= KVM_PGTABLE_PROT_R;
+	if (pte & kvm_pgtable_stage2_write_attr())
+		prot |= KVM_PGTABLE_PROT_W;
 	if (pte & KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W)
-		prot |= KVM_PGTABLE_PROT_W | KVM_PGTABLE_PROT_DIRTY;
+		prot |= KVM_PGTABLE_PROT_DIRTY;

 	switch (FIELD_GET(KVM_PTE_LEAF_ATTR_HI_S2_XN, pte)) {
 	case 0b00:
@@ -1402,7 +1407,10 @@ int kvm_pgtable_stage2_relax_perms(struct kvm_pgtable *pgt, u64 addr,
 	if (prot & KVM_PGTABLE_PROT_R)
 		set |= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_R;

-	if (prot & (KVM_PGTABLE_PROT_W | KVM_PGTABLE_PROT_DIRTY))
+	if (prot & KVM_PGTABLE_PROT_W)
+		set |= kvm_pgtable_stage2_write_attr();
+
+	if (prot & KVM_PGTABLE_PROT_DIRTY)
 		set |= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W;

 	if (prot & KVM_PGTABLE_PROT_X) {
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index c21a7763d9de..a399b2445173 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1302,7 +1302,9 @@ int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
 	struct kvm_pgtable *pgt = mmu->pgt;
 	enum kvm_pgtable_prot prot = KVM_PGTABLE_PROT_DEVICE |
 				     KVM_PGTABLE_PROT_R |
-				     (writable ? KVM_PGTABLE_PROT_W : 0);
+				     (writable ?
+				      (KVM_PGTABLE_PROT_W | KVM_PGTABLE_PROT_DIRTY) :
+				      0);

 	if (kvm_vm_hyp_is_distrusting(kvm))
 		return -EPERM;
@@ -1684,7 +1686,7 @@ static enum kvm_pgtable_prot adjust_nested_fault_perms(struct kvm_s2_trans *nest
 						       enum kvm_pgtable_prot prot)
 {
 	if (!kvm_s2_trans_writable(nested))
-		prot &= ~KVM_PGTABLE_PROT_W;
+		prot &= ~(KVM_PGTABLE_PROT_W | KVM_PGTABLE_PROT_DIRTY);
 	if (!kvm_s2_trans_readable(nested))
 		prot &= ~KVM_PGTABLE_PROT_R;

@@ -1786,7 +1788,7 @@ static int gmem_abort(const struct kvm_s2_fault_desc *s2fd,
 	}

 	if (!(s2fd->memslot->flags & KVM_MEM_READONLY))
-		prot |= KVM_PGTABLE_PROT_W;
+		prot |= KVM_PGTABLE_PROT_W | KVM_PGTABLE_PROT_DIRTY;

 	if (s2fd->nested)
 		prot = adjust_nested_fault_perms(s2fd->nested, prot);
@@ -1832,7 +1834,7 @@ static int gmem_abort(const struct kvm_s2_fault_desc *s2fd,
 	kvm_fault_unlock(kvm);
 	kfree(mapping);

-	if ((prot & KVM_PGTABLE_PROT_W) && !ret)
+	if ((prot & KVM_PGTABLE_PROT_DIRTY) && !ret)
 		mark_page_dirty_in_slot(kvm, s2fd->memslot, canonical_gfn);

 	if (ret == -EAGAIN)
@@ -2110,10 +2112,17 @@ static int kvm_s2_fault_compute_prot(const struct kvm_s2_fault_desc *s2fd,

 	*prot = KVM_PGTABLE_PROT_R;

-	if (s2vi->map_writable && (s2vi->device ||
-				   !memslot_is_logging(s2fd->memslot) ||
-				   kvm_s2_fault_is_write(s2fd)))
-		*prot |= KVM_PGTABLE_PROT_W;
+	if (s2vi->map_writable) {
+		if (s2vi->device || !memslot_is_logging(s2fd->memslot) ||
+		    kvm_s2_fault_is_write(s2fd)) {
+			*prot |= KVM_PGTABLE_PROT_W | KVM_PGTABLE_PROT_DIRTY;
+		} else if (kvm_supports_hafdbs()) {
+			/* Logging read fault: map writable-clean. */
+			*prot |= KVM_PGTABLE_PROT_W;
+		}
+
+		/* Without HAFDBS a logging read fault stays read-only. */
+	}

 	if (s2fd->nested)
 		*prot = adjust_nested_fault_perms(s2fd->nested, *prot);
@@ -2147,6 +2156,7 @@ static int kvm_s2_fault_map(const struct kvm_s2_fault_desc *s2fd,
 {
 	enum kvm_pgtable_walk_flags flags = KVM_PGTABLE_WALK_SHARED;
 	struct kvm_guest_s2_mapping *mapping = NULL;
+	bool dirty = prot & KVM_PGTABLE_PROT_DIRTY;
 	bool writable = prot & KVM_PGTABLE_PROT_W;
 	struct kvm *kvm = s2fd->vcpu->kvm;
 	phys_addr_t canonical_ipa;
@@ -2234,7 +2244,7 @@ static int kvm_s2_fault_map(const struct kvm_s2_fault_desc *s2fd,
 	kfree(mapping);

 	/* Mark the page dirty only if the fault is handled successfully. */
-	if (writable && !ret)
+	if (dirty && !ret)
 		mark_page_dirty_in_slot(kvm, s2fd->memslot,
 					gpa_to_gfn(canonical_ipa));

diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 98ab98615d73..f0b137add680 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -382,6 +382,7 @@ static int walk_nested_s2_pgd(struct kvm_vcpu *vcpu, phys_addr_t ipa,
 		(ipa & GENMASK_ULL(addr_bottom - 1, 0));
 	out->output = paddr;
 	out->block_size = 1UL << ((3 - level) * stride + wi->pgshift);
+	/* L1 keeps the legacy encoding, where S2AP[1] is the write bit. */
 	out->readable = desc & KVM_PTE_LEAF_ATTR_LO_S2_S2AP_R;
 	out->writable = desc & KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W;
 	out->level = level;
diff --git a/arch/arm64/kvm/ptdump.c b/arch/arm64/kvm/ptdump.c
index 9f0aebacea5b..2b95ee389de9 100644
--- a/arch/arm64/kvm/ptdump.c
+++ b/arch/arm64/kvm/ptdump.c
@@ -26,7 +26,7 @@ struct kvm_ptdump_guest_state {
 	struct ptdump_pg_level	level[KVM_PGTABLE_MAX_LEVELS];
 };

-static const struct ptdump_prot_bits stage2_pte_bits[] = {
+static struct ptdump_prot_bits stage2_pte_bits[] = {
 	{
 		.mask	= PTE_VALID,
 		.val	= PTE_VALID,
@@ -40,11 +40,17 @@ static const struct ptdump_prot_bits stage2_pte_bits[] = {
 		.clear	= " ",
 	},
 	{
-		.mask	= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W,
-		.val	= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W,
+		.mask	= KVM_PTE_LEAF_ATTR_HI_S2_DBM,
+		.val	= KVM_PTE_LEAF_ATTR_HI_S2_DBM,
 		.set	= "W",
 		.clear	= " ",
 	},
+	{
+		.mask	= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W,
+		.val	= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W,
+		.set	= "D",
+		.clear	= "C",
+	},
 	{
 		.mask	= KVM_PTE_LEAF_ATTR_HI_S2_XN,
 		.val	= 0b00UL << __bf_shf(KVM_PTE_LEAF_ATTR_HI_S2_XN),
@@ -99,8 +105,21 @@ static int kvm_ptdump_build_levels(struct ptdump_pg_level *level, u32 start_lvl)
 		return -EINVAL;

 	mask = 0;
-	for (i = 0; i < ARRAY_SIZE(stage2_pte_bits); i++)
+	for (i = 0; i < ARRAY_SIZE(stage2_pte_bits); i++) {
+		/*
+		 * Without FEAT_HAFDBS, S2AP[1] is the write permission,
+		 * so relabel that entry.  The entry is found by mask
+		 * rather than position, and the DBM entry needs no
+		 * change, as the bit is RES0 and never set.
+		 */
+		if (!kvm_supports_hafdbs() &&
+		    stage2_pte_bits[i].mask ==
+		    KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W) {
+			stage2_pte_bits[i].set = "W";
+			stage2_pte_bits[i].clear = " ";
+		}
 		mask |= stage2_pte_bits[i].mask;
+	}

 	for (i = start_lvl; i < KVM_PGTABLE_MAX_LEVELS; i++) {
 		snprintf(level[i].name, sizeof(level[i].name), "%u", i);
--
2.33.0


