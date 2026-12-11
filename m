Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD81606A327
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 07:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OJh0ISGN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mDIdt39V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O10WXQkW2IUFBo7+Ke5NJushcPefhY83e64XN7VnqhI=; b=OJh0ISGNNzdG4u
	FU/xwvxeVWviUAK4cbYmqsr3usQT0pyapGnUBl6FtUgMx9g5SVtTxB28NPPq7lJkfRMU5s0nn9WXL
	Pc4dXDaUvwY/3aQPnbkwofH2E/VDILmrvyqCiqV56D4bbFHDBHt25ZbR8/3QPcPbrcOXBYiR97OQ1
	7zjRIJCU+lrXfDatF/qjw23Sn8s1fjlcklM8yVPXnGpCtUxXe+FPQolNKuEIV1y1blCd0K37zc25w
	gqtpl8y61TA2fqKkW9EUBS7mq8aKjNWQfaRMU0D/oG9s0ZaqrCaL4Mmw2Mpc19DNSuPFII0052xrd
	Px3wL/uxpkIMpcDuNsng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuwc-0000000HWVP-25e0;
	Fri, 11 Dec 2026 07:21:30 +0000
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuwY-0000000HWS7-0UDe
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 07:21:29 +0000
Received: by mail-pf1-x431.google.com with SMTP id d2e1a72fcca58-89d6bd67045so186695b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 23:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973685; x=1797578485; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O10WXQkW2IUFBo7+Ke5NJushcPefhY83e64XN7VnqhI=;
        b=mDIdt39V0KGnL+b3ENn1h1ijq5jDL+b1fLcE3P2bmS2ZsY+DOJnGcAZm++es+q6/Di
         HRKyBeZoN6Yn7xmv7hODKvg+oUVD45IVWAUoLNXK7BMJaREDR9dh8TDj1qhAh3y0plaI
         L1pKuFKRHcIAlRwdOl7j/SiPzeaeeZWqS7V48pNAUWM5A3UCu0i4AHFpRgYIWK716DlO
         g9WcadtLw+hCVi+jPCZR9tapex3cg3DD2ynLsnLUQoDicxhIozCfxeuPzYh1LzwJ0+RG
         SVnPY6xovkdVn5SCFw/E0PFRq8i7X9XsWmEc1p9gDvgj9T3nXBvZ4Yct3fAkdOKsxHmk
         Ex6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973685; x=1797578485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O10WXQkW2IUFBo7+Ke5NJushcPefhY83e64XN7VnqhI=;
        b=O7Xt+AE8kQcpDmPKyIgtRdE3Uh5U4L6PU3AJpkNXilwzOFnN3REoPU9XvJCuG8V4VQ
         DiM/jKYRNSXx4jxY/yHc/2ZE32sev+SXrhAFgbqe6e46dsltAuxnyYGC87Muiy80kGfn
         ADXmvc5zbNRmHH0DzOSbZP63lvIoJOqr1YEOYxtOb5X3HvmA/XVx934p4FjkVKjHGyF/
         4sZAN9fDg9koX2b55JtS4OriqgwcOQ2gEy6xDYnQmhaZg6PqS51bjwm9uvbMae3K8HhP
         x00AYM9yjqUABLpdLPxmEayOjs2DexH1AYBfAe8uJXjs9tho7JvSznscNfesumiOXjXC
         MXJQ==
X-Forwarded-Encrypted: i=1; AL+hErG2f1rE5VLMlYaUHLO0aLinFJyVjinhj+5g/e0SE+RxCoRLJn5rkEFY5amthP9agwrX0JrwTOwcs6WSQiB15UHL@lists.infradead.org
X-Gm-Message-State: AB4q+uGqwC2m6gnl1CDdvhvUTYPJjmssOOAxBSaYczm1n0EYFio+Ca79
	THSQ9ile41FBG/0rOUr8tcupl401/DSyWPT3sNJ970Bj1HPO46+RgFZt
X-Gm-Gg: AZFdTZcg0JlrfZV1p4rLkSrpyUhDMN+dia2N0nTUIBDpdIO/7BvcDS4MfgwRYGak1yk
	Mmmr+ohfpGLekaL2Cd5aFSs9+dTjUiJMH/2X6AJE2ICQyYXA5Zd4o6UQ+7cxumny8f8rwk99q1i
	Hrn9TyrApqs1IHgQMD+MoPqMAjtAqgMayi4nEe4WB006op53wVw8GMOzVC6Kc08BUmxAEw68uZ5
	ZyS68Hilgdu7I8xdRqL+1Gj752z0L/xHmc2doskgvjoPwFEIfIEq8hfgmqgJvDD+bDhBeLivrub
	FzPW9fwy5saJpqsh3ZqmY8w9NKqR20+JnBX0C9uEqQrZMcdG+vsAfhsdNaF45W6xpBZzzR1ePFe
	xp4zNuSTazUE+c6LN0qABM1LBG71G/UtFCgKUBWCIyRkGx/DQP7EevVUD4pCF4TL3uFaNy188iH
	xysMfOjg/CtvF7lD+rh72XYzJJ9Ca8aRy0wapWS4xg+Dvu0Ly3at3bx3pKD7q0XjRHmIjYoB1p9
	s5VtKpYXxricLK9+6gtzA+FSE+qpM1iUtVAEle4pCUkQIzMODhSnLCjdiBK5PjC5YAJ6O8lxftZ
	lcV4R6t+r9NLn+Vcnusf3/6HoljkFQs+PKc8DvLo65eXxSqUAb/Eau7iSDgaOeAhP5x/KOk=
