Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9FC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 21:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3JXh198j;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bNUeTCxL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SswdvTodPwRyIxhQj1u3BZK7M4RFKH7sIhC9dQL2yF0=; b=3JXh198j8PczgTGItdQ0GfqasS
	PWQu+DUQqkIpWpwAfJBD3SVVHVWtR5fWRscvX3KRAAXAQFi6dkk0Pa6RgpmgTO5ZdIlgZB1r4CnKi
	KJJAiigA7y3zC9z9WWQ6qhPw7ldcSDyBJt59lbaUyu5UndFTWYwlSlXHK23sXHtkZxOj5w1q7sz0W
	ECi6i7At/lCVXG3cMYft3sm+yUkD4bW7W5rIG0JPC3j0OitjwJKSRkb3Waky21wnUT8r079YBWot9
	2KqBvVHTxS48gzVGrLmbi5USpUcPfJxhVtu14rR6Ay93mg9kToWzfR6e4QPtcNMwkNnc9NRKnqaI4
	CdnzLw5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblxT-0000000GjnQ-1JVf;
	Thu, 10 Dec 2026 21:45:47 +0000
Received: from out-170.mta1.migadu.com ([2001:41d0:203:375::aa] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblxP-0000000Gjki-1tQE
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 21:45:46 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=KAROT+RjNSNi6BaZluoAfHdszz8ODeiHYf+q5ttjN70=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796939141; v=1; x=1797543941;
 b=bNUeTCxLEHn2ct2BLLGlXsiqji4p7JXKlY3n0umu2wN+eiAlSUEYLfSaLbk/EmDQ59exZyjN
 bQ1r6th6tjDRO9TMI0mYzuAR8+hd6gKh1YNT+fgurToZGePllWr4qE0mt3zUYr3UtArkMukMkln
 0JpMMLdO0qFWqIwR7CMsaLLc=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by mta10.migadu.com with ESMTPS id 813392ceb43dd5b7;
	Thu, 10 Dec 2026 21:45:38 +0000
X-Mizu-Trace-ID: 813392ceb43dd5b7
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Thu, 10 Dec 2026 13:45:29 -0800
Subject: [PATCH v2] KVM: arm64: Skip deferred TLB invalidation for empty
 unmaps
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-kvm-arm64-s2-empty-unmap-tlbi-v2-1-ff10d6b582f3@meta.com>
X-B4-Tracking: v=1; b=H4sIAHgdG2sC/4XNQQ6CMBCF4auQrh3TjkDAFfcwLEoZZKIF0tZGQ
 ri7lbh3+b/F9zbhyTF5cc024Siy53lKgadMmFFPdwLuUwuUWCqUNTyiBe1smYNHILuEFV6T1Qu
 EZ8dQVigHY6TESyGSsTga+H34tzb1yD7Mbj3uovquP1nJP3JUoKDoTEWmxqHPqbEU9NnMVrT7v
 n8AzUroVMkAAAA=
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Raghavendra Rao Ananta <rananta@google.com>, 
 Atish Patra <atish.patra@linux.dev>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Atish Patra <atishp@meta.com>, stable@vger.kernel.org
X-Mailer: b4 0.13.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_134543_709794_894EDF0A 
X-CRM114-Status: GOOD (  19.41  )
X-Spam-Score: -2.8 (--)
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

From: Atish Patra <atishp@meta.com>

Since commit 7657ea920c54 ("KVM: arm64: Use TLBI range-based instructions
for unmap"), kvm_pgtable_stage2_unmap() on CPUs with FEAT_TLBIRANGE and
stage-2 FWB defers the invalidation to one range TLBI after the walk.
But it gets issued even if the walk did not find a valid PTE.
Before that commit and CPUs without the above features doesn't issue
a TLBI if PTE is not cleared.

This is costly in the usecase where guest memory was never touched and
has no stage-2 mapping. As unmapping still pays a broadcast TLBI and DSB.
For example, a VMM that discards ballooned pages hits this for every page
the guest has not used.

Only issue the range TLBI if the walk found a valid PTE.

Here are some test results On NVIDIA Grace with this patch on
top of 7.4-rc5+(kvmarm/next). The VMs are configured with a 6GB initial
inflated virtio-balloon and init_on_alloc was set to zero.

                 kvmarm/next   patched
  wall time       494/517 ms    345 ms
  VMM CPU time   1.26/1.28 s    0.76 s
  range TLBIs          98304        68

Proof of regression from 7657ea920c54:
A separate run with smaller VM compared the same tree with the range TLBI
deferral forced off. This restore the behavior of per-leafinvalidation only
before that commit. I added a new synthetic test inside the VM where unmap
invoked with MADV_DONTEED before stage2 mapping can be set.

                                   kvmarm/next   no deferral   patched
  MADV_DONTNEED, never-mapped page  1.57/1.76 us    0.40 us     0.41 us
  6 GiB balloon inflate              410/453 ms     307 ms      273 ms
  VMM CPU time for the inflate      1.03/1.05 s     0.60 s      0.59 s
  range TLBIs for the inflate          98304            0           0

Fixes: 7657ea920c54 ("KVM: arm64: Use TLBI range-based instructions for unmap")
Cc: stable@vger.kernel.org
Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Atish Patra <atishp@meta.com>
---
Changes in v2:
- Add Cc: stable and data showing the regression from 7657ea920c54.
- Collect Reviewed-by from Catalin.
- Link to v1: https://lore.kernel.org/r/20261210-kvm-arm64-s2-empty-unmap-tlbi-v1-1-5bc8ec92fd4e@meta.com
---
 arch/arm64/kvm/hyp/pgtable.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index 3ae165789ba85..45bb3247312c4 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -914,11 +914,17 @@ static bool stage2_unmap_defer_tlb_flush(struct kvm_pgtable *pgt)
 	return system_supports_tlb_range() && cpus_have_final_cap(ARM64_HAS_STAGE2_FWB);
 }
 
+struct stage2_unmap_data {
+	struct kvm_pgtable	*pgt;
+	bool			flush_required;
+};
+
 static void stage2_unmap_put_pte(const struct kvm_pgtable_visit_ctx *ctx,
 				struct kvm_s2_mmu *mmu,
 				struct kvm_pgtable_mm_ops *mm_ops)
 {
-	struct kvm_pgtable *pgt = ctx->arg;
+	struct stage2_unmap_data *data = ctx->arg;
+	struct kvm_pgtable *pgt = data->pgt;
 
 	/*
 	 * Clear the existing PTE, and perform break-before-make if it was
@@ -931,7 +937,9 @@ static void stage2_unmap_put_pte(const struct kvm_pgtable_visit_ctx *ctx,
 		if (kvm_pte_table(ctx->old, ctx->level)) {
 			kvm_call_hyp(__kvm_tlb_flush_vmid_ipa, mmu, ctx->addr,
 				     TLBI_TTL_UNKNOWN);
-		} else if (!stage2_unmap_defer_tlb_flush(pgt)) {
+		} else if (stage2_unmap_defer_tlb_flush(pgt)) {
+			data->flush_required = true;
+		} else {
 			kvm_call_hyp(__kvm_tlb_flush_vmid_ipa, mmu, ctx->addr,
 				     ctx->level);
 		}
@@ -1178,7 +1186,8 @@ int kvm_pgtable_stage2_annotate(struct kvm_pgtable *pgt, u64 addr, u64 size,
 static int stage2_unmap_walker(const struct kvm_pgtable_visit_ctx *ctx,
 			       enum kvm_pgtable_walk_flags visit)
 {
-	struct kvm_pgtable *pgt = ctx->arg;
+	struct stage2_unmap_data *data = ctx->arg;
+	struct kvm_pgtable *pgt = data->pgt;
 	struct kvm_s2_mmu *mmu = pgt->mmu;
 	struct kvm_pgtable_mm_ops *mm_ops = ctx->mm_ops;
 	kvm_pte_t *childp = NULL;
@@ -1221,14 +1230,17 @@ static int stage2_unmap_walker(const struct kvm_pgtable_visit_ctx *ctx,
 int kvm_pgtable_stage2_unmap(struct kvm_pgtable *pgt, u64 addr, u64 size)
 {
 	int ret;
+	struct stage2_unmap_data data = {
+		.pgt = pgt,
+	};
 	struct kvm_pgtable_walker walker = {
 		.cb	= stage2_unmap_walker,
-		.arg	= pgt,
+		.arg	= &data,
 		.flags	= KVM_PGTABLE_WALK_LEAF | KVM_PGTABLE_WALK_TABLE_POST,
 	};
 
 	ret = kvm_pgtable_walk(pgt, addr, size, &walker);
-	if (stage2_unmap_defer_tlb_flush(pgt))
+	if (data.flush_required)
 		/* Perform the deferred TLB invalidations */
 		kvm_tlb_flush_vmid_range(pgt->mmu, addr, size);
 

---
base-commit: 2d3be14a288207e28386fccef2d5eae2dde8e082
change-id: 20261209-kvm-arm64-s2-empty-unmap-tlbi-6820fcc00235

Best regards,
-- 
Atish Patra <atishp@meta.com>


