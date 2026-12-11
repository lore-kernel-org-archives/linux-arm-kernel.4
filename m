Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1DC606A335
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 07:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EHv5XUCq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ffXz+6c/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VWUDEg5kT/tlzOSspbdwlVoXEd6c9DKSS5nqbf5C3Mo=; b=EHv5XUCqSIV2Sv
	QXF80uczY1rSpwZxQHEu/GG5/sznIBvt/XWBYHKmKgB2YopWb0PCXyHujHtkXA3aEV/vDEfhrInb7
	DLrt6nJAgV4ZKtJ7oQlhDcdeMmpvlkpK64PIB81WHQQn9EN04KA3dGo36ao3Tu/Ee9lT+7zvm3REk
	pp/jACZXXFl/Hm5ikg/9h/HoUeKOREHkG0l7B5oOTtflMIhdKLhN9I87qwdCtCp2M3VLdHb7+yHSR
	1ezHlMnXY6EWXG+rDy7scyQzmNc82KP8X/0df70BNkayVnZOMbmDYIQxyT6BNW9n6Llc8YMJUGuxx
	5UYCy4iOVOoxN2N4h8kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuwI-0000000HWJG-0MRx;
	Fri, 11 Dec 2026 07:21:10 +0000
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuwF-0000000HWI9-3jvt
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 07:21:09 +0000
Received: by mail-pj1-x102b.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so416333a91.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 23:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973667; x=1797578467; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VWUDEg5kT/tlzOSspbdwlVoXEd6c9DKSS5nqbf5C3Mo=;
        b=ffXz+6c/CCNt6lac76ZQDukhrjwH714Lf9t8Rahgb6mhvZAn9c/sMitJN2LsvaxZ/m
         gPxP8YxWIr1D40r+qmRuMd4GC+Gz4llKOU7fRP23NEEkD7Ou4lcbtNp0jK23fIVNw4iq
         KSgC4M+/iWVr26gj+oJbV4QtnBfGSZWVOyBDQVQp8Cz1IJnlxRAvE5OZHScH2oqV3khT
         TqrSPVNiYIU5y56s0aPlR7ka0LgD0ePH7RJ/IoxCmLAzzB44WV5jsXnIG9iFZRkiD15c
         HInZLug+OCqujn6hMObq7SjKRlTAHTI62djEze8fiHXFk5U5fCWPgs8BA7t/k5EgaDLg
         S3EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973667; x=1797578467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VWUDEg5kT/tlzOSspbdwlVoXEd6c9DKSS5nqbf5C3Mo=;
        b=h8UYjySChBVjZJDtwqw+rJdpyiqfDzAcwrLNHAC/d2hZb4UwAo1YoFYPZ5eK+giXl1
         joUmHwLIniFDhXeuy8wrPMc5DXJM9NEbZ75Qyq1ZmwTKUWoo424scwNfG8idUc3TtlCa
         D3+A3Kx1lzd+SMBujwj0B1JG96uEDvDab69BnWc/R9jjIaZm/Un1dVIxk2ec7sfAJ+Mt
         /J7a+MKEsnMlxWFsaTdh4bd2uMfQEvDTBrStufEH8rncR/ggKfxI/wak9T8n32JLcRzA
         HGbTj93ngG0UkouGox+HTMz52yMvakmWdm2GiJ+Zj1tlKY15WSFMIZk9LgBN42FnGmyw
         3FsA==
X-Forwarded-Encrypted: i=1; AL+hErGEsxj8eKRTyjmxztPSo5HGZLdvY+i2KaqOeVrTvuqX5PYdlIC1yJfYoIEbgZDtLJSp0PBgSp+UsKAevjjxvUbc@lists.infradead.org
X-Gm-Message-State: AB4q+uF9w6IrvE0R1VZZK0QuNNJJp0pD8gsOj7wnadsQ4dI7keVggCOX
	e03gjahZLrGxAIlVhdhIbnIN3vU8Nqd/z5GOPNyqs4gdHsvDQoxzNnAN
