Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49136606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tru3YBB1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YB9YjQaZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vMPkl7srUHp5Z3M0RM0/7LIKrt9jde3EYFwlXVf0iME=; b=Tru3YBB1Tyky0a
	Na59b11AdoyzUC/69HQvVUhjLdoHxYojHrEPCnrAVh/ldETSwxxuE3LhibaMGsjjoX8ehAm6Suc0G
	0fBJbFIUtRq6FIMF0QIvrGQxO6OmF9QqfKT8ivSBr8JR5k9pOYzjyyS+1lAK04vn7bohttoybWgGo
	Jf/Kwdo8+lwEFB2qE3qkZxELC98evupPeOaSMUPytZwdXpfPsASxpzOogQR6nymrIlay+Zm8tpEY3
	sdR7YAF7vwflxgkdsXxteaOpC2kZ9is+9iwSNcvdO8309OtPhvQxjtYeNyISC6ZpUglXtSeX/iOvT
	melWn7jNBeAdOSeLtzgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3E-00000006DJL-0ZN8;
	Tue, 01 Dec 2026 01:53:00 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD35-00000006DEH-46AG
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:52:53 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso107017035e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089970; x=1796694770; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vMPkl7srUHp5Z3M0RM0/7LIKrt9jde3EYFwlXVf0iME=;
        b=YB9YjQaZcLLTFihvvA96dIgDBrnv454l4T/qsWbDwtB7VpXv0ZCU+XtqCYDmLa+LMP
         0SmZoG0LkcIYPNXTWgpZy4nAjvdbd9nWdjY6cknCVCGqvS0fPeY9s7ZzhN8NL1drlvnj
         6/JPmiuq9txArs9Q1rRy9Qjq7sTIIGlnJ2jnZujasOwNQ/KnaN6cddcga427ucm4JiFs
         GI8AP7vWm2yrrLzBPeuekNnAXiWNGAci/mYkz44pWrXBHTbu8VUdS5YhPeNpmMrxTZud
         p0IXK/Y5LgSlGWxoOmTPp9D+7M/Ydv8N+9Kr39zrLvHw2bxZ1/jCpcSfce11YWTq7joT
         zstA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089970; x=1796694770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vMPkl7srUHp5Z3M0RM0/7LIKrt9jde3EYFwlXVf0iME=;
        b=12zgQ4T9uFNG7YvtdJBJsN4AJQwAecyncZK5nHhFRLv1qbeDkJuu+dAxsx+dGS89nf
         qaR6n0p711ikl7hx8mToYrlrx7qo4uSu69zZUw1qIWj3pF90z+LJmV/tZtEo3jGssImb
         rDTvKO7qm4fOuuyFMuwvB4PiRy+oZfUICpylA3kjauYfEo2h6WmwaWOXfW7E7KP+8xdh
         v07/ktTrRacrzJ18FmWSnbfmY6qC1m9ohb69n14SgYm8b/SKGyOTnRvLRs0kw60XPH/r
         8EH6FeZvAI7S4cS8efEvrBgHzCMp9N7oyAcbnHD3GApI7VW9HsBY8qbA8qrrSDQwjKqP
         wPyg==
X-Gm-Message-State: APuU4Z+70B9x4dq3wvzMgRJDq7Ht68AAOJPgdHdOl/GS4DAhGKd5jYmY
	0eRq9SKvIT3luG3E6CZlD2T/pFoAdE/LW2f2Ru01531RP+pKUUnn/jpFIklqZCMRi/XX3p3G
X-Gm-Gg: AZFdTZe9oHwJJSNTgmdK5ad7RA358Nm2dIhfhui05eBWaSH9jJgIcMcAWy/ZPar95AW
	SAhvA12EYZPY/bjfpL0/QmBgRsMuNsQItGimaGBBtAR9IJ0ywx11TG+v2ZDOv0+AWSgTbZ1pJr9
	w1k3Zq2InG86GcQI/FldQR0WKDuN9PM9z9BjLnSxpgEgIXoTdTD2Aev66+l0Qv0d0ew6EalwKzR
	XqfWqjVqSRz9FJ/faxwJh9UfyDzTQzjN3Ii+1RVnVAlxkUsIUpduNUzdKQJvG7mQccxLE4jomva
	SlwXNN9H5m9GqQbUrrL6B/baExMy5AujB2c3lW3fLOSJfVFuNecQSPxx+muf7t2ww4+Y0c/G31n
	mco4tkqo2CYqv8VO1w/5wUYBIWltylzMwKZ8cAXhk6adv1X81UIXDEV6nblmvNqOhafvPbEXWGN
	br/4dxXvsDkGFgG3Imw6+rVw3FBzR93Chunjb+YPtmWqHmywpHGtNpOUoKiihMTvfxLS9hYSk/u
	nXVbRxhtoRTgvrzsYzqzWGK36e7oMcBqA8a2fS4drIV3rW64L6dj0SPHaBe4A2ecx+YNLm/aKbj
	ueonm44Hlo5ftPu3eE9TAHeFKqXMMBAPoADEiA==
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bb887ffee2mr676853155e9.9.1796089969644;
        Mon, 30 Nov 2026 17:52:49 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.52.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:52:49 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 03/43] mm: page_frag: Use PAGE_SIZE_MIN/MAX limits in page_frag_cache
Date: Tue,  1 Dec 2026 01:51:35 +0000
Message-ID: <20261201015240.1017259-4-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175252_065236_F81811F9 
X-CRM114-Status: GOOD (  18.50  )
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

With boot-time page size selection, PAGE_SIZE and PAGE_MASK are not
compile-time constants, but struct page_frag_cache, the order mask and
the BUILD_BUG_ON() checks in encoded_page_create() need constants.

