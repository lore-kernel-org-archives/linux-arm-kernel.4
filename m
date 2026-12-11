Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C1E606A327
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 16:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aSAXBM1H;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ijA/geTc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6GqKqrLZD1q2e2k1veNkylEaV5likxPF4Bwj9k5v4Wg=; b=aSAXBM1Hlob2Tc
	HrUuCVInMAQgy24CIsVbM7NfW6jZBIrCSGpDq6WJ6L1kDmZl3/vwZ6zm9jTdcRSgU9IKT5YygPYA/
	ULLvXVaSvXwew9ozyGZzEN6j7ZzGxlo5OM85b7ku4X74nZue0p0aIJZztd4fmQ9aseKCMIn+ejoik
	8XSUeb74oupS6/v8o2F1jsb/bGKoUiUc9PLPqtNGWPuJtX85lq3l+I9H+Vw1JY6W6d5jknW4MjVrE
	oIEkVtDpmwRQw44aH7vGlOtwnUQ36efyavxkEwQks8tRo9ZJ2Az8eSc03QE3NdSXzjL/PHb8wMcP7
	3LD9wxyY9aqAjgiHYaUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3mT-00000001NTv-0CLv;
	Fri, 11 Dec 2026 16:47:37 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3mR-00000001NTg-2ns7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 16:47:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C0B0460E52
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 16:47:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70A9D1F01565
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 16:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007654;
	bh=6GqKqrLZD1q2e2k1veNkylEaV5likxPF4Bwj9k5v4Wg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ijA/geTcSkAz+PmNGl4h2LXLdtlaHZpR+seCM2alNT6kbzXDxxAb4hRePg+Bc/IYU
	 ZC/dmZnjk97s/8vqqCjH+jkuwo3IU5pIPPCeKByc9uHc7F0vL7CIWU5qVlGwyDYfrf
	 DQQHg+ljMmlg8eJw1kf42xqaf22JX+oyXXuxl1Y9OEGIr1USUVREgpMVjsKKzSbwBL
	 4dL32/rjTlDKXlAQr5Ni2hlnONWs9oAlfaVEPfM8oB7GVsRCioY1MrE8VgQo82qjqD
	 6+CK8o+uSqwuqBdc2bGrxLXz1Cjw12wgMyBfbmB+pT4MwX9aLlWaKUgP+CLJBpiCRR
	 3FuXQ9UI71LWA==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c559930c761so183701666b.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:47:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFxCdkgvE4gvXDx5uhPGhwXO1NIR6skUVvJlSiR65XVGhKTac192eiBDxP/UY/gRyqgE5dB5pSss1KNRIxUpgbV@lists.infradead.org
X-Gm-Message-State: AB4q+uGBege7lbbNQcCg0jvMhp60zsHVyhyJYJK8blRcxlc7g4qGO9rd
	flDI9shkzzEM1ffdqVM/2Pvy64VPHKxdKKyyGT9Mi94y/lOh/TTTYroKVSLVvb+k7qxH3o0bfEE
	LLo8G52aXAcdaZZsScmVrheDZyuOW1BU=
X-Received: by 2002:a17:907:2d93:b0:c54:9fc0:dfdc with SMTP id
 a640c23a62f3a-c55d10de1a8mr235331966b.16.1797007653387; Fri, 11 Dec 2026
 08:47:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com> <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com>
In-Reply-To: <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Fri, 11 Dec 2026 08:47:21 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPWVb9QGyca46mTyrUa7CgDR56cQup+WxX=hcQaM_e=aQ@mail.gmail.com>
X-Gm-Features: Aa3M54qw3yzgfjPRru0y40aUNnmpM38LZjWlPzNaLKoyoheicVHkpHZyHccgxT8
Message-ID: <CAO9r8zPWVb9QGyca46mTyrUa7CgDR56cQup+WxX=hcQaM_e=aQ@mail.gmail.com>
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

On Fri, Dec 11, 2026 at 7:55=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Thu, Dec 10, 2026 at 11:21=E2=80=AFPM Hongfeng Chen
> <chenhongfeng0212@gmail.com> wrote:
> >
> > From: Hongfeng Chen <hongfengchen@xiaomi.com>
> >
> > Freeing swap entries is expensive when unmapping a VMA that holds many =
of
> > them. swap_range_free() already has the freed slots as one contiguous
> > range, but it notifies zram one slot at a time, and zram calls zs_free(=
)
> > for each slot. Every zs_free() takes the class lock, frees an emptied
> > zspage on its own, and updates pool->pages_allocated, and zram updates
> > its statistics per slot as well.
> >
> > This series frees a range of slots together, so the unmapping path does
> > less work.
> >
> > Patch1 adds zs_free_batch(), which frees up to ZS_FREE_BATCH_MAX (64)
> > handles in one call, frees the emptied zspages after the last class
> > lock is dropped, and updates pool->pages_allocated once.
>
> Hi Hongfeng, I have an RFC series that optimizes zswap invalidations
> that I am getting ready to send out. It does a few optimizations (also
> batching) on the zswap side, followed by something very similar to
> zs_free_batch() on the zsmalloc side. I also try to batch class lock
> holding on top. I was hoping to send it out earlier this week, but
> life happens, I will try to send it out today or early next week.
>
> I think our series can be combined. Your patches 2-4 (and any
> remaining part of 1) on top of my series would basically give you the
> zsmalloc batching as well class lock batching.
>
> If you're interested, I can send the RFC and we can go from there,
> either land them on top of one another or combine into one large
> series. WDYT?

I sent it out, it's a bit rough around the edges but should give you a
good idea of what I had in mind:
https://lore.kernel.org/linux-mm/20261211163954.2782889-1-yosry@kernel.org/=
.

It probably makes sense for the first 3 zswap patches to go in
separately, and we can figure out what to do about the rest of the
patches and your series. Let me know what you think.

