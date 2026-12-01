Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5423F606A327
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yDeZFyEd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T/k8BH3I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1PdM5SvsoA0R1C7WxmmJeY2guA3mXk2fN9R1nfp9HDg=; b=yDeZFyEdS6JnlI
	3Dw6R/1qBGIznEvDe7CUSClyUEXsDmsbK8NV5jiDmKKPkdA1jO4VnIu5qsy33tDfshhP18K/45OQ2
	2XSiWRVSBUex7HqOv9he3Wt3UnJvNBA+ER5nz4TMuaFJJ7qLOW7rs2xpxxvTP8c/wN2XxOtYWI/2H
	i4XCFFJlhIPHX10Ri4itZyXxPpjVmxM+gNQi+A7GKJcSCJov8IpUQCNtBLYZEb3SEEM+Yi3L0rKzN
	Fp+/NqKECy0jSPnKdfyGMshDUu37uA1D0bIgksv264VEoVgJLJwOn4Iz+O4Hpl1vrioMpGBK2vUnb
	5gavQargZ7qwI8h0Em9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD5i-00000006GHb-0EkC;
	Tue, 01 Dec 2026 01:55:34 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3x-00000006E0Z-2SZy
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:54:00 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so118107825e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090024; x=1796694824; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1PdM5SvsoA0R1C7WxmmJeY2guA3mXk2fN9R1nfp9HDg=;
        b=T/k8BH3IbKx8v/EDlXzR+SbH9v3dYxI8rck6qeCnL5ca+3UF2LVfZx5ZLglQmDemeV
         /r5w/XZTS9CK0fL582nQQD2E9b59CI67lZG8Cw0D0vtDtsAVxo+OU4d6GHaGAOypkC1S
         zbR4eRzDtJmRC1yYoM4K3aDZk00txfDQzMqM9KZIpeH1MryeYc7xFN5iaqRyWZa6Wu/E
         FX5qfA0RKB6pkNNyPhavM9/RSeomRBo5hGdsSvoSLtg2Zy/cfuUhRfobwNUjm2dARRCv
         EPwBKy9DJaeV1cNKDiJPFn3pwu6ydGAYQyl0Nw1i/bniJisLDpv+2A+kYTNH+EcKmR+E
         doKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090024; x=1796694824;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1PdM5SvsoA0R1C7WxmmJeY2guA3mXk2fN9R1nfp9HDg=;
        b=uPS2nXpsrdkFCtykN2bDRFQieOGtQo4UKK8dtyigtvY2FyjOUUzGHsPxyG33lEH6d7
         vnES2NyH1cVK/NpryRD5BzTNwnHqe7o3e9Zo3zzvJ62JkM3XAyUo2+Eq35ExS4j25QV6
         ESurwmZn3LK29dyqpHsxS+oH8XoOL/Lk3uRXMfgIHXp5uev9e9umL/Jb90N6DQBsbiYS
         UanPqJQXgqUQUs6Rb/1usCCz4i7kNRaJ1ogzCKCFECEBXu2N/vQ3sYvQtm0XTJMO4v5n
         NncFBxRVpE5g1iBpV/gNL0FVLrXhL6znKjjdp8GVPmyjxAmR2ANxvqRapNFNKOEYsuCS
         fxHQ==
X-Gm-Message-State: APuU4Z9aVsW1ClTbaO1FC9l+BUUS6LD8TF6buNbYFt/FRRQWdz9AqVTS
	60LotxRxUpDfN7A8AK6xs86QkglTF+ls0uTAwe16PMKA7yIDURutiVvQ+XQxwYAc8ZK6RT5r
X-Gm-Gg: AZFdTZcj2+mbatkB2sGiN4RwHsADvIFjlL0gQ16Aw+WRq8q4ft2uk+liEMwh05jaBOh
	3Ml+3NbI/5j0NyhAHFXF00S16BCyIto0hM64auFqIOnpcNqY1mUqmr8ruL+g/28t+YcyJowxdVw
	GDeKNwHo33yJqu0euwQ1XIYQsCPetgWSO8uWUTATmzj5W3VrB4d5NBgiR6N1Ac97adCogFh4VdS
	wRvtC+S1VhYlzQN5fjOtthLbNdki4xLRx59aq4iqr6urIt3ZKCkCFpOAHrTO45wZp+iGBp4AaCr
	weVLJQFg7o7GehaUbd/EYwHflTnQ8/cW1y+whh/aYCgLtO7o9RdFKwZEESqTqZV976TdCOZDn70
	HBDbM3H6HwkajSHzFLGaCYQ/77SpxnzGz7PgCDvoacOmDM+M43wIXdbpCz9hEGzWD1fT/gaBChF
	mPFAluKCHg6fCP5of7tMCIgm4eBS0aVO5bdyy+WO6OTZzirr7xdODDY2zHo/4cLAY2A8hxP7aq7
	AH68+QgRwUmH/pMUOiEDQanveQebOx+MeIi573tCIzSgbp2WSbBA7q9WijSPYzRflIL98jtK/w9
	BST9HtZWuZeF0/6IkhycogYgK/wnN+AXKInahg==
