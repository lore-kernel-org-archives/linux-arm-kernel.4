Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E636606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KYxigInj;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FsaLHil7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Xs/7cheoHUndEhYYYmAFT6cd+ss7/3GDMjvRXXtxmjM=; b=KYxigInjSRsBk/
	5Ol1M31HUio/5DcxPSfJ0pgDn+6JYbBaiK88WRwC3Or+8Fjo4FdKlGS8JVWEoHEZB2rAgdemkdgK9
	J/wa0dLLA8GrP8n9jeJVZSrOikwDrNSZ/Rnyil93wbC8VhnoDo8J4TqkNLNDztVMVOzlJ9Lo9hY6F
	ZUawGS3by++2Kqs2JKeXAi9/kJMx+GGZSxUpXJqmOqUUCyjs35YoOD3Rev3kLp6OTBgRclSWsK5GU
	h00Ayos0xR2OsqnS+wTt7RgdC1w2Sb44Wi81yX1INGeG8F/vYq6nqT7fQi6bLwcH3FdprztcMqKRv
	BW+KeI8/pCa6ukzmLB9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUV5-000000050NO-2PXR;
	Mon, 07 Dec 2026 08:55:11 +0000
Received: from out-180.mta0.migadu.com ([2001:41d0:1004:224b::b4] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUUu-0000000508N-2SrN
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 08:55:04 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=y2qu9GCsJIrUxdYzqp2sHqrzhWVH8eCKbU9E+0i8U0k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796633698; v=1; x=1797238498;
 b=FsaLHil7IQIJ2Db8bn/VjMr3ZiuiP5Xvs9OKTuClfBPjtvA3708fCkg+XypkQP5ZcOUK69no
 latEpHViF7NTHANbjRX4omsNV4ZKaAeHKGaA1j2mZhti+d85dcf4EAUDpn04zhrKNM3WpyXzbgg
 vKOzcuWj9a21uSaDhJLx/VQ0=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 9bc3842a7ec2c5df;
	Mon, 07 Dec 2026 08:54:58 +0000
X-Mizu-Trace-ID: 9bc3842a7ec2c5df
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Martijn Bogaard <martijnbogaard@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/3] KVM: arm64: Remove map_donated_memory_noclear()
Date: Mon,  7 Dec 2026 08:54:55 +0000
Message-ID: <20261207085456.3756860-3-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207085456.3756860-1-fuad.tabba@linux.dev>
References: <20261207085456.3756860-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_005500_828910_25E4698E 
X-CRM114-Status: GOOD (  10.25  )
X-Spam-Score: -2.1 (--)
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

map_donated_memory_noclear() translates and donates the PGD for
__pkvm_init_vm(), its only caller. Its page-alignment test is covered
by the PGD alignment check that runs before it.

Remove it. Translate pgd_hva first, so that the alignment check tests
the translated pointer rather than cast a __kern one, and donate the
PGD from __pkvm_init_vm() itself. A failed donation now returns the
error from __pkvm_host_donate_hyp() rather than -ENOMEM.

Suggested-by: Vincent Donnefort <vdonnefort@google.com>
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 arch/arm64/kvm/hyp/nvhe/pkvm.c | 25 +++++--------------------
 1 file changed, 5 insertions(+), 20 deletions(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
index 03e530e15b4a2..4d2b9b4c678a4 100644
--- a/arch/arm64/kvm/hyp/nvhe/pkvm.c
+++ b/arch/arm64/kvm/hyp/nvhe/pkvm.c
@@ -748,20 +748,6 @@ static size_t pkvm_get_hyp_vm_size(unsigned int nr_vcpus)
 		size_mul(sizeof(struct pkvm_hyp_vcpu *), nr_vcpus));
 }
 
-static void *map_donated_memory_noclear(void __kern *host_va, size_t size)
-{
-	void *va = kern_hyp_va_host(host_va);
-
-	if (!PAGE_ALIGNED(va))
-		return NULL;
-
-	if (__pkvm_host_donate_hyp(hyp_virt_to_pfn(va),
-				   PAGE_ALIGN(size) >> PAGE_SHIFT))
-		return NULL;
-
-	return va;
-}
-
 static void __unmap_donated_memory(void *va, size_t size)
 {
 	kvm_flush_dcache_to_poc(va, size);
@@ -903,7 +889,7 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
 	size_t vm_size, pgd_size;
 	unsigned int nr_vcpus;
 	pkvm_handle_t handle;
-	void *pgd = NULL;
+	void *pgd;
 	int ret;
 
 	ret = hyp_pin_shared_mem(host_kvm, host_kvm + 1);
@@ -924,7 +910,8 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
 
 	vm_size = pkvm_get_hyp_vm_size(nr_vcpus);
 	pgd_size = kvm_pgtable_stage2_pgd_size(host_mmu.arch.mmu.vtcr);
-	if (!IS_ALIGNED((unsigned long)pgd_hva, pgd_size)) {
+	pgd = kern_hyp_va_host(pgd_hva);
+	if (!IS_ALIGNED((unsigned long)pgd, pgd_size)) {
 		ret = -EINVAL;
 		goto err_unpin_kvm;
 	}
@@ -935,10 +922,8 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
 		goto err_unpin_kvm;
 	}
 
-	ret = -ENOMEM;
-
-	pgd = map_donated_memory_noclear(pgd_hva, pgd_size);
-	if (!pgd)
+	ret = __pkvm_host_donate_hyp(hyp_virt_to_pfn(pgd), pgd_size >> PAGE_SHIFT);
+	if (ret)
 		goto err_free_hyp_vm;
 
 	init_pkvm_hyp_vm(host_kvm, hyp_vm, nr_vcpus, handle);
-- 
2.47.3


