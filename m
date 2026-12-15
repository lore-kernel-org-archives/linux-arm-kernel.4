Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36815606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 03:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iQQDW4At;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJ9Dmi0+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FfQ4hDfQtGObOhBDFhI3U8TpKHVjopqyZUG/zxuNGfM=; b=iQQDW4AtZuTQuM
	luvHNlfkiFXMnv7fs1g7SLvTXnWaFEZkqubN9Y+YXuWTDtKmeoaPiOyqJwlBHRLezHmaMBxWNKGQA
	KZQvLcvUkTA5csYcplFLyzrITlYf9Q7Kk4YPezqpcohXPXc8ftGunDMi6CdrZAK0+HfbHC9vzw9fJ
	iTYQYHWGL6xxUU9RIWfPRbxG9WFFNW6QMxbl2mgQy+tUUZLv+IIec8NEHzPs/JErt8pce/kdLdgNr
	kjVnW9gqJdSJ8+Or4QtMBDYh46XYpG+RfKmSwfLceV3SVRNdbMx3MKmvmjYMXKYGif+Ot1gVhaZMi
	A5FHsf0BNYeG81wjQwbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJ3a-00000009W8W-06FQ;
	Tue, 15 Dec 2026 03:18:26 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJ3Y-00000009W85-0vHq
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 03:18:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9AEA64546F
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 03:18:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 789001F01579
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 03:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304703;
	bh=FfQ4hDfQtGObOhBDFhI3U8TpKHVjopqyZUG/zxuNGfM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kJ9Dmi0+KpYRu6HbHQaqq5JjUeVOnvMunDnQSSLXD3kCd+rl6cZZ8k3EfvLJSebcX
	 8JebGYZ6lJeTDHvEMbF4poE0Y39uQcUEckXV/qFi2t1rerQR0FwzfPf8u4XCx4bueZ
	 hOzbvb1taJ6u4REYcGt4yi3sAIrL7fUY0r7kOPoJMVUBWbafKNABTBNLmtljNNMhtA
	 TA8opJRy3SEJE2EozCk9IigUpaepkBPbh68Qy/Sd4L/yjsybOqZ0eQmsyC9nML46NF
	 K4ytCde20249ZVjvTPqXI/JozW2wH9t+iqoYSt2WyRoewl4szidRIjwZlNQo9p0QJ6
	 rqUduFpNCkrPg==
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-93f20b304c0so21585385a.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 19:18:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFeYQFAo/W61EYPW5K6prqPB+gAvmFe0T3Ivqo6POXhHj/hJJy7jRztXqRZUp9ggKX4PLpHgJYWCbWjJB787VDF@lists.infradead.org
X-Gm-Message-State: APuU4Z/tpxVj+dsP6Bmr7ZbB7j/nwfqQX3nnFYhwtABxUahg403CZK36
	USvTj6Y3obyZfFdZ2L046KrBos5POdKmZX3xEOfiosZdOCbj+WV/ehDJBm7EaArkRv5vu9T1P5R
	ubAIwHnTOknBCQzuMAmPi5Fu6q6K+rT8=
X-Received: by 2002:a05:620a:4552:b0:94a:9c0:c337 with SMTP id
 af79cd13be357-94caea7d0d3mr164322485a.46.1797304702605; Mon, 14 Dec 2026
 19:18:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com> <20261211072047.1868714-3-chenhongfeng0212@gmail.com>
In-Reply-To: <20261211072047.1868714-3-chenhongfeng0212@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 15 Dec 2026 11:18:11 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yEz_+6iJx8Y9C2WY-dwk56Djc=g6au1F19wk8DyUu6iw@mail.gmail.com>
X-Gm-Features: Aa3M54opustLunxUvGt4PpI_k8yJlHK3ZrMPspbUzsk3adfiMn2TK-DUzvLUFqs
Message-ID: <CAGsJ_4yEz_+6iJx8Y9C2WY-dwk56Djc=g6au1F19wk8DyUu6iw@mail.gmail.com>
Subject: Re: [RFC PATCH 2/4] mm/swap, zram: pass the freed slot range to swap_slot_free_notify()
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Jens Axboe <axboe@kernel.dk>, Johannes Weiner <hannes@cmpxchg.org>, Minchan Kim <minchan@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Yosry Ahmed <yosry@kernel.org>, Wenchao Hao <haowenchao@xiaomi.com>, 
	Wenchao Hao <haowenchao22@gmail.com>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 3:21=E2=80=AFPM Hongfeng Chen
