Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C7A7606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BwIcDXh9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=rSw9nkWT;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h5FSU8Rs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5CFBTJXzw3y+WJZU+bt29L5w8zdhsWvsnqh2ravpcxY=; b=BwIcDXh9mSlNCKU9Gmo8Z0y6PO
	G+ZXF+MI4NK+Btwimcyck+LLhymg72ItuR8F/sM/9LsFvPVBw2F7y6uo8o3eTYTFgrQ3jVLgNp3s8
	BFq5mcMhBEs2jSAoebspp/2jujNb/gllZBP2lkGwA6F/7cAM36tuu7mb9mJp94VipnvtcJldYr/V2
	6vmXIuH55t9ILCD2pl4JgMujW/DdNL53om1zDO1yG1V2s0xUJqbFENDPbQkMZ5/rJHLs8SzgECyNs
	0QtC5jVVGWimM1+FwqU0AwMZMTXXje9PRXIegCxwOiMxVQ21xcT1SmKIANiRdEAFlqVugHsPDZuv8
	mlMyiZVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUmn-0000000DmBR-1rWl;
	Thu, 10 Dec 2026 03:25:37 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUmV-0000000Dllx-0nDV
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 10 Dec 2026 03:25:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=5CFBTJXzw3y+WJZU+bt29L5w8zdhsWvsnqh2ravpcxY=; b=rSw9nkWTvgiMH01wBxYtaZs78d
	i29t1vDbYTATo3NJXDXc9sSMUzApBg7xogFG0qMAzvZtyrKGkGPT4NEkI7I6ShCdoGv3Ymf+vpggu
	civdzqU8WuXRqyjIYetlTy5sVylQPFtQfAVqW+YYYnIYRO5rBO43gMrO+3pH2dN9KPgMlkCQvH+6r
	cH6VEE2kHpimDamQnglovhPRwtEEy7+Jg0II1jNFWSUpmvsZ003wwCfbw+e4V6EMDEjPzdct9O+ty
	yr9r/I2EmblAsTsL/8oIO5Vq4ugu55rcyyxH62DDO2UCF78wuR6Z2MayFG58CDv6S1NG0qZa076XE
	zP2FqBaA==;
Received: from mail-pj1-x1047.google.com ([2607:f8b0:4864:20::1047])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUmI-00000001HjD-3IHI
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:25:11 +0000
Received: by mail-pj1-x1047.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so1122261a91.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 19:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873103; x=1797477903; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5CFBTJXzw3y+WJZU+bt29L5w8zdhsWvsnqh2ravpcxY=;
        b=h5FSU8RsRwlfXIJww/8oMVZE1GDgbl5Rw1HGeX5ThvYqc+8ooyJV2ivLnk6vtt5pwS
         z3ylksi/gn7djMyL6dPGe+G5u8+jQmr6LMnXZGgPocvaEAoloHo+pcmEp+LKVXj1R7TW
         ShMbSbI6G8Gdk6vvEwJJYggLZT59kS97Jcz7LpTK5Fv1MWUFqOAyoN56k0E5Jjd5C6NW
         dWR5r7wevFtsyjxFajGsSGVf1z55KQ7x4LP3NMZytrcHXyNjl4BadiYDfKFdvBQBQhuU
         FNoriR9aveykn+ukNvcMNbGCXhKUxFchZ4+FcEULUqwbPPa8fBB/9CptAmM+kYcrZyIu
         D3sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873103; x=1797477903;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5CFBTJXzw3y+WJZU+bt29L5w8zdhsWvsnqh2ravpcxY=;
        b=0xtpYngfYxofZD9t12LxFue2Xc6B4BPfxpBWmM7ansJM0CfGhixOyxQGVq2zEEWOkS
         nK+gnLmdkh7uQWY8+iKQgTEEPq+pfLiXzUbWgreuQq/d5Ji+kpDZjzdBq0xvb2KSI2RT
         yw8PLRVF3hlLK4DfI7IyRT+1nND284crhpuwvPK0ZOEzAcV/X9tMCNeontUxDIJqZ4ct
         d/3wlZmFWYJuQfVIKduMt/b5lM5KgYbXk+Knud+IZGdRfGx1ccXVynJixroEgKXRtRr4
         rP99/KR69rqjsOi98QJRArTU50kqZnl+TmEZ3WMPb+ARHonDv91ikkOFw+uzwJc3fwlm
         H9Zg==
