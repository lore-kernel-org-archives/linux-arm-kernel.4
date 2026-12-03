Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC882606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 11:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SkKTgHuc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=dT38lDEz;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZL38FVUg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UhGFaTtJXzsUCJmAnqWD2Z72DdNyiQAP/uQ5Y+Xo+18=; b=SkKTgHuc6yagR3LEZXrS7LPQWF
	R2g1j4lMOTH5pbUULWXQggEkf+EkEpAn8Qf6YUC4hCv1OQubgNSe6seN+Je6fBz/swecLf9yBrjpi
	Vl3vJ940judm0W1LHqkQvT0k9ZoQLpYTIecxYN2jd3k9sTXLdKwLgUx8Uma3FvVkO5JPH7eQTlBrf
	60A4Vhi7M2ueZK0YNzWSU2zZgvdZZUJEJ5YzxLkFwf6g7P8jnIvyXAVy6mP15yBbgL9+hhPsMcMBU
	UgmkdQzCR7RZ8HPX/RmNI9UCCvYoHd+mi3rjJSuyTpIoDlt78M8dr73iLXqJwc+a973vfBqNhloHm
	icdWlcZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5NT-0000000ESUK-2qsh;
	Thu, 03 Dec 2026 11:53:31 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5N9-0000000ES29-0AJ2
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 03 Dec 2026 11:53:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=UhGFaTtJXzsUCJmAnqWD2Z72DdNyiQAP/uQ5Y+Xo+18=; b=dT38lDEzF11dl6ZLCqq/xzk24M
	9/FSiRCZ2odHl+PUaDAiMP2TAx/YcG2qd5OHStZsYIxdGQxtP8c1NELX7hUso6MSekyheGEdgX/Vq
	pLaSAzEDyLAIb45GsP02si0M+ciGMRERj7OkAOJpdX3Ps9pPp7fPIwQZKH3IQf7TPQ7DKdz+0tGX6
	7/IqtKfuPBvkfsDumuFSJx6x/jTLpN6XmivVj5yhaJj9Mh6LKnFPw00OUwN3jG4D5JlRYF9JimoxK
	fcC3UP5bkH5lJZXCh1nDldcyENQDp2Y8CNfaPYJH1canX0g130TFkZvq+Nb6dErUIOoo7W6ug8+Q+
	HVFkxC1A==;
Received: from mail-wr1-x446.google.com ([2a00:1450:4864:20::446])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5N5-0000000DDqo-2mhG
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 11:53:09 +0000
Received: by mail-wr1-x446.google.com with SMTP id ffacd0b85a97d-4a589b28bddso4409311f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 03:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298785; x=1796903585; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UhGFaTtJXzsUCJmAnqWD2Z72DdNyiQAP/uQ5Y+Xo+18=;
        b=ZL38FVUg3AZiIKljMvn9Q9DPIUku3jQqQk5nwMhlmP64HYkrTPBfODO3n/mHyTUCae
         E16CffWFc+0rdTs17xQyn6MfqXcM7UdgAoI1myDH/Qi52VKquwi866Zr2MZYQDuq6L1T
         2QLZuY/qxI65GNbyA2aktrmqsUiFE0IOfJHTa1bUsT2p6WDe813AkruNoLZ/8WO/S73H
         i7XzhXh270q1yoV5o8R9MVZOBX0NuHMCdXG4ykQQTP8vAiMP0786V2akBDeZ4Cfkt4SZ
         4U/sGeFunEj9KM4EKApVQ40S/i8VIbWS5ef6ARTivtJW6Les3Wv1saA8LimLP4dM6SDk
         H/uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298785; x=1796903585;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UhGFaTtJXzsUCJmAnqWD2Z72DdNyiQAP/uQ5Y+Xo+18=;
        b=1gEJx+X1nvTdxbQuhILe0hhiG+g3Xg02lcqIlkG8sNxbkZ5JvA7xxu4W1p/CYgkSQW
         Jwll5d7k8JVG1ZfQX7v0cyDUT6IFDlFLEO2bA1yaX46OVppxRHnc/Q0R4PSyiM77R2OQ
         H1ougalvoZxF4oA9l3bxI2llR/xc28UNwrtLVzpvAGrphAdI28tN61h+xy6hXoQXB4xU
         BfxZpL9fdF0hauyaoONOgaK6CTsxbbOWu/XiYqXjaj0lIBaY8Sc8bDMIyRtBL/tGkXRb
         AZM/cDWHHqGvsunL2fCzUtcnSsxjXti2Qzh7tvA8EjeYEF+VheOV6jRQoDbbXA4iW1R0
         Gx+Q==