<chenhongfeng0212@gmail.com> wrote:
>
> From: Hongfeng Chen <hongfengchen@xiaomi.com>
>
> swap_range_free() already has the freed slots as one contiguous range,
> so pass the whole range to swap_slot_free_notify() instead of calling
> it for each slot.
>
> zram_slot_free_notify() still clears each slot under its slot lock.
> Instead of freeing each handle right away, it collects the handles and
> frees them with zs_free_batch(), up to ZS_FREE_BATCH_MAX at a time.
>
> Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
> ---
>  drivers/block/zram/zram_drv.c | 58 ++++++++++++++++++++++++++++++++---
>  include/linux/blkdev.h        |  3 +-
>  mm/swapfile.c                 |  7 +++--
>  3 files changed, 59 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.=
c
> index 6e1d25f51da6..3413ed45fcc4 100644
> --- a/drivers/block/zram/zram_drv.c
> +++ b/drivers/block/zram/zram_drv.c
> @@ -2088,7 +2088,8 @@ static bool zram_meta_alloc(struct zram *zram, u64 =
disksize)
>         return true;
>  }
>
> -static void slot_free(struct zram *zram, unsigned long index)
> +static __always_inline struct zs_handle *
> +__slot_free(struct zram *zram, unsigned long index)
>  {
>         struct zs_handle *handle;
>
> @@ -2129,16 +2130,26 @@ static void slot_free(struct zram *zram, unsigned=
 long index)
>
>         handle =3D &zram->table[index].handle;
>         if (!zs_handle_is_allocated(handle))
> -               return;
> -
> -       zs_free(zram->mem_pool, handle);
> +               return NULL;
>
>         zram_stat_sub(zram, ZRAM_STAT_COMPR_DATA_SIZE,
>                       get_slot_size(zram, index));
> +       zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
> +       set_slot_size(zram, index, 0);
> +       return handle;
>  out:
>         zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
>         zram->table[index].element =3D 0;
>         set_slot_size(zram, index, 0);
> +       return NULL;
> +}
> +
> +static void slot_free(struct zram *zram, unsigned long index)
> +{
> +       struct zs_handle *handle =3D __slot_free(zram, index);
> +
> +       if (handle)
> +               zs_free(zram->mem_pool, handle);
>  }
>
>  static int read_same_filled_page(struct zram *zram, struct page *page,
> @@ -2860,13 +2871,50 @@ static void zram_submit_bio(struct bio *bio)
>         }
>  }
>
> +static noinline void zram_slot_free_range(struct zram *zram,
> +                                         unsigned long offset, unsigned =
int nr)
> +{
> +       struct zs_handle *handles[ZS_FREE_BATCH_MAX] __uninitialized;
> +       unsigned int i, n =3D 0;
> +
> +       zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, nr);
> +       for (i =3D 0; i < nr; i++) {
> +               unsigned long index =3D offset + i;
> +               struct zs_handle *handle;
> +
> +               if (!slot_trylock(zram, index)) {
> +                       atomic64_inc(&zram->stats.miss_free);
> +                       continue;
> +               }
> +
> +               handle =3D __slot_free(zram, index);
> +               slot_unlock(zram, index);
> +               if (!handle)
> +                       continue;
> +               handles[n++] =3D handle;
> +               if (n =3D=3D ZS_FREE_BATCH_MAX) {
> +                       zs_free_batch(zram->mem_pool, handles, n);
> +                       n =3D 0;
> +               }
> +       }
> +       if (n =3D=3D 1)
> +               zs_free(zram->mem_pool, handles[0]);
> +       else if (n)
> +               zs_free_batch(zram->mem_pool, handles, n);
> +}

Please, no. We don't want a separate `zs_free_batch()` API alongside
`zs_free()`. If `nr =3D=3D 1` really needs special handling, just provide
a fast path within `zs_free()` itself. Yosry has already shown a good
example of how to do this:

https://lore.kernel.org/all/20261211163954.2782889-11-yosry@kernel.org/

