Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 235ED606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gXHMg966;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PK8/Ds/G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JSQf10NmAxr1VXFZ5dhJHF+SApniiW4KGIF/dy4STcA=; b=gXHMg966KCUgz6/m4Wz6DObXx0
	We2C3RXNTexrsOXYO6d8tIlG+JfQsUS1i2bFmtvIQh2gfnrgkENWQcZzT7eFpbjC2+euyj9v9hKrA
	MNuVl7IJpUAn2BQcswKoesx2Tqwl40PaJ6fSsecAx4CQczBttRKbXo3sOQWNI4YZyRt48vHLTuFSA
	vHmR2TSvQ/TB3Z6rGpM34Va1KSAAxv2YAUuwQWUGoUY6yejP3qFxDo11tnUiUpAg0E+MITKCfHbce
	QY61+pHuAfko4BjrGKKnHBCj/hHoMC9a68Yf/Tjb5p6ykW3RAxXDJcXke8bBOua2NkEDNXdwBMoW+
	UlOnuNtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPSx-00000008UE5-443A;
	Tue, 01 Dec 2026 15:08:23 +0000
Received: from mail-pj1-x1046.google.com ([2607:f8b0:4864:20::1046])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPSq-00000008U5f-29BV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:08:17 +0000
Received: by mail-pj1-x1046.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so8017286a91.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137696; x=1796742496; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JSQf10NmAxr1VXFZ5dhJHF+SApniiW4KGIF/dy4STcA=;
        b=PK8/Ds/GmLZevtq9wXTQKkGOSIaOa+IwR/806fa1c/fEVfTkslcA/7S/xRD9R9Lifl
         jxuVWZiBqAkzDTTxDgJgFp6cK6qX6fZkUmKjpSmxjKPv3sWS3FPQtgdDuLsaphn3omBN
         uIbUD08uK4co7W5+ByUYRhNNec2NFa7N9b07MgWizq3TAdtq3+t0gDF4OJkRdkQTb9yl
         iPDyj+OkPyoiLWIfh03fyB0v4/dPaEiqEnqLypx3+46DwUcbnK2FYcJGxajgpgeUyQ0C
         SIR+dEuTQin3aNeHQ5ZDFSZbSIQu0MpFOUCC9uwQLt7dcmsSyZn9X4YDHMHD989QrLY7
         Nr9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137696; x=1796742496;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JSQf10NmAxr1VXFZ5dhJHF+SApniiW4KGIF/dy4STcA=;
        b=w3mgqIIg22jM9i+s14q03DaaD97dei42m4cMwTClERnRoUSHes4PMxPRzO+GVhcRgU
         1iSZV2Swhd49ZCCNN/Jq2W40zPXki6mvFmJQow8HoFplpa0JquVDnbo5JZKFrEw4wrDh
         EL1ilhzQfqcdsWWjR5zhXj/kgEeb9p19DXOtmr21enXuXRzMlNUK0OZDALJBnieVxy1h
         F+wFqVYD0EHOad2Bt9aUKQaIHHL48bJoJS5pQJaN3HhdGync2bx28A9OKnVoRpeF01+L
         Q2ddWuWsEwfO0ZAluieP36wiV3GlWQc8Xc6RinIoSg0yF9m/qp4P2NfmecBiW9L7Zxwx
         I38A==
X-Forwarded-Encrypted: i=1; AL+hErH44/84+wNGwpSCqweR/2IHt8EMdvAAK3yBdP1+gS67K0CIdWRrq8AtiG5HixG0NLiDy25C9kVamri2Nt7zMqet@lists.infradead.org
X-Gm-Message-State: APuU4Z8AQOgQpnPHmM5iCLfJ3LRxcQmb3F7UYALAb6iehPI6bYj1asMj
	QOE3c/OapeVzUyw213WFtXY7J2JyTBNMkiQQcQ4X5rtXzJ17DdjkB1fTKcaiP5tW6ov3oXR2zBm
	nTUJTgj7n6f4LayYHXxPq6A==