X-Forwarded-Encrypted: i=1; AL+hErEUYVW1/aIBsFBvSZf9Ly4S+gb/iFlgcqLKXE7+oSCg4SLdhNywivSv0gbxwPOqyywASkMg7svcHUW2MwVpaghO@lists.infradead.org
X-Gm-Message-State: APuU4Z96aJmb1WJhWULr2BHAPH2jioBPAA18PtLwe9YWhzQeYHWfobPk
	Z5H8X9dkamJ9v+MR18j6p/gMN3e7+WFmDWK39jQc+lk2RIRuOXQWvKPzrlSd/B5DOaylEGIyZRs
	KHBGMJqiQXqbZF9wcYu/eHA==
X-Received: from wrbdj8.prod.google.com ([2002:a05:6000:b08:b0:4a7:4b90:c045])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4381:b0:4a6:5a2a:f5a3 with SMTP id ffacd0b85a97d-4abaa9773abmr93255150f8f.3.1796298784571;
 Thu, 03 Dec 2026 03:53:04 -0800 (PST)
Date: Thu,  3 Dec 2026 11:52:06 +0000
In-Reply-To: <20261203115209.1690207-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203115209.1690207-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203115209.1690207-22-vdonnefort@google.com>
Subject: [PATCH v6 21/24] KVM: arm64: Extend pKVM page ownership selftests to
 cover guest block split
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_115307_901389_95297655 
X-CRM114-Status: GOOD (  10.96  )
X-Spam-Score: -7.6 (-------)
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

Extend the pKVM page ownership selftests to test the split of a guest
stage-2 block and the per-page reclaim of that same block.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/mem_protect.c | 41 +++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
index 118f92472299..c2635d8c4131 100644
--- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
+++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
@@ -2129,6 +2129,47 @@ int __pkvm_ownership_selftest(u64 pfn, u64 nr_pages, u64 pgtable_pfn,
 	assert_transition_res(-EPERM,	__pkvm_host_donate_guest, pfn, gfn, nr_pages, vcpu);
 	assert_transition_res(-EPERM,	__pkvm_host_share_guest, pfn, gfn, nr_pages, vcpu, prot);
 
+	if (size == PMD_SIZE) {
+		/* [gfn, gfn + nr_pages) was poisoned. Skip it */
+		gfn += nr_pages;
+
+		selftest_state.host = PKVM_NOPAGE;
+		selftest_state.guest[1] = PKVM_PAGE_OWNED;
+		assert_transition_res(0,	__pkvm_host_donate_guest, pfn, gfn, nr_pages, vcpu);
+		assert_transition_res(-E2BIG,	__pkvm_host_reclaim_guest, gfn, 1, vm);
+		assert_transition_res(-E2BIG,	__pkvm_guest_share_host, vcpu, gfn, 1);
+		assert_transition_res(0,	__pkvm_host_split_guest, gfn, nr_pages, vcpu);
+
+		assert_transition_res(-E2BIG,	__pkvm_host_split_guest, gfn, nr_pages, vcpu);
+		assert_transition_res(-E2BIG,	__pkvm_host_reclaim_guest, gfn, nr_pages, vm);
+		assert_transition_res(-E2BIG,	__pkvm_guest_share_host, vcpu, gfn, nr_pages);
+
+		for (int i = 0; i < nr_pages; i++) {
+			WARN_ON(__pkvm_guest_share_host(vcpu, gfn + i, 1));
+			WARN_ON(__pkvm_guest_unshare_host(vcpu, gfn + i, 1));
+		}
+		assert_page_state();
+
+		for (int i = 0; i < nr_pages; i++)
+			WARN_ON(__pkvm_host_reclaim_guest(gfn + i, 1, vm));
+
+		selftest_state.host = PKVM_PAGE_OWNED;
+		selftest_state.guest[1] = PKVM_NOPAGE;
+		assert_page_state();
+
+		selftest_state.host = PKVM_NOPAGE;
+		selftest_state.guest[1] = PKVM_PAGE_OWNED;
+		assert_transition_res(0,	__pkvm_host_donate_guest, pfn, gfn, nr_pages, vcpu);
+		assert_transition_res(0,	__pkvm_host_split_guest, gfn, nr_pages, vcpu);
+
+		for (int i = 0; i < nr_pages; i++)
+			WARN_ON(__pkvm_host_force_reclaim_page_guest(phys + i * PAGE_SIZE));
+
+		selftest_state.host = PKVM_PAGE_OWNED;
+		selftest_state.guest[1] = PKVM_POISON;
+		assert_page_state();
+	}
+
 	selftest_state.host = PKVM_NOPAGE;
 	selftest_state.hyp = PKVM_PAGE_OWNED;
 	assert_transition_res(0,	__pkvm_host_donate_hyp, pfn, nr_pages);
-- 
2.56.1.911.g883d8bcb20-goog


