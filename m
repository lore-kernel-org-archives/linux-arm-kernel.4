Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE90606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j7vCGjHE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=SN+PDLcS;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=mjrmOQvP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Xp4fU5IVGbBmuAT/0mqnGdl76701wG/pa+bRj1kRzFg=; b=j7vCGjHEhTdaca3fG1Gok20FN1
	reTnYydedTKwKHj/D+QZfQii0Y88eTHVDUXxXnANglOabVSftEbqCUM8tDB9ZeuNhbhprk+ghAZzo
	8/PNLSS0dnzbVg3lcIX70tKa8S4Nn4MHOWMArKVzkKxeIqD3jDivHJnx0IhEjbXKeS0qW1RyvuRAs
	SkSJ156yPRCPWGT1A1/u6RJM4TAhcU7MuSdtWi2uDtqdt6JM4LKSuqAgD8so33xVrp6fhpec1GOOD
	AO4DLTpRBPOi9mZvQ85RPxGjYb+WxRkcm0hr8eqC8gQcHh42UqQOa05M0b/bpv9hPKx9P4wVn2LBj
	UZLXJBvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD7M-0000000C7Vv-0Q9x;
	Wed, 23 Dec 2026 03:34:20 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5I-0000000C6BQ-0aiS
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:32:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=Xp4fU5IVGbBmuAT/0mqnGdl76701wG/pa+bRj1kRzFg=; b=SN+PDLcSkQG3rBf2Idj0TXfZVt
	ZTNHn9W1crO4OTz9LHrS5GWey7k+2b83aqnoehj33DfDFbqgtl0i5TciocurcTiFoYvHxOI7j8B7I
	FUWV0jQoZX07vsMl8nCQHW1d3KDgJE/AwPgpgTCgZo2WOG12UqDYCiZQepSiLlf7YRzD5lcpS5CH2
	9SN8vV71mI5+VpnBFRZaIKpyXIU1eE4ZI/YgToXT0iU9rEQgSrpgvOKBq8TK7BeakPz9Uv6oHig8e
	H357kSQcsuqOdNbYrFPITMgujgyJt8acGpyxDNzwFC/mFuRC4mqr1wnNIX/v7ITN4DpoWYoq38TwZ
	se0wlGdg==;
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5C-0000000BrfC-1SHh
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:09 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Xp4fU5IVGbBmuAT/0mqnGdl76701wG/pa+bRj1kRzFg=;
	b=mjrmOQvPgzCU4YRz5ntVRZZ1iSPiHlVlbQEomPohlfXnnd5wz1sjAeA3f/jx3SqB0O13ElIbj
	E/rCox0Rvoi00fscTC0gOeIqeeG6tzn7b69/GojzzOnJzxqCW701vju2q9M7ZPjJjpaa6k2LWTt
	JyJTG5YEtrOi5mqm86Pmzlo=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYt2bB1zpStt;
	Wed, 23 Dec 2026 11:30:10 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 22C0E40575;
	Wed, 23 Dec 2026 11:32:02 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:59 +0800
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
Subject: [RFC PATCH 54/86] KVM: arm64: pvm: Invalidate shadow aliases on host mapping changes
Date: Wed, 23 Dec 2026 11:29:02 +0800
Message-ID: <20261223032939.2588-55-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261223_033207_257857_D2C752E8 
X-CRM114-Status: GOOD (  11.07  )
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

A GFN can be reachable through several guest VAs. A stage-2 GFN
range walk alone cannot withdraw those aliases when host backing
or a memslot changes.

Until KVM can find every alias of a GFN, discard the VM's identity,
user and kernel mappings even when only one backing page changes.
Complete TLB maintenance before the old backing can be reused.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/mmu.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index ba20fc975465..d133b656c769 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1215,9 +1215,13 @@ void stage2_unmap_vm(struct kvm *kvm)
 	mmap_read_lock(current->mm);
 	write_lock(&kvm->mmu_lock);
 
-	slots = kvm_memslots(kvm);
-	kvm_for_each_memslot(memslot, bkt, slots)
-		stage2_unmap_memslot(kvm, memslot);
+	if (is_pvm_mode()) {
+		kvm_pvm_unmap_all(kvm, true);
+	} else {
+		slots = kvm_memslots(kvm);
+		kvm_for_each_memslot(memslot, bkt, slots)
+			stage2_unmap_memslot(kvm, memslot);
+	}
 
 	kvm_nested_s2_unmap(kvm, true);
 
@@ -2903,6 +2907,11 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
 	if (!kvm->arch.mmu.pgt)
 		return false;
 
+	if (is_pvm_mode()) {
+		kvm_pvm_unmap_all(kvm, may_block);
+		return false;
+	}
+
 	kvm_stage2_unmap_range(&kvm->arch.mmu, gpa, size, may_block);
 	kvm_nested_unmap_cipa_range(kvm, gpa, size, may_block);
 
@@ -3220,8 +3229,12 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
 	phys_addr_t size = slot->npages << PAGE_SHIFT;
 
 	write_lock(&kvm->mmu_lock);
-	kvm_stage2_unmap_range(&kvm->arch.mmu, gpa, size, true);
-	kvm_nested_unmap_cipa_range(kvm, gpa, size, true);
+	if (is_pvm_mode()) {
+		kvm_pvm_unmap_all(kvm, true);
+	} else {
+		kvm_stage2_unmap_range(&kvm->arch.mmu, gpa, size, true);
+		kvm_nested_unmap_cipa_range(kvm, gpa, size, true);
+	}
 	write_unlock(&kvm->mmu_lock);
 }
 

