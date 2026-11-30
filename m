Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF5A606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PURIJnpJ;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=e/R1BGWH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+TfIaXXstIp3AqBvE34fYtIJZylPoWuxLaBq6CWofpw=; b=PURIJnpJmkpgCte57S4FRZOkcE
	8+58lOiZqOiDO5gkiO4tDAmZ/1/nwn2Pb1YVh5XL6Ib7YHYhtgvbgJquwlbb+4xlqDi0kgDl/olSa
	tAXfDUAHR+MxNCzPnxayJm7HfQM0QCGAh8CZwyoUGCAtDZoVCho5YElcsx9dmYG4gLkCHZfaskFpS
	KHUZFIGcVGO//5N+KDAACIenVXklYL3hGRnDeq4IZURQuOfzj4zqNTyn/RcgAAXwMzvuV9C1TDIVb
	Ha2I6CYUXZqoGtwl0oLXpPg9Fk1Nh7Ii8YkLa6ivN4YhnYVFgsOCH1xh5h8OWIT2xDsOlTeR7ov6J
	AdM2UnEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2PD-00000004u8s-3bAG;
	Mon, 30 Nov 2026 14:30:59 +0000
Received: from out-69.mta0.migadu.com ([2001:41d0:1004:224b::45] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2P6-00000004u7z-38KW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 14:30:57 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=6WMgm9aAfDPZtJF9dJpctELJ5VdIiIiDkLePYxTUmi0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796049051; v=1; x=1796653851;
 b=e/R1BGWHt9q0+bGbRHbW9mbsDAeUAkfKdGoHyl7fr9jVdgPwG+1+KyYaIEh2tAGciXiNRsMw
 iPhKEBFqmJHjWdBD/Bogxb1gkI6C16ZiMkMKU1j9bp5jIIYU9wZR/NmpZ4/yAUOST/QuAAyQjkQ
 taAU4HqJFR6aryb6T6l3RENM=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by mta12.migadu.com with ESMTPS id f03428641b39d119;
	Mon, 30 Nov 2026 14:30:47 +0000
X-Mizu-Trace-ID: f03428641b39d119
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: ljs@kernel.org,
	leo.bras@arm.com,
	maz@kernel.org,
	oupton@kernel.org,
	fuad.tabba@linux.dev,
	joey.gouly@arm.com,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	rkeilty@meta.com,
	atish.patra@linux.dev,
	dgreid@meta.com
Cc: Usama Arif <usama.arif@linux.dev>
Subject: [PATCH v2] KVM: arm64: Size the stage-2 memcache from kvm_mmu_cache_min_pages()
Date: Mon, 30 Nov 2026 06:30:39 -0800
Message-ID: <20261130143039.867874-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_063053_872168_6D0EE998 
X-CRM114-Status: GOOD (  16.19  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When fewer than kvm_mmu_cache_min_pages() pages are left, a stage-2
fault that may need new tables refills the vCPU's memcache to
KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE, 40 on arm64. A map allocates at most
one table per level below the preallocated root, which is
kvm_mmu_cache_min_pages() and at most 3 pages. Only vCPU destruction
frees the memcache, so whatever a refill leaves unused stays allocated:
up to 2.5 MiB per vCPU with 64 KiB pages. On a 64 KiB host running 101
VMs with 4 vCPUs and 1 GiB each, the memcaches held 986 MiB, against
25 MiB of stage-2 tables in use.

Size the memcache at twice the largest kvm_mmu_cache_min_pages() of the
VM's stage-2s instead, so that each refill covers at least two
worst-case maps. With NV, the vCPU's memcache also feeds the shadow
stage-2s, and a memcache's capacity can't change once used, so record
the largest value as each stage-2 is initialised. The VM's stage-2 is
set up at VM creation and the first shadow stage-2s by the first
KVM_ARM_VCPU_INIT, before any vCPU can fault, and later shadow stage-2s
have the same size. kvm_phys_addr_ioremap()'s temporary memcache uses
the same capacity, so arm64 no longer uses the value of
KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE.

With a 48-bit IPA, the capacity is 4 pages with 16 KiB and 64 KiB pages
and 6 with 4 KiB pages; with the default 40-bit IPA, 2 and 4. On the
host above and on a production host also running 101 VMs with 4 vCPUs
each, both with 64 KiB pages and 48-bit IPA VMs:

                     memcaches                saved
                     before      after
  host above         986 MiB     81 MiB       905 MiB
  production host    869 MiB     <= 101 MiB   >= 768 MiB

A memcache now refills at most once every two tables, as a capacity of
4 does with 4 KiB pages and a 48-bit IPA. Measured that way, per fault
for the median vCPU, one VM at a time:

                                        40           4
  2M blocks split under dirty logging   4.9-5.1 us   4.9-5.0 us
  1G block split, then refaulted        2.7-2.8 us   2.8 us
  every fault allocating a table        4.0-4.1 us   3.7-4.1 us

Suggested-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 arch/arm64/include/asm/kvm_host.h |  2 ++
 arch/arm64/kvm/mmu.c              | 19 +++++++++++++++----
 2 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 97332ffcb1300e..e96c6208686240 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -413,6 +413,8 @@ enum kvm_arm_vm_flavor {
 
 struct kvm_arch {
 	struct kvm_s2_mmu mmu;
+	/* Capacity of the vCPU stage-2 memcaches */
+	int mmu_page_cache_capacity;
 	const struct kvm_vm_s2_ops *vm_s2_ops;
 
 	enum kvm_arm_vm_flavor vm_flavor;
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 042dc53267cb36..cd0605cce45d2a 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1045,7 +1045,7 @@ static void kvm_stage2_destroy(struct kvm_pgtable *pgt)
  */
 int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long type)
 {
-	int cpu, err;
+	int cpu, err, capacity;
 	struct kvm_pgtable *pgt;
 
 	/* Initialize the VM ops for the VM instance for the first time */
@@ -1086,6 +1086,15 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
 		goto out_free_pgtable;
 
 	mmu->pgt = pgt;
+
+	/*
+	 * The vCPU memcaches serve all of the VM's stage-2s and can't be
+	 * resized once used, so make them cover two maps on the deepest one.
+	 */
+	capacity = 2 * kvm_mmu_cache_min_pages(mmu);
+	if (capacity > kvm->arch.mmu_page_cache_capacity)
+		kvm->arch.mmu_page_cache_capacity = capacity;
+
 	if (is_protected_kvm_enabled())
 		return 0;
 
@@ -1317,8 +1326,9 @@ int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
 	guest_ipa &= PAGE_MASK;
 
 	for (addr = guest_ipa; addr < guest_ipa + size; addr += PAGE_SIZE) {
-		ret = kvm_mmu_topup_memory_cache(&cache,
-						 kvm_mmu_cache_min_pages(mmu));
+		ret = __kvm_mmu_topup_memory_cache(&cache,
+						   kvm->arch.mmu_page_cache_capacity,
+						   kvm_mmu_cache_min_pages(mmu));
 		if (ret)
 			break;
 
@@ -1669,10 +1679,11 @@ static void *get_mmu_memcache(struct kvm_vcpu *vcpu)
 
 static int topup_mmu_memcache(struct kvm_s2_mmu *mmu, void *memcache)
 {
+	int capacity = kvm_s2_mmu_to_kvm(mmu)->arch.mmu_page_cache_capacity;
 	int min_pages = kvm_mmu_cache_min_pages(mmu);
 
 	if (!is_protected_kvm_enabled())
-		return kvm_mmu_topup_memory_cache(memcache, min_pages);
+		return __kvm_mmu_topup_memory_cache(memcache, capacity, min_pages);
 
 	return topup_hyp_memcache(memcache, min_pages);
 }
-- 
2.53.1-Meta


