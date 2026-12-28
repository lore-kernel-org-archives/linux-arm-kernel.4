Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCF8606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 17:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UHvVmM6h;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ife7IDpK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jkW/d1ITWPCr+lyhWGggvah7HmUfjOrjGW9/mwMByAY=; b=UHvVmM6hwWxx69
	jk98Unc4YaWIGc0JqyjnQ021P5beW7TUEmR549eFEZrPtw6s686KweFV5CzZerrLuysXHhxW1rCbj
	0Rz2gTNvc+3uSQSuC8X7UpUDob/8Wl0xOqSX8AQ1G5TFA4RtH83K72H2q04WfKM3iVsLUn7IHHXo8
	okQ/JTHIY8qqbI6v4veCgWW21Bj/KnitbF0l276occTOclF5mvWu2vjqpqPPQSPtLWWhrPFiZp74S
	y1DdgtJZfPCiq5ztMI2LDO5x0Qe9Owu8/j5HYvyFTaK8P7dNUA5w0FTazzFJFWX+IE2k8ubEPeJbi
	ye/ENizFx6ifIMgb4MPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEOh-00000002clo-1qIl;
	Mon, 28 Dec 2026 17:20:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEOg-00000002clQ-0zg9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 17:20:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9DA5340BCF
	for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 17:20:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80FBE1F000DA
	for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 17:20:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478433;
	bh=jkW/d1ITWPCr+lyhWGggvah7HmUfjOrjGW9/mwMByAY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ife7IDpKZLxUjYAzFZEDKxmbvfxAg2ju8HOFBEKIvarjBLgfKXeKm2WWIeHYjPuN3
	 nkMg8vzAQ6fMwaaq7rbnn2Dz6nr6UTNo6FLTkR9Hb+GG0KCGH5Oyo3Tam9tYOE1wV3
	 KXRgLUdrj04MQKeeL9S/LwcaxKrK89tZiutjOLC1UD78GL56DOIrico0kAfXeD0dQM
	 W7JqwOvTfO60m5MF0kdplgZg4vCuhZ6qL9yGzuarCx72dCS9hqkW+HfaRI8E+Ul0W2
	 ZDTF4/bCLY93XBe5htQBNzluOPJdp3xMdWzX3O2tlhMRL+soVVZhJekdnLFLOVcomY
	 FbaY+6TBMZZYA==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c598f0c533fso767254366b.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 09:20:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFCsGivUDJGtN9FzG4DhpKsXQ9MELKqtzWtICZVf1CS2ROdS5hRUjqQPyLtjlNz5fawFLqQiikxa897WtwRX+PL@lists.infradead.org
X-Gm-Message-State: AB4q+uGJUlagNboWNKV0v64Dh0Ed3NNal21OLtnB8RiEGy9CpAw1JVSS
	b/i+nySZABXpjQGLn0JurvYJph1paWLKrb8uwkmuDb9UMsP0PnZ7NCRtF0HktbwB7QuitpaJzmm
	VwJrYJEkOcavMRbt0t9MU7xc2wyUCitI=
X-Received: by 2002:a17:907:2d2a:b0:c55:8652:d134 with SMTP id
 a640c23a62f3a-c59ea7ffca3mr1214555366b.13.1798478432461; Mon, 28 Dec 2026
 09:20:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org>
 <CAO9r8zMOJBNzSiPiitebqAFU0_DqNpciGFdszmBA+7jPGcZO3g@mail.gmail.com> <20261227013729.3076264-1-chenhongfeng0212@gmail.com>
In-Reply-To: <20261227013729.3076264-1-chenhongfeng0212@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Mon, 28 Dec 2026 09:20:20 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNtXnVJoXU_42NxOX2RRu30z5AiRwDCvWB77Os-h0_aqQ@mail.gmail.com>
X-Gm-Features: Aa3M54oxZE9rPpNMRvBrzGPGkMyUj5rdGrM0e6tKI1Z0g7vkTB1yEe0TPCO7_r0
Message-ID: <CAO9r8zNtXnVJoXU_42NxOX2RRu30z5AiRwDCvWB77Os-h0_aqQ@mail.gmail.com>
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Barry Song <baohua@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Jens Axboe <axboe@kernel.dk>, 
	Johannes Weiner <hannes@cmpxchg.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Chris Li <chrisl@google.com>, 
	Kairui Song <kasong@tencent.com>, Lian Wang <lianux.mm@gmail.com>, 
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 5:37=E2=80=AFPM Hongfeng Chen
<chenhongfeng0212@gmail.com> wrote:
>
> Hi Yosry, Barry, Sergey, Lian,
>
> Sorry for the late reply.
>
> The test uses 662.35 MiB of anonymous pages captured from Douyin (the
> Chinese version of TikTok, a real-world workload). It copies them into a
> fresh anonymous mapping, calls MADV_PAGEOUT, and measures munmap(). The t=
est
> program is:
[..]