Define PAGE_FRAG_CACHE_MAX_SIZE with PAGE_MASK_MIN. Choose the layout of
struct page_frag_cache using PAGE_SIZE_MAX, and choose
PAGE_FRAG_CACHE_ORDER_MASK using PAGE_SIZE_MIN. Make the
BUILD_BUG_ON() checks in encoded_page_create() use PAGE_SHIFT_MIN and
PAGE_SIZE_MIN.

In __page_frag_cache_refill(), turn the #if on PAGE_SIZE into a C if
statement so that the large-order attempt is decided at run time and is
dead-code eliminated when the page size is fixed.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Acked-by: Vlastimil Babka <vbabka@suse.cz>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit c15bbe772338e7c74cd1eaa8d1034a0c9ad0c0f9)
---
 include/linux/mm_types_task.h   |  4 ++--
 include/linux/page_frag_cache.h |  2 +-
 mm/page_frag_cache.c            | 17 +++++++++--------
 3 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/include/linux/mm_types_task.h b/include/linux/mm_types_task.h
index 11bf319d78ec..704c3c31d11d 100644
--- a/include/linux/mm_types_task.h
+++ b/include/linux/mm_types_task.h
@@ -44,7 +44,7 @@ struct page_frag {
 #endif
 };
 
-#define PAGE_FRAG_CACHE_MAX_SIZE	__ALIGN_MASK(32768, ~PAGE_MASK)
+#define PAGE_FRAG_CACHE_MAX_SIZE	__ALIGN_MASK(32768, ~PAGE_MASK_MIN)
 #define PAGE_FRAG_CACHE_MAX_ORDER	get_order(PAGE_FRAG_CACHE_MAX_SIZE)
 struct page_frag_cache {
 	/* encoded_page consists of the virtual address, pfmemalloc bit and
@@ -55,7 +55,7 @@ struct page_frag_cache {
 	/* we maintain a pagecount bias, so that we dont dirty cache line
 	 * containing page->_refcount every time we allocate a fragment.
 	 */
-#if (PAGE_SIZE < PAGE_FRAG_CACHE_MAX_SIZE) && (BITS_PER_LONG <= 32)
+#if (PAGE_SIZE_MAX < PAGE_FRAG_CACHE_MAX_SIZE) && (BITS_PER_LONG <= 32)
 	__u16 offset;
 	__u16 pagecnt_bias;
 #else
diff --git a/include/linux/page_frag_cache.h b/include/linux/page_frag_cache.h
index 41a91df82631..49a0b0b51446 100644
--- a/include/linux/page_frag_cache.h
+++ b/include/linux/page_frag_cache.h
@@ -8,7 +8,7 @@
 #include <linux/mm_types_task.h>
 #include <linux/types.h>
 
-#if (PAGE_SIZE < PAGE_FRAG_CACHE_MAX_SIZE)
+#if (PAGE_SIZE_MIN < PAGE_FRAG_CACHE_MAX_SIZE)
 /* Use a full byte here to enable assembler optimization as the shift
  * operation is usually expecting a byte.
  */
diff --git a/mm/page_frag_cache.c b/mm/page_frag_cache.c
index 8914437ddc51..d4419caa0c06 100644
--- a/mm/page_frag_cache.c
+++ b/mm/page_frag_cache.c
@@ -23,8 +23,9 @@
 static unsigned long encoded_page_create(struct page *page, unsigned int order,
 					 bool pfmemalloc)
 {
-	BUILD_BUG_ON(PAGE_FRAG_CACHE_MAX_ORDER > PAGE_FRAG_CACHE_ORDER_MASK);
-	BUILD_BUG_ON(PAGE_FRAG_CACHE_PFMEMALLOC_BIT >= PAGE_SIZE);
+	BUILD_BUG_ON(order_base_2(PAGE_FRAG_CACHE_MAX_SIZE >> PAGE_SHIFT_MIN) >
+		     PAGE_FRAG_CACHE_ORDER_MASK);
+	BUILD_BUG_ON(PAGE_FRAG_CACHE_PFMEMALLOC_BIT >= PAGE_SIZE_MIN);
 
 	return (unsigned long)page_address(page) |
 		(order & PAGE_FRAG_CACHE_ORDER_MASK) |
@@ -53,12 +54,12 @@ static struct page *__page_frag_cache_refill(struct page_frag_cache *nc,
 	struct page *page = NULL;
 	gfp_t gfp = gfp_mask;
 
-#if (PAGE_SIZE < PAGE_FRAG_CACHE_MAX_SIZE)
-	gfp_mask = (gfp_mask & ~__GFP_DIRECT_RECLAIM) |  __GFP_COMP |
-		   __GFP_NOWARN | __GFP_NORETRY | __GFP_NOMEMALLOC;
-	page = __alloc_pages(gfp_mask, PAGE_FRAG_CACHE_MAX_ORDER,
-			     numa_mem_id(), NULL, ALLOC_DEFAULT);
-#endif
+	if (PAGE_SIZE < PAGE_FRAG_CACHE_MAX_SIZE) {
+		gfp_mask = (gfp_mask & ~__GFP_DIRECT_RECLAIM) |  __GFP_COMP |
+			   __GFP_NOWARN | __GFP_NORETRY | __GFP_NOMEMALLOC;
+		page = __alloc_pages(gfp_mask, PAGE_FRAG_CACHE_MAX_ORDER,
+				     numa_mem_id(), NULL, ALLOC_DEFAULT);
+	}
 	if (unlikely(!page)) {
 		page = __alloc_pages(gfp, 0, numa_mem_id(), NULL, ALLOC_DEFAULT);
 		order = 0;

