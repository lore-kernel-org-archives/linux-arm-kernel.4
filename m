Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B678606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 07:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b79aPDX9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S363SBWe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=R1W/+Zg8lBW5VmPFGrGM32tbk5r9TMUn4Q9CVU39SdE=; b=b79aPDX9tDSMfV
	q2m9joV0e1uk/33VYNhBZNzfuAPNuyKAQ1C2S3Dl8OD7pyN4BpnB979AY2Ph6dPBfRG5BKwxujVUN
	AzOvIT2jERFKCrOPlXjvNSRfatZ6MktjLPrJGEEb60ALVF6bXmiXiBhyaBI0dCTKCwpkclpjOZCuc
	py3Ckloqn5oGQCUBDrCI8rB8psSeW3qA7PZK+bqPanp4QgHOMCcqWzNbyiKzFvoin6apF1BRpWYHZ
	ZOlrokGjUgDeXTOZIyjTqfvZnZgLCnMNAcH+uLBYk58MKibSILRiz1SQNKdS2M8At6JvV3lV2b6sZ
	MfuNg4zOKbobFOlzlfmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuwU-0000000HWPO-1DQo;
	Fri, 11 Dec 2026 07:21:22 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuwS-0000000HWNH-0XNO
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 07:21:21 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8b2382bf051so283467b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 23:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973679; x=1797578479; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1W/+Zg8lBW5VmPFGrGM32tbk5r9TMUn4Q9CVU39SdE=;
        b=S363SBWeLe94jMVLONsLxN75cL+EzbIc8bJocrEHZGYY26fZ4MdwSntfYHC7+RPv9Y
         JMFl1cYfGo0MSghAgwPUNcRyGgP+eMCvrQpEB/Oku9Vh1VYoe5T/bffosQNV+Skuj1uC
         Tp70pFdERnYj/Rmk+MddVd1TzdgY4XnnCDxIQ0gbH6Qo4AIiuHnyZocKTOmbhnnk9deG
         CY27FzyGSJVEsOZXlma243xhtVXCr1PmYd6x+SN6DfKCxgIzBv5tLE6y/WLHRUhoCGfH
         o60NGwbCAlPNM0+uOeuTEabU+mgKh5YA3yBZbNUTMnT464riLfRKfcNdBrtojPxCVDzk
         1bYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973679; x=1797578479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R1W/+Zg8lBW5VmPFGrGM32tbk5r9TMUn4Q9CVU39SdE=;
        b=URyoF5K+TIKqDo9HvIXs+YiazyvP+EYXY5N/pcPYuGRY9zcKC04SZTbwJ98P+frCTz
         akeuD/glYOSaVs+WaSwCGjJKLrYaSDBKY/Fr4Qk7AtRPT9Exy8MSfBNcSP2rzteZ3Hir
         lc9/QfEi38yhNex6pRa8RsU0gaqRSZb9x6PzpBc48NbZxd+rcR+FDD6t5O7rcUnoYiV9
         5FK+tnxYRd+oS9WUKBLLW1bs3ZHAc77gtPRCJdmJViqr4tb43TQq/cWmSbQufktD8bpJ
         X6seC4RxPa5/uv62hPqWa951zcxKzh4aVba2EIxhjsnVLEzlV7bOJ/W6w+PRv9IWen+s
         gxOQ==
X-Forwarded-Encrypted: i=1; AL+hErFxRpvXb1kUSp5LLnTbuoGeSDpfy/xM+jsNh5CuUVk5cs67q8sC9ThMSUuE41E3bBeVc0zgf1K/A3wlSGRKydt8@lists.infradead.org
X-Gm-Message-State: AB4q+uHXQMXXeSJPspI1Yk8cgvmQhN0lE0W34HrP0wlyyM2RxrqticDZ
	cecM+ae3DtFxVBvcvoZ+LOMJkhVRrYHE379K1nq0SjCup4gRg+QforNy
