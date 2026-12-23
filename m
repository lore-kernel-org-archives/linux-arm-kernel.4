Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A8E606A69C
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HTf76WTi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=L6GUeAau;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=qr8J0CBr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bmONJO5JCc5vc912d6SpN5Wfr94BOHU9ax9Rr6uOj/I=; b=HTf76WTiEIr1JTU3g5/wsKBTW7
	Kr4k7VZlm5LSbso7u0HGS5HXotXBhY7HsfMKaXE+SfXMXLaxaT02telq0c7hZ9Fm8D1TKh0/Qzv9n
	eEMf9p3pzSY6SCewBjyj67+/qDB4mCKXeci+E7RordqrgD30evMvFCK6zjQ9o45zgPt96wUR0ohV1
	cOfCGX8MI1+/XBqQaHMxxlLYTVJpOtoh36/TaXZeoFbuAdxWsshJKjIRtKdq78+hjrl3FenaNguiX
	GN6EVyR8sW72w/Ps07atHWy3WCUxNnC4r/lHj9OZECYOvHHV8BAoGwrgL6YhprYp6RvAcHAUjfT6v
	LRmXiacw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD6w-0000000C6w9-3bld;
	Wed, 23 Dec 2026 03:33:54 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD52-0000000C61w-3jGo
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:31:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=bmONJO5JCc5vc912d6SpN5Wfr94BOHU9ax9Rr6uOj/I=; b=L6GUeAauMzzCwcIFDYVIpbnx7J
	e/5q954xkuFIfdX5e4Kq0FGQ0zN9K559eGft6uOC2MbtQ+ZN94pVDjqPSM0cEAO9mWF1IhhYYeuXz
	vSyGeD5dTJVLH0Wsm2qpP9GyVyyAtFjLTHbHll1wiyks90UUZKrryApK40Wuwfmp2GvqRzC51RfVs
	RXF4IKXVIpsYQ8kKb37rsdUetggfw81hAtBiZPvQzZrR+6GNynSCttufGSoKN6NbXVxk3NvD5Syw+
	lJMz6a+U6uEWcpoL/HPutaHu05nSxg0nHZTtLRi7cpERVCydLnCRULCeg+bsXDKjSvOTcfEwUzivd
	77+NLtiA==;
Received: from canpmsgout10.his.huawei.com ([113.46.200.225])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD4p-0000000BrZM-2lN7
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:31:51 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=bmONJO5JCc5vc912d6SpN5Wfr94BOHU9ax9Rr6uOj/I=;
	b=qr8J0CBrpB/6WZzS/Hhn9qQjaE9j9ckoEP85nWxZM4LfhiacUYVe3d6M4K2KIJ8p3ibJQD5tX
	fDILso7bPX4Bsc4vGiURm6z6Er2BYZP4ia8AWuGUbB4lE2cC/kB1mQc7zgzwM9hWnVB53uK3KVK
	rI6Wo/Ztar9mmhmmEd/UxD0=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYl6L94z1K9gF;
	Wed, 23 Dec 2026 11:30:03 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 60A1840563;
	Wed, 23 Dec 2026 11:31:40 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:38 +0800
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
Subject: [RFC PATCH 44/86] KVM: arm64: pvm: Decouple shadow page table geometry from IPA size
Date: Wed, 23 Dec 2026 11:28:52 +0800
Message-ID: <20261223032939.2588-45-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261223_033147_875812_B3AB48C8 
X-CRM114-Status: GOOD (  16.91  )
X-Spam-Score: -2.5 (--)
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

A guest VA can be wider than the IPA it translates to. Stopping at
the IPA limit from VTCR_EL2 during teardown would miss shadow
mappings at higher VAs.

Start the shadow walk at level 0 for a 48-bit VA and a 4 KiB granule
(Arm ARM, R_GWNBR). Allow only 4 KiB leaves and use the table's input
size for both allocation and teardown.

Skip stage-2 register setup and the stage-2 page table dump.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_mmu.h |  3 +++
 arch/arm64/include/asm/kvm_pvm.h | 10 ++++++++++
 arch/arm64/kvm/hyp/pgtable.c     |  9 +++++++++
 arch/arm64/kvm/mmu.c             |  3 ++-
 arch/arm64/kvm/ptdump.c          |  2 +-
 5 files changed, 25 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
