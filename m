Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9360606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TAGjvTSO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLXvz+u8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cqm6hgbwgEl9aXeUKFgPeiyR8HpMZZb0Kdc3ejcivbE=; b=TAGjvTSOw7H3Erd6wlBWzjnfpu
	sywjrXF/+/41Q10By5rU7lXyb3rAR2pkJG/bnH6JaquoAn5dk3sNLC0oiBYHnI24khgFUUYamgyaq
	+qTFRAsLz7U16a4mazIInrHXMzYwVB2gjgmLxmD+LOSSZ/rtDv7MoghPuTGr+iz4FcxU3srq1VhdL
	lkSOxJE7oTyso9K7hlm4kzhj0LjaUUD+0fhAcVHI6cSHcKvPoihbloly13EMaxE2GQhnl6Ly9XVpx
	LKgf771dfCNz7yoFmb8t0mTzaH0O0ug6RvjTBCBMEbKcg55wJ9Gr+hawaYPhVNz61pqZ2cKZfE9xo
	alW081rQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdROe-0000000AQnr-44IL;
	Tue, 15 Dec 2026 12:12:44 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdROe-0000000AQnh-11nT
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:12:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E7AFD44702;
	Tue, 15 Dec 2026 12:12:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C1071F01565;
	Tue, 15 Dec 2026 12:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336763;
	bh=cqm6hgbwgEl9aXeUKFgPeiyR8HpMZZb0Kdc3ejcivbE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SLXvz+u8IEPMPZbeO63bu52OqMSIK4R0ZqujEmMCldwkyfu4nuyQBRDs3WpSNS1/q
	 6KGBh/2E7j3VmoW1kVN7mf3MMu+KnHY0OXcV0iTsnplpR3/42kCZjWQABclwb9gXs8
	 ZbTQzDfMXLWQdR0ct1OFPBgnln0E68L2QMrjOpjACs0H/WVgrBa81OEqTmmmeQ+ACh
	 yIqu/MTFOLwlvYTcWGZTtSiYeKTn0+OH5z1VGpTL2jwqoUKSpigYTLEyTl1NuKo+tP
	 YOTMZzLGEkFDYc7dNW7fRbh4S28cSWJJv8oPBl1/YzRKSffD2CtUBAwKrjmxnKjO2v
	 /pMrH2dteY50A==
Date: Tue, 15 Dec 2026 17:42:39 +0530
From: Vinod Koul <vkoul@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Frank Li <Frank.Li@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>,
	Maxime Ripard <mripard@kernel.org>,
	Jens Kuske <jenskuske@gmail.com>,
	Jean-Francois Moine <moinejf@free.fr>,
	Hongling Zeng <zenghongling@kylinos.cn>,
	Chengfeng Ye <cyeaa@connect.ust.hk>,
	Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, Frank Li <Frank.Li@nxp.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v4 0/9] dmaengine: sun6i: fix interrupt routing and
 channel lifetime
Message-ID: <ayEut-1VCGgsUazs@parshuram>
References: <20261115-submit-sun6i-dma-lifetime-next-v1-v4-0-043cd476a45f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261115-submit-sun6i-dma-lifetime-next-v1-v4-0-043cd476a45f@gmail.com>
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

On 15-11-26, 02:32, James Hilliard wrote:
> Correct interrupt routing and serialize physical-channel ownership across
> allocation, completion, pause and termination. Keep paused virtual channels
> off the allocator, drain completion callbacks before releasing resources,
> and associate cyclic state with the descriptor that owns it.
> 
> The first patch carries Hongling Zeng's physical-channel indexing fix [0],
> adapted to the configurable interrupt-bank size introduced for A733. The
> second handles partially populated banks, including H3's twelve channels.
> The ownership work is split into lock ordering, physical-channel locking,
> completed-descriptor retirement and interrupt cleanup. Pause bookkeeping,
> callback synchronization and per-descriptor cyclic state follow separately.
> 
> Based on DMAengine next at 6628e7d4c6b, with the posted IRQ-safe locking
> fix [1], channel pause-bit fix [2], and shared virt-dma synchronization
> helper [3] applied first. The synchronization patch uses that helper for
> the sun6i device_synchronize callback.
> 
> [0] https://lore.kernel.org/r/20260706064123.66035-1-zenghongling@kylinos.cn
> [1] https://lore.kernel.org/r/20260926171049.841335-1-tien.nguyenminh@embeddedlinux.blog
> [2] https://lore.kernel.org/r/20261021-submit-sun6i-dma-pause-bit-v1-v1-1-38d286b69dab@gmail.com
> [3] https://lore.kernel.org/r/20261027-submit-mtk-uart-dma-synchronize-v1-v3-1-aad7a6b3c62e@gmail.com

Can you please collate all dependencies, rebase on next and post
together. some of them have missed and aren't applying

-- 
~Vinod

