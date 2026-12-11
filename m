Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BE1606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:23:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WPXeqvvi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=HJZ4mxUg;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o/ckv4nn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Cx+YsXJqm1xSZ6SvHNJ2vm4brv+mOk32uMgvVasgqGk=; b=WPXeqvvieNi44iLssDtOgcEjeu
	MfVKTCOhEvbW6g4eG9JULphECSSEUCM/lEdflnEzQLKfChcOan62wgGR5naX/U9jaLQepfpTC7U5V
	AI+7AcGG/tM4V+A7G4DKCrXutuL/7ES60iJ0uPUI7QAHvJAztVOjhPiG30C86ujf0ynDtTDgQlPi8
	yzWzSjEaQAKhqT4k1CJRv9qHWUdjg/CwKOskYPmbYDtJSO1n35kpEyxOEYpARRbqgW+BykMeYapHN
	HDMzhyIwlYiOwKQ/BdDIKcWGvKGOpEWRrABSq6clLZqwoyZffz7ii1hZMGpcO6lz0FHFCopJPfzV4
	49cYvOAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5HF-00000001dvD-2HyO;
	Fri, 11 Dec 2026 18:23:29 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5Gv-00000001dX7-40x1
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 11 Dec 2026 18:23:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=Cx+YsXJqm1xSZ6SvHNJ2vm4brv+mOk32uMgvVasgqGk=; b=HJZ4mxUgTWWsC2POSB7coB3Mfb
	aBjQ4nftmEbHfDNr/119ukoRUyMhn9dNJvTjdlyR/o1IcjQysj1Gnx8RfYJapYBCC6WF7MRmUc593
	1EVWeXJFwW+nVHixnQL/1bKoy2i97dS1qONzBy2nOHI9rEJIOM68mN4eEn0BCBIdDNKTPFEWly0wg
	lE8mOkLCCNE/eKLG6vfaUxGeO3cvahlYuNUqvR2C+5G+TkX9XzQZ9P+XHi9VhikDPPRw8kSBvCHde
	Snb82KtWWxoU4EM3NCN//GvpjPhOe8rh2ipGIYPZMcVdzkVDoO9Bd0Mz7qmeCG1LRILWNUxq5uoOf
	yq3QkTgw==;
Received: from mail-ot1-x345.google.com ([2607:f8b0:4864:20::345])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5Gs-00000002woB-3YiH
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:23:08 +0000
Received: by mail-ot1-x345.google.com with SMTP id 46e09a7af769-864316c3591so1270976a34.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013384; x=1797618184; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cx+YsXJqm1xSZ6SvHNJ2vm4brv+mOk32uMgvVasgqGk=;
        b=o/ckv4nnxjHrpGodialtLVbaa20jzcbZklVrFRQ48/Yh5dEIL6jB/hRScGnAv9yMrp
         g1rrcoZT7tPNhQDjQszWqnesj2XQJvlzfTKKDcB+7WLCHQLUOyQlwmoO4ncws1FfAxCS
         WsRRR14bl1fX8Enq/vzUb6+7Pyzbi/g7beILzyevWcXIbwhp1+Pgr+LPOa/D0omPqZcE
         6HlFdPvFHldDfrECkFg64+3H/T3amedJLvOHWlalzqssgw6RJQvEePVxq1DedTM+Y0D4
         ThEaaOh0wrjOabu/Ep3Us9I5vABHkFMTLRKHu8/jYSRA0m3TBRZ13z1h4QapzEAM0qm4
         EX5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013384; x=1797618184;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cx+YsXJqm1xSZ6SvHNJ2vm4brv+mOk32uMgvVasgqGk=;
        b=aOS5SMwEWjiHCAms9Q+AiX+UYjL22He8vmm4robH9WYd+FUsbjmIy8w43wWCEgnEJ1
         T1IxIUeG/KHKmWhOhM90Qx5diP0Q7UW262SIdzvzMnRSAsnaxAb5IWFL/gyEwmdq+JFP
         INuXPCqRSOxaF1acP7RnmmlfkzmQn/lhEDJCnfel8KmMNMkofuoZmHxpza56vIBKSmmJ
         IOWj1Gm4pqTqDsDxgbklGmfEJm5VVUUpx/iLI34aheDUr7dBDan/tWNmKjPHRj/bT/JN
         nftSstnwoTn+QSX/mm07G6ZnoSk3dCrPrqljWRPcSQW4N3C/xXM1jRhIFFtQSeXMbgbD
         dgmA==
X-Forwarded-Encrypted: i=1; AL+hErGjJDVXZiqqMUuSo6Hp8IICw/h8PC04+iPR56Bjvh1/sDWK0eukw+FFA/tFcCSVSOoGFOFen9H8EAw9tnGdtARW@lists.infradead.org
X-Gm-Message-State: APuU4Z8NvK5z+f3GTYZ6vUPCwkzVXqJoyQoixrRwOu1Lrpwa9H+DFdTd
	0vGhWhtVPvMPcZbdAEtrCQYNHlv2XXRk30Asf5AN97Ay5MPB/Ncks7pfKZiXh+ykQEKGMYzVTTp
	rPorH7JXWoAbWGxFP8yZFFGF5Xw==
X-Received: from ioof4.prod.google.com ([2002:a5d:8264:0:b0:9ce:2f72:b1ea])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:14d1:b0:4ef:2584:78a3 with SMTP id 5614622812f47-57fc62a02e0mr4642653b6e.52.1797013384459;
 Fri, 11 Dec 2026 10:23:04 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:26 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-20-coltonlewis@google.com>
Subject: [PATCH v11 19/31] KVM: arm64: Allow kvm_vcpu_pmu_resync_el0() to
 resync filters in process context
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_182306_765717_6CF89140 
X-CRM114-Status: GOOD (  12.76  )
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Previously, kvm_vcpu_pmu_resync_el0() only scheduled
KVM_REQ_RESYNC_PMU_EL0 when called from interrupt context (such as an
IPI reprogramming host perf events). When perf_pmu_resched_update() is
invoked synchronously from process context during vCPU load/put to
reschedule host events around guest-reserved counters,
armv8pmu_enable_event() calls kvm_set_pmu_events() and
kvm_vcpu_pmu_resync_el0() in process context.

Update kvm_vcpu_pmu_resync_el0() to call kvm_vcpu_pmu_restore_guest()
directly when not in interrupt context so that newly rescheduled host
perf events have their EL0 exclusion filters applied immediately.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/pmu.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/pmu.c b/arch/arm64/kvm/pmu.c
index 8d8cfc71408db..4967e67b63989 100644
--- a/arch/arm64/kvm/pmu.c
+++ b/arch/arm64/kvm/pmu.c
@@ -213,14 +213,17 @@ void kvm_vcpu_pmu_resync_el0(void)
 {
 	struct kvm_vcpu *vcpu;
 
-	if (!has_vhe() || !in_interrupt())
+	if (!has_vhe())
 		return;
 
 	vcpu = kvm_get_running_vcpu();
 	if (!vcpu)
 		return;
 
-	kvm_make_request(KVM_REQ_RESYNC_PMU_EL0, vcpu);
+	if (in_interrupt())
+		kvm_make_request(KVM_REQ_RESYNC_PMU_EL0, vcpu);
+	else
+		kvm_vcpu_pmu_restore_guest(vcpu);
 }
 
 void kvm_host_pmu_init(struct arm_pmu *pmu)
-- 
2.56.1.987.g2ec0ab4260-goog