X-Received: from pgjk18-n2.prod.google.com ([2002:a05:6a02:81d2:20b0:cc7:52da:b682])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1cc4:b0:3ac:ffb8:1809 with SMTP id 98e67ed59e1d1-3b41caea9e3mr32768436a91.39.1796137693838;
 Tue, 01 Dec 2026 07:08:13 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:49 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-8-jthoughton@google.com>
Subject: [PATCH v4 07/18] hugetlb_vmemmap: Allow architectures to make HVO
 enablement boot-time only
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_070816_554728_5AFC3F41 
X-CRM114-Status: GOOD (  16.31  )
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
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Architectures may need to configure the system at boot depending on
whether HVO is enabled. For example, arm64 needs all CPUs to support
hardware updates of the access flag to safely update the vmemmap in
place, and may want to refuse to online CPUs that lack it, but only if
HVO may be used.

Such configuration is only valid if HVO cannot be enabled later at
runtime through the vm.hugetlb_optimize_vmemmap sysctl.

Add CONFIG_ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO for architectures
to select. When selected, the vm.hugetlb_optimize_vmemmap sysctl is
read-only, so HVO can only be enabled or disabled with the
hugetlb_free_vmemmap= kernel command line parameter.

Signed-off-by: James Houghton <jthoughton@google.com>
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
---
 Documentation/admin-guide/sysctl/vm.rst | 3 +++
 fs/Kconfig                              | 3 ++-
 mm/Kconfig                              | 7 +++++++
 mm/hugetlb_vmemmap.c                    | 3 ++-
 4 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/Documentation/admin-guide/sysctl/vm.rst b/Documentation/admin-guide/sysctl/vm.rst
index 3cb0138e850c..f29da7a35289 100644
--- a/Documentation/admin-guide/sysctl/vm.rst
+++ b/Documentation/admin-guide/sysctl/vm.rst
@@ -699,6 +699,9 @@ pages.  So, those surplus pages are still optimized until they are no longer
 in use.  You would need to wait for those surplus pages to be released before
 there are no optimized pages in the system.
 
+On some architectures, this knob is read-only, and HVO can only be enabled or
+disabled with the hugetlb_free_vmemmap= kernel command line parameter.
+
 
 nr_hugepages_mempolicy
 ======================
diff --git a/fs/Kconfig b/fs/Kconfig
index 70a1d0760d28..0c1a436280f8 100644
--- a/fs/Kconfig
+++ b/fs/Kconfig
@@ -267,7 +267,8 @@ config HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON
 	help
 	  The HugeTLB Vmemmap Optimization (HVO) defaults to off. Say Y here to
 	  enable HVO by default. It can be disabled via hugetlb_free_vmemmap=off
-	  (boot command line) or hugetlb_optimize_vmemmap (sysctl).
+	  (boot command line) or hugetlb_optimize_vmemmap (sysctl, if the
+	  architecture allows changing it at runtime).
 endif # HUGETLBFS
 
 config HUGETLB_PAGE
diff --git a/mm/Kconfig b/mm/Kconfig
index 18925ccb4adc..eeab97e84ed9 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -466,6 +466,13 @@ config ARCH_WANT_OPTIMIZE_DAX_VMEMMAP
 config ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
 	bool
 
+#
+# Select this from the architecture Kconfig if the hugetlb_optimize_vmemmap
+# sysctl must be read-only.
+#
+config ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO
+	bool
+
 config HAVE_MEMBLOCK_PHYS_MAP
 	bool
 
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index df145776aa6b..1cc503a22699 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -685,7 +685,8 @@ static const struct ctl_table hugetlb_vmemmap_sysctls[] = {
 		.procname	= "hugetlb_optimize_vmemmap",
 		.data		= &vmemmap_optimize_enabled,
 		.maxlen		= sizeof(vmemmap_optimize_enabled),
-		.mode		= 0644,
+		.mode		= IS_ENABLED(CONFIG_ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO) ?
+				  0444 : 0644,
 		.proc_handler	= proc_dobool,
 	},
 };
-- 
2.56.1.839.g22a8290db9-goog


