Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1376606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yduWwXx2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPquxiE/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=h+cOeEdmqf6KFSj0lW2+9o0pJjGYO2N0PjDD/D0S4dY=; b=yduWwXx2wjBpC/
	K+JpOkwcDK6KW33Twylxp3o96VlzKVDjk0MxbLReZdL+6WTnXcwYSC5QlExA+HR3n0VlNLSgqRXsN
	9zK8mbz6oIEZNmo3hkpgC2VExPATnwR7IKKwGoBmVyw6L1We3pmF8xJ8R7DVYuS+/FD6LXDkwhnp1
	aCTbEsadJzyaKLZkXdukWE/Fv0jhxCdSAOeXUWGbCSftchTCqlqxqxALGVjnW9OxkW2iOgb8Sj6po
	1Bq921SSq6NeDJFdhZ2GR2pl/BCyNwTSaTuEFMzNYE3bL97vsFhClaT9gRtU1B1hDnGaIn7zMHiEq
	8hjfdc5bvOEI6lpWinSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2xr-00000001EGK-1tDb;
	Fri, 11 Dec 2026 15:55:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2xo-00000001EF9-0G1v
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:55:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 76216462AA
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 15:55:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DBF91F0156C
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 15:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004515;
	bh=h+cOeEdmqf6KFSj0lW2+9o0pJjGYO2N0PjDD/D0S4dY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dPquxiE/CpAmE1mFttc09L55eKkgrjAUhyXKMV8lOWkDEQ6aB8UrY/5TVbSMa1Gr+
	 Ryc7JgDQhxciJfsYms6pitj/sd7+rtSkgpsXPjPLO8iTaKyiEajlUyiWDVXlz1Cj+l
	 hloPMVPJOCJOnePiqhpwhp6HYee38ESwmdutD3+RAGdM9JyFDNTU8x2uHWkWA95goJ
	 aTcXvtdF/1o6/o2tIDHO7PPdkbdTctJ6jGM8O0VqkxUZ3PI6Ci5AEqqRQb6i0mgbsF
	 hCn2kZAWV3+Zvl8aM4GF8YH13fBV7nLnkGAN6npnNAKjklinvw3lEHktC6/KdzPfAS
	 SSM4KqdEc5Vow==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c516a192844so135165266b.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 07:55:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHTlrC673U5POsmcwuAeZAYMXYIj+GPQiKDApfmVY9qbmrqCrrJEQqk06dmkg3JuqgZfBuIP/dkSwGBkVle8TTl@lists.infradead.org
X-Gm-Message-State: AB4q+uFrBGMQ4s3i0ytAFtfkum6RY9g60yyk/pmHpS+pPjWkjmfUgOtx
	1KfIi6tmTEIdOk7GMrW0cok6TpalAUzdUg7mw/hdsZFoGp/Tob6WyLvmYOyhqX+Aio2HE5GhD3u
	bpD1c7wadSnXhrLIvSSsOIfUQF4K4PHc=
X-Received: by 2002:a17:907:3f28:b0:c51:8c15:7eba with SMTP id
 a640c23a62f3a-c55d10f84cemr232914566b.16.1797004514013; Fri, 11 Dec 2026
 07:55:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
In-Reply-To: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Fri, 11 Dec 2026 07:55:01 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com>
X-Gm-Features: Aa3M54ptjuLp7k0dAZK40Wq9CcYleD7NxH2ngWEuIvybDxhOa0ff3SnvXBwaQEw
Message-ID: <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com>
Subject: Re: [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Barry Song <baohua@kernel.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Jens Axboe <axboe@kernel.dk>, 
	Johannes Weiner <hannes@cmpxchg.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Wenchao Hao <haowenchao@xiaomi.com>, 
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 11:21=E2=80=AFPM Hongfeng Chen
<chenhongfeng0212@gmail.com> wrote:
>
> From: Hongfeng Chen <hongfengchen@xiaomi.com>
>
> Freeing swap entries is expensive when unmapping a VMA that holds many of
> them. swap_range_free() already has the freed slots as one contiguous
> range, but it notifies zram one slot at a time, and zram calls zs_free()
> for each slot. Every zs_free() takes the class lock, frees an emptied
> zspage on its own, and updates pool->pages_allocated, and zram updates
> its statistics per slot as well.
>
> This series frees a range of slots together, so the unmapping path does
> less work.
>
> Patch1 adds zs_free_batch(), which frees up to ZS_FREE_BATCH_MAX (64)
> handles in one call, frees the emptied zspages after the last class
> lock is dropped, and updates pool->pages_allocated once.

Hi Hongfeng, I have an RFC series that optimizes zswap invalidations
that I am getting ready to send out. It does a few optimizations (also
batching) on the zswap side, followed by something very similar to
zs_free_batch() on the zsmalloc side. I also try to batch class lock
holding on top. I was hoping to send it out earlier this week, but
life happens, I will try to send it out today or early next week.

I think our series can be combined. Your patches 2-4 (and any
remaining part of 1) on top of my series would basically give you the
zsmalloc batching as well class lock batching.

If you're interested, I can send the RFC and we can go from there,
either land them on top of one another or combine into one large
series. WDYT?

>
> Patch2 passes the freed slot range to swap_slot_free_notify(), and zram
> frees the handles of the range with zs_free_batch().
>
> Patch3 makes zram update its statistics once per range instead of once
> per slot.
>
> Patch4 does the same for the MTE tags on arm64: swap_range_free() erases
> the tags of a range in one walk instead of one xa_erase() per slot.