X-Forwarded-Encrypted: i=1; AL+hErHiErAZvWMnvnQUXb1Co6KtdfPb5ej9tkPkv9CzcJbpPHlr6SRwLfMHjXCI1vEZc3XjcCkAKWyFonwYOEEzoqIW@lists.infradead.org
X-Gm-Message-State: AB4q+uGyNZUFUpPvCVsATze41f9dHvdmWgq5WdNlHRDBqJBV2UR1+xDq
	jm/x5gqqegVeNT9AbCNZDK81nYormZNmAmBaZFLNdWia/bfV2XxViy2Iv9uw+hFJkjVCFXsWAJy
	Pj74SCLgWmkgBINX7IHhhJQ==
X-Received: from pjnz11.prod.google.com ([2002:a17:90a:8b8b:b0:3b6:321a:2d1c])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:51c3:b0:3b7:e613:3408 with SMTP id 98e67ed59e1d1-3b86f386a52mr4234624a91.4.1796873102806;
 Wed, 09 Dec 2026 19:25:02 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:25 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-18-jthoughton@google.com>
Subject: [RFC PATCH v5 17/18] hugetlb_vmemmap: Add fault injection for
 in-place vmemmap PMD splits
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
X-CRM114-CacheID: sfid-20261210_032508_186311_24AC8D49 
X-CRM114-Status: GOOD (  18.26  )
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

Like vmemmap_update_pte(), vmemmap_update_pmd() may fail,
e.g. on arm64 when replacing the block mapping keeps racing with
hardware access flag updates. HVO handles such failures by not
optimizing the folio.

Add a fault-injection capability, fail_hugetlb_vmemmap_pmd, alongside
fail_hugetlb_vmemmap_pte. When a fault is injected, the PMD split fails
with -EAGAIN without touching the page tables.

It can be configured through debugfs or through the
fail_hugetlb_vmemmap_pmd= boot option. Since vmemmap PMDs are only split
once, the boot option is the most effective way to exercise this path.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 .../admin-guide/kernel-parameters.txt         |  1 +
 .../fault-injection/fault-injection.rst       |  8 +++++---
 lib/Kconfig.debug                             |  4 ++--
 mm/hugetlb_vmemmap.c                          | 20 ++++++++++++++++++-
 4 files changed, 27 insertions(+), 6 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 6f9e572d1a22..1136baa8cb78 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1698,6 +1698,7 @@ Kernel parameters
 	fail_page_alloc=
 	fail_skb_realloc=
 	fail_hugetlb_vmemmap_pte=
+	fail_hugetlb_vmemmap_pmd=
 	fail_make_request=[KNL]
 			General fault injection mechanism.
 			Format: <interval>,<probability>,<space>,<times>
diff --git a/Documentation/fault-injection/fault-injection.rst b/Documentation/fault-injection/fault-injection.rst
index 57bf3604153b..a0764354248e 100644
--- a/Documentation/fault-injection/fault-injection.rst
+++ b/Documentation/fault-injection/fault-injection.rst
@@ -16,10 +16,11 @@ Available fault injection capabilities
 
   injects page allocation failures. (alloc_pages(), get_free_pages(), ...)
 
-- fail_hugetlb_vmemmap_pte
+- fail_hugetlb_vmemmap_pte, fail_hugetlb_vmemmap_pmd
 
-  injects failures of the in-place vmemmap PTE remaps done by HugeTLB vmemmap
-  optimization. (vmemmap_update_pte())
+  injects failures of the in-place vmemmap PTE remaps and PMD splits done by
+  HugeTLB vmemmap optimization. (vmemmap_update_pte(),
+  vmemmap_update_pmd())
 
 - fail_usercopy
 