X-Gm-Gg: AZFdTZf6gEvunnTTo1tLI8VxkkJitnVbQdFH2/m7Xxr34FBbxe74rLngqEfPjb65VTG
	CCEWsijERIqyVaskbfYkMXmNZ7GEdTDQRd73x5NGEymeWlFBa5WIFwNYZrVngSh5Xfztp/lOOhr
	v8A6ekmopCmrO3vsPddzGDjThHOqqxxgYN8fIRuK5+oK7r+o4II4XV1XHGRrJDp37dtLvwE5lji
	diCAsXNKvj24cyGWS27ho8Afwfg0zTnM99gkDpNgRuFuAdhgOR6VsuosXT4mjzKX54SM26c6m+3
	1cLCWi1eo1ThfHaTMHQ1MW/6o6lgwJ699R/ixXrZoJVkh+hLaZmODnpW/fvSAIBuFA4ZjB81+0C
	IUkLroS08rUWns6mWZMEx/lxH638Xhvj3HWubFyZAHmWQydERVm4oUNMPtKglVl/PmGVpb3lXjp
	enVlfM+L/6bPYk8htVdcW47eAY/BqDujDh8cieIKpkHsxIzWp1WzqhrUYLkMpiql44+jlUQW5vY
	Qtwu0xPAHNuza+7q/a912/+jnM6xJ65gp5mrRTKegmKZalqLtCx8VMzIwtCH9aN+pxgynzkQ474
	VHFrD/jTccAZg40F3luDxCToyx8WSOgMD4Arp1qL+49nUZof7g==
X-Received: by 2002:a05:6a00:3c94:b0:8e1:ee85:22ed with SMTP id d2e1a72fcca58-8e7c809cb45mr1888680b3a.36.1796973679090;
        Thu, 10 Dec 2026 23:21:19 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e86bea4a9fsm523171b3a.8.2026.12.10.23.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:21:18 -0800 (PST)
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
Subject: [RFC PATCH 3/4] zram: batch statistics updates when freeing slots
Date: Fri, 11 Dec 2026 15:20:45 +0800
Message-ID: <20261211072047.1868714-4-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_232120_448279_DE981947 
X-CRM114-Status: GOOD (  17.40  )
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

Currently, __slot_free() updates the zram statistics for every slot
it frees.  When a range of slots is freed together, the same counters
are updated over and over again.

This patch lets __slot_free() accumulate the statistics in a struct
slot_free_acct, and callers commit them with slot_free_acct_commit()
after the whole range is freed.  The statistics are then updated only
once per range rather than once per slot.

Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
---
 drivers/block/zram/zram_drv.c | 78 ++++++++++++++++++++++-------------
 1 file changed, 50 insertions(+), 28 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 3413ed45fcc4..184eae3486d2 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -182,6 +182,15 @@ static void set_slot_size(struct zram *zram, unsigned long index, size_t size)
 	zram->table[index].attr.flags = (flags << ZRAM_FLAG_SHIFT) | size;
 }
 
+/* Clear the size, every flag and ac_time; only the lock bit is kept. */
+static void clear_slot_attr(struct zram *zram, unsigned long index)
+{
+	zram->table[index].__lock &= BIT(ZRAM_ENTRY_LOCK_BIT);
+#if defined(CONFIG_ZRAM_TRACK_ENTRY_ACTIME) && BITS_PER_LONG == 32
+	zram->table[index].attr.ac_time = 0;
+#endif
+}
+
 static inline bool slot_allocated(struct zram *zram, unsigned long index)
 {
 	return get_slot_size(zram, index) ||
@@ -2088,32 +2097,45 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
 	return true;
 }
 
-static __always_inline struct zs_handle *
-__slot_free(struct zram *zram, unsigned long index)
+/* Statistics changes owed by slots cleared with __slot_free(). */
+struct slot_free_acct {
+	u64 bytes;		/* compr_data_size */
+	unsigned int pages;	/* pages_stored */
+	unsigned int same;	/* same_pages */
+	unsigned int huge;	/* huge_pages */
+};
+
+static __always_inline void
+slot_free_acct_commit(struct zram *zram, const struct slot_free_acct *acct)
 {
-	struct zs_handle *handle;
+	if (acct->bytes)
+		zram_stat_sub(zram, ZRAM_STAT_COMPR_DATA_SIZE, acct->bytes);
+	if (acct->pages)
+		zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, acct->pages);
+	if (acct->same)
+		zram_stat_sub(zram, ZRAM_STAT_SAME_PAGES, acct->same);
+	if (acct->huge)
+		zram_stat_sub(zram, ZRAM_STAT_HUGE_PAGES, acct->huge);
+}
 
