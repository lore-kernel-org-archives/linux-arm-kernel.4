Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8A8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 05:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KqAg2CKV;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=bOz5ANx6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AHVhPDiL1Rc68GCZ8wBfQ+jlJWsIW1gCAp6NNthz9Is=; b=KqAg2CKV7EQoo0xMWRLYEijqRX
	qPkyl/bTobF2jcvJaais/1hRiUTaxl5+p8BsHmtTzeTQCrFUvLJ+029TmAyeq9786WDjDckTVLVJW
	aIbEVAJj95plHtDR4GDpX/JKzCT7PBjByW5TR3/1QvYLPaukKSaFGXBHXRro1W0lztn5AVm1Lb9gm
	7MD4kRpA7L+VXxCGzNqaIyjCHSa3RxTB0yYgr4VoUz+/uSTRLcCTH966tDSVlIYspI8bq5z4s//E5
	RhZ2ISqdZ17k6KXsaFsthBegEwPVJkPUJ3xvdRNJJJfGPiLjIbigve3Y0we4tuT6KtAR1jCcsH/MS
	JJOPNqog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDD4-0000000CBCf-3uQB;
	Wed, 23 Dec 2026 03:40:14 +0000
Received: from canpmsgout05.his.huawei.com ([113.46.200.220])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD6H-0000000C6bg-1bIB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:33:14 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=AHVhPDiL1Rc68GCZ8wBfQ+jlJWsIW1gCAp6NNthz9Is=;
	b=bOz5ANx6Q+ANUKgfIaeISQOxPQf0mLRAPYXjVmpOIlDfxeczBKoNPgPG3CVGWAEmMlB9tI8Z4
	xACxwExym5A7Asf58NEYYB/HkNBngvk9te7FNPh/6Inv3u3JXbEFoIjiNuSfTTlXAsWpQw+YYWD
	U18538lZ97xdBwlJoy/N5wc=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jvHbY5sG1z12LDM;
	Wed, 23 Dec 2026 11:31:37 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 6A63740538;
	Wed, 23 Dec 2026 11:33:11 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:33:09 +0800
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
Subject: [RFC PATCH 86/86] KVM: arm64: pvm: Limit TLB maintenance after a shadow leaf fault
Date: Wed, 23 Dec 2026 11:29:34 +0800
Message-ID: <20261223032939.2588-87-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193313_761502_BFFBFF46 
X-CRM114-Status: GOOD (  13.30  )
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

Relaxing permissions on a guest kernel page invalidates the faulting
VA. The subsequent context flush in pvm_vm_mem_abort() is redundant if
the kernel run root is unchanged.

Compare the last PGD entry in the kernel run root before replacing it.
A change there can affect the entire subtree. Keep the context flush
in that case and on -EAGAIN, where the outcome of the update is
uncertain.

Otherwise, invalidate only the faulting VA unless the permission
update has already done so.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/mmu.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index e0d4b257184f..023786c5d9dc 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -27,6 +27,7 @@
 
 #include "trace.h"
 #include "pvm/mmu.h"
+#include "pvm/tlbi.h"
 
 static struct kvm_pgtable *hyp_pgtable;
 static DEFINE_MUTEX(kvm_hyp_pgd_mutex);
@@ -2504,12 +2505,21 @@ static int pvm_vm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
 		kvm_pvm_rmap_check(s2fd->mmu, addr, gfn);
 	kvm_pvm_rmap_end(s2fd->mmu);
 
-	if (s2fd->s1 && kvm_pvm_is_kernel_va(addr) && !ret)
-		kvm_pvm_set_kern_pgd(vcpu->arch.skern_mmu,
-				     READ_ONCE(pgt->pgd[PTRS_PER_PGD - 1]));
-	if ((!ret || ret == -EAGAIN) &&
-	    (!tlb_flushed || (s2fd->s1 && kvm_pvm_is_kernel_va(addr))))
-		kvm_call_hyp(__kvm_tlb_flush_vmid, s2fd->mmu);
+	if (!ret || ret == -EAGAIN) {
+		bool root_changed = false;
+
+		if (s2fd->s1 && kvm_pvm_is_kernel_va(addr) && !ret) {
+			struct kvm_pvm_mmu *mmu = vcpu->arch.skern_mmu;
+			kvm_pte_t entry = READ_ONCE(pgt->pgd[PTRS_PER_PGD - 1]);
+
+			root_changed = pgd_val(READ_ONCE(mmu->kern_pgd[PTRS_PER_PGD - 1])) != entry;
+			kvm_pvm_set_kern_pgd(mmu, entry);
+		}
+		if (root_changed || ret == -EAGAIN)
+			kvm_call_hyp(__kvm_tlb_flush_vmid, s2fd->mmu);
+		else if (!tlb_flushed)
+			kvm_pvm_flush_shadow_tlb_ipa(s2fd->mmu, addr, 3);
+	}
 out_unlock:
 	kvm_release_faultin_page(kvm, s2vi.page, !!ret, prot & KVM_PGTABLE_PROT_W);
 	read_unlock(&kvm->mmu_lock);