X-Gm-Gg: AZFdTZe9HLtVqHF5LrBiDs1F1h5tYVwCLhafplPxslT7nMJsK57FeNhOJbzXb9X5BYf
	+e1sevI0qosk7ngf/fNRsDmmUjYrStU5qvWAmnVz1JDMkZUGXrDsGn/umFOMpgplQAvv20H9CgD
	GI2dLxSTEZr+zuKr+LQ6wjdybkkvtBDm+GIklC8Obi7MTm5OTLlvrBfQOSPTKm7Q3/PrNp/mY+w
	iQByDg2KDq2HblyC99x1lsb55NVNNq8wvLu32cZoZ9fla73fKwQoDtKx7Jnpdo3VqQ2S4cEq6se
	SzQKeUE3wAFcNG7LVO+ZLux8E5zPspg3I+OFVhgtI+CgpgSbSlOH/YhN1Lk3RxBZKyRt4CJTDOH
	7wKOkQjNv0JNxL3eT3+Oitjt7kcqb0bVuMRa40Tj253C30CaZhi7UoYb2FPXJNo22Gqi60tNDbe
	RgqtTo+iozqJQzSKDEcm0xjQtQ1lq+wdKn/GTOh7sZ5oOSdtGlIp18512EAlvesASOPVlu/+i6P
	5I1TmNDps6RcwJII5K9LZHEwbpU9EPNHP2tyx2cB4gJZiOVKwIwTH4cjvGOadCM56sTVI1CYvpV
	9+jcVZ9Cwbn6ipy4PxjtSnut90G9PBJ+IQx7cOHz9m3HT61JUQ==
X-Received: by 2002:a17:90b:1805:b0:3b4:22d:e078 with SMTP id 98e67ed59e1d1-3b8ba1c66b0mr1517934a91.1.1796973666371;
        Thu, 10 Dec 2026 23:21:06 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e86bea4a9fsm523171b3a.8.2026.12.10.23.21.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:21:05 -0800 (PST)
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
Subject: [RFC PATCH 1/4] mm/zsmalloc: add zs_free_batch()
Date: Fri, 11 Dec 2026 15:20:43 +0800
Message-ID: <20261211072047.1868714-2-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_232107_946056_0B3441E2 
X-CRM114-Status: GOOD (  18.02  )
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

When munmap() unmaps the swapped-out pages, their swap slots are freed
as contiguous ranges:

  zap_nonpresent_ptes()                /* contiguous swap PTEs */
    swap_put_entries_direct()          /* contiguous slots */
      swap_put_entries_cluster()       /* contiguous slots, one cluster */
        __swap_cluster_free_entries()  /* contiguous freeable slots */
          swap_range_free()            /* (offset, nr) */

swap_range_free() then notifies zram one slot at a time, and zram
calls zs_free() for each slot.  Each zs_free() that empties a zspage
frees it and updates pool->pages_allocated on its own.

Add zs_free_batch() to free up to ZS_FREE_BATCH_MAX (64) handles in one
call.  Empty zspages are freed together after the last class lock is
dropped, with one pool->pages_allocated update.

Move freeing one object into __zs_free_one(), shared by zs_free() and
zs_free_batch().

Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
---
 include/linux/zsmalloc.h |  4 ++
 mm/zsmalloc.c            | 96 ++++++++++++++++++++++++++++++++++------
 2 files changed, 87 insertions(+), 13 deletions(-)

diff --git a/include/linux/zsmalloc.h b/include/linux/zsmalloc.h
index 8971eef333ba..6441f4b7dd9d 100644
--- a/include/linux/zsmalloc.h
+++ b/include/linux/zsmalloc.h
@@ -55,6 +55,10 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle);
 void zs_rebind_handle(struct zs_pool *pool, struct zs_handle *dst,
 		      struct zs_handle *src);
 
+#define ZS_FREE_BATCH_MAX	64
+void zs_free_batch(struct zs_pool *pool, struct zs_handle **handles,
+		  unsigned int nr);
+
 size_t zs_huge_class_size(struct zs_pool *pool);
 
 unsigned long zs_get_total_pages(struct zs_pool *pool);
diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index f263bd2b8d46..d85bc8fc0ffe 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -44,6 +44,7 @@
 #include <linux/zsmalloc.h>
 #include <linux/fs.h>
 #include <linux/folio_batch.h>
+#include <linux/prefetch.h>
 #include <linux/workqueue.h>
 #include "zpdesc.h"
 
@@ -1460,16 +1461,13 @@ static inline void obj_class_get_and_lock(struct zs_pool *pool,
 }
 #endif
 
