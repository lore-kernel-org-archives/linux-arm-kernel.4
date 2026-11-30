Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55EB4606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ixhkBU7o;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VKvO1guX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bgTsfx+251B8qtMKAEeLaL3PLyI39QNolphuv9XOChA=; b=ixhkBU7oeHtmLXoLiHwXr59btW
	nJGi7cuYFFHhbYbWeiFeBYkVI2yxlHnj9A56sUTnI36O9U6xRZQsCsaRnJHeKkP4jJq7sbByeRQF+
	ar1PIT2nhwO1YvO2+G9uCzGPdtWymiV30CumXNHX3b5Jqv0hIS/DLqGpsa2QiR1BhM5u5+7gbq9OL
	e+/FCiyGiN3avPWgrIWdl2R4kJow5fBgJbCZ08o6DMHbtnolEh3YVv41PuW1Qy3Kk8QLRofYy4iH/
	v941Z1Wt6HpFwOUfLbJH1xEMwGEbloKZkL4LhRinyYyEACMR1ONpZKTY2hZkkBkxfmeYu57d5GS1r
	AVRBD4og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3rc-00000005Akf-26kN;
	Mon, 30 Nov 2026 16:04:24 +0000
Received: from mail-wm1-x348.google.com ([2a00:1450:4864:20::348])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3ky-000000057IT-1nyR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:57:36 +0000
Received: by mail-wm1-x348.google.com with SMTP id 5b1f17b1804b1-4bb9379a835so58691005e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:57:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054249; x=1796659049; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bgTsfx+251B8qtMKAEeLaL3PLyI39QNolphuv9XOChA=;
        b=VKvO1guX7LyTmvKBlA5Ho/JdO+TLC7ENsNMxFoTolsIBnKkgdNWy96CidDByHGCluV
         95wSt7rWlVkWfV4D1G4zCse0ecRAzNA9/67oKcEVNoxR441Mv0/0l7MMIjChfjhsVYHs
         +fslRz8E+b6A33z8yRyWnzAZACmhuaKQKu16GBV3hlNg/zIkmy0CwdZC0of8ryheup/c
         M4/6PTYrzS+ugw0kq+/IOgn2QjtqIFsGUFYPNC8XTf1KufX06t1+vBev2BlnYcALjrO5
         +BlbxHa0bZxJN1vE+hqj3Lt/nm4D7S6XyBQj+JXFjP9rgr4r+lqPZOXxqc7TlRh65d+W
         MJRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054249; x=1796659049;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bgTsfx+251B8qtMKAEeLaL3PLyI39QNolphuv9XOChA=;
        b=f78a/GaZ2lIhjyjZI/ED0zZeosANvmP+pBFh7YVGOIoP+/R5O00QcREbxn85fAg/px
         hHHjAxKUn8SKYeuT1C6143/Rx8KiAlHr/Wbsw687IV0ZrNzflcnP19n/Fwt1FzvBFoQV
         EQayGWBMQy88i2mP3FlzntOueMRHWMOYMSP9ONcS6HRWIKjJSEOt6DzqGUYs7KuGwZ79
         4oYEPmlFQoGsMUN6muN8BRjgTeXm4A1T+hdf0myStcpnXgwDhLTL3IlUhqaIDMViwKN9
         Qm1xdB4Xg/ZCnS7xICySd3sRTnFD+OjG4yjVctNOU0UYXWc8qpKQPrMnbbnjUurXO0mh
         KtXg==
X-Forwarded-Encrypted: i=1; AL+hErGRqamDSCvH+FAScTRgUwSHbfIIS91G1UnzITrWOuviK/3pUZb9OARRR/Fu7DPtFXFUC75uNcrtuDwZ28HRcSXQ@lists.infradead.org
X-Gm-Message-State: APuU4Z8SIdPAgvjYaFORbYMwoB0wWQXie8EcLEiGzK+SLKLT4RWlNZM9
	M8Iv/dhS8Myn014MK1hi0OTFTt3CDAVCjkH+UHhMPezohmqT9naqS2V8GyNWzf1zB0GDd5upY/d
	wro73WCirsFHbEEJ79mOO/Q==
X-Received: from wmbh27.prod.google.com ([2002:a05:600c:a11b:b0:4bb:6a03:8800])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:848d:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bb8880c7f1mr718471365e9.19.1796054248573;
 Mon, 30 Nov 2026 07:57:28 -0800 (PST)
Date: Mon, 30 Nov 2026 15:56:46 +0000
In-Reply-To: <20261130155710.2371874-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261130155710.2371874-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130155710.2371874-3-vdonnefort@google.com>
Subject: [PATCH v5 02/25] KVM: arm64: Propagate host stage-2 annotated entries
 on block split
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_075732_971085_E75AB336 
X-CRM114-Status: GOOD (  13.05  )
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

Propagate ownership refcounts for invalid stage-2 entries mapped on
block split. This intends to allow splitting host stage-2 blocks while
keeping existing page ownership and metadata annotations.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/pgtable.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index 8fbcc5df9b63..fd4cc4c192e1 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -1035,14 +1035,15 @@ static int stage2_map_walk_table_pre(const struct kvm_pgtable_visit_ctx *ctx,
 static void stage2_map_prefault_idmap(const struct kvm_pgtable_visit_ctx *ctx, kvm_pte_t *ptep)
 {
 	kvm_pte_t block_pte = ctx->old;
-	bool counted;
+	bool counted, valid;
 	u64 pa;
 	int i;
 
-	if (!kvm_pte_valid(block_pte))
-		return;
-
 	counted = stage2_pte_is_counted(block_pte);
+	valid = kvm_pte_valid(block_pte);
+
+	if (!valid && !counted)
+		return;
 
 	/*
 	 * Shared walks not supported: cannot rollback refcounts on break
@@ -1053,7 +1054,9 @@ static void stage2_map_prefault_idmap(const struct kvm_pgtable_visit_ctx *ctx, k
 
 	pa = ALIGN_DOWN(ctx->addr, kvm_granule_size(ctx->level));
 	for (i = 0; i < PTRS_PER_PTE; ++i, ++ptep, pa += kvm_granule_size(ctx->level + 1)) {
-		kvm_pte_t pte = kvm_init_valid_leaf_pte(pa, block_pte, ctx->level + 1);
+		kvm_pte_t pte = valid ?
+			kvm_init_valid_leaf_pte(pa, block_pte, ctx->level + 1) :
+			block_pte;
 
 		/*
 		 * Skip ptes in the range being modified by the caller if we're
-- 
2.56.1.839.g22a8290db9-goog


