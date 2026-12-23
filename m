Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E5A606A693
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2/i7rz5V;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=jmfovD6E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rfiSmfA3gqX0yhFet+UfohjQaSpKLNiomhiChnQc48o=; b=2/i7rz5VJEH5xN0sLuIj61CEhV
	wTXCHJlHX5d0OD/tnRJjeneJT/1Z3YgWRI4p5UvDmGJUaMAPh5syRS6yg06jO9X2KvYpYdezSfiqX
	U2moXMszODJCEunPB/IxQi/I/P9MoogYkDOz3L2bQ0zHmPb5jG1ArfBGMjKMdnLu3H0Ju4XPzXP2R
	P/9ummz5b8Qk48BDeK+/SfnIW7FQPqdIgjzijZv15ubjqw6/KJsGygqep2wyhZly00NNH6AxSE4ik
	72b/w4zmR3pt5Wwjsa+sL5K2Uq4e0zmXYuGH43aMoI7qXHOugrprkkrZLCZ+Z7UuvqCY2/L8hTj+5
	9Bj1xqcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD6w-0000000C6uv-1TAz;
	Wed, 23 Dec 2026 03:33:54 +0000
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD4q-0000000C5xp-1q0o
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:31:55 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=rfiSmfA3gqX0yhFet+UfohjQaSpKLNiomhiChnQc48o=;
	b=jmfovD6Eq96I/c61ZVzATtvTnWyQLS1DCyE4QHAOB4/Gj2URjgof/HTv/M24Inv4U+qY1/loB
	PDW00tccD76S2TFnRHc2uccwBVww3+UvMBMnffEoTZ2Vm8dWoiQW8PFz+SGFhhMdBqcUwJLw8gn
	ugUki6Kai1I8pDju2hntsSk=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYV5VSZzpTJb;
	Wed, 23 Dec 2026 11:29:50 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 8B69140538;
	Wed, 23 Dec 2026 11:31:42 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:40 +0800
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
Subject: [RFC PATCH 45/86] KVM: arm64: pvm: Encode shadow permissions in stage-1 descriptors
Date: Wed, 23 Dec 2026 11:28:53 +0800
Message-ID: <20261223032939.2588-46-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193153_343405_B97D6C59 
X-CRM114-Status: GOOD (  19.44  )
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

A guest kernel page can be executable at EL1 with UXN set. Copying UXN
to the shadow leaf would prevent the kernel from executing that page,
as both guest modes run at physical EL0. PXN controls execution at EL1
(Arm ARM, R_RBDFT and R_LWPVL).

Encode the union of guest EL0 and EL1 permissions in the shadow leaf.
Leave UXN clear if either mode can execute the page and test UXN when
checking for executable mappings.

The CPU walks the shadow tables at stage 1. Use stage-1 encodings for
data access, memory type and the access flag. When relaxing
permissions, preserve existing write access.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_pgtable.h |  10 ++-
 arch/arm64/kvm/hyp/pgtable.c         | 105 ++++++++++++++++++++++++---
 2 files changed, 103 insertions(+), 12 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_pgtable.h b/arch/arm64/include/asm/kvm_pgtable.h
index 1c9c57cd6ae4..d2ab7ee914a6 100644
--- a/arch/arm64/include/asm/kvm_pgtable.h
+++ b/arch/arm64/include/asm/kvm_pgtable.h
@@ -83,6 +83,11 @@ typedef u64 kvm_pte_t;
 #define KVM_PTE_LEAF_ATTR_LO_S1_SH	GENMASK(9, 8)
 #define KVM_PTE_LEAF_ATTR_LO_S1_SH_IS	3
 #define KVM_PTE_LEAF_ATTR_LO_S1_AF	BIT(10)
+#define KVM_PTE_LEAF_ATTR_LO_S1_NG	BIT(11)
+#define KVM_PTE_LEAF_ATTR_LO_S1_AP_EL0_RW	1
+#define KVM_PTE_LEAF_ATTR_LO_S1_AP_EL0_RO	3
+#define KVM_PTE_LEAF_ATTR_LO_S1_AP_EL0_NONE	2
+#define KVM_PTE_LEAF_ATTR_LO_S1_AP2	BIT(7)
 
 #define KVM_PTE_LEAF_ATTR_LO_S2_MEMATTR	GENMASK(5, 2)
 #define KVM_PTE_LEAF_ATTR_LO_S2_S2AP_R	BIT(6)