We can simply do:
zs_free(zram->mem_pool, handles, nr);

And if `nr =3D=3D 1` really needs a fast path, please implement it
within `zs_free()` rather than providing two separate APIs.


For the below Sashiko issue:

- [High] zram: slot unlocked before deferred zs_free_batch() in
  zram_slot_free_range()

Perhaps we could do something like this conceptually:

nr =3D lock_batch(...);
zs_free(zram->mem_pool, handles, nr);
unlock_batch(nr);

Also, you're calling `zs_free()` outside the slot locks, but we
still need to hold those locks while freeing the objects.

Perhaps we could do something like this conceptually:

nr =3D lock_batch(...);
zs_free(zram->mem_pool, handles, nr);
unlock_batch(nr);

In `lock_batch()`, we could use `slot_trylock()` to acquire the
locks one by one. If any attempt fails, simply stop and return
the number of slot locks successfully acquired so far.

We have quite a few similar batching patterns in MM. For example,
take a look at folio_referenced_one(), where we do:

nr =3D folio_pte_batch(folio, pvmw.pte, pteval, max_nr);

> +
>  static void zram_slot_free_notify(struct block_device *bdev,
> -                               unsigned long index)
> +                                 unsigned long index, unsigned int nr)
>  {
>         struct zram *zram;
>
>         zram =3D bdev->bd_disk->private_data;
>
> +       if (nr > 1) {
> +               zram_slot_free_range(zram, index, nr);
> +               return;
> +       }

Again, I'd prefer not to have separate functions for the range
and single-slot cases. Having both feels rather awkward.

If `nr =3D=3D 1` really needs a fast path, please handle it internally
within `zram_slot_free_range(zram, index, nr)`, or whatever we
choose to call the unified function.

> +
>         zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, 1);
>         if (!slot_trylock(zram, index)) {
>                 atomic64_inc(&zram->stats.miss_free);
> diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
> index 215753171cef..6e00ad2f2477 100644
> --- a/include/linux/blkdev.h
> +++ b/include/linux/blkdev.h
> @@ -1589,7 +1589,8 @@ struct block_device_operations {
>         int (*set_read_only)(struct block_device *bdev, bool ro);
>         void (*free_disk)(struct gendisk *disk);
>         /* this callback is with swap_lock and sometimes page table lock =
held */
> -       void (*swap_slot_free_notify) (struct block_device *, unsigned lo=
ng);
> +       void (*swap_slot_free_notify) (struct block_device *, unsigned lo=
ng,
> +                                      unsigned int);

I'd prefer a separate preparatory patch that just adds the `nr`
argument to `swap_slot_free_notify()` and passes 1 at all call sites,
with no functional change.

You can also update the documentation in the same patch to address
Sashiko's comment:

- [Low] docs: stale swap_slot_free_notify() prototype in locking.rst

>         int (*report_zones)(struct gendisk *, sector_t sector,
>                             unsigned int nr_zones,
>                             struct blk_report_zones_args *args);
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index bad1e45878cc..fae4be6da633 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1386,7 +1386,8 @@ static void swap_range_free(struct swap_info_struct=
 *si, unsigned long offset,
>                             unsigned int nr_entries)
>  {
>         unsigned long end =3D offset + nr_entries - 1;
> -       void (*swap_slot_free_notify)(struct block_device *, unsigned lon=
g);
> +       void (*swap_slot_free_notify)(struct block_device *, unsigned lon=
g,
> +                                     unsigned int);
>
>         zswap_invalidate(si->type, offset, nr_entries);
>
> @@ -1395,10 +1396,10 @@ static void swap_range_free(struct swap_info_stru=
ct *si, unsigned long offset,
>                         si->bdev->bd_disk->fops->swap_slot_free_notify;
>         else
>                 swap_slot_free_notify =3D NULL;
> +       if (swap_slot_free_notify)
> +               swap_slot_free_notify(si->bdev, offset, nr_entries);
>         while (offset <=3D end) {
>                 arch_swap_invalidate_page(si->type, offset);
> -               if (swap_slot_free_notify)
> -                       swap_slot_free_notify(si->bdev, offset);
>                 offset++;
>         }
>
> --
> 2.55.0
>

Thanks,
Barry

