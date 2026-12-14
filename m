Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6854C606A687
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZN6lwNUT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZGaBj3P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+J+QX8IZ4oStfaGSfWpAu22M2pPXhRwJiTxE0hxeLJ4=; b=ZN6lwNUT9Ku150
	zjMgWMBrJX5mJtRKDcAFUthTTXC2StTckKbkigwVsI0YKbtBNX/Lj2IZnicx7V9Esy2HpSpfTUblh
	S0/XOxiMeYw1isPICv7TpmfuYYxVEKqTm3fS0FDZKSNrWCApnwDoF+LNs7sp13i0Ba3cPw2dCfz3G
	K46LKxHhVvM4VdwU6Fq7u6Ygau/j+dCeR5aTaOSyL0krimMJwBRwHTBmzR9R/x34Z7c/CYHfZUHQN
	W2r/iiExBD1I10jV1/vDHovbFCgsW+53Q6H7J4uiXv6cQuHpEe5HVp4KU7YHWQJLM9NdhOzWHPymm
	EE9SoDipVRDEcQYy1yug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1QV-00000006gLc-1SsE;
	Mon, 14 Dec 2026 08:28:55 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1QT-00000006gKj-2pjx
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:28:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 36AFB44DC7
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 08:28:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1973B1F01566
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 08:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797236933;
	bh=+J+QX8IZ4oStfaGSfWpAu22M2pPXhRwJiTxE0hxeLJ4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mZGaBj3PylT+0/fdQoIUuAB8wssUTUW2jiTBDhsKG95q5a9myZ0Gf7zkbbxpONHZG
	 bg2CDgtbQwhOGjmY/AM/3aRM7+Vdc8sjlldVtvSXNWnhoJSa57mutCClQxtaR6NLOb
	 RXhsK2IPqNBDlqElU6WiVck2yMpy52MT7ZABfWETNPEaLPUpaTeTqckOg9MugNMgtk
	 GmQhu4beVHfDqLwlrrJ8dZPhGhPyzzNkEbdcbj3Gg3E6AWx5UPdI5gNLI54B4WfQw1
	 31RC+5MVu6bX87MBnMfctEaz9zw2kiUsSq7GHurMvPyUM3wgIdvXApVGjsbjzNgQ1F
	 A+vXF7YrY0O+w==
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94965745d92so281359985a.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 00:28:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFGDHvhiZv/rNjFvHANUuUCSyF2rTMDPGWsRlz5/FO2e9hiIrHkj+uaVCTxmBGi5hcUVqYXPa61CJhumrN8Qz3g@lists.infradead.org
X-Gm-Message-State: APuU4Z+i7wpm2Dankqa3Hj5kbL4Ldgfo9Ea3zdr17vb1QdpCPEDJzpfQ
	b+08MX/LBQKgJ8v+nMd8BUdOSA8kYDUBnuqCQwzYLS9ZasS4OIKiP9ndGOvT1xK+tkJOiYPEzlc
	a471uoZ1neJWAJdqQ3LcJCKI8U1G3TLc=
X-Received: by 2002:a05:620a:1492:b0:94b:989:bde2 with SMTP id
 af79cd13be357-94b0989d009mr736019385a.31.1797236932473; Mon, 14 Dec 2026
 00:28:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com> <20261211072047.1868714-5-chenhongfeng0212@gmail.com>
In-Reply-To: <20261211072047.1868714-5-chenhongfeng0212@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Mon, 14 Dec 2026 16:28:41 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xkDibJciQpSkkwhQ=FGj=rRdZKWjzWz_O_0bcSMFEP6g@mail.gmail.com>
X-Gm-Features: Aa3M54pdJzHu51iBcs4Bw03HTdTXDJPElXjY1NmGKzPHnZJIGag05MIBZFqC1D4
Message-ID: <CAGsJ_4xkDibJciQpSkkwhQ=FGj=rRdZKWjzWz_O_0bcSMFEP6g@mail.gmail.com>
Subject: Re: [RFC PATCH 4/4] mm/swap, arm64/mte: add arch_swap_invalidate_range()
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
> swap_range_free() calls arch_swap_invalidate_page() for each slot.  On
> arm64 with MTE, each call takes xa_lock and walks mte_pages from the
> root.
>
> Replace it with arch_swap_invalidate_range(), called once per range.
> arm64 erases the tags of the range in one walk under one xa_lock hold.
> A single slot keeps using mte_invalidate_tags().
>
> Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
> ---
>  arch/arm64/include/asm/mte.h     |  1 +
>  arch/arm64/include/asm/pgtable.h |  9 +++++++--
>  arch/arm64/mm/mteswap.c          | 15 +++++++++++++++
>  include/linux/pgtable.h          |  3 ++-
>  mm/swapfile.c                    |  6 +-----
>  5 files changed, 26 insertions(+), 8 deletions(-)