@@ -294,6 +299,9 @@ enum kvm_pgtable_prot {
 	KVM_PGTABLE_PROT_SW3			= BIT(58),
 };
 
+/* Access flag for PVM stage-1 shadow leaves. */
+#define KVM_PGTABLE_PROT_AF	BIT(8)
+
 #define KVM_PGTABLE_PROT_RW	(KVM_PGTABLE_PROT_R | KVM_PGTABLE_PROT_W)
 #define KVM_PGTABLE_PROT_RWX	(KVM_PGTABLE_PROT_RW | KVM_PGTABLE_PROT_X)
 
@@ -793,7 +801,7 @@ bool kvm_pgtable_stage2_test_clear_young(struct kvm_pgtable *pgt, u64 addr,
  * relax the permissions in that entry according to the read, write and
  * execute permissions specified by @prot. No permissions are removed, and
  * TLB invalidation is performed after updating the entry. Software bits cannot
- * be set or cleared using kvm_pgtable_stage2_relax_perms().
+ * be changed.
  *
  * Return: 0 on success, negative error code on failure.
  */
diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index 642735ad00c0..70a4cea5b9ad 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -11,8 +11,10 @@
 #include <linux/kvm_host.h>
 #include <asm/kvm_pgtable.h>
 #include <asm/kvm_pvm.h>
+#include <asm/memory.h>
 #include <asm/stage2_pgtable.h>
 
+
 struct kvm_pgtable_walk_data {
 	struct kvm_pgtable_walker	*walker;
 
@@ -747,6 +749,65 @@ static int stage2_set_prot_attr(struct kvm_pgtable *pgt, enum kvm_pgtable_prot p
 	return 0;
 }
 
+static int pvm_s1_set_prot_attr(enum kvm_pgtable_prot prot,
+				kvm_pte_t *ptep)
+{
+	bool device = prot & KVM_PGTABLE_PROT_DEVICE;
+	bool write = prot & KVM_PGTABLE_PROT_W;
+	bool read = prot & KVM_PGTABLE_PROT_R;
+	u32 mtype;
+	u32 ap;
+	kvm_pte_t attr;
+
+	if (prot & KVM_PGTABLE_PROT_NORMAL_NC)
+		mtype = MT_NORMAL_NC;
+	else if (device)
+		mtype = MT_DEVICE_nGnRnE;
+	else
+		mtype = MT_NORMAL;
+
+	if (device && (prot & KVM_PGTABLE_PROT_X))
+		return -EINVAL;
+
+	if (write && !read)
+		return -EINVAL;
+
+	/*
+	 * The caller supplies the union of the virtual EL0/EL1 permissions.
+	 * Project data access onto physical EL0, retaining no-data-access
+	 * leaves for execute-only mappings. E0PD1 isolates the kernel window.
+	 */
+	if (!read)
+		ap = KVM_PTE_LEAF_ATTR_LO_S1_AP_EL0_NONE;
+	else
+		ap = write ? KVM_PTE_LEAF_ATTR_LO_S1_AP_EL0_RW :
+			     KVM_PTE_LEAF_ATTR_LO_S1_AP_EL0_RO;
+
+	attr = FIELD_PREP(KVM_PTE_LEAF_ATTR_LO_S1_ATTRIDX, mtype);
+	attr |= FIELD_PREP(KVM_PTE_LEAF_ATTR_LO_S1_AP, ap);
+	attr |= FIELD_PREP(KVM_PTE_LEAF_ATTR_LO_S1_SH,
+			   KVM_PTE_LEAF_ATTR_LO_S1_SH_IS);
+	/*
+	 * A leaf executable by either guest privilege stays executable
+	 * at EL0: the virtual EL1 consumes the UXN bit too.
+	 */
+	if (!(prot & KVM_PGTABLE_PROT_X)) {
+		attr |= KVM_PTE_LEAF_ATTR_HI_S1_PXN;
+		attr |= KVM_PTE_LEAF_ATTR_HI_S1_UXN;
+	}
+	if (prot & KVM_PGTABLE_PROT_AF)
+		attr |= KVM_PTE_LEAF_ATTR_LO_S1_AF;
+	attr |= prot & KVM_PTE_LEAF_ATTR_HI_SW;
+
+	*ptep = attr;
+	return 0;
+}
+
+/*
+ * PVM installs only 4 KiB leaves and does not reach the block-split
+ * path that uses this decoder and creates unlinked child tables.
+ * Both helpers therefore handle stage-2 attributes only.
+ */
 enum kvm_pgtable_prot kvm_pgtable_stage2_pte_prot(kvm_pte_t pte)
 {
 	enum kvm_pgtable_prot prot = pte & KVM_PTE_LEAF_ATTR_HI_SW;
@@ -928,7 +989,11 @@ static bool stage2_pte_cacheable(struct kvm_pgtable *pgt, kvm_pte_t pte)
 
 static bool stage2_pte_executable(kvm_pte_t pte)
 {
-	enum kvm_pgtable_prot prot = kvm_pgtable_stage2_pte_prot(pte);
+	enum kvm_pgtable_prot prot;
+
+	if (is_pvm_mode())
+		return !(pte & KVM_PTE_LEAF_ATTR_HI_S1_UXN);
+	prot = kvm_pgtable_stage2_pte_prot(pte);
 
 	return prot & (KVM_PGTABLE_PROT_UX | KVM_PGTABLE_PROT_PX);
 }
@@ -1119,7 +1184,10 @@ int kvm_pgtable_stage2_map(struct kvm_pgtable *pgt, u64 addr, u64 size,
 	if (WARN_ON((pgt->flags & KVM_PGTABLE_S2_IDMAP) && (addr != phys)))
 		return -EINVAL;
 
-	ret = stage2_set_prot_attr(pgt, prot, &map_data.attr);
+	if (is_pvm_mode())
+		ret = pvm_s1_set_prot_attr(prot, &map_data.attr);
+	else
+		ret = stage2_set_prot_attr(pgt, prot, &map_data.attr);
 	if (ret)
 		return ret;
 
@@ -1370,19 +1438,34 @@ int kvm_pgtable_stage2_relax_perms(struct kvm_pgtable *pgt, u64 addr,
 	if (prot & KVM_PTE_LEAF_ATTR_HI_SW)
 		return -EINVAL;
 
-	if (prot & KVM_PGTABLE_PROT_R)
-		set |= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_R;
-
-	if (prot & KVM_PGTABLE_PROT_W)
-		set |= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W;
+	if (is_pvm_mode()) {
+		kvm_pte_t attr;
 
-	if (prot & KVM_PGTABLE_PROT_X) {
-		ret = stage2_set_xn_attr(prot, &xn);
+		ret = pvm_s1_set_prot_attr(prot, &attr);
 		if (ret)
 			return ret;
+		/* Grants must not revoke an existing write permission. */
+		if (prot & KVM_PGTABLE_PROT_R)
+			set |= FIELD_PREP(KVM_PTE_LEAF_ATTR_LO_S1_AP, 1);
+		if (prot & KVM_PGTABLE_PROT_W)
+			clr |= KVM_PTE_LEAF_ATTR_LO_S1_AP2;
+		clr |= ~attr & (KVM_PTE_LEAF_ATTR_HI_S1_UXN |
+				KVM_PTE_LEAF_ATTR_HI_S1_PXN);
+	} else {
+		if (prot & KVM_PGTABLE_PROT_R)
+			set |= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_R;
+
+		if (prot & KVM_PGTABLE_PROT_W)
+			set |= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W;
 
-		set |= xn & KVM_PTE_LEAF_ATTR_HI_S2_XN;
-		clr |= ~xn & KVM_PTE_LEAF_ATTR_HI_S2_XN;
+		if (prot & KVM_PGTABLE_PROT_X) {
+			ret = stage2_set_xn_attr(prot, &xn);
+			if (ret)
+				return ret;
+
+			set |= xn & KVM_PTE_LEAF_ATTR_HI_S2_XN;
+			clr |= ~xn & KVM_PTE_LEAF_ATTR_HI_S2_XN;
+		}
 	}
 
 	ret = stage2_update_leaf_attrs(pgt, addr, 1, set, clr, NULL, &level, flags);

