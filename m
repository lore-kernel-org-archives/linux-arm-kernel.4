Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7FC606A336
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=COLiL3Ak;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DQ9IZXui
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qoG2Snfm1gEyO58DOXiS/E3XhSedg2F4SykGb1Kp+A4=; b=COLiL3AkeDgbBOYCcZUrHs5fPY
	nIZY9P5gavIsgEr0nUH4gMuX4L2EOtqPlLlFJ46owQn/DZmaIfuF0gR11ptj7O5LufoCReQKVkuNE
	qOAlTbffXTIXzVIV8GwZMl1GQ5FF9ubebIL91/Bk3YufxVRDn8Cf3CEzOUiIK6nRu0m6g8o9aUm0X
	HD2NboDwXUSPMDfhxwh0sBcM7wFRTsLNv4hihojFo3v7pCvWuNh63AYUoLmEYuOcUoZiiLUKpUkIv
	g5g5/Vp4EA1SqOBkkDFGCR0y/Xbru5miQktIUUQ5ucCMrvBFfdKTvHueqpCeAtgs1DrWD9mS7psMw
	xiK3llxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3rc-00000005AkC-15vX;
	Mon, 30 Nov 2026 16:04:24 +0000
Received: from mail-wm1-x345.google.com ([2a00:1450:4864:20::345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3kw-000000057Ez-1Hal
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:57:34 +0000
Received: by mail-wm1-x345.google.com with SMTP id 5b1f17b1804b1-4ba01393800so29399055e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:57:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054248; x=1796659048; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qoG2Snfm1gEyO58DOXiS/E3XhSedg2F4SykGb1Kp+A4=;
        b=DQ9IZXuipFnTLWJyptkGbnX7oWdVyE/nqeEbuIP5FMeUp2S04d8UDKBg5e2iTyblhp
         EDGIcdyTN19tEE5OhxVTaxMWmzjA8CBGQYE8Nk3QJgZuylEI3tW7gzSJ5EzLxCanibBy
         aGdp5G1dbr5U+HoYdYp0nVkyunPZTh62ZRWM/DN142+sqDL6fs7xePO1nQ92711E+pmb
         iA4OJhd1ilsmZCR08MD9KdLabpulY1TTuGxgC3qI8tAR0prck1i1SyWSJeQHi+3hdOe5
         CB591ZyjTSwSNc97NwDeJYxN84E8OF8/I5vK8gObccmBvLDllXKW1zV/x8gVYaBAep00
         lo+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054248; x=1796659048;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qoG2Snfm1gEyO58DOXiS/E3XhSedg2F4SykGb1Kp+A4=;
        b=JTJJluPZKHv/sFNZ3ctpaTWNnBdiqizONFQ0mdFEA1Zz+RTAJ7yz2c+vIMYrHSJKnm
         s/3LJKtjt0cI+GfCLFlAXZw6j0ui1YMSUxJqw7CHEsIWeDhjWvcOwwUvHH+UZVB30fN9
         zUixZ9EMCWe4X6EE49B+NhIpvLmH45Vy3SqO31qKxzlgCg6pSjcvEiB81LxsDZmIGB1m
         0wS+7SXlunN5TDw6ohXxQnd97jZROi92wGVfjTiCz9MbF+P+w8OASlbVADcoyxJ9zESV
         cZBEOGxx6YeQqI1pNbHuuMmN/3+KWo+akfBAuDUJ+D+xDAWRKUU+AgywBp6Xs/eYbvDO
         RSJg==
X-Forwarded-Encrypted: i=1; AL+hErHBG6mUs3xH3IfFENtn9u7roGVY09BlsfL2tBH2zp4GgLQCAPkFskcNJ19NtURSviuhEZieJNOM32SQYTaStV1U@lists.infradead.org
X-Gm-Message-State: APuU4Z+wlLe89QDAuTIUEs45b4Gtx25Lp9EBC88BL0NRJPq32ClReJFi
	7Do3AZj5MdRHgn6c47TNH9Idl2bH74d7vIjD9xiM8EblNQX9oL77wF9YqDqFIOoXuRx9nVMNJdu
	L3901+NH+arpmlh8noHKTvA==
X-Received: from wmg12.prod.google.com ([2002:a05:600c:22cc:b0:4a1:8e4a:36d3])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr735582605e9.24.1796054247506;
 Mon, 30 Nov 2026 07:57:27 -0800 (PST)
Date: Mon, 30 Nov 2026 15:56:45 +0000
In-Reply-To: <20261130155710.2371874-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261130155710.2371874-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130155710.2371874-2-vdonnefort@google.com>
Subject: [PATCH v5 01/25] KVM: arm64: Prefault host stage-2 entries on block split
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Keir Fraser <keirf@google.com>, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_075730_534954_A83B7228 
X-CRM114-Status: GOOD (  17.30  )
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

From: Keir Fraser <keirf@google.com>

For the host stage-2 that is idmap, we can avoid lazy-mapping on block
splitting by propagating existing valid mappings to neighbouring entries
of the new table.

With stage2_map_prefault_idmap(), kvm_pgtable_stage2_annotate() installs
valid leaf entries when splitting a host stage-2 block. Issue a trailing
dsb(ishst) so the new table is visible to the hardware walker, matching
kvm_pgtable_stage2_map().

Signed-off-by: Keir Fraser <keirf@google.com>
Co-developed-by: Quentin Perret <qperret@google.com>
Signed-off-by: Quentin Perret <qperret@google.com>
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/pgtable.c | 46 ++++++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index 9c83837b184d..8fbcc5df9b63 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -1032,10 +1032,52 @@ static int stage2_map_walk_table_pre(const struct kvm_pgtable_visit_ctx *ctx,
 	return 0;
 }
 
+static void stage2_map_prefault_idmap(const struct kvm_pgtable_visit_ctx *ctx, kvm_pte_t *ptep)
+{
+	kvm_pte_t block_pte = ctx->old;
+	bool counted;
+	u64 pa;
+	int i;
+
+	if (!kvm_pte_valid(block_pte))
+		return;
+
+	counted = stage2_pte_is_counted(block_pte);
+
+	/*
+	 * Shared walks not supported: cannot rollback refcounts on break
+	 * failure.
+	 */
+	if (counted && WARN_ON_ONCE(kvm_pgtable_walk_shared(ctx)))
+		return;
+
+	pa = ALIGN_DOWN(ctx->addr, kvm_granule_size(ctx->level));
+	for (i = 0; i < PTRS_PER_PTE; ++i, ++ptep, pa += kvm_granule_size(ctx->level + 1)) {
+		kvm_pte_t pte = kvm_init_valid_leaf_pte(pa, block_pte, ctx->level + 1);
+
+		/*
+		 * Skip ptes in the range being modified by the caller if we're
+		 * installing last level entries. Otherwise, we need to
+		 * temporarily put in a valid mapping to make sure the
+		 * prefaulting logic is triggered on the next
+		 * stage2_map_walk_leaf(). This adds an unnecessary TLBI as
+		 * we'll presumably re-break the freshly installed block, but
+		 * that should happen very infrequently.
+		 */
+		if ((ctx->level < (KVM_PGTABLE_LAST_LEVEL - 1)) ||
+		    (pa < ctx->addr) || (pa >= ctx->end)) {
+			*ptep = pte;
+			if (counted)
+				ctx->mm_ops->get_page(ptep);
+		}
+	}
+}
+
 static int stage2_map_walk_leaf(const struct kvm_pgtable_visit_ctx *ctx,
 				struct stage2_map_data *data)
 {
 	struct kvm_pgtable_mm_ops *mm_ops = ctx->mm_ops;
+	struct kvm_pgtable *pgt = data->mmu->pgt;
 	kvm_pte_t *childp, new;
 	int ret;
 
@@ -1053,6 +1095,9 @@ static int stage2_map_walk_leaf(const struct kvm_pgtable_visit_ctx *ctx,
 	if (!childp)
 		return -ENOMEM;
 
+	if (pgt->flags & KVM_PGTABLE_S2_IDMAP)
+		stage2_map_prefault_idmap(ctx, childp);
+
 	if (!stage2_try_break_pte(ctx, data->mmu)) {
 		mm_ops->put_page(childp);
 		return -EAGAIN;
@@ -1151,6 +1196,7 @@ int kvm_pgtable_stage2_annotate(struct kvm_pgtable *pgt, u64 addr, u64 size,
 		return -EINVAL;
 
 	ret = kvm_pgtable_walk(pgt, addr, size, &walker);
+	dsb(ishst);
 	return ret;
 }
 
-- 
2.56.1.839.g22a8290db9-goog