X-Received: by 2002:a05:600c:1d08:b0:4a2:392:9de2 with SMTP id 5b1f17b1804b1-4bb8882bd7bmr683856035e9.28.1796090023672;
        Mon, 30 Nov 2026 17:53:43 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:43 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 35/43] mm/zsmalloc: Size static limits for the worst-case page size
Date: Tue,  1 Dec 2026 01:52:07 +0000
Message-ID: <20261201015240.1017259-36-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175346_782840_4A4393B8 
X-CRM114-Status: GOOD (  17.21  )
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

zsmalloc uses PAGE_SIZE and PAGE_SHIFT in constants and in the size of
an array in struct zs_pool, none of which are compile-time constants
with arm64 boot-time page size selection.

Take the worst case where a constant is needed: _PFN_BITS uses
PAGE_SHIFT_MIN, since the smallest page gives the most PFN bits,
ZS_OBJS_PER_PAGE_BITS uses PAGE_SHIFT_MAX, and the 24-bit first object
offset check in set_first_obj_offset() uses PAGE_SIZE_MAX.
ZS_SIZE_CLASSES now depends on the runtime page size, so the size_class
array in struct zs_pool becomes a pointer that zs_create_pool()
allocates with kcalloc() and zs_destroy_pool() frees.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit dca1629b5374efd825c6a5bc6d4f210dae3b861f)
---
 mm/zsmalloc.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index 7ef80e0da626..09d131da22ac 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -72,13 +72,13 @@
 #else
 /*
  * If this definition of MAX_PHYSMEM_BITS is used, ZS_OBJ_PFN_SHIFT will
- * just be PAGE_SHIFT
+ * just be PAGE_SHIFT_MIN
  */
 #define MAX_POSSIBLE_PHYSMEM_BITS BITS_PER_LONG
 #endif
 #endif
 
-#define _PFN_BITS		(MAX_POSSIBLE_PHYSMEM_BITS - PAGE_SHIFT)
+#define _PFN_BITS		(MAX_POSSIBLE_PHYSMEM_BITS - PAGE_SHIFT_MIN)
 
 /*
  * Head in allocated object should have OBJ_ALLOCATED_TAG
@@ -137,7 +137,7 @@
  * possible object size: log2(PAGE_SIZE / 32) = PAGE_SHIFT - 5.
  * 32 is the hard floor of ZS_MIN_ALLOC_SIZE.
  */
-#define ZS_OBJS_PER_PAGE_BITS	(PAGE_SHIFT - 5)
+#define ZS_OBJS_PER_PAGE_BITS	(PAGE_SHIFT_MAX - 5)
 
 /*
  * Bits to index any object in the densest possible zspage.  Below this,
@@ -270,7 +270,7 @@ static struct kmem_cache *zspage_cachep;
 struct zs_pool {
 	const char *name;
 
-	struct size_class *size_class[ZS_SIZE_CLASSES];
+	struct size_class **size_class;
 
 	atomic_long_t pages_allocated;
 
@@ -502,7 +502,7 @@ static inline unsigned int get_first_obj_offset(struct zpdesc *zpdesc)
 static inline void set_first_obj_offset(struct zpdesc *zpdesc, unsigned int offset)
 {
 	/* With 24 bits available, we can support offsets into 16 MiB pages. */
-	BUILD_BUG_ON(PAGE_SIZE > SZ_16M);
+	BUILD_BUG_ON(PAGE_SIZE_MAX > SZ_16M);
 	VM_WARN_ON_ONCE(!PageZsmalloc(zpdesc_page(zpdesc)));
 	VM_WARN_ON_ONCE(offset & ~FIRST_OBJ_PAGE_TYPE_MASK);
 	zpdesc->first_obj_offset &= ~FIRST_OBJ_PAGE_TYPE_MASK;
@@ -2151,6 +2151,13 @@ struct zs_pool *zs_create_pool(const char *name)
 	rwlock_init(&pool->lock);
 	atomic_set(&pool->compaction_in_progress, 0);
 
+	pool->size_class = kcalloc(ZS_SIZE_CLASSES,
+					sizeof(*pool->size_class), GFP_KERNEL);
+	if (!pool->size_class) {
+		kfree(pool);
+		return NULL;
+	}
+
 	pool->name = kstrdup(name, GFP_KERNEL);
 	if (!pool->name)
 		goto err;
@@ -2276,6 +2283,7 @@ void zs_destroy_pool(struct zs_pool *pool)
 		kfree(class);
 	}
 
+	kfree(pool->size_class);
 	kfree(pool->name);
 	kfree(pool);
 }

