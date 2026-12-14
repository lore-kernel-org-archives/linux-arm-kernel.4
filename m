Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E20606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 22:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GiECoSHr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UxO6NNmd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jZI80+xjycIrkt2fTq7YcibMt/LuGgregSItjza9+p4=; b=GiECoSHrvNXo0+
	uiSbbTM1vvKK9NjWc8kSJJlII7nfwAhDhlWqQia6QUzvNS9crRfDmBb3gIr9su9GKKniee+XDI+I+
	FgTv6+p/zcmjD23CDR5KWaoi9LbNEZNkMMi6yB0SWtUHjrbEYrNc86AHApfgtbMdewPI/dCraE5jB
	EoDgqbsZm01VoZBq9RONBg18n2nsFXm4cm457kGD7sEIkEZwyelLYgKRtue5mdMckHu0YV9+H/Kkq
	5C0mCT4YjhKuy3s+y3chO3eGtZsTmvZyIlXH5PvHkxhSa/tyJAe2d52rUyrLef5XYzdlhkKjFPwUA
	PxCiaFMyNGUh15nCEfvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEXr-000000093DG-0cbd;
	Mon, 14 Dec 2026 22:29:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEXp-000000093D4-3ncP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 22:29:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 51D0D44453
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 22:29:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31FF31F01565
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 22:29:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287361;
	bh=jZI80+xjycIrkt2fTq7YcibMt/LuGgregSItjza9+p4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UxO6NNmdka79On4Kty0FaMuxgukQV7v440T73I/qMqObQFz3MsnaWR3VqHrr3z9/4
	 Hm8RsO+v6WYQr9EHJe0JWCAibOx2ewIZXuq+NXWtmkc9VY/+AWHFsGeGQPVnB9JElF
	 MWOw6pOMMCsZQie36ulXRSoIK4LUmah2tbB3oswRWj8CmKkPlvAoIs7UEHlIXJeb+W
	 AwJBnZ1is4jhjEpJt4zOE7UwzK6VupNCdO2I4BZ5YeBJO6cfcFteAj/CCeQcba/1H0
	 Wxrr/Wpc8WL7l/ttK95B5F6f3LasdhqpWEGj7FLCbpjxsIkOrs0enh11YLXt7cqd53
	 Ll7z+zy74QQDw==
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94b067cc4bdso17753985a.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:29:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFYlr3kmTnec8ypspce9DyQZdDAesFWUFzyHpYrEN5ynYI+IN+q86GYWd/3ZVU1Mb9qFUv8PKgObLxUUn94XMeI@lists.infradead.org
X-Gm-Message-State: APuU4Z/9iUePTH024TdFtO8yuK8BKEa9F0IxMh/DSRiOCKP4v+IIhUBv
	TW6DlVYstRxTzU0Osux+b0ruewh25e/ZYgOtwrHtcEPF74a5eW64spwWhI4DvQ+AUwRoj/2BY4H
	1u8K/q2ZWZm97xVIOzOZiTC+64BslAr8=
X-Received: by 2002:a05:620a:2313:20b0:93c:c96c:a5a8 with SMTP id
 af79cd13be357-94caea1ffc9mr29725885a.53.1797287360474; Mon, 14 Dec 2026
 14:29:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com> <20261211072047.1868714-2-chenhongfeng0212@gmail.com>
In-Reply-To: <20261211072047.1868714-2-chenhongfeng0212@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 15 Dec 2026 06:29:07 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wZFARtw3rNtqCbN7dzt=vPUeM3sWeLfLz-hGTg4+Q18Q@mail.gmail.com>
X-Gm-Features: Aa3M54q7TRsB9ybuDw9p-NpfLrOiI2oE0FV4XE7ssExUSJrxN4Pbh0CoQD2Zr8k
Message-ID: <CAGsJ_4wZFARtw3rNtqCbN7dzt=vPUeM3sWeLfLz-hGTg4+Q18Q@mail.gmail.com>
Subject: Re: [RFC PATCH 1/4] mm/zsmalloc: add zs_free_batch()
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 3:21=E2=80=AFPM Hongfeng Chen
<chenhongfeng0212@gmail.com> wrote:
>
> From: Hongfeng Chen <hongfengchen@xiaomi.com>
>
> When munmap() unmaps the swapped-out pages, their swap slots are freed
> as contiguous ranges:
>
>   zap_nonpresent_ptes()                /* contiguous swap PTEs */
>     swap_put_entries_direct()          /* contiguous slots */
>       swap_put_entries_cluster()       /* contiguous slots, one cluster *=
/
>         __swap_cluster_free_entries()  /* contiguous freeable slots */
>           swap_range_free()            /* (offset, nr) */
>
> swap_range_free() then notifies zram one slot at a time, and zram
> calls zs_free() for each slot.  Each zs_free() that empties a zspage
> frees it and updates pool->pages_allocated on its own.
>
> Add zs_free_batch() to free up to ZS_FREE_BATCH_MAX (64) handles in one
> call.  Empty zspages are freed together after the last class lock is
> dropped, with one pool->pages_allocated update.
>
> Move freeing one object into __zs_free_one(), shared by zs_free() and
> zs_free_batch().
>
> Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
[...]

> +#if ZS_OBJ_CLASS_BITS > 0
> +static __always_inline void zs_prefetch_obj(struct zs_pool *pool,
> +                                           const struct zs_handle *handl=
e)
> +{
> +       unsigned long obj =3D handle_to_obj(handle);
> +       struct size_class *class =3D pool->size_class[obj_to_class_idx(ob=
j)];
> +       struct zpdesc *zpdesc;
> +       unsigned int idx;
> +
> +       obj_to_location(obj, &zpdesc, &idx);
> +       prefetch(zpdesc);
> +       prefetchw(page_address(zpdesc_page(zpdesc)) +
> +                 offset_in_page(class->size * idx));
> +}
> +#else
> +static inline void zs_prefetch_obj(struct zs_pool *pool,
> +                                  const struct zs_handle *handle) { }
> +#endif

Please avoid this kind of microarchitectural optimization unless you
have separate performance data to justify it. If it does provide a
measurable benefit, it should be a separate patch.

If we drop the prefetch optimization from this patch, does Yosry's
patchset [1] already cover all the remaining optimizations?

[1] https://lore.kernel.org/all/20261211163954.2782889-1-yosry@kernel.org/

Thanks,
Barry

