Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DAC606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 07:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LzRj4G4r;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yx/SiJJS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KXrdajvD2KUm3539luGHmGg1TkqnaKZLth3RLsmbqaY=; b=LzRj4G4rz2VsXI
	U0/zDyUy8ne2CLGaSbG1o/kdj0tdc5rCob2VBUbDSvD+T3sT4thA40DycDXlunjLEdzqVLraeidAf
	N93Ko0n/+hZb9wKcwT73EiI1UEUcNfsxzbMgSzVZdyHRZDTx/dF49gs45+F+jEJimq+Q9G/iAuTe1
	cQXFe20q3TQD5Jg1YoBPXdgzwRUzDsybml4RmInLHY+qN0ui5jIDtz/nvONEVMNCKdo6A1snnQN0q
	KvtKJh8EJXwQN66OODY822B4oVzL8wvphx9xjvp92jY9jnUq4xSmJBAKQNNB67R8t7wXuW+tArvbr
	WZXL5xhOiZ+UrasK5c+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuwO-0000000HWLe-0n6y;
	Fri, 11 Dec 2026 07:21:16 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuwL-0000000HWKk-45xE
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 07:21:15 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8e2e3488d66so235143b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 23:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973673; x=1797578473; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KXrdajvD2KUm3539luGHmGg1TkqnaKZLth3RLsmbqaY=;
        b=yx/SiJJSTDhaY1NzDC/PQYHS70LOoIdvld2hUFkfxrvqYrO3XCbrB0AwlxBZaYFR6R
         vp2nzrotwHKWBtK0R6JPlX4vc63Frp1ZDsDj0b79rcy9mXYYtT/Ks8ilsobII8UTlJp/
         pkblN4keStZ2QB2tz6ZUPkH7RbVOzVrUF19v+5T6L9XyKUVLEgRoeyE8rQUiUEiR36+d
         k5BYUElME8cvOUhUFTQb3mkykr6U/IT5hQYPig8sse/u9uA8ig3c59/SbYLx77SWnLZf
         NGQmhPr9OpwPY24it7jwCB3oAEAVgQb5gq5XFxXSJjANqqynLrMNVc1uCrtFWUGo5QuB
         dpxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973673; x=1797578473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KXrdajvD2KUm3539luGHmGg1TkqnaKZLth3RLsmbqaY=;
        b=fyyWIl/dN+YYPLIIyeP8+7ENZTnE4U3ZhLbXst2Fu18+f3C/WUJ0nLBKwDkNFlUH0O
         AlJD2WMu4hmXmArvgfrrnWXoTDDdAFC5UnSzxGi61+397n14KlBZomxUwW8AsMpv9Rgg
         8NLbvF2s2+gAhSBpKeirZjyVxmy/bhLLGJoxmKVyCtMFTlNP+zYlw0WCx8XtBbcZxiiS
         PaWNNnk/DyC3SQR18VodC2JL9hkpypUQbycgro2csA8TcfMxw2+wrIskcuvkH6Xj95dA
         V83ETgi2R9tb58f15qMJRc0LL6VQ02GQTiGr5+fzxzG7m71wZHJzL/auQJyh6pQaIswl
         x29Q==
X-Forwarded-Encrypted: i=1; AL+hErFRCVpgAZTcY0easpshNeOV65HeAVvwpQ+cqy3Ef+RExfzaW25+EVF7/bnx5Ido3llAiH8aGuDeqjupUzjG0y26@lists.infradead.org
X-Gm-Message-State: AB4q+uH+/Qxb8gDCKr9LbLlDLlId2fNAX1VIblpbxLcjOKqfoS+JNjFj
	M2Hvhh/mqro4dxzJa4qV2gUSHgSAcsXFVNZvnNPVSjmnDKieDOjseek6iv+n4eha
X-Gm-Gg: AZFdTZfAyL+QYLQFQz073G/ZKHSlryhXmfK1QYeoo/DHMLoPkr1D+DR75cLzqcv1oo6
	Ff6UZs2y/Xc5APuGVLFfTi4TQJJITW7tRVE8pZF8+e4zFRrCTMOzcV7wQ2FIDzfSGX8YWqYjtp0
	oj7Rtr87UjwpGxWtUon6y7cZ8rzHOG4MrYCTq4W7HFIfezjA/jO82dc6b2YmiYQbhzdir8diuWM
	3J1+ucZOQIydmTi84Hj1j9XT2KUnmsXWLiWol758NtF9MnJGLNz+o/JI5+wkf8tIuhHknLBQopR
	K00h7p2ewB6pWgnOm7K4xTvXW6RHTONdpsKBzeWw3PkN0VpQwSITtH57a+Tj2uxY4TA9qEL5tos
	o+H95NAjXT0u8IKE/e0KEmANaZM1+e4CRIS64OqX7V0/rsKjXLIVXDjx9aOak9CY9Ew6CKuBgh0
	d/bBCI5CrXY4xUxiYq6KRIm8L3LjtCorwrNvJb2LblT6wPaMz3KjzGOFlYWw6p1FNDaqj1XawP6
	C3quWKvYDPbriNR5RTqUImwsdRBylUs0XUwDn4DnQE4VTfKwAwiSs0tvgPeJED4m79Glh0hFPTr
	6b+6qCu3UmKVq4QDc7JET7kyRojs9QHi9XqQM0/DW0G6Ha6owQ==