-void zs_free(struct zs_pool *pool, struct zs_handle *handle)
+static __always_inline struct zspage *
+__zs_free_one(struct zs_pool *pool, struct zs_handle *handle,
+	      struct size_class **classp)
 {
-	struct zspage *zspage;
-	unsigned long obj;
+	struct zspage *zspage, *empty = NULL;
 	struct size_class *class;
-	int fullness;
-	struct zspage *zspage_to_free = NULL;
-
-	if (!zs_handle_is_allocated(handle))
-		return;
+	unsigned long obj;
 
 	obj_class_get_and_lock(pool, handle, &obj, &zspage, &class);
 
@@ -1477,22 +1475,33 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
 	obj_free(class->size, obj);
 	record_obj(handle, 0);
 
-	fullness = fix_fullness_group(class, zspage);
-	if (fullness == ZS_INUSE_RATIO_0) {
+	if (unlikely(fix_fullness_group(class, zspage) == ZS_INUSE_RATIO_0)) {
 		if (trylock_zspage(zspage)) {
 			remove_zspage(class, zspage);
 			class_stat_sub(class, ZS_OBJS_ALLOCATED,
 				       class->objs_per_zspage);
-			zspage_to_free = zspage;
+			empty = zspage;
 		} else {
 			kick_deferred_free(pool);
 		}
 	}
 
 	spin_unlock(&class->lock);
+	*classp = class;
+	return empty;
+}
+
+void zs_free(struct zs_pool *pool, struct zs_handle *handle)
+{
+	struct size_class *class;
+	struct zspage *empty;
+
+	if (!zs_handle_is_allocated(handle))
+		return;
 
-	if (zspage_to_free) {
-		__free_zspage_lockless(zspage_to_free);
+	empty = __zs_free_one(pool, handle, &class);
+	if (empty) {
+		__free_zspage_lockless(empty);
 		atomic_long_sub(class->pages_per_zspage, &pool->pages_allocated);
 	}
 }
@@ -1545,6 +1554,67 @@ void zs_rebind_handle(struct zs_pool *pool, struct zs_handle *dst,
 }
 EXPORT_SYMBOL_GPL(zs_rebind_handle);
 
+static void __free_zspages_lockless(struct zspage *first)
+{
+	struct zspage *zspage, *next_zspage = first;
+
+	do {
+		zspage = next_zspage;
+		next_zspage = list_next_entry(zspage, list);
+		__free_zspage_lockless(zspage);
+	} while (next_zspage != first);
+}
+
+#if ZS_OBJ_CLASS_BITS > 0
+static __always_inline void zs_prefetch_obj(struct zs_pool *pool,
+					    const struct zs_handle *handle)
+{
+	unsigned long obj = handle_to_obj(handle);
+	struct size_class *class = pool->size_class[obj_to_class_idx(obj)];
+	struct zpdesc *zpdesc;
+	unsigned int idx;
+
+	obj_to_location(obj, &zpdesc, &idx);
+	prefetch(zpdesc);
+	prefetchw(page_address(zpdesc_page(zpdesc)) +
+		  offset_in_page(class->size * idx));
+}
+#else
+static inline void zs_prefetch_obj(struct zs_pool *pool,
+				   const struct zs_handle *handle) { }
+#endif
+
+void zs_free_batch(struct zs_pool *pool, struct zs_handle **handles,
+		   unsigned int nr)
+{
+	struct zspage *empty = NULL, *zspage;
+	unsigned long freed_pages = 0;
+	struct size_class *class;
+	unsigned int i;
+
+	VM_BUG_ON(!nr || nr > ZS_FREE_BATCH_MAX);
+
+	zs_prefetch_obj(pool, handles[0]);
+	for (i = 0; i < nr; i++) {
+		if (i + 1 < nr)
+			zs_prefetch_obj(pool, handles[i + 1]);
+		zspage = __zs_free_one(pool, handles[i], &class);
+		if (!zspage)
+			continue;
+		if (empty)
+			list_add_tail(&zspage->list, &empty->list);
+		else
+			empty = zspage;
+		freed_pages += class->pages_per_zspage;
+	}
+
+	if (empty)
+		__free_zspages_lockless(empty);
+	if (freed_pages)
+		atomic_long_sub(freed_pages, &pool->pages_allocated);
+}
+EXPORT_SYMBOL_GPL(zs_free_batch);
+
 static void zs_object_copy(struct size_class *class, unsigned long dst,
 				unsigned long src)
 {
-- 
2.55.0