@@ -269,6 +270,7 @@ use the boot option::
 	failslab=
 	fail_page_alloc=
 	fail_hugetlb_vmemmap_pte=
+	fail_hugetlb_vmemmap_pmd=
 	fail_usercopy=
 	fail_make_request=
 	fail_futex=
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 6205508f1261..23a6ff0f5767 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2104,8 +2104,8 @@ config FAIL_HUGETLB_VMEMMAP
 	help
 	  Provide fault-injection capability for the in-place vmemmap page
 	  table updates done by HugeTLB vmemmap optimization (HVO), i.e.
-	  vmemmap_update_pte(). This exercises the rollback and
-	  partially-optimized folio paths.
+	  vmemmap_update_pte() and vmemmap_update_pmd(). This
+	  exercises the rollback and partially-optimized folio paths.
 
 config FAULT_INJECTION_USERCOPY
 	bool "Fault injection capability for usercopy functions"
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 9d91d1717a87..358605dd8b92 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -47,6 +47,7 @@ DECLARE_RWSEM(vmemmap_remap_rwsem);
 
 #ifdef CONFIG_FAIL_HUGETLB_VMEMMAP
 static DECLARE_FAULT_ATTR(fail_hugetlb_vmemmap_pte);
+static DECLARE_FAULT_ATTR(fail_hugetlb_vmemmap_pmd);
 
 static int __init setup_fail_hugetlb_vmemmap_pte(char *str)
 {
@@ -54,11 +55,19 @@ static int __init setup_fail_hugetlb_vmemmap_pte(char *str)
 }
 __setup("fail_hugetlb_vmemmap_pte=", setup_fail_hugetlb_vmemmap_pte);
 
+static int __init setup_fail_hugetlb_vmemmap_pmd(char *str)
+{
+	return setup_fault_attr(&fail_hugetlb_vmemmap_pmd, str);
+}
+__setup("fail_hugetlb_vmemmap_pmd=", setup_fail_hugetlb_vmemmap_pmd);
+
 #ifdef CONFIG_FAULT_INJECTION_DEBUG_FS
 static int __init fail_hugetlb_vmemmap_debugfs(void)
 {
 	fault_create_debugfs_attr("fail_hugetlb_vmemmap_pte", NULL,
 				  &fail_hugetlb_vmemmap_pte);
+	fault_create_debugfs_attr("fail_hugetlb_vmemmap_pmd", NULL,
+				  &fail_hugetlb_vmemmap_pmd);
 	return 0;
 }
 late_initcall(fail_hugetlb_vmemmap_debugfs);
@@ -74,8 +83,17 @@ static int hvo_update_vmemmap_pte(unsigned long addr, pte_t *ptep, pte_t pte)
 		return -EAGAIN;
 	return vmemmap_update_pte(addr, ptep, pte);
 }
+
+static int hvo_populate_vmemmap_pmd(unsigned long addr, pmd_t *pmdp,
+				    pte_t *pgtable)
+{
+	if (should_fail(&fail_hugetlb_vmemmap_pmd, PMD_SIZE))
+		return -EAGAIN;
+	return vmemmap_update_pmd(addr, pmdp, pgtable);
+}
 #else
 #define hvo_update_vmemmap_pte		vmemmap_update_pte
+#define hvo_populate_vmemmap_pmd	vmemmap_update_pmd
 #endif /* CONFIG_FAIL_HUGETLB_VMEMMAP */
 
 static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
@@ -107,7 +125,7 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 	if (likely(pmd_leaf(*pmd))) {
 		/* Make pte visible before pmd. See comment in pmd_install(). */
 		smp_wmb();
-		ret = vmemmap_update_pmd(start, pmd, pgtable);
+		ret = hvo_populate_vmemmap_pmd(start, pmd, pgtable);
 		if (ret)
 			goto free;
 
-- 
2.56.1.987.g2ec0ab4260-goog


