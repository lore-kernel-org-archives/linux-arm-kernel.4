Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F067606A684
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qX750a7w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=fKmN+Ola;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=VSSU6OiR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Prt1/lqKJE65k4JPEcUYtr4Esh3f+T0tT6W4arVZNzI=; b=qX750a7wdRlBXcn4vzje6Zjrgp
	f4TJU1aYBGYPnCeFc0QNdi70YjLJuulrc839yJX6uSMSUl3bgXH2G95gGd2echplLD8W3gGxe6FSs
	mMz5AWp7rTJVupvvvND9GvfUCmCz1hQKYHW+m4aMGG8zXVdshXezrYwkst/p331NgkwCWi8QHGE4I
	7n2tTrUHjZfi5P7Msi9UurPurT7ZBtUmAdZl2CPUfd7mNTRMZI3SKGi2amZckRaMM4oDYJeQkayfd
	LVU9tmRV7TRkwxNAd3w/llH0sd5UWc9B/8OvNPAL8NNqZAdMuWBKy4NNW/o61pIxSroSJHBIcT3dD
	XAbseDqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD74-0000000C73O-3KsG;
	Wed, 23 Dec 2026 03:34:03 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5A-0000000C66Z-3Dwq
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:32:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=Prt1/lqKJE65k4JPEcUYtr4Esh3f+T0tT6W4arVZNzI=; b=fKmN+Ola6V0SZwoioLOtOddEVK
	JofUax44L4HfULJtjXnC24CToRsIhzWPDYEampmP0MUCsAzEq4Ii4Obr34qs11cXAOSeVkUPZ7poS
	XSQ7FjM5vAuN/W+xHH77wEgdQFp0LdT5QlHCnZzpM0XYnSfaJxG+voB5Cm2uKgh1oXRLCSuI3Hwgr
	qgU5XKqWFu7Y/aZ9L6LoiuQA84Ptoq5GZNn2AucdwkVfBB5jj/2/42isDWm45XmPQ87m2aXhwAWJr
	knPy/rkRalXK9vk2DY5GTkIbsuQ56HvQfVXy5WTaKa9RMbHUtjd6fynpOJh3c0iYev7HfQybrqlQM
	5IBuWj9g==;
Received: from canpmsgout05.his.huawei.com ([113.46.200.220])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD53-0000000735T-1ky4
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:03 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Prt1/lqKJE65k4JPEcUYtr4Esh3f+T0tT6W4arVZNzI=;
	b=VSSU6OiRj9vcb3DCI2Dd8Nb463kpu9jS7Q9QZ06qkOg2bJ7JNKQ6vDNw+XmC5/Ws/eBONGIIH
	VPJng1Ii1zvrGdNU/bhRXXVjvesVYFNnzFVbH9NjtWmjMW8FKShE72hu/zyszT3aHczle3HgZEf
	x2mvS45cTIHHNms1ZY5vac4=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYt75LTz12LDM;
	Wed, 23 Dec 2026 11:30:10 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 950BA4056E;
	Wed, 23 Dec 2026 11:31:44 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:42 +0800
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
Subject: [RFC PATCH 46/86] KVM: arm64: pvm: Use EL1 TLB maintenance for shadow tables
Date: Wed, 23 Dec 2026 11:28:54 +0800
Message-ID: <20261223032939.2588-47-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261223_033159_019477_30617615 
X-CRM114-Status: GOOD (  10.03  )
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

The VHE callbacks switch EL2 state to invalidate stage-2 translations.
Handle PVM before that switch, as the host runs at EL1.

One IPA can be mapped at several VAs. Even for an IPA or range
request, invalidate all EL1 stage-1 translations for the current VMID.
Use TLBI VMALLE1 for local IPA requests and TLBI VMALLE1IS to
broadcast across the Inner Shareable domain (DDI0487M.c C5.5.77 and
C5.5.78, Arm ARM, R_QRNJC).

Complete broadcasts with __tlbi_sync_s1ish_kernel() so affected CPUs
get the arm64 TLBI erratum workaround.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/vhe/tlb.c | 37 ++++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/arch/arm64/kvm/hyp/vhe/tlb.c b/arch/arm64/kvm/hyp/vhe/tlb.c
index 33ac9a8c954e..d6ecc65fb54a 100644
--- a/arch/arm64/kvm/hyp/vhe/tlb.c
+++ b/arch/arm64/kvm/hyp/vhe/tlb.c
@@ -9,6 +9,7 @@
 #include <asm/kvm_hyp.h>
 #include <asm/kvm_mmu.h>
 #include <asm/tlbflush.h>
+#include <asm/virt.h>
 
 struct tlb_inv_context {
 	struct kvm_s2_mmu	*mmu;
@@ -89,11 +90,24 @@ static void exit_vmid_context(struct tlb_inv_context *cxt)
 	local_irq_restore(cxt->flags);
 }
 
+static void pvm_tlb_flush_all(void)
+{
+	dsb(ishst);
+	__tlbi(vmalle1is);
+	__tlbi_sync_s1ish_kernel();
+	isb();
+}
+
 void __kvm_tlb_flush_vmid_ipa(struct kvm_s2_mmu *mmu,
 			      phys_addr_t ipa, int level)
 {
 	struct tlb_inv_context cxt;
 
+	if (is_pvm_mode()) {
+		pvm_tlb_flush_all();
+		return;
+	}
+
 	dsb(ishst);
 
 	/* Switch to requested VMID */
@@ -125,6 +139,14 @@ void __kvm_tlb_flush_vmid_ipa_nsh(struct kvm_s2_mmu *mmu,
 {
 	struct tlb_inv_context cxt;
 
+	if (is_pvm_mode()) {
+		dsb(nshst);
+		__tlbi(vmalle1);
+		dsb(nsh);
+		isb();
+		return;
+	}
+
 	dsb(nshst);
 
 	/* Switch to requested VMID */
@@ -157,6 +179,11 @@ void __kvm_tlb_flush_vmid_range(struct kvm_s2_mmu *mmu,
 	struct tlb_inv_context cxt;
 	unsigned long stride;
 
+	if (is_pvm_mode()) {
+		pvm_tlb_flush_all();
+		return;
+	}
+
 	/*
 	 * Since the range of addresses may not be mapped at
 	 * the same level, assume the worst case as PAGE_SIZE
@@ -184,6 +211,11 @@ void __kvm_tlb_flush_vmid(struct kvm_s2_mmu *mmu)
 {
 	struct tlb_inv_context cxt;
 
+	if (is_pvm_mode()) {
+		pvm_tlb_flush_all();
+		return;
+	}
+
 	dsb(ishst);
 
 	/* Switch to requested VMID */
@@ -213,6 +245,11 @@ void __kvm_flush_cpu_context(struct kvm_s2_mmu *mmu)
 
 void __kvm_flush_vm_context(void)
 {
+	if (is_pvm_mode()) {
+		pvm_tlb_flush_all();
+		return;
+	}
+
 	dsb(ishst);
 	__tlbi(alle1is);
 	__tlbi_sync_s1ish_hyp();

