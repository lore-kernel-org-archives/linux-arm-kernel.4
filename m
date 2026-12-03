Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3800C606A339
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 11:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EtpN9Jj5;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FCiuFhTB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I6De5WK+CE7hhEvFPcPsEMRRRoJZs0txbvXypy7LBOQ=; b=EtpN9Jj5Y83hbQhJgXUAufCdGD
	e7tACj4+VsBTO7k3zIVAecUU3JuCfOgN/wlZcaHUN0rWV5uSJ3YeKYgCjv6Rl0zpbFFMjw4yvPSfW
	IgYgGAfyiDVuHPM8mxsTj6SPXZEnVQ3IKMEKQNgcC+aoFzyJk1ckJWTEgULMsHIWtcemYQbVoBuD3
	eQFxduM2yCcEnhkEkddCXk0TpsGAk+tggZrOt8C8LKBXHOL8+Ng4DQKUMiZHnQEu9WEii5oSYJl02
	ReVFwZgL7l9NiKVv8oN2e/wy6I/2CJdWBsjyxNPuChaNlDjq0cEfqBHlpk/cNzWQY4Cm1x5cY9La5
	CxIXP+Bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5Mn-0000000ERkN-0Zcs;
	Thu, 03 Dec 2026 11:52:49 +0000
Received: from mail-wr1-x447.google.com ([2a00:1450:4864:20::447])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5Mk-0000000ERic-2S1k
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 11:52:47 +0000
Received: by mail-wr1-x447.google.com with SMTP id ffacd0b85a97d-48e0461e040so12066265f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 03:52:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298764; x=1796903564; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I6De5WK+CE7hhEvFPcPsEMRRRoJZs0txbvXypy7LBOQ=;
        b=FCiuFhTBtzhmoJfnHyVpUhxrMOgNLxctf7a6jFmqyra9DLPRcCqQyEhp4Z9UOFKvi5
         04EBAgvC0J+K6+iE6Bhn0Hzj/i/XeY0wkA6KSHBcM9jbDXQYiS+g05KWv5ZivdJZ/uhy
         0mj6GYCQFH1glNKMN5e4PfBV6Gb3O/nYoljAgYBk7ic5bbR/NQKPQeUKV2RrL6UyYvni
         PQ8AEbjBE27zabGolmogIBOENLoFycrJbtX6p+wrTct3ixN4FTs1uaBViim1IDnR20vG
         2YCSlAPPe+Yd3mxudDccv/omdeUvQkgowWnrAytMvu9bwu1sbn9VIofDcyRseO8HoFV6
         T6wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298764; x=1796903564;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I6De5WK+CE7hhEvFPcPsEMRRRoJZs0txbvXypy7LBOQ=;
        b=rtpbvzqmWa/VQbumEmNYgrNF70JCa4tTx5j7YwZmc/GDduq51+CB31twEYs4AIubyN
         cJygo8iz8oBbEZs9bZnsvQXh4akZlfLc60SL+ajDYEEDofeYDh3uMjbuM2GYIWLX7li2
         PyDtIPHWz/yzqol/NrHSjBg5D9BcYQOHIhEDDovlyAYU4K79EkVuO7O4MSkYfcJnHtQq
         kRGqC1XkV8egVinDmgRz3N51F3KYwuvyKEB18Zu/AdO9ZwZHUxdoorZV8gTvlTGjT1e7
         eZzjdFs5/+VLvWvJsSUg294+mKmSKLkMSXM07SuVTl/LFUAfwRzQjRJ+5ME8kLw98EDB
         5uSg==
X-Forwarded-Encrypted: i=1; AL+hErE6jnxqylbYjQvW2vxl6JsFnpJYfogc4obqMf98SfALJ9UjaMDOm8vmY9cbL8Ieo98AIIqq7swbWGAgd1T9Dv9U@lists.infradead.org
X-Gm-Message-State: APuU4Z+IGMPGxBgpodDLScRt7MP03wxOYjP/LGJrbLABl25+k3A8orNX
	ERROM6Q6b4cgbU3UMKiy0pTH0V0fDB+ZiHfaUal8bu+sZNaEnEV42Pwh0u1rRIRTQJJthALPoFd
	Y8dghOyS6ui5KeEMQYH5CpA==
X-Received: from wrsw10.prod.google.com ([2002:a5d:4b4a:0:b0:4a7:4422:f19c])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3b03:b0:4bb:db77:2a58 with SMTP id 5b1f17b1804b1-4bbdb77304fmr72080955e9.29.1796298764312;
 Thu, 03 Dec 2026 03:52:44 -0800 (PST)
Date: Thu,  3 Dec 2026 11:51:48 +0000
In-Reply-To: <20261203115209.1690207-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203115209.1690207-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203115209.1690207-4-vdonnefort@google.com>
Subject: [PATCH v6 03/24] KVM: arm64: Allow block-level stage-2 annotation
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_035246_626383_F15658BE 
X-CRM114-Status: GOOD (  10.23  )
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
index a50bcfe72c8e..5583bae812c1 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -968,9 +968,6 @@ static bool stage2_leaf_mapping_allowed(const struct kvm_pgtable_visit_ctx *ctx,
 	if (data->force_pte && ctx->level < KVM_PGTABLE_LAST_LEVEL)
 		return false;
 
-	if (data->annotation)
-		return true;
-
 	return kvm_block_mapping_supported(ctx, phys);
 }
 
@@ -1158,8 +1155,9 @@ int kvm_pgtable_stage2_annotate(struct kvm_pgtable *pgt, u64 addr, u64 size,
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
2.56.1.911.g883d8bcb20-goog