X-Received: by 2002:a05:6a00:408c:b0:8b6:5d60:8059 with SMTP id d2e1a72fcca58-8e86ec7f9e5mr375701b3a.6.1796973685202;
        Thu, 10 Dec 2026 23:21:25 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e86bea4a9fsm523171b3a.8.2026.12.10.23.21.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:21:24 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Wenchao Hao <haowenchao@xiaomi.com>,
	Wenchao Hao <haowenchao22@gmail.com>
Cc: Hongfeng Chen <hongfengchen@xiaomi.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH 4/4] mm/swap, arm64/mte: add arch_swap_invalidate_range()
Date: Fri, 11 Dec 2026 15:20:46 +0800
Message-ID: <20261211072047.1868714-5-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_232126_247064_FA9805FF 
X-CRM114-Status: GOOD (  15.00  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfeng Chen <hongfengchen@xiaomi.com>

swap_range_free() calls arch_swap_invalidate_page() for each slot.  On
arm64 with MTE, each call takes xa_lock and walks mte_pages from the
root.

Replace it with arch_swap_invalidate_range(), called once per range.
arm64 erases the tags of the range in one walk under one xa_lock hold.
A single slot keeps using mte_invalidate_tags().

Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
---
 arch/arm64/include/asm/mte.h     |  1 +
 arch/arm64/include/asm/pgtable.h |  9 +++++++--
 arch/arm64/mm/mteswap.c          | 15 +++++++++++++++
 include/linux/pgtable.h          |  3 ++-
 mm/swapfile.c                    |  6 +-----
 5 files changed, 26 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/include/asm/mte.h b/arch/arm64/include/asm/mte.h
index ff3d78329be0..7bfd248ca100 100644
--- a/arch/arm64/include/asm/mte.h
+++ b/arch/arm64/include/asm/mte.h
@@ -26,6 +26,7 @@ unsigned long mte_copy_tags_to_user(void __user *to, void *from,
 void mte_save_page_tags(const void *page_addr, void *tag_storage);
 void mte_restore_page_tags(void *page_addr, const void *tag_storage);
 void mte_invalidate_tags(int type, pgoff_t offset);
+void mte_invalidate_tags_range(int type, pgoff_t offset, unsigned int nr);
 void mte_invalidate_tags_area(int type);
 void *mte_allocate_tag_storage(void);
 void mte_free_tag_storage(char *storage);
diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index ce51c1b9be22..34a940e96287 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -1498,10 +1498,15 @@ static inline pmd_t pmdp_establish(struct vm_area_struct *vma,
 extern int arch_prepare_to_swap(struct folio *folio);
 
 #define __HAVE_ARCH_SWAP_INVALIDATE
-static inline void arch_swap_invalidate_page(int type, pgoff_t offset)
+static inline void arch_swap_invalidate_range(int type, pgoff_t offset,
+					      unsigned int nr)
 {
-	if (system_supports_mte())
+	if (!system_supports_mte())
+		return;
+	if (nr == 1)
 		mte_invalidate_tags(type, offset);
+	else
+		mte_invalidate_tags_range(type, offset, nr);
 }
 
 static inline void arch_swap_invalidate_area(int type)
diff --git a/arch/arm64/mm/mteswap.c b/arch/arm64/mm/mteswap.c
index f64202b69309..3a7294d17cd2 100644
--- a/arch/arm64/mm/mteswap.c
+++ b/arch/arm64/mm/mteswap.c
@@ -63,6 +63,21 @@ void mte_invalidate_tags(int type, pgoff_t offset)
 	mte_free_tag_storage(tags);
 }
 
+void mte_invalidate_tags_range(int type, pgoff_t offset, unsigned int nr)
+{
+	swp_entry_t entry = swp_entry(type, offset);
+	void *tags;
+
+	XA_STATE(xa_state, &mte_pages, entry.val);
+
+	xa_lock(&mte_pages);
+	xas_for_each(&xa_state, tags, entry.val + nr - 1) {
+		xas_store(&xa_state, NULL);
+		mte_free_tag_storage(tags);
+	}
+	xa_unlock(&mte_pages);
+}
+
 void mte_invalidate_tags_area(int type)
 {
 	swp_entry_t entry = swp_entry(type, 0);
diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index bc1353f03b08..6f711b5cc262 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -1456,7 +1456,8 @@ static inline int arch_prepare_to_swap(struct folio *folio)
 #endif
 
 #ifndef __HAVE_ARCH_SWAP_INVALIDATE
-static inline void arch_swap_invalidate_page(int type, pgoff_t offset)
+static inline void arch_swap_invalidate_range(int type, pgoff_t offset,
+					      unsigned int nr)
 {
 }
 
diff --git a/mm/swapfile.c b/mm/swapfile.c
index fae4be6da633..e9e140f36c9e 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1385,7 +1385,6 @@ static void swap_range_alloc(struct swap_info_struct *si,
 static void swap_range_free(struct swap_info_struct *si, unsigned long offset,
 			    unsigned int nr_entries)
 {
-	unsigned long end = offset + nr_entries - 1;
 	void (*swap_slot_free_notify)(struct block_device *, unsigned long,
 				      unsigned int);
 
@@ -1398,10 +1397,7 @@ static void swap_range_free(struct swap_info_struct *si, unsigned long offset,
 		swap_slot_free_notify = NULL;
 	if (swap_slot_free_notify)
 		swap_slot_free_notify(si->bdev, offset, nr_entries);
-	while (offset <= end) {
-		arch_swap_invalidate_page(si->type, offset);
-		offset++;
-	}
+	arch_swap_invalidate_range(si->type, offset, nr_entries);
 
 	/*
 	 * Make sure that try_to_unuse() observes si->inuse_pages reaching 0
-- 
2.55.0


