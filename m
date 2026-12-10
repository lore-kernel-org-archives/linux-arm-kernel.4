Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B60B606A6A6
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3vAaIhgd;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aiGr3TFz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PexpeQB2V8g9OV6YHfqiLjJ4+n5B6Ud9NzFCwRWWZXA=; b=3vAaIhgdtGeZhdhS+Ph94xFGth
	m99Es12P/SyEyqNHXLKmxnM4hkK5hST6ppdIoJTUqYSlk2ASGwA82V26D/pddYQYQ/JCuhGCWhwnS
	fl9leoSaDZxVM72eev79Q9Vvmu1ej0IBnqAqV/JRy2LTdwhzDHfJEUVVWcJAHElI4rxxiBbmQslz5
	OSD+5zqc6jBoUa9UaKSYW2qb0I4F23C3nbIsirsHf/fdEY7alpDimlIToUG6q4Q/iIZufSXK0etAB
	secWcucGNoXF9Pp4JZ9v73LPdFQ9M4ci3Oclx4Jx+wgBWqzdsgZ6GHMnT5Aopa5OrXCaZqnNV9ho1
	6Gx4tleQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUmB-0000000DlLv-24wL;
	Thu, 10 Dec 2026 03:24:59 +0000
Received: from mail-pl1-x645.google.com ([2607:f8b0:4864:20::645])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUm1-0000000Dl9W-0kjQ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:24:50 +0000
Received: by mail-pl1-x645.google.com with SMTP id d9443c01a7336-2f0578f1d51so21333235ad.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 19:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873088; x=1797477888; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PexpeQB2V8g9OV6YHfqiLjJ4+n5B6Ud9NzFCwRWWZXA=;
        b=aiGr3TFzNm9xVEFYXzz0o7T2pyp0sTsdq0elSaYcqRKt6zybQT5jCOnrXz6cMF7DA3
         zf+P+8NXGq15+BHfKq7pjFURuH03vrDNjNG0IYyRRpwh9LumCtDZv5hawmtZZow9NHpP
         8Ay/5LTFyyEqsrgw/oE2HWQte+CXbXGSEnWqScWhCbnxqm1GaFlX/Rk4HYWhFjcECvUU
         D1nZ7Bwc5d5J+TDfKb+6JN4d0jDrA/VDBB9TP22k4fVrkSTgDGpGj72cipjsNdcidUd3
         AGlOPb+Iil5nRBv0rBuwheTFSdl04sX4gDEGPbYaL9SqElUmGpPmAZ/QLvrOpCgt++dG
         +mLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873088; x=1797477888;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PexpeQB2V8g9OV6YHfqiLjJ4+n5B6Ud9NzFCwRWWZXA=;
        b=swJigjCeEX+XW/hpOQadNlz6ntrVFG48I9YIRLmr/GwvnVApl+7YXPaSd6GpjcB4rj
         EGC0vyM1aLiZvMEfF1BMmJgTvrjc+Cq7sjpKIaEBgCUdwXZQb/XB/+iChWUzTNY2VHw9
         fTwC+4hldQon+pgXd/SIFAsohaOq+6FK4UoBUFFyBY0W6ZE3cIrAnfyyUdlz/htJ3xUw
         gxymQ1gWVDNArVcDmgxy4U1jT1x82qJtrBwMQu/yMXAkT/5f6beeQ9poRsL3VxcMNNu4
         vM/+J6nEEld0ha/pxAZWM8M5uxAA/wsMZe5CjjjUeFRxhqIbTT0wMWGgjLGIJxdSfpgc
         acKA==
X-Forwarded-Encrypted: i=1; AL+hErEJZg1I7bDtk0MHJjvzX8Jk7JKsvzd+Bmd+POTlKFl5keCqRNwX/FFMcF27DXrBO5SM8JnCewsHGhKa7HdFxj9w@lists.infradead.org
X-Gm-Message-State: AB4q+uElsluVv4LEHvCLu/i8lCzIZ6tB3tOfHon/WGacP9JD6ZBIwJkn
	pFzo+v+Rgv0UjJWsznEaOYr/9IUhBkhISMamTt6NK9beDLnY4wk8XhEl1tvGd4Aicy6jGTCy8Kl
	N9jpFhDwaZzA1lB7ERTUrrw==
X-Received: from plev16.prod.google.com ([2002:a17:903:31d0:b0:2ea:7f9c:2ce])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:1b6f:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f42c3ebbafmr51321685ad.19.1796873087562;
 Wed, 09 Dec 2026 19:24:47 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:15 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-8-jthoughton@google.com>
Subject: [PATCH v5 07/18] hugetlb_vmemmap: Allow architectures to make HVO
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
X-CRM114-CacheID: sfid-20261209_192449_239845_B7594460 
X-CRM114-Status: GOOD (  15.65  )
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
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
index 0119c530dcf9..7c43af7d1ec5 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -673,7 +673,8 @@ static const struct ctl_table hugetlb_vmemmap_sysctls[] = {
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
2.56.1.987.g2ec0ab4260-goog


