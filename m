Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D5A606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a/xBowYS;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LC3BIxOr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hc0UwOiPNy+kOvHlbVSJt+OGY5btzVcmtkJYP2iAXmo=; b=a/xBowYSwSENL/zKX+nk+tVbJc
	OTUO7ESLlgQnzVRdHOzPHhKC+ubMzWgAnqZyEpwT6DkRx5gR8PIe+2lv6PBJd1SRq7jkj79sqp0IU
	FiJrh7Wf8f3TsNY280lZ+dZKa/i+V2ENMjmpYgVkf0g9Dvc5//stXM5IZsFBktC32G01VQvUtTFCQ
	Q8bsQMClafxEAwFoJL8vZ2KX9jtogVIKTUeu2B48Dt2RVvil9zN+lP1Kuc+bpCIfignRJN5YR1ezM
	tin6Nauv82zD+Jxqy27wWvxV25kqMjitw5HxrvJSbou/X0v+PoetpzzjpB8JQ0lOqPEawZ9G1CxwI
	I4S2DQzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPT7-00000008UQB-0dwD;
	Tue, 01 Dec 2026 15:08:33 +0000
Received: from mail-pj1-x1048.google.com ([2607:f8b0:4864:20::1048])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPSx-00000008UBW-0a2d
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:08:31 +0000
Received: by mail-pj1-x1048.google.com with SMTP id 98e67ed59e1d1-3aed37745bcso9670254a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137702; x=1796742502; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hc0UwOiPNy+kOvHlbVSJt+OGY5btzVcmtkJYP2iAXmo=;
        b=LC3BIxOrDql+0LHWCBHZ+hL1DkuJt4z/JOfFaXW33sDF7vv51bjrqjzwpuXq2knuOQ
         gXoqxkxI4Ubj4FccIFHMDdQLFWh0sP1GbmfJ6CvGTgmipgUbJZ/QrblG5dCFTTztqaFP
         NYYbWO0yVcyiOd19PAmeTPPVBuNN1Ld+NIZQ1dEJHxcajzVQLckuKUH8DSUr/zMxo0kX
         zn13oICly8qeALOzNHRSmCuZInysEKPJPJ+qSJrMD6cxPWyoLQJODVfaeRq7FOqk9vYO
         ne+Z3FQXgwy24kLlR/LckgDCWOPEwR1HWpSZ62xvqD5jxtPmEO+lUs+EPwe0XuBtHtZa
         rSfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137702; x=1796742502;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hc0UwOiPNy+kOvHlbVSJt+OGY5btzVcmtkJYP2iAXmo=;
        b=zwquUx2pZMy7SPlKJS9c/BTdJT1GoUsZ56q23tglfS6rA+hA8LjF8M0QBJSL2a6eEn
         IO8+IOeCNwuAZIBVh7T5tZlSi/jbV3DfgoTqF6G5Vu7fMSmSwBuS2bqouVeTa8fYk08o
         /GAGoZ/HXIYameNdmR2Vng61+nWfRD4VDedL43IqaLPvk11aFz9w/D3WtZ3EqrS6PGwg
         lJkOA1vJ/uZXoNvdePTweiNcnx0lshkOcRmd2fGFGkoTEQlgfTwhfpxFX+lWS32R436K
         7oKpJUmTwxvwYM1QywXzPVgPe83txTBy5btOJ2AwTjaBzDC5HL7G4HTVJR5Cfp4IFF3o
         vxzQ==
X-Forwarded-Encrypted: i=1; AL+hErET4hkBrCEr0AOF523pYolXXev0WbuBGBRMFMrBP8jALg8tEDaLf8k18xZgJ6a/khdHOHbcNXiFryjPHhi51iTF@lists.infradead.org
X-Gm-Message-State: APuU4Z++/UOk598Uqt0h/Dnwi0N8UBCveYXjB8lH3dvnIBjyjeaFRu1s
	9vz/D1bJsjwzBxDyHGWh8HI2KE6QNvDMdMSJnn2WTFcdunTdPjQQOFfvHibo18vTpgv3+Q87GOQ
	jkWl6ZplZyRRfEZKIyOqgVg==
X-Received: from pjkk16.prod.google.com ([2002:a17:90b:57f0:b0:3b3:f7b5:a10a])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1a92:b0:3b5:32db:11f with SMTP id 98e67ed59e1d1-3b532db040emr10624244a91.18.1796137701950;
 Tue, 01 Dec 2026 07:08:21 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:59 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-18-jthoughton@google.com>
Subject: [RFC PATCH v4 17/18] hugetlb_vmemmap: Add fault injection for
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
X-CRM114-CacheID: sfid-20261201_070823_618558_194EBD54 
X-CRM114-Status: GOOD (  17.99  )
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
index 76bb05ce4332..6c31576bfd74 100644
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
index 99b40d4540e2..afd4ecec319f 100644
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
2.56.1.839.g22a8290db9-goog


