Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1884A606A336
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 11:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nWuB5X1h;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T77ofTsS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f3KPZeiYg8L5pEdHAoOme9hkAM+z11h8fITp5OqcmFY=; b=nWuB5X1h/EQgZ/I5PeekVRxHVu
	uDbt/CiBnSWzrbyD0WCTh6yIpAYXNzyFOHzF1sx40+iWSdyU3CKLVbP3i/sVi+5s54MX7JHM9TToX
	UqmNmRBisMc1uzclYvA+OdvN5DJOJvmR7tk2ElUbWoApUerqE0X1Z6lS9NZMknnfXrovCphbM6kG2
	V0aRfSd174RBlL9snDsnmSYIn5zpqzvN8UlONTOnVe4Q+giTkvhDATqNfriwvnu9VwCMKBO7CY7/W
	1mbrNJUXtSfpHCn/usqCMJ2dA6CTyK8qOrUvYhJa05embcECCsTRaJNwdol/cq0yZuBLt7N/BxL+8
	7m8hPyBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5Mn-0000000ERkC-08Tw;
	Thu, 03 Dec 2026 11:52:49 +0000
Received: from mail-ej1-x648.google.com ([2a00:1450:4864:20::648])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5Mj-0000000ERi5-3diz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 11:52:47 +0000
Received: by mail-ej1-x648.google.com with SMTP id a640c23a62f3a-c49df8fe86eso1031869066b.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 03:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298763; x=1796903563; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f3KPZeiYg8L5pEdHAoOme9hkAM+z11h8fITp5OqcmFY=;
        b=T77ofTsSVHjRVqwRq+Kk0JiVYrwup8r4fiREENyBSEzPw0LlBJw8z0yzpQPAtJH1+6
         rxbBpvaDWHtgSm96J/xc/URTXa7cdZDLbelc94j5nCHzfSd0NBevDbizDtBdHWPB+c7M
         2nfUONNt26xsIhzq+Jd717PtbVlzGmSlqaLIviR7BXUI5N0TPbfGd+S5SIQz4Z1zyB8x
         ZySNkZgl4W95dbG6X9jAyOm2F9E6HyVaU5npLWNQ+zlwO5q+c8HXkjogIVI29Cns9TCv
         9ADrcgClart+/39HgyWP+Jfrs2ged6n06T2Ho/sszBGD/VpL1M1BGHHSaUnI5N7dvx5H
         iU1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298763; x=1796903563;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f3KPZeiYg8L5pEdHAoOme9hkAM+z11h8fITp5OqcmFY=;
        b=o/AQmy4u8h73ZTwHLuoydjmogg1bcXctcLXFHDOs9LAaz7IsrRu0WCKNpuW4Et9hQw
         QK/liOAaL6gzemoHadwnxM0Zsp5S8cZLVLaAeTX9raMkWCQkPttiqa7UrAeVv7J7GudV
         1yCcwehoodpAZTOnXnwKjN1kDzULFavcPE97zKGi9oy/9v75dw9+4S/xrVVVhxedVu3L
         U5CUxW753wyTSZ8ZrfUAaDZ+dVLCLHVH2TtEyQiOePRw7DkxSjDUoeSpuTVmqh5XYNJH
         ljDRW92FzF2OqElzatE5UTTKWKPhV7CHgAlKHCt1gY1x9MebkGsrvObzWL83AlI20hNr
         CPSA==
X-Forwarded-Encrypted: i=1; AL+hErED2Uhiz6onUsoCmfQhdioT1neFLf78MYfIDT0SRXcjwCodVHGfTyNe4ej9Pj7kL9wC97Pzsn1Qzdaf4/xmB9eM@lists.infradead.org
X-Gm-Message-State: APuU4Z9TqtSQ1aOIebFxqa7ZJNmc8ajFyW7Guhm9DiQUbGCIJAsGbnVk
	MwqetvOpa80LIerdlC/b1iEdaNKwWRnemCQkoPJ3EoYdRMqG/ouhWTbRcCpfKPGiEhveRZh2my8
	xv0lgczOixbHZge0+yVwAlg==
