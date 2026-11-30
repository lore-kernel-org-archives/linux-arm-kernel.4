Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81702606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vatx6yIP;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ayCJ+M1E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2FNE+6IpjeQLtF+sbNZwqVzACKK7Sbbs4krlKlX7IZw=; b=vatx6yIPlCOy1K87mng8Tp8n4b
	pOmZCH/N5r7Wh0PjExNT7W9yhQOrDi2H8DSsc7j/xnRx2RJvVq2mWLngCvKj4DvLOHqQmEA4bFTwX
	la1n1MbNZCCsVC3Ngdns7GhvcONlhiofiIaj3Ewbb5Sogf1tIDGqddaEzCKv47136kn2qvUm5Rrdb
	7nAF/vKVFqEtZt/lWIsqtPPuZPmLfXx00luUVOrov9MpeJ/v5GfWV4ugT06Hcl6gfq3Psc7GcC4TY
	UEDu6zVeorfMhwG9vFCyCMEZyXPph9+OtLL+yrQOFsOTR8u6D3ahmqMHnlSqZxZz6I5aBOTUnIzNJ
	L9HpnOug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3rd-00000005Ald-1rYE;
	Mon, 30 Nov 2026 16:04:25 +0000
Received: from mail-wr1-x446.google.com ([2a00:1450:4864:20::446])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3l2-000000057QU-0HKm
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:57:38 +0000
Received: by mail-wr1-x446.google.com with SMTP id ffacd0b85a97d-4a589b28bddso2191253f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054253; x=1796659053; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2FNE+6IpjeQLtF+sbNZwqVzACKK7Sbbs4krlKlX7IZw=;
        b=ayCJ+M1EAgbuWvFAwyhqMZN7vWARiZaTyc3ka3rseCENKbgZPS1/PRdvPGnDgh/7u7
         W4ZbulzRA/7vbvm5Ozqt5ABdI6SosbcIJbG14w6lAhd5VgVcd+1fbQEgYBIxYQVi3VvT
         uOXZBRtvNqbHlDPAwAUjvsioNOleCsnR0JF2qKTzkpt5E7mhV742LBifWbbw7qb2VUU8
         oQ5WoZscLp+SRjDhfNrgrCiD566JBHKEOFLTBqt9ogF9aeEVzXe43V3GzjKTDBLLYZ4a
         0WGYLds90jtepF1raAGdG7/8/xUtEwoicA5FyQf/tpgH3DAMlM3CVTolQACR0Kw36Zp7
         Yxzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054253; x=1796659053;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2FNE+6IpjeQLtF+sbNZwqVzACKK7Sbbs4krlKlX7IZw=;
        b=IDnGgM/qKd+CYuiKG5E0HXtN3tc5g1ApwBXG8mhm7HJVFloohf9m89FAzRnecv1YyI
         T2FoQuwqFeGqoIkG1Fxmb0r3RaKLGbMLZ+SHDX7G1eRhO5XeWDuZ+Y6DKroqVaIU87c7
         C1g1swj4TkNpasPV4anphsK4kgn+tXYetePi0kbtjhB9f8FSy8usxfdInCL4sD8Qb4Lf
         qRmbHlhTaT5zrphDhoCH44FlbAuiiA7/RoqS0xJz5FHUqMy82dA1HZDIOwBc0OROo9h0
         SQmh3IF87mZoxsmZRE1wVppifZBTtdEGR4hm02HK66PFbnnw1mWiGx04u7tqUbvETlPP
         0gcg==
X-Forwarded-Encrypted: i=1; AL+hErHsT+whEOCZv0Sm6XmZKGb857r2o/qXG6h8OSrKuCQWO5I9ok4gZ4KSkrAwQRAWIfMPeLqdmn3KaGopWBu2cxaH@lists.infradead.org
X-Gm-Message-State: APuU4Z9zsE3k5CdSNNHqenhlX1hFWzOeGWBQiUhD+J+UHVTJnSwrLbk5
	rFtw/qZRzcviJL6lQ1hHUEyy1cbfTIBZ9YG039eDbdWMpLoP59dgygF4SioaNDnGWEgxLLwPumr
	AKT6dqWUdsCjXgYgN2/p83Q==
X-Received: from wmbhb5.prod.google.com ([2002:a05:600c:8685:b0:4a2:df9b:ef74])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3b9e:b0:4a1:cf60:dcc3 with SMTP id 5b1f17b1804b1-4bb88820687mr778715405e9.29.1796054252826;
 Mon, 30 Nov 2026 07:57:32 -0800 (PST)
Date: Mon, 30 Nov 2026 15:56:50 +0000
In-Reply-To: <20261130155710.2371874-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261130155710.2371874-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130155710.2371874-7-vdonnefort@google.com>
Subject: [PATCH v5 06/25] KVM: arm64: Reject zero-sized ranges in pfn_range_is_valid()
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_075736_413730_70F7E3A8 
X-CRM114-Status: GOOD (  10.07  )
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
2.56.1.839.g22a8290db9-goog


