Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1776F606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hIN6O5+2;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Q23lzAK1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P5jiFIQH/iAT/vELNykZTxfoKLaRwjVbIfdrpM5nKpQ=; b=hIN6O5+2+8hcoXNDr4wln+ZBjp
	CM9fvxgY7m3DtsBiCqrrE6M0sHjhVR27asZrb5zI45MZPC70sbvIAsJGWrbGAi/WAeBLMp+cJ9mHh
	0JID7jxVSF88RQuhTVde3UryuCr8HDHMTZ+WGwDkhLULvZs988xdiMrL8NwRxnSOLbwACY00j2Zwz
	1bd+xnio5FllHSPltyaSGJvwJlqmaEkmSmLeHmHrlOrw9bKgHDuPyY0CLqoXN2TaTg76wxsnPD237
	afoxMlB2T6G3tqUkeUO/7+I4Zl2YLZ5B0XWmTFpsraZf0+zn+BJEG8EaCzI0LDJgIrgctV4qSFVS7
	sUZC6EQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDD3-0000000CB8K-18KR;
	Wed, 23 Dec 2026 03:40:13 +0000
Received: from canpmsgout10.his.huawei.com ([113.46.200.225])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD67-0000000C6Ye-1elX
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:33:09 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=P5jiFIQH/iAT/vELNykZTxfoKLaRwjVbIfdrpM5nKpQ=;
	b=Q23lzAK1DEsSUd3dGBICml7FTsetnZXVjwbb7IQJ84FqIzBEnpYoBP/SVaW2R86/PdUkB6BuS
	SlU39ZsOyK0phJ5W4v+2Xv/WePl+A1u6wfTkDr1lutUArKCbfQnFcwMM/ED2K8V+xY5AmkZiQbT
	ruqPpsqDv2hjeyP6nt/HTN4=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jvHbJ1Cprz1K99M;
	Wed, 23 Dec 2026 11:31:24 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 9DEE440563;
	Wed, 23 Dec 2026 11:33:00 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:58 +0800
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
Subject: [RFC PATCH 81/86] KVM: arm64: pvm: Preserve global mappings on guest ASID invalidation
Date: Wed, 23 Dec 2026 11:29:29 +0800
Message-ID: <20261223032939.2588-82-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193304_083424_0F4336B3 
X-CRM114-Status: GOOD (  12.00  )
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

ASIDE1 and ASIDE1IS cover matching intermediate translations and
non-global leaf entries (DDI0487M.c C5.5.10 and C5.5.11). PVM
currently discards all user and kernel shadows for either instruction.

Walk only the user roots matching the guest ASID at the width selected
by each context. Kernel roots can be shared across ASIDs, so inspect
them all. In either case, preserve only leaves known to represent
global guest mappings.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/pvm/mmu.c  | 25 +++++++++++++++++++++++++
 arch/arm64/kvm/pvm/mmu.h  |  1 +
 arch/arm64/kvm/pvm/tlbi.c |  2 ++
 3 files changed, 28 insertions(+)

diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
index febc8d859822..887e1c1ad74f 100644
--- a/arch/arm64/kvm/pvm/mmu.c
+++ b/arch/arm64/kvm/pvm/mmu.c
@@ -864,6 +864,31 @@ static void pvm_unmap_selected(struct kvm_pvm_mmu *mmu, u64 addr, u64 size,
 		pvm_unmap_mmu(mmu, false);
 }
 
+void kvm_pvm_unmap_shadow_asid(struct kvm *kvm, u16 asid)
+{
+	struct kvm_arch *arch = &kvm->arch;
+	size_t i;
+
+	lockdep_assert_held_write(&kvm->mmu_lock);
+	arch->invalidating++;
+	arch->invalidate_seq++;
+	for (i = 0; i < arch->suser_mmus_size; i++) {
+		struct kvm_pvm_mmu *user = arch->suser_mmus[i];
+
+		if (pvm_asid_matches(user, asid) && user->mmu.pgt)
+			pvm_unmap_selected(user, 0, BIT_ULL(user->mmu.pgt->ia_bits),
+					   KVM_PGTABLE_PROT_PVM_GLOBAL);
+	}
+	/* Scan all kernel roots conservatively and preserve proven globals. */
+	for (i = 0; i < arch->skern_mmus_size; i++) {
+		pvm_unmap_selected(arch->skern_mmus[i], PVM_SHADOW_S1_KERNEL_BASE,
+				   BIT_ULL(PVM_GKERNEL_VA_BITS),
+				   KVM_PGTABLE_PROT_PVM_GLOBAL);
+	}
+	arch->invalidate_seq++;
+	arch->invalidating--;
+}
+
 void kvm_pvm_unmap_shadow_va(struct kvm *kvm, u64 addr, u16 asid)
 {
 	struct kvm_arch *arch = &kvm->arch;
diff --git a/arch/arm64/kvm/pvm/mmu.h b/arch/arm64/kvm/pvm/mmu.h
index 3cd9ba7a119e..097f088e0bb6 100644
--- a/arch/arm64/kvm/pvm/mmu.h
+++ b/arch/arm64/kvm/pvm/mmu.h
@@ -118,6 +118,7 @@ void kvm_pvm_destroy_mmu(struct kvm *kvm);
 void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block);
 void kvm_pvm_unmap_shadows(struct kvm *kvm, bool may_block);
 void kvm_pvm_unmap_shadow_range(struct kvm *kvm, u64 addr, u64 size);
+void kvm_pvm_unmap_shadow_asid(struct kvm *kvm, u16 asid);
 void kvm_pvm_unmap_shadow_va(struct kvm *kvm, u64 addr, u16 asid);
 int kvm_pvm_vcpu_select_mmu(struct kvm_vcpu *vcpu, bool may_block);
 int kvm_pvm_select_private_kernel(struct kvm_vcpu *vcpu, unsigned long shadow_seq,
diff --git a/arch/arm64/kvm/pvm/tlbi.c b/arch/arm64/kvm/pvm/tlbi.c
index a53f1403e760..addd5b1d955f 100644
--- a/arch/arm64/kvm/pvm/tlbi.c
+++ b/arch/arm64/kvm/pvm/tlbi.c
@@ -263,6 +263,8 @@ int kvm_pvm_emulate_tlbi(struct kvm_vcpu *vcpu, u32 insn)
 		kvm_pvm_unmap_shadow_range(vcpu->kvm, addr, PAGE_SIZE);
 		break;
 	case PVM_TLBI_ASID:
+		kvm_pvm_unmap_shadow_asid(vcpu->kvm, val >> 48);
+		break;
 	case PVM_TLBI_ALL:
 	default:
 		kvm_pvm_unmap_shadows(vcpu->kvm, true);

