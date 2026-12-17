Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8001606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Oq42SK0E;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=pWGOtRcP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:In-Reply-To:From:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BqmGpF+RvjyALykioNcrpAdq6su1lB6zSxPFRxwkTbw=; b=Oq42SK0EdsL4aM
	ph7NbNtNoqkZX7Qjr3D87omE8M+4pyZxRtn7RrEx6oWZDGiQdezOiHIzK0QvuvJ02tobQ4oro3LSs
	NZpG2j7quXWmlNabbwF2t7FEnb0PsA3YKsswyY3WowlNxMHlrdCRjIx4d35k/QXWNnRfKt3KjUCRa
	Jog3zRhOC7NJ+B3xuliB15sN/D50bKNd7RFHIoziJ2AU4Fp1eFgv0il8us5MsDM0rCv+Vuix4xVWV
	UE+RDdwKdwyLOIQEq7OQCmgHy1Ubq3SAl2zQdP2zTW7nHoOjLjSqPGmzrpA1TT2Fn+tiVn97HSQ3r
	Vt+00pas9m7Rf2u30fGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7dy-0000000GBxs-3RpC;
	Thu, 17 Dec 2026 09:19:22 +0000
Received: from mailout1.w1.samsung.com ([210.118.77.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7dq-0000000GBvT-3C8J
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 09:19:20 +0000
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261217091910euoutp0148ebbb3d3d54380fdd563ab448e9f9c0~x--QUdKb33190131901euoutp01k
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 09:19:10 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261217091910euoutp0148ebbb3d3d54380fdd563ab448e9f9c0~x--QUdKb33190131901euoutp01k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797499150;
	bh=BqmGpF+RvjyALykioNcrpAdq6su1lB6zSxPFRxwkTbw=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=pWGOtRcPrXxu9VdAWrxEwoeE0magt4CErgV3jCYv1sxWoiQwfGiMdkaqusweErVPf
	 q/kUX1jN7yEy6Ai8RmSW1P5K1f4tD4qB8D4fLtmSNHjQQYqKIjgPr5bvxF3JvR3W7k
	 L6BpblBmY24fSlSZp45AQ/taalJ+V8TV3KeSjNmA=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261217091909eucas1p1e9e587097494d7db256ea2858e2cc675~x--P6OPzg2946929469eucas1p1J;
	Thu, 17 Dec 2026 09:19:09 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261217091908eusmtip2955732435a26a5cfb1f35bc957a33273~x--OupLAt1460414604eusmtip2c;
	Thu, 17 Dec 2026 09:19:08 +0000 (GMT)
Message-ID: <706a8e72-39cc-435d-a5a9-0a69e886ca48@samsung.com>
Date: Thu, 17 Dec 2026 10:19:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [RFC PATCH 0/2] s5p-mfc: Firmware IOVA window with IOMMU-DMA on
 arm64
To: Paul Menzel <pmenzel@molgen.mpg.de>, Robin Murphy
	<robin.murphy@arm.com>, Jason Gunthorpe <jgg@nvidia.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, Christoph
	Hellwig <hch@lst.de>, Krzysztof Kozlowski <krzk@kernel.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Hans
	Verkuil <hverkuil@kernel.org>, Thierry Reding <thierry.reding@kernel.org>,
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Ajay
	Kumar <ajaykumar.rs1989@gmail.com>, iommu@lists.linux.dev,
	linux-media@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <cover.1797370235.git.pmenzel@molgen.mpg.de>
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261217091909eucas1p1e9e587097494d7db256ea2858e2cc675
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261215224227eucas1p1b6aeffe2de3ec393d574923db2246bfe
X-EPHeader: CA
X-CMS-RootMailID: 20261215224227eucas1p1b6aeffe2de3ec393d574923db2246bfe
References: <CGME20261215224227eucas1p1b6aeffe2de3ec393d574923db2246bfe@eucas1p1.samsung.com>
	<cover.1797370235.git.pmenzel@molgen.mpg.de>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_011915_413528_C78B590C 
X-CRM114-Status: GOOD (  36.07  )
X-Spam-Score: -5.7 (-----)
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15.12.2026 23:41, Paul Menzel wrote:
> Dear Robin, dear Marek,
>
>
> In 2022 the DMA_ATTR_LOW_ADDRESS series for s5p-mfc ended with Robin’s
> point that a driver with such constraints should not rely on the order
> of a generic allocator, and Marek’s question whether drivers could mark
> parts of their IOVA space as reserved [1]. I ran into the same
> constraint while porting the MFC v11 of the Exynos7885 (Samsung Galaxy
> Tab A 10.1, SM-T510) to mainline. This RFC proposes using the
> iommu-addresses property of reserved-memory nodes for it, and I would
> like to know whether you would accept this direction.
>
> What I measured with the vendor firmware (MFC v11.2, 2019-02-08):
>
> 1.  The firmware rejects buffers below its base address. With IOMMU-DMA
>     the firmware block, the first allocation of the device, gets the
>     highest IOVA, and parsing the first header fails with error 0x37
>     (the firmware image contains the string "Illegal address").
>
> 2.  Allocating the firmware block with a small coherent DMA mask puts it
>     at the bottom, but the allocator continues downwards from there, so
>     the next buffer lands right below it (block at 0x04000000, buffer at
>     0x03e00000, error 0x37 again).
>
> 3.  The firmware also rejects buffers far above its base (block at
>     0x00800000, buffer at 0xffe00000). The vendor kernel gives the MFC
>     the window 0x10000000-0x7fffffff (dma-window = <0x10000000
>     0x70000000>) with the firmware at its bottom.
>
> The two patches:
>
> -   Patch 1: s5p-mfc looks up its reserved regions with
>     iommu_get_resv_regions(), takes the end of the reservation starting
>     at IOVA 0, and allocates the firmware block with the coherent DMA
>     mask set to base + size - 1 for that one allocation, so it can only
>     land at the base. Without such a reservation nothing changes.
>
> -   Patch 2: exynos7885.dtsi reserves the IOVAs outside the window for
>     the MFC:
>
>         mfc_iova: mfc-iova {
>                 iommu-addresses = <&mfc 0x0 0x10000000>,
>                                   <&mfc 0x80000000 0x80000000>;
>         };
>
> With both, the firmware block is at 0x10000000, all buffers are below
> 0x80000000, and H.264, HEVC, VP8 and VP9 decode bit-exact with ffmpeg’s
> software decoders.
>
> So nothing depends on the allocation order any more, only on the
> reservation and on the mask being honoured. Questions:
>
> 1.  Is describing the window in the device tree like this acceptable,
>     or is it policy rather than hardware description? The limits come
>     from the firmware, not from the bus.
>
> 2.  Is lowering the coherent DMA mask for one allocation acceptable, or
>     would you prefer another way to get the firmware block to a given
>     IOVA, for example an IOMMU_RESV_DIRECT region with reg and
>     iommu-addresses, which costs a fixed carve-out of physical memory?
This is exactly the issue I've pointed in this thread:
https://lore.kernel.org/all/874f643c-7958-4685-9b27-f185e976bc13@samsung.com/

IMHO this is a driver/firmware design detail, not a strict hardware limitation,
thus I'm not really keen on exposing those arbitrary IOVA values in device-tree
and, like Robin already pointed long time ago, hacking the DMA mask to force
allocations in given IOVA range. It would be much clearer if DMA-IOMMU would
provide an API to mark some DMA ranges as reserved (for whatever reasons) to
let driver shape the IOVA layout according to its preference.

I've already tried other workarounds while trying to get ARM 32bit and legacy
Exynos multimedia drivers working with generic DMA-IOMMU glue long time ago:
https://lore.kernel.org/all/20200925141218.13550-1-m.szyprowski@samsung.com/


> 3.  Marek, the Exynos5433 (MFC v8) also runs with IOMMU-DMA on arm64.
>     Does s5p-mfc work there today? If not, the same reservation in
>     exynos5433.dtsi might be needed.
Fortunately the MFC v8 uses absolute addressing and works fine with any ordering
of firmware and video buffers in the IOVA space, but older MFC variants required
the firmware to be allocated below the video buffers (like v11 according to Your
research).


> The patches apply on top of the Exynos7885 MFC support (clocks, power
> domain, MFC v11 variant, device tree node), which I have not posted
> yet; I will post everything as one series after your feedback.
>
> Tool use: I used an LLM, Claude Code (claude-opus-5-5), in a long
> interactive session asking it to port the MFC to the SM-T510. It
> compared the vendor driver, wrote the code and the commit messages, ran
> the test kernels on the device and analysed the logs. I reviewed the
> result.
>
> [1]: https://lore.kernel.org/all/27b927de-4523-1327-b850-aa389c8c8638@samsung.com/
>
>
> Kind regards,
>
> Paul
>
> Paul Menzel (2):
>   media: s5p-mfc: Put the firmware right above the reserved IOVAs
>   arm64: dts: exynos: exynos7885: Reserve the IOVAs outside the MFC
>     window
>
>  arch/arm64/boot/dts/exynos/exynos7885.dtsi    | 17 ++++++++
>  .../media/platform/samsung/s5p-mfc/s5p_mfc.c  | 39 +++++++++++++++++++
>  2 files changed, 56 insertions(+)
>
Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland


