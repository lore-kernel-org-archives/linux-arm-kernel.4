Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E17606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 04:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UtIFt2MN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rykxzUSG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uZgjOL1krglAuTGFG7XJAP3UD1MBh+xcZzK9SBd+DWs=; b=UtIFt2MNKiHGcE
	UTPdlIQp1n/N/MlzlODxSuDxE9+mB8pm4J25h6PQTAd5RQm5jkJ8Eb93gMOJPv9dYH3zIf+Ebfv7U
	omf6MkXSui2KJNx1FybeXfL7C3Av35+/xFnd8+yXCpjGTA119qO7s0qq73mKDj8JAnsTCbugrKhB7
	ACqPpBb++Ntiji3BbFpx3iEdRegieZu7OdhtNjnLCaiFbY+SQ1NgkkuvxbJV1g5FsYrdv56w22X+5
	jCTUn0k/U9aRqIT0KM3QX4FP1QC1ZGVPYv23YGC7uvtVgeTEgEBoKilCAXd/WKVKE6I5xXsywFPwM
	KtPz5btBpikNyXlT4+Ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgki-0000000COfx-27o4;
	Wed, 16 Dec 2026 04:36:32 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgkf-0000000COfE-2hhB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 04:36:30 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso975160b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 20:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395788; x=1798000588; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uZgjOL1krglAuTGFG7XJAP3UD1MBh+xcZzK9SBd+DWs=;
        b=rykxzUSGpysa9S1D4vzhKqYrtZeogFE/lnYVwHlsHTAMLkqphDWgGLeImxu6Gp46WU
         Xi94Y3QjxBjXoc35xmJGadEnqa6bkliSmrLOLDwWx3IWN5SS3m4ryNcmxj26gf2Ebg2F
         vmm9InVy9oIKDyhwJoOtJFDYsTlnrnZZxZwrH6djI6LhfdbevfOFZxyyBH4Qppl4qRND
         YSxa1aPPekwTM5cQEeWu+ePxUQ+zPgnhjXBvTdFTmH4fU2r9tBNSbE1ZUSfn3QrUqFa3
         Z0mogRlTe73XtrH4RiMKF8djZDz1oSTftV/yIG7Yd2AGfpHKEbQU4UI9HBye/5qJCE0n
         FqeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395788; x=1798000588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uZgjOL1krglAuTGFG7XJAP3UD1MBh+xcZzK9SBd+DWs=;
        b=laP0a9ZfSmR5IgeW23lV+w+Bq7EpKeuNUksMmwxutXazp/BAGqdFNBSljTXeMiOizD
         OEnY9f6OrnLQICfTIGvWJwwS84gbFwCc5W6ukM3EqgQPs5Jr/9EWt4n0h4AOqNVEoyim
         KY8ZmwOIb9YcODDH+fmnzXXoyFbtbH+nPeZJiufYix4RsiIfT3tPVy2rDHcw+MiKUeH2
         quF3aX2D2gUj2BGC7FaQlK+1EMjkGy9ATFXrvs4gvNePKfH07I1pXLCYYiddOcrzcbdC
         m1GVXOzJfaTUjw5YAO+Dujn5l0JtP2k/ItQF/csFUZa/J0dpT22UqoiZNlFE0ONgmER3
         0irw==
X-Forwarded-Encrypted: i=1; AL+hErG8gU7SBKQbzgm2PvJUzlxlBFzf0DzAzCvnF2/YQLU542b0X66WtrzGhwF6IGiZcbvqskJDyNlgVKPQL8dp0Fij@lists.infradead.org
X-Gm-Message-State: AB4q+uGH/q29V+VhhcfT9NVxkiPNCkXFmmhfC7mtDX7ecgmDzmAyTDZ6
	1ob8XNzI9W1QO8fWDDnhuiGuFaQGZYR2hnAk2zvL4XnSn170vhy6jgwW
X-Gm-Gg: AZFdTZfBD7P5sy5UaSo/pbR1kFwXrWjHMNgsuJc5urDKBwgp5YDIreIDIgSzJDxNHOP
	PlX8fGrOa1WRXIdwrzYo1umgqG5fR9Nxk17yn3YV3C3aDeL1dU1DXFDtuxH0MtUhbYhZhOm7ego
	zI55+Ns96/4YR7yxeFBG8imE0zw4ZUfBuihCIydGi7igtZQCr8UML7TF9sdk28dDkqFsVl+QRZk
	mKi98YPPupBRW82bXdq1gJpUbQ/hp639JvYjkayAxR/WFe/0jZVYAiLSnnpw0atQa18T+69En6B
	fiwlALJdeTFWmPWIalRHIhlk2g8rB0k0X7pgxkAU/AHEaMfX1fSGO3N29b6Y2fgdGxy9Z/uWowB
	Uxv48A5qg1F1uOz9lzKN+0+ntstP1ahSuhAg0+2nXRvkVr8i8TRtkhIiD9/9HpNNN8/0tbJI5hr
	73OTE3Li4dI6gL8JI2duoCJ2yMWc8BIfigGKr2vVhAXi/stH6goCTzdUwmNloOIISsuEp0NFSx+
	rp+dLJIEu2x5eDv9ds/F892A+DhEYNhZpx7kjyOyPBeXcKnOHyfRqY4J4XU4Zspv0X1g+SHdFf1
	wS1aAUx8tn5uPuMwQXCKLBO7vPus9H2lgt1McrROCD5DPZj+rXgS9k4M82O1JwuFtr2VQxo=
X-Received: by 2002:a05:6a00:1896:b0:882:d8c4:17c9 with SMTP id d2e1a72fcca58-8f0a287d32dmr918104b3a.23.1797395788109;
        Tue, 15 Dec 2026 20:36:28 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a598d4fsm3715343b3a.47.2026.12.15.20.36.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:36:27 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Barry Song <baohua@kernel.org>
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Yosry Ahmed <yosry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Wenchao Hao <haowenchao@xiaomi.com>,
	Wenchao Hao <haowenchao22@gmail.com>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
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
Subject: Re: [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
Date: Wed, 16 Dec 2026 12:36:15 +0800
Message-ID: <20261216043617.1294972-1-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAGsJ_4zf0euoerPeJf4Y=hiUEN+25EZUaqOoBRpZq5ADRF2Weg@mail.gmail.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com> <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com> <CAGsJ_4zf0euoerPeJf4Y=hiUEN+25EZUaqOoBRpZq5ADRF2Weg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_203629_682579_E3107DD7 
X-CRM114-Status: GOOD (  18.56  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 4:51 AM Barry Song <baohua@kernel.org> wrote:
>
> Having reviewed both patchsets, I think the following three patches
> should go in first:
>
>   [RFC PATCH 01/10] mm: zswap: support basic batched entry freeing
>   [RFC PATCH 02/10] mm: zswap: batch entry freeing on invalidation
>   [RFC PATCH 03/10] mm: zswap: batch LRU deletion when freeing entries
>
> Then, the remaining patches in Yosry's series:
>
>   [RFC PATCH 04/10] mm: zsmalloc: avoid nesting class->lock under pool->lock
>   [RFC PATCH 05/10] mm: zsmalloc: unify size class lookup helpers
>   [RFC PATCH 06/10] mm: zsmalloc: factor out locked object resolution helper
>   [RFC PATCH 07/10] mm: zsmalloc: factor out locked object freeing helper
>   [RFC PATCH 08/10] mm: zsmalloc: support batched object freeing
>   [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
>   [RFC PATCH 10/10] mm: zswap: batch zsmalloc frees when freeing entries
>
> and Hongfeng's series:
>
>   [RFC PATCH 1/4] mm/zsmalloc: add zs_free_batch()
>   [RFC PATCH 2/4] mm/swap, zram: pass the freed slot range to
> swap_slot_free_notify()
>   [RFC PATCH 3/4] zram: batch statistics updates when freeing slots
>   [RFC PATCH 4/4] mm/swap, arm64/mte: add arch_swap_invalidate_range()
>
> could be combined into a single series.

Hi Barry, Yosry,

I appreciate that. This plan works for me.

I will combine the rest of Yosry's series with mine into one series, on
top of the three zswap patches once Yosry resends them. Yosry's patches
keep his authorship.

> I noticed quite a bit of overlap between Yosry's patch 8/10
> ("mm: zsmalloc: support batched object freeing") and Hongfeng's
> patch 1/4 ("mm/zsmalloc: add zs_free_batch()").
>
> I think Hongfeng could use Yosry's implementation, perhaps with
> a Co-developed-by tag for Hongfeng if appropriate.

Agreed. I will use Yosry's implementation for the overlapping part, and
move the prefetch into a separate patch with its own data.

> As for Yosry's patch 9/10 ("mm: zsmalloc: batch size class locking
> when freeing"), I think we still need more data from real-world
> workloads. We could collect some data on Android to help decide
> whether to keep this optimization in the series or drop it.

I will collect data on Android phones and report back before deciding
on patch 9/10.

Thanks,
Hongfeng