-#ifdef CONFIG_ZRAM_TRACK_ENTRY_ACTIME
-	zram->table[index].attr.ac_time = 0;
-#endif
+static __always_inline struct zs_handle *
+__slot_free(struct zram *zram, unsigned long index, struct slot_free_acct *acct)
+{
+	struct zs_handle *handle = &zram->table[index].handle;
+	u32 flags = zram->table[index].attr.flags;
 
-	clear_slot_flag(zram, index, ZRAM_IDLE);
-	clear_slot_flag(zram, index, ZRAM_INCOMPRESSIBLE);
-	clear_slot_flag(zram, index, ZRAM_PP_SLOT);
-	set_slot_comp_priority(zram, index, 0);
+	clear_slot_attr(zram, index);
 
-	if (test_slot_flag(zram, index, ZRAM_HUGE)) {
+	if (flags & BIT(ZRAM_HUGE)) {
 		/*
 		 * Writeback completion decrements ->huge_pages but keeps
 		 * ZRAM_HUGE flag for deferred decompression path.
 		 */
-		if (!test_slot_flag(zram, index, ZRAM_WB))
-			zram_stat_sub(zram, ZRAM_STAT_HUGE_PAGES, 1);
-		clear_slot_flag(zram, index, ZRAM_HUGE);
+		if (!(flags & BIT(ZRAM_WB)))
+			acct->huge++;
 	}
 
-	if (test_slot_flag(zram, index, ZRAM_WB)) {
-		clear_slot_flag(zram, index, ZRAM_WB);
+	if (flags & BIT(ZRAM_WB)) {
 		zram_release_bdev_block(zram, zram->table[index].blk_idx);
 		goto out;
 	}
@@ -2122,34 +2144,32 @@ __slot_free(struct zram *zram, unsigned long index)
 	 * No memory is allocated for same element filled pages.
 	 * Simply clear same page flag.
 	 */
-	if (test_slot_flag(zram, index, ZRAM_SAME)) {
-		clear_slot_flag(zram, index, ZRAM_SAME);
-		zram_stat_sub(zram, ZRAM_STAT_SAME_PAGES, 1);
+	if (flags & BIT(ZRAM_SAME)) {
+		acct->same++;
 		goto out;
 	}
 
-	handle = &zram->table[index].handle;
 	if (!zs_handle_is_allocated(handle))
 		return NULL;
 
-	zram_stat_sub(zram, ZRAM_STAT_COMPR_DATA_SIZE,
-		      get_slot_size(zram, index));
-	zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
-	set_slot_size(zram, index, 0);
+	acct->bytes += flags & (BIT(ZRAM_FLAG_SHIFT) - 1);
+	acct->pages++;
 	return handle;
 out:
-	zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
 	zram->table[index].element = 0;
-	set_slot_size(zram, index, 0);
+	acct->pages++;
 	return NULL;
 }
 
 static void slot_free(struct zram *zram, unsigned long index)
 {
-	struct zs_handle *handle = __slot_free(zram, index);
+	struct slot_free_acct acct = {};
+	struct zs_handle *handle;
 
+	handle = __slot_free(zram, index, &acct);
 	if (handle)
 		zs_free(zram->mem_pool, handle);
+	slot_free_acct_commit(zram, &acct);
 }
 
 static int read_same_filled_page(struct zram *zram, struct page *page,
@@ -2875,6 +2895,7 @@ static noinline void zram_slot_free_range(struct zram *zram,
 					  unsigned long offset, unsigned int nr)
 {
 	struct zs_handle *handles[ZS_FREE_BATCH_MAX] __uninitialized;
+	struct slot_free_acct acct = {};
 	unsigned int i, n = 0;
 
 	zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, nr);
@@ -2887,7 +2908,7 @@ static noinline void zram_slot_free_range(struct zram *zram,
 			continue;
 		}
 
-		handle = __slot_free(zram, index);
+		handle = __slot_free(zram, index, &acct);
 		slot_unlock(zram, index);
 		if (!handle)
 			continue;
@@ -2901,6 +2922,7 @@ static noinline void zram_slot_free_range(struct zram *zram,
 		zs_free(zram->mem_pool, handles[0]);
 	else if (n)
 		zs_free_batch(zram->mem_pool, handles, n);
+	slot_free_acct_commit(zram, &acct);
 }
 
 static void zram_slot_free_notify(struct block_device *bdev,
-- 
2.55.0