index 7f03e0e8a00c..9263df863e8e 100644
--- a/arch/arm64/include/asm/kvm_mmu.h
+++ b/arch/arm64/include/asm/kvm_mmu.h
@@ -336,6 +336,9 @@ static __always_inline u64 kvm_get_vttbr(struct kvm_s2_mmu *mmu)
  */
 static __always_inline void __load_stage2(struct kvm_s2_mmu *mmu)
 {
+	if (is_pvm_mode())
+		return;
+
 	write_sysreg(mmu->vtcr, vtcr_el2);
 	write_sysreg(kvm_get_vttbr(mmu), vttbr_el2);
 
diff --git a/arch/arm64/include/asm/kvm_pvm.h b/arch/arm64/include/asm/kvm_pvm.h
index 9d5117557870..bf1d21fef2fc 100644
--- a/arch/arm64/include/asm/kvm_pvm.h
+++ b/arch/arm64/include/asm/kvm_pvm.h
@@ -9,11 +9,21 @@
 
 #include <linux/types.h>
 
+#include <asm/pgtable-hwdef.h>
+
 struct kvm_vcpu;
 u64 kvm_rv_timer_get_reg(struct kvm_vcpu *vcpu, u64 regid);
 bool kvm_pvm_vgic_cpuif_access(struct kvm_vcpu *vcpu, u32 sysreg,
 			       bool is_write, u64 *val);
 
+#define PVM_SHADOW_S1_VA_BITS 48
+#define PVM_GKERNEL_VA_BITS 39
+#define PVM_SHADOW_S1_T0SZ (64 - PVM_GKERNEL_VA_BITS)
+#define PVM_PGTABLE_LEVELS(va) ARM64_HW_PGTABLE_LEVELS(va)
+#define PVM_SHADOW_S1_ADDR_MASK (BIT_ULL(PVM_SHADOW_S1_VA_BITS) - 1)
+#define PVM_SHADOW_S1_KERNEL_BASE \
+	(BIT_ULL(PVM_SHADOW_S1_VA_BITS) - BIT_ULL(PVM_GKERNEL_VA_BITS))
+
 bool kvm_pvm_vgic_vcpu_pending_irq(struct kvm_vcpu *vcpu);
 void kvm_pvm_vgic_flush_hwstate(struct kvm_vcpu *vcpu);
 
diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index 9c83837b184d..642735ad00c0 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -10,6 +10,7 @@
 #include <linux/bitfield.h>
 #include <linux/kvm_host.h>
 #include <asm/kvm_pgtable.h>
+#include <asm/kvm_pvm.h>
 #include <asm/stage2_pgtable.h>
 
 struct kvm_pgtable_walk_data {
@@ -946,6 +947,9 @@ static bool stage2_leaf_mapping_allowed(const struct kvm_pgtable_visit_ctx *ctx,
 {
 	u64 phys = stage2_map_walker_phys_addr(ctx, data);
 
+	if (is_pvm_mode() && ctx->level != KVM_PGTABLE_LAST_LEVEL)
+		return false;
+
 	if (data->force_pte && ctx->level < KVM_PGTABLE_LAST_LEVEL)
 		return false;
 
@@ -1585,6 +1589,11 @@ int __kvm_pgtable_stage2_init(struct kvm_pgtable *pgt, struct kvm_s2_mmu *mmu,
 	u32 sl0 = FIELD_GET(VTCR_EL2_SL0_MASK, vtcr);
 	s8 start_level = VTCR_EL2_TGRAN_SL0_BASE - sl0;
 
+	if (is_pvm_mode()) {
+		ia_bits = PVM_SHADOW_S1_VA_BITS;
+		start_level = 0;
+	}
+
 	pgd_sz = kvm_pgd_pages(ia_bits, start_level) * PAGE_SIZE;
 	pgt->pgd = (kvm_pteref_t)mm_ops->zalloc_pages_exact(pgd_sz);
 	if (!pgt->pgd)
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 0cebb55aed3c..bd9f1a8968cc 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -18,6 +18,7 @@
 #include <asm/cacheflush.h>
 #include <asm/kvm_arm.h>
 #include <asm/kvm_mmu.h>
+#include <asm/kvm_pvm.h>
 #include <asm/kvm_pgtable.h>
 #include <asm/kvm_pkvm.h>
 #include <asm/kvm_asm.h>
@@ -1021,7 +1022,7 @@ static void stage2_destroy_range(struct kvm_pgtable *pgt, phys_addr_t addr,
 
 static void kvm_stage2_destroy(struct kvm_pgtable *pgt)
 {
-	unsigned int ia_bits = VTCR_EL2_IPA(pgt->mmu->vtcr);
+	unsigned int ia_bits = is_pvm_mode() ? pgt->ia_bits : VTCR_EL2_IPA(pgt->mmu->vtcr);
 
 	stage2_destroy_range(pgt, 0, BIT(ia_bits));
 	KVM_PGT_FN(kvm_pgtable_stage2_destroy_pgd)(pgt);
diff --git a/arch/arm64/kvm/ptdump.c b/arch/arm64/kvm/ptdump.c
index 9f0aebacea5b..7021b3bcad22 100644
--- a/arch/arm64/kvm/ptdump.c
+++ b/arch/arm64/kvm/ptdump.c
@@ -322,7 +322,7 @@ void kvm_nested_s2_ptdump_create_debugfs(struct kvm_s2_mmu *mmu, int idx)
 void kvm_s2_ptdump_create_debugfs(struct kvm *kvm)
 {
 	/* pKVM handles the page-tables in the hypervisor */
-	if (is_protected_kvm_enabled())
+	if (is_protected_kvm_enabled() || is_pvm_mode())
 		return;
 
 	debugfs_create_file("stage2_page_tables", 0400, kvm->debugfs_dentry,