X-Received: from ejbmc25.prod.google.com ([2002:a17:906:eb59:b0:c4d:2462:39ce])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:3dab:b0:c4d:212a:192a with SMTP id a640c23a62f3a-c51a2a75817mr2403731366b.48.1796298763309;
 Thu, 03 Dec 2026 03:52:43 -0800 (PST)
Date: Thu,  3 Dec 2026 11:51:47 +0000
In-Reply-To: <20261203115209.1690207-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203115209.1690207-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203115209.1690207-3-vdonnefort@google.com>
Subject: [PATCH v6 02/24] KVM: arm64: Preserve idmap stage-2 entries on block split
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_035245_936015_B0C16C9E 
X-CRM114-Status: GOOD (  17.02  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pKVM relies on host stage-2 annoations to track page ownership and
metadata, which can't be rebuilt lazily on fault. In preparation for
allowing block-level stage-2 annotations, prefault the child table with
the existing block's mappings or annotations.

Issue a trailing dsb in kvm_pgtable_stage2_annotate() since it may now
install valid mappings.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/pgtable.c | 70 +++++++++++++++++++++++-------------
 1 file changed, 46 insertions(+), 24 deletions(-)

diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index 954ce008d130..a50bcfe72c8e 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -1051,10 +1051,15 @@ static int stage2_map_walk_table_pre(const struct kvm_pgtable_visit_ctx *ctx,
 	return 0;
 }
 
+static kvm_pte_t *stage2_create_unlinked(struct kvm_pgtable *pgt,
+					 kvm_pte_t pte, s8 level,
+					 void *mc, bool force_pte);
+
 static int stage2_map_walk_leaf(const struct kvm_pgtable_visit_ctx *ctx,
 				struct stage2_map_data *data)
 {
 	struct kvm_pgtable_mm_ops *mm_ops = ctx->mm_ops;
+	struct kvm_pgtable *pgt = data->mmu->pgt;
 	kvm_pte_t *childp;
 	int ret;
 
@@ -1068,18 +1073,24 @@ static int stage2_map_walk_leaf(const struct kvm_pgtable_visit_ctx *ctx,
 	if (!data->memcache)
 		return -ENOMEM;
 
-	childp = mm_ops->zalloc_page(data->memcache);
-	if (!childp)
-		return -ENOMEM;
-
 	/*
 	 * If we've run into an existing block mapping then replace it with
 	 * a table. Accesses beyond 'end' that fall within the new table
-	 * will be mapped lazily.
+	 * will be mapped lazily. For an idmap stage-2, preserve existing
+	 * block mappings and annotations in the new table instead.
 	 */
+	if ((pgt->flags & KVM_PGTABLE_S2_IDMAP) && ctx->old)
+		childp = stage2_create_unlinked(pgt, ctx->old, ctx->level,
+						data->memcache, false);
+	else
+		childp = mm_ops->zalloc_page(data->memcache) ?: ERR_PTR(-ENOMEM);
+
+	if (IS_ERR(childp))
+		return PTR_ERR(childp);
+
 	ret = stage2_table_install(ctx, data->mmu, childp);
 	if (ret)
-		mm_ops->put_page(childp);
+		kvm_pgtable_stage2_free_unlinked(mm_ops, childp, ctx->level);
 
 	return ret;
 }
@@ -1166,6 +1177,7 @@ int kvm_pgtable_stage2_annotate(struct kvm_pgtable *pgt, u64 addr, u64 size,
 		return -EINVAL;
 
 	ret = kvm_pgtable_walk(pgt, addr, size, &walker);
+	dsb(ishst);
 	return ret;
 }
 
@@ -1432,13 +1444,16 @@ int kvm_pgtable_stage2_flush(struct kvm_pgtable *pgt, u64 addr, u64 size)
 	return kvm_pgtable_walk(pgt, addr, size, &walker);
 }
 
-kvm_pte_t *kvm_pgtable_stage2_create_unlinked(struct kvm_pgtable *pgt,
-					      u64 phys, s8 level,
-					      enum kvm_pgtable_prot prot,
-					      void *mc, bool force_pte)
+static kvm_pte_t *stage2_create_unlinked(struct kvm_pgtable *pgt,
+					 kvm_pte_t pte, s8 level,
+					 void *mc, bool force_pte)
 {
+	bool valid = kvm_pte_valid(pte);
 	struct stage2_map_data map_data = {
-		.phys		= phys,
+		.phys		= valid ? kvm_pte_to_phys(pte) : 0,
+		.attr		= valid ? pte : 0,
+		.pte_annot	= valid ? 0 : pte,
+		.annotation	= !valid,
 		.mmu		= pgt->mmu,
 		.memcache	= mc,
 		.force_pte	= force_pte,
@@ -1464,13 +1479,6 @@ kvm_pte_t *kvm_pgtable_stage2_create_unlinked(struct kvm_pgtable *pgt,
 	kvm_pte_t *pgtable;
 	int ret;
 
-	if (!IS_ALIGNED(phys, kvm_granule_size(level)))
-		return ERR_PTR(-EINVAL);
-
-	ret = stage2_set_prot_attr(pgt, prot, &map_data.attr);
-	if (ret)
-		return ERR_PTR(ret);
-
 	pgtable = mm_ops->zalloc_page(mc);
 	if (!pgtable)
 		return ERR_PTR(-ENOMEM);
@@ -1485,6 +1493,25 @@ kvm_pte_t *kvm_pgtable_stage2_create_unlinked(struct kvm_pgtable *pgt,
 	return pgtable;
 }
 
+kvm_pte_t *kvm_pgtable_stage2_create_unlinked(struct kvm_pgtable *pgt,
+					      u64 phys, s8 level,
+					      enum kvm_pgtable_prot prot,
+					      void *mc, bool force_pte)
+{
+	kvm_pte_t attr;
+	int ret;
+
+	if (!IS_ALIGNED(phys, kvm_granule_size(level)))
+		return ERR_PTR(-EINVAL);
+
+	ret = stage2_set_prot_attr(pgt, prot, &attr);
+	if (ret)
+		return ERR_PTR(ret);
+
+	return stage2_create_unlinked(pgt, kvm_init_valid_leaf_pte(phys, attr, level),
+				      level, mc, force_pte);
+}
+
 /*
  * Get the number of page-tables needed to replace a block with a
  * fully populated tree up to the PTE entries. Note that @level is
@@ -1512,12 +1539,10 @@ static int stage2_split_walker(const struct kvm_pgtable_visit_ctx *ctx,
 	struct kvm_pgtable_mm_ops *mm_ops = ctx->mm_ops;
 	struct kvm_mmu_memory_cache *mc = ctx->arg;
 	kvm_pte_t pte = ctx->old, *childp;
-	enum kvm_pgtable_prot prot;
 	struct kvm_s2_mmu *mmu;
 	s8 level = ctx->level;
 	bool force_pte;
 	int nr_pages;
-	u64 phys;
 	int ret;
 
 	/* No huge-pages exist at the last level */
@@ -1552,11 +1577,8 @@ static int stage2_split_walker(const struct kvm_pgtable_visit_ctx *ctx,
 		return -ENOMEM;
 
 	mmu = container_of(mc, struct kvm_s2_mmu, split_page_cache);
-	phys = kvm_pte_to_phys(pte);
-	prot = kvm_pgtable_stage2_pte_prot(pte);
 
-	childp = kvm_pgtable_stage2_create_unlinked(mmu->pgt, phys,
-						    level, prot, mc, force_pte);
+	childp = stage2_create_unlinked(mmu->pgt, pte, level, mc, force_pte);
 	if (IS_ERR(childp))
 		return PTR_ERR(childp);
 
-- 
2.56.1.911.g883d8bcb20-goog


