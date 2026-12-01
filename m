Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA2E606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=koIrReXU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAzGAxid
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JFSJmlXeq4fxEfPXCfDnDBhQ3CS7u6SEMxRzKRC9znU=; b=koIrReXUNKK2WG
	ULDZaSqiF07kcwNcc7nEATPkaX8rwXcAcoQHcdAwAz/A0btBAElrBNFqpAqf06io6/cozdG764wQG
	puI8ALREHdI6X+4PWN7wp+UUK9FpTKKipe0wRsCpjEYnmnToVav3geUSj1JQ23LWcRD7UvjaaTgsO
	AUv0tkgLNHUMAhGvYuJuHmUmbP03cboxfC+cQrG1FUIQUSvFRns4oYjS2Mm1ZqjHtc1CFG9tlesGF
	OEjxmXlCMe8g2ute8jBmLO91i5SVKpTnocxARpCOSpS2Kbe7OeSDUS/3knsge5AQsFSQMxgY2ODWn
	cSS8Rh09KHxlydV5aP9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3E-00000006DKR-2SqZ;
	Tue, 01 Dec 2026 01:53:00 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3A-00000006DGa-2QLt
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:52:57 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so92728325e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089973; x=1796694773; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFSJmlXeq4fxEfPXCfDnDBhQ3CS7u6SEMxRzKRC9znU=;
        b=oAzGAxidfoyfJFRkMMi30terooHOUjoyxcvaDGCgplej+e+PCM87xGbK0AqPiPKLme
         k/6Ms7pzPt/wjnJJ7TKi+QRaxFBETNvzbzvVyfdRvZai6DS4JKequvWnnAXtjsSAbEAg
         MrX43zPwpyFnQ4VQALfT+wczPBn/ljzrXsynLWxgfsgakipYFAamAVofBUPaT8A5rAMA
         2pnJ50NT3kf/41QxjHQVhL6SEaW8avyrMU58kMJPrvdzfXz225BGli2GUezWLxTHnYk5
         eUINgGX2oFOVhlbP8wxnfoRLU6hQXjb7aRNOkYf+KKudCouesqg9n2EV4w6h9ZpzW69C
         6N6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089973; x=1796694773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JFSJmlXeq4fxEfPXCfDnDBhQ3CS7u6SEMxRzKRC9znU=;
        b=0Qb9erW/b7PYEySplsjWnQL4UrhfB1FunZhBSxt2ds738/1O7ahnLKpvAuoGuwluw8
         mrAegpxUNw96vpfkvn3/T5Puym3nQXZq9Kn2q0VE0Xo5ArqDzL34FpMwh1hX1B8LujQ8
         vVMgMxUYLTi2zdQtPQlV/SiAEzn2hQQ0D+ijZdEVUJRgdu3jnweWhHG7JUUSou/KCNQx
         Lpi4jytVJ72Zzf1pDSO2E8mm/hiCJGd+7womnNMEpM6cpGJ+fZKz6miskcIeF+A5hAVx
         TRsCy/H2FxDrlYnBX4kvAtbc1IpH5z67CmUqao3bXcb2B+quUlJWL1wP9VtH5xUPv4YS
         hF3g==
X-Gm-Message-State: APuU4Z8nAk6rcA3WJ7Ld1oGT00U2VTCyxWZonyPi68lfq34Ur37bnAEe
	nNLorc1+K/8W8EXxPkxQ/IfTZ1dpATJFEv0f8858YyIaq43JF85RhGMCOcjhucYMdhXH6iTD
X-Gm-Gg: AZFdTZeJ2NOk3NkXyYizOXSiiw2xx4CqCJJ9HsPfThA54wegmQ/nENU7UeNRdh7oQqS
	TIg7uV79FGq2xkCJd6bhorI1zwmaAW2am/QjoI/DcZGcaGpOC+Aa/o5aer6wClvyu6Uti00KPK7
	N/ApUt1Xw8OVk9sqyGGBuyq0qzNRt95ecotnnzNPK69TUSXTz7ksoGeqEEskgGMy+Swpk4+aNyd
	PocVuRBZzEkzTxBK4BqWm355kDmfiy13FDV9+tPLVbMW23XXBz9zKIJvuklzzh9x5b+l+JeBIm7
	53XLsROo3GBMDaYqFA2ve0dWMpfVh4/p/cPYy2/58X0Ps4NLGCH2YEXjjQpR5ml90y6980C7uaB
	xVxC1W9b3zt5at3XVeBicN9NiqxDKbm6p1vaBpPtNgBdIMgG5VGGTBULbHT0lHUZ9GVgXMf5MLT
	hZbiEWH4C5xaZnhZpZ0xQ03+Kr3q3m2hRvj1eZCIpG5o+3dp2Wq2gvxRn5nAKAuhK/zuZs9qcJx
	R1KfHIqM4Vp4UJNrEhm3oJH2sexepKRByuLMkJ3EvjbK6U/fpl9Aj6R1IVMUYX8hzx+9z1G7OLP
	KpJ0LYDRUqQlF12CcpjnbVPbpPvslxJzlinmWQ==
X-Received: by 2002:a05:600c:3b1a:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bb8881d4damr752090335e9.28.1796089973099;
        Mon, 30 Nov 2026 17:52:53 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.52.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:52:52 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Kees Cook <kees@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 05/43] mm: Avoid split pmd ptl if pmd level is run-time folded
