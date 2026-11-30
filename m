Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4135606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GNonc71c;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZAwAmj30
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=suJFgYvDXkkThpmL1DKj5Zby4WqCv024vj1ZgJs/1mI=; b=GNonc71cmCAXHvCg4O3YWiA0U2
	udCRtQxLt0Cyho2uhgtsaUD7lVSrhfm2nRnsqqyN7GSzr4MliOUHSaqPSO+qNCpkJeKDIspnVE/An
	GppifqcJXXYOFRP6GszZtrGp+qAaSvu46yK1gGSFTnxYwrYQ5IsVlo8LZg5KKz2IwlCrABJmQ4lXK
	NW0yvsu773dh3g1vo1MuXjY3Kq4PkW/ZLxBBN3tzCKVgLY8ARS8K0EDaagWDdR76CAJeKY26gGg0r
	i0t5qlDR1WITTJ36gUZyQMRaqvwZLgCcWkZF/6ZHCpYX+yKgw5Z9bjPhW5RFXOVI1JBo7UgaH379w
	V942LI/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3rs-00000005B85-0vv3;
	Mon, 30 Nov 2026 16:04:40 +0000
Received: from mail-wm1-x346.google.com ([2a00:1450:4864:20::346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3lL-0000000583V-2ys1
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:58:17 +0000
Received: by mail-wm1-x346.google.com with SMTP id 5b1f17b1804b1-4bbb2a62535so22050765e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054273; x=1796659073; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=suJFgYvDXkkThpmL1DKj5Zby4WqCv024vj1ZgJs/1mI=;
        b=ZAwAmj30NzOlOuNw5DEUQYp1yvkHCsuZvxzHq0uFEB7+oAsbMRmM/TB27DxYRPW6SB
         nUvbR4p4jzMCKhVX02lqj0EzOktuAjVXgfzbm10CmGOqm9513oBxUGW1dlrZGBE/mMKx
         8dA2Yq4Oxt9NcwZjneBVCaeAjMOb5zn06DebTG60OKfDbTYglud9IlsRtBGnl5ZmWXFX
         /XGgmjpkFNDzwNpDBMCeOE98vIUyOxyPRorSTWaNvmbs86H6klmlDOjiazXmq6M/wIbB
         nkBG9YW2c1qXB43LrZvwV1IuJJrY2F6Z6la6J7WFx/T8maKy2/LQpFkGCPFBeeAbjxf0
         qe1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054273; x=1796659073;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=suJFgYvDXkkThpmL1DKj5Zby4WqCv024vj1ZgJs/1mI=;
        b=g0Pnb1CsH1RtPMeXRiu9gtnlCtQBup/40hbYdXWwBi5FOK8c32jLew1m0lCQIQNnC8
         jbyQuqvZYM7n7CepXpwXt6I4sUs/NQOyN9aYNGieP4qw7wnvjtjaapjqcADGXU7t5MLG
         8ZeWx4V9HIokcSad0BO0Pw3fahYkw3HEShu6iTFmaILQZ8szfc2XqlzPhCK/ag2ceAFy
         yY5XaxsfEtr43aKMclIQC3a2vJvok9egLSljOqQQrZN8uebyg+a8rmtqrUnxTzAwgjTW
         1VqGxm5LIJLY3hOPeUwtuEHqlmVXqBfE8dFJ2btlpOweLkKpEWGZsQuz76A805R8896X
         RA/Q==
X-Forwarded-Encrypted: i=1; AL+hErFbqzl6luXP6nSb0TnoS14/0IEyvvKvOdLgYIu5X66NMQDtPzXsRTNCKHZ33m3CtWkZaoKkJA6AEwsoZo7IVddK@lists.infradead.org
X-Gm-Message-State: APuU4Z9lta6XKDse6Z4vSCX9T06Xx33o8PmozBloRmv80lohCf813M++
	LdZ36xAoD3qMP9laRqjJ0cyYby1QTxwWngNOu/Hv+Eo1rE+W6lKg4VziQnNjCoR5IBVKSySo67X
	Dv1l+8CtncA6TY6KN9EbTVg==
X-Received: from wmjf23.prod.google.com ([2002:a7b:cd17:0:b0:4a1:f37f:7f0b])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3113:b0:4a2:267:25b3 with SMTP id 5b1f17b1804b1-4bb8882a4b9mr720954475e9.35.1796054272726;
 Mon, 30 Nov 2026 07:57:52 -0800 (PST)
Date: Mon, 30 Nov 2026 15:57:08 +0000
In-Reply-To: <20261130155710.2371874-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261130155710.2371874-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130155710.2371874-25-vdonnefort@google.com>
Subject: [PATCH v5 24/25] KVM: arm64: Raise PKVM_HYP_REQ_SPLIT on guest to
 host sharing
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_075755_875494_A2A49331 
X-CRM114-Status: GOOD (  14.94  )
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

Pages shared by the guest with the host are annotated into the guest
stage-2. If the shared page is backed by a huge mapping, we need to
split it first.

Raise a PKVM_HYP_REQ_SPLIT for the host on the guest HVC MEM_SHARE, if a
block exists (-E2BIG) and replay the HVC (by rewinding the ELR).

As the guest HVC MEM_SHARE is single-page only, MEM_UNSHARE is ensured
to find a PTE-level mapping and does not need to request a split.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/pkvm.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
index d92f4da1c180..b563100588b6 100644
--- a/arch/arm64/kvm/hyp/nvhe/pkvm.c
+++ b/arch/arm64/kvm/hyp/nvhe/pkvm.c
@@ -1169,16 +1169,34 @@ static u64 __pkvm_memshare_page_req(struct kvm_vcpu *vcpu, u64 ipa)
 	return ARM_EXCEPTION_TRAP;
 }
 
+static u64 pkvm_request_split(struct pkvm_hyp_vcpu *hyp_vcpu, u64 gfn, u64 nr_pages)
+{
+	struct pkvm_hyp_req *req = &hyp_vcpu->host_vcpu->arch.pkvm_hyp_req;
+	u64 elr;
+
+	req->type = PKVM_HYP_REQ_SPLIT;
+	req->split.gfn = ALIGN_DOWN(gfn, PMD_SIZE / PAGE_SIZE);
+	req->split.nr_pages = ALIGN(gfn + nr_pages, PMD_SIZE / PAGE_SIZE) - req->split.gfn;
+
+	/* Rewind the ELR so we return to the HVC once the block is split */
+	elr = read_sysreg(elr_el2);
+	elr -= 4;
+	write_sysreg(elr, elr_el2);
+
+	return ARM_EXCEPTION_PKVM_HYP_REQ;
+}
+
 static bool pkvm_memshare_call(u64 *ret, struct kvm_vcpu *vcpu, u64 *exit_code)
 {
 	struct pkvm_hyp_vcpu *hyp_vcpu;
 	u64 ipa = smccc_get_arg1(vcpu);
+	u64 gfn = hyp_phys_to_pfn(ipa);
 
 	if (!PAGE_ALIGNED(ipa))
 		goto out_guest;
 
 	hyp_vcpu = container_of(vcpu, struct pkvm_hyp_vcpu, vcpu);
-	switch (__pkvm_guest_share_host(hyp_vcpu, hyp_phys_to_pfn(ipa), 1)) {
+	switch (__pkvm_guest_share_host(hyp_vcpu, gfn, 1)) {
 	case 0:
 		ret[0] = SMCCC_RET_SUCCESS;
 		goto out_guest;
@@ -1189,6 +1207,9 @@ static bool pkvm_memshare_call(u64 *ret, struct kvm_vcpu *vcpu, u64 *exit_code)
 		 */
 		*exit_code = __pkvm_memshare_page_req(vcpu, ipa);
 		goto out_host;
+	case -E2BIG:
+		*exit_code = pkvm_request_split(hyp_vcpu, gfn, 1);
+		goto out_host;
 	}
 
 out_guest:
-- 
2.56.1.839.g22a8290db9-goog