> The kernel patch combines these two series:
>
>   [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
>   https://lore.kernel.org/linux-mm/20261211072047.1868714-1-chenhongfeng0=
212@gmail.com/
>
>   [RFC PATCH 00/10] mm: zswap: batch entry freeing
>   https://lore.kernel.org/linux-mm/20261211163954.2782889-1-yosry@kernel.=
org/
>
> Only after combining the two series can zram call zs_free() with multiple
> handles.
>
> The baseline reverts Yosry patch 9. The comparison retains patch 9. Tests
> run on RK3588 with 16 KiB, 64 KiB, or 2 MiB mTHP.
>
> Test results:
>
>   16 KiB mTHP, A55
>
>   process     base      with-patch9  speed-up
>      1     132.563 ms   144.425 ms    0.918x
>      2     166.806 ms   178.430 ms    0.935x
>      3     201.675 ms   210.344 ms    0.959x
>      4     230.460 ms   244.270 ms    0.943x
>
>   16 KiB mTHP, A76
>
>   process     base      with-patch9  speed-up
>      1      51.749 ms    56.273 ms    0.920x
>      2      67.671 ms    71.372 ms    0.948x
>      3      76.370 ms    77.853 ms    0.981x
>      4      86.570 ms    89.550 ms    0.967x
>
>   64 KiB mTHP, A55
>
>   process     base      with-patch9  speed-up
>      1      93.516 ms   108.696 ms    0.860x
>      2     128.179 ms   143.041 ms    0.896x
>      3     162.247 ms   177.160 ms    0.916x
>      4     193.361 ms   204.946 ms    0.943x
>
>   64 KiB mTHP, A76
>
>   process     base      with-patch9  speed-up
>      1      39.240 ms    45.066 ms    0.871x
>      2      52.877 ms    58.139 ms    0.909x
>      3      61.929 ms    66.584 ms    0.930x
>      4      75.471 ms    81.044 ms    0.931x
>
>   2 MiB mTHP, A55
>
>   process     base      with-patch9  speed-up
>      1      79.622 ms    97.110 ms    0.820x
>      2     108.788 ms   124.620 ms    0.873x
>      3     142.355 ms   158.969 ms    0.895x
>      4     169.331 ms   186.760 ms    0.907x
>
>   2 MiB mTHP, A76
>
>   process     base      with-patch9  speed-up
>      1      34.751 ms    41.953 ms    0.828x
>      2      46.205 ms    51.839 ms    0.891x
>      3      55.735 ms    62.377 ms    0.894x
>      4      66.787 ms    73.708 ms    0.906x
>
>
> Class group distribution before and after sorting:
>
>   16 KiB mTHP
>
>   objects/class  before sort  after sort
>         1          88.66%       83.62%
>         2           7.33%       10.91%
>        3-4          4.00%        5.46%
>        5-8          0.00%        0.00%
>       9-16          0.00%        0.00%
>       17-32         0.00%        0.00%
>
>   64 KiB mTHP
>
>   objects/class  before sort  after sort
>         1          88.51%       70.43%
>         2           8.05%       16.63%
>        3-4          2.13%        8.48%
>        5-8          0.76%        2.98%
>       9-16          0.56%        1.48%
>       17-32         0.00%        0.00%
>
>   2 MiB mTHP
>
>   objects/class  before sort  after sort
>         1          88.50%       63.14%
>         2           8.14%       18.48%
>        3-4          2.14%       11.01%
>        5-8          0.70%        4.88%
>       9-16          0.35%        1.70%
>       17-32         0.17%        0.79%
>
> After sorting, over 81% of class groups contain only one or two objects.
> The results above show that the sorting cost exceeds the class lock reduc=
tion
> for this workload.
>
> Leaving patch 9 out of the combined series for now may therefore be
> preferable.

That makes sense to me. We can always revisit later as needed. Just a
note, if you drop patch 9 I believe we can also drop 4-7 as they are
just prep for patch 9. So basically you'll be just taking patch 8 (and
possibly 10, depends on the ordering) out of my series, right?