Date: Tue,  1 Dec 2026 01:51:37 +0000
Message-ID: <20261201015240.1017259-6-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175256_810531_7A34222E 
X-CRM114-Status: GOOD (  22.75  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

If there are only two levels of translation, the first level (pgd) may
not be an entire page and so may not have a ptdesc backing it (this can
be the case on arm64, depending on VA size and page size). Even if it
does have a ptdesc, pagetable_pmd_ctor() is not called for it, since it
is a pgd and not a pmd table, so the per-ptdesc ptl fields are not
initialised.

So far this has been fine: the arch knows at compile time whether the
pmd level is folded and, if so, does not select
CONFIG_ARCH_ENABLE_SPLIT_PMD_PTLOCK. With boot-time page size selection
the number of levels is not known at compile time, so the choice has to
be made at boot.

When CONFIG_ARCH_ENABLE_SPLIT_PMD_PTLOCK is selected, make
pmd_lockptr() return mm->page_table_lock if mm_pmd_folded() is true, and
have pmd_huge_pte() use mm->pmd_huge_pte in that case. Add
CONFIG_ARCH_RUNTIME_PMD_FOLD for arches that fold at run time, and
CONFIG_MM_PMD_HUGE_PTE to describe when mm_struct needs the pmd_huge_pte
member (THP without split pmd ptlocks, or with run-time pmd folding).

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 78715f47a6259f419370cf8089bd79361516be26)
---
 include/linux/mm.h       | 17 ++++++++++++++++-
 include/linux/mm_types.h |  2 +-
 kernel/fork.c            |  4 ++--
 mm/Kconfig               |  8 ++++++++
 4 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 040cff64381b..14a35440c806 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -4208,6 +4208,8 @@ static inline struct ptdesc *pmd_ptdesc(pmd_t *pmd)
 
 static inline spinlock_t *pmd_lockptr(struct mm_struct *mm, pmd_t *pmd)
 {
+	if (mm_pmd_folded(mm))
+		return &mm->page_table_lock;
 	return ptlock_ptr(pmd_ptdesc(pmd));
 }
 
@@ -4219,7 +4221,20 @@ static inline bool pmd_ptlock_init(struct ptdesc *ptdesc)
 	return ptlock_init(ptdesc);
 }
 
-#define pmd_huge_pte(mm, pmd) (pmd_ptdesc(pmd)->pmd_huge_pte)
+static inline pgtable_t *__pmd_huge_pte(struct mm_struct *mm, pmd_t *pmd)
+{
+#ifdef CONFIG_TRANSPARENT_HUGEPAGE
+#ifdef CONFIG_ARCH_RUNTIME_PMD_FOLD
+	if (mm_pmd_folded(mm))
+		return &mm->pmd_huge_pte;
+#endif
+	return &pmd_ptdesc(pmd)->pmd_huge_pte;
+#else
+	return NULL;
+#endif
+}
+
+#define pmd_huge_pte(mm, pmd) (*__pmd_huge_pte(mm, pmd))
 
 #else
 
diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index 1ed35d258d2e..ed9277798631 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -1382,7 +1382,7 @@ struct mm_struct {
 #ifdef CONFIG_MMU_NOTIFIER
 		struct mmu_notifier_subscriptions *notifier_subscriptions;
 #endif
-#if defined(CONFIG_TRANSPARENT_HUGEPAGE) && !defined(CONFIG_SPLIT_PMD_PTLOCKS)
+#ifdef CONFIG_MM_PMD_HUGE_PTE
 		pgtable_t pmd_huge_pte; /* protected by page_table_lock */
 #endif
 #ifdef CONFIG_NUMA_BALANCING
diff --git a/kernel/fork.c b/kernel/fork.c
index d55a7d21a8fb..5a0db5a89615 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -647,7 +647,7 @@ static void check_mm(struct mm_struct *mm)
 		pr_alert("BUG: non-zero pgtables_bytes on freeing mm: %ld\n",
 				mm_pgtables_bytes(mm));
 
-#if defined(CONFIG_TRANSPARENT_HUGEPAGE) && !defined(CONFIG_SPLIT_PMD_PTLOCKS)
+#ifdef CONFIG_MM_PMD_HUGE_PTE
 	VM_BUG_ON_MM(mm->pmd_huge_pte, mm);
 #endif
 }
@@ -1110,7 +1110,7 @@ static struct mm_struct *mm_init(struct mm_struct *mm, struct task_struct *p)
 	RCU_INIT_POINTER(mm->exe_file, NULL);
 	mmu_notifier_subscriptions_init(mm);
 	init_tlb_flush_pending(mm);
-#if defined(CONFIG_TRANSPARENT_HUGEPAGE) && !defined(CONFIG_SPLIT_PMD_PTLOCKS)
+#ifdef CONFIG_MM_PMD_HUGE_PTE
 	mm->pmd_huge_pte = NULL;
 #endif
 	mm_init_uprobes_state(mm);
diff --git a/mm/Kconfig b/mm/Kconfig
index afff1b25b543..f0868970b367 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -611,10 +611,18 @@ config SPLIT_PTE_PTLOCKS
 config ARCH_ENABLE_SPLIT_PMD_PTLOCK
 	bool
 
+config ARCH_RUNTIME_PMD_FOLD
+	bool
+
 config SPLIT_PMD_PTLOCKS
 	def_bool y
 	depends on SPLIT_PTE_PTLOCKS && ARCH_ENABLE_SPLIT_PMD_PTLOCK
 
+config MM_PMD_HUGE_PTE
+	def_bool y
+	depends on TRANSPARENT_HUGEPAGE
+	depends on !SPLIT_PMD_PTLOCKS || ARCH_RUNTIME_PMD_FOLD
+
 #
 # support for memory balloon
 config BALLOON