This patch is fairly self-contained. I'd strongly suggest moving it to
the beginning of the series to avoid unnecessary churn when revising
the preceding patches.

>
> diff --git a/arch/arm64/include/asm/mte.h b/arch/arm64/include/asm/mte.h
> index ff3d78329be0..7bfd248ca100 100644
> --- a/arch/arm64/include/asm/mte.h
> +++ b/arch/arm64/include/asm/mte.h
> @@ -26,6 +26,7 @@ unsigned long mte_copy_tags_to_user(void __user *to, vo=
id *from,
>  void mte_save_page_tags(const void *page_addr, void *tag_storage);
>  void mte_restore_page_tags(void *page_addr, const void *tag_storage);
>  void mte_invalidate_tags(int type, pgoff_t offset);
> +void mte_invalidate_tags_range(int type, pgoff_t offset, unsigned int nr=
);
>  void mte_invalidate_tags_area(int type);
>  void *mte_allocate_tag_storage(void);
>  void mte_free_tag_storage(char *storage);
> diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pg=
table.h
> index ce51c1b9be22..34a940e96287 100644
> --- a/arch/arm64/include/asm/pgtable.h
> +++ b/arch/arm64/include/asm/pgtable.h
> @@ -1498,10 +1498,15 @@ static inline pmd_t pmdp_establish(struct vm_area=
_struct *vma,
>  extern int arch_prepare_to_swap(struct folio *folio);
>
>  #define __HAVE_ARCH_SWAP_INVALIDATE
> -static inline void arch_swap_invalidate_page(int type, pgoff_t offset)
> +static inline void arch_swap_invalidate_range(int type, pgoff_t offset,
> +                                             unsigned int nr)
>  {
> -       if (system_supports_mte())
> +       if (!system_supports_mte())
> +               return;
> +       if (nr =3D=3D 1)
>                 mte_invalidate_tags(type, offset);
> +       else
> +               mte_invalidate_tags_range(type, offset, nr);
>  }

Could we drop this if/else and treat nr =3D=3D 1 just like any other
value of nr? I don't see a compelling reason to special-case it.

I'd also suggest simply renaming arch_swap_invalidate_page() to
arch_swap_invalidate_pages() and adding an nr argument.

>
>  static inline void arch_swap_invalidate_area(int type)
> diff --git a/arch/arm64/mm/mteswap.c b/arch/arm64/mm/mteswap.c
> index f64202b69309..3a7294d17cd2 100644
> --- a/arch/arm64/mm/mteswap.c
> +++ b/arch/arm64/mm/mteswap.c
> @@ -63,6 +63,21 @@ void mte_invalidate_tags(int type, pgoff_t offset)
>         mte_free_tag_storage(tags);
>  }
>
> +void mte_invalidate_tags_range(int type, pgoff_t offset, unsigned int nr=
)
> +{
> +       swp_entry_t entry =3D swp_entry(type, offset);
> +       void *tags;
> +
> +       XA_STATE(xa_state, &mte_pages, entry.val);
> +
> +       xa_lock(&mte_pages);
> +       xas_for_each(&xa_state, tags, entry.val + nr - 1) {
> +               xas_store(&xa_state, NULL);
> +               mte_free_tag_storage(tags);

The original implementation frees the tag storage outside xa_lock.

Could we batch the removals under xa_lock and defer freeing the tag
storage until after dropping the lock?

> +       }
> +       xa_unlock(&mte_pages);
> +}

Rather than introducing mte_invalidate_tags_range(), I'd suggest
extending the existing mte_invalidate_tags() with an nr argument.
The name is already plural, so it naturally accommodates multiple
entries.

We have plenty of similar APIs in MM, for example:

    void __swap_cluster_free_entries(struct swap_info_struct *si,
                                     struct swap_cluster_info *ci,
                                     unsigned int ci_start,
                                     unsigned int nr_pages);

    static __always_inline void __folio_add_rmap(struct folio *folio,
                    struct page *page, int nr_pages,
                    struct vm_area_struct *vma,
                    enum pgtable_level level);

We don't maintain separate implementations for nr =3D=3D 1 and nr > 1
in these cases. Unless there is a measurable performance benefit
from special-casing nr =3D=3D 1, I'd prefer a single implementation
that handles both cases.

Even if a fast path for nr =3D=3D 1 is justified, we could simply
handle it within mte_invalidate_tags() rather than introducing
a separate function.

Thanks,
Barry

