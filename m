Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC13606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0N2CWSw6;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eL8Z3OPg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FdDpcUHKpSBcVyY5nxK7yOLCAcI475a6Oms9eHhg+ZA=; b=0N2CWSw65Y8n/BcXBiuGK6GBEl
	nOjmZmEcYhxrvZvRt8WxY3uUwhTry2HzMdHxgYvO2Qb6Q55dFOi+51k30tB2WUX40k52/9/ciuLwf
	0MplmRddzlsDaPIeepjzrgp8OPtUCxopXHt3iZ0fmqV6g2nmD9efKsNSUsywsBj5sW9YHv0FMJhNp
	XquVnz+TQfXKXgY8IrrQwmRmlDNjRKTnF7oMjJvqtB7vlWTZ7bNTfFu9GrEXs742nkiS/tNaOKqhA
	m9jm66MeFq0KaXi1c2SF4WX8Z+jQ/Pa9ja8jLecyvNyZSeB0nASUKMb7eTlSeN+M9L29VYmboCCNX
	ZutxK4Ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3rm-00000005B2x-0MOz;
	Mon, 30 Nov 2026 16:04:34 +0000
Received: from mail-wr1-f71.google.com ([209.85.221.71])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3lK-0000000580M-24yk
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:58:11 +0000
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4aae099f5baso5311967f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054271; x=1796659071; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FdDpcUHKpSBcVyY5nxK7yOLCAcI475a6Oms9eHhg+ZA=;
        b=eL8Z3OPgLQLG8ix8R8GvSglMmuq3cAmGO2VpVvIjfkLSVd7taasB54lFW4+QSqJyDs
         zDKFh30km9hBmadEp69D7Y4ykJ1Y1lizUJUoQ5VDEAhJtRBw1p9WU4prncTDffA/FZgu
         rpWEsUVVoVAnAZOsl+CnqXc62Ed7mnAhiyDebbC1Pmav9zC7W3xWT9NKPQv6t7hZE8Of
         5kEdDSYzjuiWQH0HonNlJE3uqvnHegHtuhvDH9SAhv6VoF80PaysvUQfuo756B/LzWJe
         AKYMg1sPpmdmF/yE2XXbEW9f1IFyr/1bkBALacTCYV5O9R50tldfvEVNZuXtT5EtB7Ag
         NDaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054271; x=1796659071;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FdDpcUHKpSBcVyY5nxK7yOLCAcI475a6Oms9eHhg+ZA=;
        b=RNvKxWsOypFvCOj0Ey1D4ljU8V8uRH6E7ddl3WGuVwTz+kVhspu5ohQ7V5eI/Mg/XK
         2uNFnkHVEVgws08HmSyfGSEVwtYfrI/PQq6IxLudrSE1vcDFF3Ua9pQ/wecqbwD5P5Y+
         gxgBPvCsIn1hMlkV4c3BFuqyXucOh51UawDsj/837l262Jm0lb4hg0wBvrOB24Z8o9hr
         aevJodR6fJIJbQL3uxiS8nNNWTx2jMLQjRg4UPPdborTJ88R2YQYXV1lgGK0S2/9q9bF
         FcJn8EfBrrFU7m0LRLt6voZ89uDZWWYLAgy43NZvvHoC07N9ZAs5KCCIcnb0dAlyc598
         cv2g==
X-Forwarded-Encrypted: i=1; AL+hErHyI2zpqE3/IxQ4DYGERuYxq8q8cNJg5FLidEH/dkPlHmXFNgB1Xa029g2eWu/j1g4PLfCTrjTwrEgsTDq5m1WD@lists.infradead.org
X-Gm-Message-State: APuU4Z+LsGxD4plZQg9SnREGd8qQVChHHycZupaefnKJcJeYLcuiHPyH
	OmQKqlPWmvZMA+HO9ZwPNvGiNKx0+WBnDCGGRmFOo9D37YH8DDWIJq5esadESmEf8/MF6oAvldl
	l4iKZS+kKPcJleZNWFEiy3A==
X-Received: from wrup5.prod.google.com ([2002:a5d:6385:0:b0:49e:f4c:b427])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a5d:5f88:0:b0:4a9:b6e8:7c6 with SMTP id ffacd0b85a97d-4abab02c3bfmr62754713f8f.8.1796054270685;
 Mon, 30 Nov 2026 07:57:50 -0800 (PST)
Date: Mon, 30 Nov 2026 15:57:06 +0000
In-Reply-To: <20261130155710.2371874-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261130155710.2371874-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130155710.2371874-23-vdonnefort@google.com>
Subject: [PATCH v5 22/25] KVM: arm64: Extend pKVM page ownership selftests to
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
X-CRM114-CacheID: sfid-20261130_075754_632340_28C7F1B7 
X-CRM114-Status: GOOD (  11.00  )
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
2.56.1.839.g22a8290db9-goog


