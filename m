Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BFC606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 11:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X19qFTtf;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YyBCvgul
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OVp4Drp058nOOK/ievD8PERZRy+2jIRLdc5kut+goow=; b=X19qFTtfYGBKFvYl62rLQK/UIY
	7SDbncxKIsJWPKUy3t5G4I8RBcIR0nwUoFEivwikIezd3zYBeeDeUiRzk9gR1iRqRpFGlxYivaLTj
	fe91E2m1qtTOzfCJLw/1GZzfVlQCUBF1kiHbzFJVjsCzn+DHuhIl/c9cE9wKDnfUFHXt9605ysWSC
	GfWRjYoeZUK3BmH8fKs6Wx7QvZ72EOJVXZHaZsSuF+NCnXGeo8Niol8kedSo/0kwz2PjJYew3t9KZ
	7YssUKmVeCLodxBx708G6+vJVJI6BkFxrVmnQlgi+5GCbMz6h63gKH0mX7HXm5h5PtM77qNqyNVX7
	MX/1mPjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5N8-0000000ES2A-15WV;
	Thu, 03 Dec 2026 11:53:10 +0000
Received: from mail-wm1-x345.google.com ([2a00:1450:4864:20::345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5Mr-0000000ERm2-0mFL
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 11:52:54 +0000
Received: by mail-wm1-x345.google.com with SMTP id 5b1f17b1804b1-4a4654add56so98783325e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 03:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298770; x=1796903570; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OVp4Drp058nOOK/ievD8PERZRy+2jIRLdc5kut+goow=;
        b=YyBCvgul8qIeGQcEurz+eXQ0FC3GY9K/V9PPWeNPy2oX8UMAyUMhPSOH1hGKl7Oinf
         ORdqeq3n7BRZ3fJMCCzCDebkccRh5iISf9Po5Ap+1ec323Uh1gXvJ/qpF3oAkFYMyyCK
         BInh3k1TUbKqeeZKFqeWvjjV+0YbjbLsgHkEfm23NArzlP3SlqLextBmdh22tJ0+3AE5
         txnq+CfViN47Z4ddgjd6dETOQGlzJknnnThsKYK2j0HO97KGcifbb/h4x/3PGOuHCELj
         jfBPlQdQJMil0AfsWKJv4P6xO2G0mvjrfSsUFLTkFcDTtcLTavsdKy0nZn75DfSceFxH
         k/xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298770; x=1796903570;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OVp4Drp058nOOK/ievD8PERZRy+2jIRLdc5kut+goow=;
        b=w1E/aiG06FjtNTW15jdP2/DnYGgUa1gC4hmUjnQDfuBGlCkVuu/oDNQ872J5KzjOOx
         dDak+zxwBy9tlxum2I22a8g9M9kt1+1bAUC3KsKUPwu/iNNyuApgL3f3x/XVZj2Liem9
         1f5a5pocKiaT/wiWWfLyWjzHutzhXg55yoIkTZ8TsR3HrkjNzhn1Y+ZK37OZ22lSfYix
         5LJLwdS9eS45oiqaSydS94rvSTjyZL7Ca256XtCn5uKcvLYrk4ZwGPEHJ/fnfp+vxVN9
         DJGX4OgO82lU4gZr2kgrmBZFvJR2oQfWE3pRNqwuNuCRkpI+C2boyRnwzfS15urcYbD1
         Se7A==
X-Forwarded-Encrypted: i=1; AL+hErFQKvSAJMIPLxEEg+rxmPcjturgXxRjPUHZvTsqwQoKqXDx6WdHyQqsmaHrJL041ZjdhvnRGazYw7qKfokNeqSX@lists.infradead.org
X-Gm-Message-State: APuU4Z/BGOF+25QDUiRoKXs4Bz6O+B8/EKUZf6Qmt/tK+AO9zYGippwv
	YURKzSQRbkf3ElJs19AhEesijvyZrBbEscb9tOJhsD6ZNVkvwk5iLW/IY54uzuHxzX/JYW87Wep
	rDfSwS+FfcDGxQwB9LD/yxQ==
X-Received: from wmbef18.prod.google.com ([2002:a05:600c:6612:b0:4a1:dfb3:2e66])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:530f:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bb88811eecmr806852015e9.14.1796298769511;
 Thu, 03 Dec 2026 03:52:49 -0800 (PST)
Date: Thu,  3 Dec 2026 11:51:51 +0000
In-Reply-To: <20261203115209.1690207-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203115209.1690207-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203115209.1690207-7-vdonnefort@google.com>
Subject: [PATCH v6 06/24] KVM: arm64: Reject zero-sized ranges in pfn_range_is_valid()
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_035253_529020_3305E982 
X-CRM114-Status: UNSURE (   9.37  )
X-CRM114-Notice: Please train this message.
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

pfn_range_is_valid() validates that a [pfn, pfn + nr_pages) range fits
within the physical address space, but does nothing when nr_pages is 0.

Luckily, there's currently no existing check that could be evaded.
However the pfn_range_is_valid() should make size trustworthy and 0
could be problematic. Explicitly reject 0 range size.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/mem_protect.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
index 8d5bfae67396..385a7ed12b3c 100644
--- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
+++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
@@ -400,6 +400,9 @@ static bool pfn_range_is_valid(u64 pfn, u64 nr_pages)
 {
 	u64 limit = BIT(kvm_phys_shift(&host_mmu.arch.mmu) - PAGE_SHIFT);
 
+	if (!nr_pages)
+		return false;
+
 	return pfn < limit && ((limit - pfn) >= nr_pages);
 }
 
-- 
2.56.1.911.g883d8bcb20-goog