X-Received: by 2002:a05:6a00:b88:b0:8e1:cbec:c9d2 with SMTP id d2e1a72fcca58-8e7c525d596mr1994120b3a.36.1796973672887;
        Thu, 10 Dec 2026 23:21:12 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e86bea4a9fsm523171b3a.8.2026.12.10.23.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:21:12 -0800 (PST)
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
Subject: [RFC PATCH 2/4] mm/swap, zram: pass the freed slot range to swap_slot_free_notify()
Date: Fri, 11 Dec 2026 15:20:44 +0800
Message-ID: <20261211072047.1868714-3-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_232114_046577_58975969 
X-CRM114-Status: GOOD (  17.47  )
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

swap_range_free() already has the freed slots as one contiguous range,
so pass the whole range to swap_slot_free_notify() instead of calling
it for each slot.

zram_slot_free_notify() still clears each slot under its slot lock.
Instead of freeing each handle right away, it collects the handles and
frees them with zs_free_batch(), up to ZS_FREE_BATCH_MAX at a time.

Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
---
 drivers/block/zram/zram_drv.c | 58 ++++++++++++++++++++++++++++++++---
 include/linux/blkdev.h        |  3 +-
 mm/swapfile.c                 |  7 +++--
 3 files changed, 59 insertions(+), 9 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 6e1d25f51da6..3413ed45fcc4 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -2088,7 +2088,8 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
 	return true;
 }
 
-static void slot_free(struct zram *zram, unsigned long index)
+static __always_inline struct zs_handle *
+__slot_free(struct zram *zram, unsigned long index)
 {
 	struct zs_handle *handle;
 
@@ -2129,16 +2130,26 @@ static void slot_free(struct zram *zram, unsigned long index)
 
 	handle = &zram->table[index].handle;
 	if (!zs_handle_is_allocated(handle))
-		return;
-
-	zs_free(zram->mem_pool, handle);
+		return NULL;
 
 	zram_stat_sub(zram, ZRAM_STAT_COMPR_DATA_SIZE,
 		      get_slot_size(zram, index));
+	zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
+	set_slot_size(zram, index, 0);
+	return handle;
 out:
 	zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
 	zram->table[index].element = 0;
 	set_slot_size(zram, index, 0);
+	return NULL;
+}
+
+static void slot_free(struct zram *zram, unsigned long index)
+{
+	struct zs_handle *handle = __slot_free(zram, index);
+
+	if (handle)
+		zs_free(zram->mem_pool, handle);
 }
 
 static int read_same_filled_page(struct zram *zram, struct page *page,
@@ -2860,13 +2871,50 @@ static void zram_submit_bio(struct bio *bio)
 	}
 }
 
+static noinline void zram_slot_free_range(struct zram *zram,
+					  unsigned long offset, unsigned int nr)
+{
+	struct zs_handle *handles[ZS_FREE_BATCH_MAX] __uninitialized;
+	unsigned int i, n = 0;
+
+	zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, nr);
+	for (i = 0; i < nr; i++) {
+		unsigned long index = offset + i;
+		struct zs_handle *handle;
+
+		if (!slot_trylock(zram, index)) {
+			atomic64_inc(&zram->stats.miss_free);
+			continue;
+		}
+
+		handle = __slot_free(zram, index);
+		slot_unlock(zram, index);
+		if (!handle)
+			continue;
+		handles[n++] = handle;
+		if (n == ZS_FREE_BATCH_MAX) {
+			zs_free_batch(zram->mem_pool, handles, n);
+			n = 0;
+		}
+	}
+	if (n == 1)
+		zs_free(zram->mem_pool, handles[0]);
+	else if (n)
+		zs_free_batch(zram->mem_pool, handles, n);
+}
+
 static void zram_slot_free_notify(struct block_device *bdev,
-				unsigned long index)
+				  unsigned long index, unsigned int nr)
 {
 	struct zram *zram;
 
 	zram = bdev->bd_disk->private_data;
 
+	if (nr > 1) {
+		zram_slot_free_range(zram, index, nr);
+		return;
+	}
+
 	zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, 1);
 	if (!slot_trylock(zram, index)) {
 		atomic64_inc(&zram->stats.miss_free);
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 215753171cef..6e00ad2f2477 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -1589,7 +1589,8 @@ struct block_device_operations {
 	int (*set_read_only)(struct block_device *bdev, bool ro);
 	void (*free_disk)(struct gendisk *disk);
 	/* this callback is with swap_lock and sometimes page table lock held */
-	void (*swap_slot_free_notify) (struct block_device *, unsigned long);
+	void (*swap_slot_free_notify) (struct block_device *, unsigned long,
+				       unsigned int);
 	int (*report_zones)(struct gendisk *, sector_t sector,
 			    unsigned int nr_zones,
 			    struct blk_report_zones_args *args);
diff --git a/mm/swapfile.c b/mm/swapfile.c
index bad1e45878cc..fae4be6da633 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1386,7 +1386,8 @@ static void swap_range_free(struct swap_info_struct *si, unsigned long offset,
 			    unsigned int nr_entries)
 {
 	unsigned long end = offset + nr_entries - 1;
-	void (*swap_slot_free_notify)(struct block_device *, unsigned long);
+	void (*swap_slot_free_notify)(struct block_device *, unsigned long,
+				      unsigned int);
 
 	zswap_invalidate(si->type, offset, nr_entries);
 
@@ -1395,10 +1396,10 @@ static void swap_range_free(struct swap_info_struct *si, unsigned long offset,
 			si->bdev->bd_disk->fops->swap_slot_free_notify;
 	else
 		swap_slot_free_notify = NULL;
+	if (swap_slot_free_notify)
+		swap_slot_free_notify(si->bdev, offset, nr_entries);
 	while (offset <= end) {
 		arch_swap_invalidate_page(si->type, offset);
-		if (swap_slot_free_notify)
-			swap_slot_free_notify(si->bdev, offset);
 		offset++;
 	}
 
-- 
2.55.0


