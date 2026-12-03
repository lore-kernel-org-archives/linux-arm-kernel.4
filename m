Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4B1606A6A4
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 10:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p2xvaxXu;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eE4EQV8R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=R4xUseo6bSNVqnrdVCLflv/mUxvSM6eONAcRMKedAQs=; b=p2xvaxXuF0Fg4R
	hO8Ws5XR7quSBlizDlWQUnn4giTIOp9y2s/bxgrZmwx//x2F/5JCqMJufU+sWMvc9Pj/BlMw728nA
	CazpYWgZ4cXEFOzopTzhmM09jTb9PqagJLzg6BCsMyGjjg+CCOGTllkOz3BETTZWHkoZeVaaDKKsf
	B+klUqGFOAupn2owM9NqVzUUqjS1jRU9PTfEiScsan/52fYB8sQzU3Mz5R+6c07pcIZ2fW2BfcFm4
	Vdq6u9C7/jWhVC3T9VKmz5r9+az2MLHU+Bwg+PIz9Ozu7PKwrIYv/XeE95pP3sZhjrsfWkBfUa4cp
	OLegBQCmpUzkeZ3RvzDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4WC-0000000EKBC-0ut7;
	Thu, 03 Dec 2026 10:58:28 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4W9-0000000EKAc-0rkA
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 10:58:26 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2CB591516;
	Thu,  3 Dec 2026 02:58:21 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 470D23F86F;
	Thu,  3 Dec 2026 02:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796295503; bh=nNO9wLgXkRaag3/N+nWG9Okn1rYWlO2NBr1iKmEwFzk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=eE4EQV8RgB6fQCkgS2LcZ+nZnhUrlcx9i+37xQQlEG/7iDO4WjAy6houe5bvGqoTm
	 TOtn0ML/bAhHqaEdmcKBRN8pd7FjY3tZywfnrOiWc4oEdsJJ2ambl/F+kVzS20eNml
	 6VI/L1Yw9G/IJZQIFSIFk9D8psBrxUypIy+pBuaM=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Jia He <justin.he@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v4 1/4] KVM: arm64: nv: Locate the VNCR page in the host page from its PA
Date: Thu,  3 Dec 2026 10:58:02 +0000
Message-Id: <20261203105805.165749-2-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203105805.165749-1-justin.he@arm.com>
References: <20261203105805.165749-1-justin.he@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_025825_502260_58A89F47 
X-CRM114-Status: GOOD (  16.53  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The VNCR area is 4K aligned. On a host with 16K or 64K pages, KVM
maps the host page containing the VNCR area at a fixmap address.
__compute_hcr() currently takes the offset within that page from the
guest's VNCR_EL2, which holds a VA.

The guest hypervisor can use a smaller EL2 stage-1 granule than the
host page size. This is possible with nested stage-2 disabled
(HCR_EL2.VM clear), or with a nested stage-2 granule at least as large
as the host page. The VA and PA offsets can then differ, and VNCR
accesses land in the wrong 4K area.

Keep the translated offset in the cached HPA. Align the HPA when
installing the fixmap and use its offset when programming VNCR_EL2.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-232440@kernel.org/
Fixes: 73e1b621b25d ("KVM: arm64: nv: Program host's VNCR_EL2 to the fixmap address")
Signed-off-by: Jia He <justin.he@arm.com>
---
 arch/arm64/include/asm/kvm_nested.h | 20 ++++++++++++++++++++
 arch/arm64/kvm/hyp/vhe/switch.c     |  7 +++++--
 arch/arm64/kvm/nested.c             | 24 +++---------------------
 3 files changed, 28 insertions(+), 23 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_nested.h b/arch/arm64/include/asm/kvm_nested.h
index 0f899addafa8..4b0057413229 100644
--- a/arch/arm64/include/asm/kvm_nested.h
+++ b/arch/arm64/include/asm/kvm_nested.h
@@ -430,6 +430,26 @@ int __kvm_find_s1_desc_level(struct kvm_vcpu *vcpu, u64 va, u64 ipa,
 			     int *level);
 
 /* VNCR management */
+struct vncr_tlb {
+	/* The guest's VNCR_EL2 */
+	u64			gva;
+	struct s1_walk_info	wi;
+	struct s1_walk_result	wr;
+
+	/* Host physical address of the 4K VNCR page. */
+	u64			hpa;
+	bool			hpa_writable;
+
+	/* -1 when not mapped on a CPU */
+	atomic_t		cpu;
+
+	/*
+	 * true if the TLB is valid. Can only be changed with the
+	 * mmu_lock held.
+	 */
+	bool			valid;
+};
+
 int kvm_vcpu_allocate_vncr_tlb(struct kvm_vcpu *vcpu);
 int kvm_handle_vncr_abort(struct kvm_vcpu *vcpu);
 void kvm_handle_s1e2_tlbi(struct kvm_vcpu *vcpu, u32 inst, u64 val);
diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index 3f2390a13173..c6aab5940376 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -94,8 +94,11 @@ static u64 __compute_hcr(struct kvm_vcpu *vcpu)
 		if (guest_hcr & HCR_EL2_NV) {
 			u64 va = __fix_to_virt(vncr_fixmap(smp_processor_id()));
 
-			/* Inherit the low bits from the actual register */
-			va |= __vcpu_sys_reg(vcpu, VNCR_EL2) & GENMASK(PAGE_SHIFT - 1, 0);
+			/*
+			 * Inherit the offset within the fixmap page from the PA
+			 * obtained after translating the guest's VA.
+			 */
+			va |= offset_in_page(vcpu->arch.vncr_tlb->hpa);
 			write_sysreg_s(va, SYS_VNCR_EL2);
 
 			/* Force NV2 in case the guest is forgetful... */
diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 4d83281a7a28..ff78d2784db5 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -19,25 +19,6 @@
 #include "sys_regs.h"
 #include "vgic/vgic.h"
 
-struct vncr_tlb {
-	/* The guest's VNCR_EL2 */
-	u64			gva;
-	struct s1_walk_info	wi;
-	struct s1_walk_result	wr;
-
-	u64			hpa;
-	bool			hpa_writable;
-
-	/* -1 when not mapped on a CPU */
-	atomic_t		cpu;
-
-	/*
-	 * true if the TLB is valid. Can only be changed with the
-	 * mmu_lock held.
-	 */
-	bool			valid;
-};
-
 /*
  * Ratio of live shadow S2 MMU per vcpu. This is a trade-off between
  * memory usage and potential number of different sets of S2 PTs in
@@ -1643,7 +1624,7 @@ static int kvm_translate_vncr(struct kvm_vcpu *vcpu, bool *is_gmem)
 		}
 
 		vt->gva = va;
-		vt->hpa = pfn << PAGE_SHIFT;
+		vt->hpa = (pfn << PAGE_SHIFT) | offset_in_page(vt->wr.pa);
 		vt->hpa_writable = writable;
 		vt->valid = true;
 		atomic_set(&vt->cpu, -1);
@@ -1805,7 +1786,8 @@ static void kvm_map_l1_vncr(struct kvm_vcpu *vcpu)
 	 */
 	if (pgprot_val(prot) != pgprot_val(PAGE_NONE)) {
 		atomic_set(&vt->cpu, smp_processor_id());
-		__set_fixmap(vncr_fixmap(atomic_read(&vt->cpu)), vt->hpa, prot);
+		__set_fixmap(vncr_fixmap(atomic_read(&vt->cpu)),
+			     vt->hpa & PAGE_MASK, prot);
 		host_data_set_flag(L1_VNCR_MAPPED);
 	}
 }
-- 
2.34.1


