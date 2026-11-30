Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DF3606A332
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IlCogjPg;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UN/v57a6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=G3skSFKCBBmXEmf8wC64Cc2Os/pARIOS/75aT5vVw38=; b=IlCogjPg6tMQCh1dk4/Snj8VPo
	EgMTCCSRNv9Hgs+fXN/9hDRGk40E69f8jIwcswwYbpz7CMNTQn2DPUhdcLXrXWuEuS91jyP+M9gb0
	qeQUwqHiK+qwlspBjh9X/w7SCGZhgFj/KhIvN9WJfY4XsUzJV6TXK2EwvwXHeruoH3XUw8JXau4x1
	3x7ragfYn4eQbL/MpUFGYS6Gaxoyl4TBaWUnokBNUkG/fKAObNKxfVIh60HColAeguGsEhwy2a2Jg
	GHPMkVZKfz5XOh6R6AWek16kmfyTTJBFTiv1qYaxzPlg4ZI1FEbH0Oya3YWeKzoiXw9Q9bRfgJprb
	vZsL6D9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3rc-00000005AkQ-1aIc;
	Mon, 30 Nov 2026 16:04:24 +0000
Received: from mail-ej1-x648.google.com ([2a00:1450:4864:20::648])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3kz-000000057Kd-10ve
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:57:35 +0000
Received: by mail-ej1-x648.google.com with SMTP id a640c23a62f3a-c514c051a65so953585266b.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054250; x=1796659050; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G3skSFKCBBmXEmf8wC64Cc2Os/pARIOS/75aT5vVw38=;
        b=UN/v57a6OCj7OZ6OTjdNvBA2twpkRW9jlh6dkw/VuWBwcdxt98JcPZojdnxzP52ruj
         GCICT2SWXgx6z/EzYxYNRi8mZWW4LoHjkGM7+BDKLtpx+EPEAOEnFzeQqpzSmLr8MFm2
         lFMi3383rD8qrRwE6PCqCjbqNX92HQXEmiZcnkvGdAtqCjM9eI/GGsX2g2U8/ds9URR+
         DvQntkmdbuPIMgA7Iok4KT9AhPN3toyOo0ZuUx788j67JwCNY8WhNFfwvIc+eSm7oq0o
         wPmVfQeIVVCInoama5mwd14wgb3sk/Etu4CAeIi33yskpYhwlSyryf6OXql6QBgVU/Cu
         +U3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054250; x=1796659050;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G3skSFKCBBmXEmf8wC64Cc2Os/pARIOS/75aT5vVw38=;
        b=G8McWaqP2q10mxfhR23bdg5iu3xHuAs0CBBy+1mj6QQoSTdYencp3yXoW1qVgw50Ea
         +vEY5yShTf/NPVcXNa4EcD3fWUvDM6FkPAeLB81obMqvPLk2xooaIUjG6fX+brIjY81Y
         noglbY+SUpt2EG2L0HUWH0Sou76Kbugh0iDQ7Thx7gE16T1mxt+Q/NljXTDQYLc2Oe1l
         Nwgr2NMYTlntqbkiCPBwphV9uRYxuvqIGj3WY0/8kqkkYgXH5iHFGWIodGmVfE4K/zlF
         8hL0pmp88heG+m4n8FZrsLurVAnKkc1TZ+hwj0yduZSlJOBba2ghPyOL7g2En8xIWLZc
         jdhQ==
X-Forwarded-Encrypted: i=1; AL+hErESV26kYOf0rujhVgU4jN2Tj4qLM3u66Zo0emadN6+AhQoEUku5RNEFqt28LQQGezPxP+CZJH5bM1jbK+112iOy@lists.infradead.org
X-Gm-Message-State: APuU4Z/fr+eAPVXAXtjCWn0rmx8wNZZ36PddBDvgh9TAdaDXJWld/u/V
	BZF8r9FtDNzFtrP/aLNDMXdOkZhYUfxrrtFOpDXjN0viLojKiE5ghzxgXz0J8txQixvK4NdIvu2
	QNEXtQwF/o8khGKyRddAJrw==
X-Received: from ejbga22.prod.google.com ([2002:a17:906:b856:b0:c51:36d8:c95c])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:a4ca:b0:c51:8e40:2ca with SMTP id a640c23a62f3a-c518e400426mr1824125566b.27.1796054249475;
 Mon, 30 Nov 2026 07:57:29 -0800 (PST)
Date: Mon, 30 Nov 2026 15:56:47 +0000
In-Reply-To: <20261130155710.2371874-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261130155710.2371874-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130155710.2371874-4-vdonnefort@google.com>
Subject: [PATCH v5 03/25] KVM: arm64: Allow block-level stage-2 annotation
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_075734_220208_0AD085C1 
X-CRM114-Status: GOOD (  10.93  )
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

On host to guest donation, pKVM annotates the host stage-2 invalid
entries with the GFN. Now that the host stage-2 preserves annotations on
block split, we can allow these annotations at block-level. This enables
safe support for guest stage-2 huge mappings.

Allowing block-level annotations also reduces stage-2 fragmentation when
unmapping a huge region, and reduces host stage-2 memory usage by
avoiding the allocation of intermediate page tables.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/pgtable.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index fd4cc4c192e1..0c82365ba54e 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -949,9 +949,6 @@ static bool stage2_leaf_mapping_allowed(const struct kvm_pgtable_visit_ctx *ctx,
 	if (data->force_pte && ctx->level < KVM_PGTABLE_LAST_LEVEL)
 		return false;
 
-	if (data->annotation)
-		return true;
-
 	return kvm_block_mapping_supported(ctx, phys);
 }
 
@@ -1180,8 +1177,9 @@ int kvm_pgtable_stage2_annotate(struct kvm_pgtable *pgt, u64 addr, u64 size,
 	struct stage2_map_data map_data = {
 		.mmu		= pgt->mmu,
 		.memcache	= mc,
-		.force_pte	= true,
 		.annotation	= true,
+		/* Pretend ID-mapped for kvm_block_mapping_supported() */
+		.phys		= ALIGN_DOWN(addr, PAGE_SIZE),
 		.pte_annot	= pte_annot |
 				  FIELD_PREP(KVM_INVALID_PTE_TYPE_MASK, type),
 	};
-- 
2.56.1.839.g22a8290db9-goog


