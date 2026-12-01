Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE00606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VgL12nf6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTDqsF3T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IarPqamQ3gHeT98gahZhPmlzX37Unmsx83FvZHgFMTM=; b=VgL12nf6i6OefiHegtIggL/EPI
	u1cw5V1ykKaXCAbeONMoCasd8Az5EVZ6YZwBhrFQ32qImlIVF3JQEGieLnbwLCZiTpqaSaXmqewVG
	ql3WiATmVRhr/+KifHeJXCBdhX647+2gBOMvhsBe6KYMUvQg3QctE8HR8p1pzGVjxSakXv7/1JsjQ
	9WDRf9rrTKgFMctGAoTKPebPg2jPHLhbCBRzLspPbilLKBZHMihixfeSfnR7UrYDCAiAMVMmrMrhP
	srGfWr7PP0DuSYBCdlD6CjjlbDCilcmreYFjSawkX6RRYCb7RNyrrl8KKNd59h7NfO8yOjYUhugxL
	ckjGzpzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLSa-00000007SZr-3PEX;
	Tue, 01 Dec 2026 10:51:44 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLSY-00000007SZH-308c
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 10:51:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1685661B35;
	Tue,  1 Dec 2026 10:51:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ED041F0089A;
	Tue,  1 Dec 2026 10:51:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122301;
	bh=IarPqamQ3gHeT98gahZhPmlzX37Unmsx83FvZHgFMTM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OTDqsF3TZWvnB6867bZok3SELcTHTcQYRxsMVaLWWpsf1wFSQuybVxmo2cZxSqRPq
	 20+3kCL+W5B5D+p3J1Cf2mGvtXiy8jl1n4gcTCmgPiUuzFanhfUpAnIN7kmnQ1rvxK
	 E1+C56/9Vm7IE5z0L+07ONYZ1Xi1pyHiYY2wTv4MxSAxyNXUMP407ncPjtHUxkuinO
	 eKKeYoflTzY9WNXrAE1X+AbCoE0ykRkcKP1OGsOtmwjJHP3qNmlD2svfKzmwiX17cx
	 t7+zo/Armdl6Rj1dd0hpzuFYW+Jc7qfT0zQfCBnmDI2MjgQG7iX0sjWVOwMg1wScQE
	 AVSmW5myCmNGA==
Date: Tue, 1 Dec 2026 10:51:30 +0000
From: Lee Jones <lee@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	=?iso-8859-1?Q?D=E1vid_Vir=E1g?= <virag.david003@gmail.com>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>,
	Ajay Kumar <ajaykumar.rs@samsung.com>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Andrew Bresticker <abrestic@chromium.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Danilo Krummrich <dakr@kernel.org>,
	GyoungBo Min <mingyoungbo@coasia.com>,
	Hakyeong Kim <hgkim05@coasia.com>,
	Ivaylo Ivanov <ivo.ivanov.ivanov1@gmail.com>,
	Jayati Sahu <jayati.sahu@samsung.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Jesper Nilsson <jesper.nilsson@axis.com>,
	Lars Persson <lars.persson@axis.com>, linux-arm-kernel@axis.com,
	linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Pankaj Dubey <pankaj.dubey@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Raghav Sharma <raghav.s@samsung.com>,
	Rahul Sharma <rahul.sharma@samsung.com>,
	Ravi Patel <ravi.patel@samsung.com>,
	Sachin Kamat <sachin.kamat@linaro.org>,
	Sam Protsenko <semen.protsenko@linaro.org>,
	Sathyakam M <sathya@samsung.com>, SeonGu Kang <ksk4725@coasia.com>,
	Shin Son <shin.son@samsung.com>,
	Smitha T Murthy <smitha.t@samsung.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Sunyeal Hong <sunyeal.hong@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Tarek Dakhran <t.dakhran@samsung.com>,
	Thomas Abraham <thomas.ab@samsung.com>,
	Tomasz Figa <t.figa@samsung.com>,
	Varada Pavani <v.pavani@samsung.com>
Subject: Re: [PATCH 00/12] clk: samsung: Fix power-domain, bus clock, and
 missing PLL sentinel bugs
Message-ID: <20261201105130.GH90630@joneslee-mac.roam.internal>
References: <20261127180416.3277544-1-lee@kernel.org>
 <179610111308.42450.1278226435216362699.b4-ty@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179610111308.42450.1278226435216362699.b4-ty@b4>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026, Krzysztof Kozlowski wrote:

> 
> On Fri, 27 Nov 2026 18:03:08 +0000, Lee Jones wrote:
> > clk: samsung: Fix power-domain, bus clock, and missing PLL sentinel bugs
> > 
> > The first two issues were reported by Sashiko; the remaining ten
> > patches append missing zero sentinels to all remaining Samsung PLL rate
> > tables, following Krzysztof Kozlowski's request on the Exynos5420 fix.
> > 
> > This series is based on krzk/linux next/clk.
> > 
> > [...]
> 
> Applied, thanks!
> 
> [01/12] clk: samsung: exynos5-subcmu: Detach power domain on add failure
>         https://git.kernel.org/krzk/linux/c/35bcad3721bf4bc8165a1f9346c7f6f28e4ce281
> [02/12] clk: samsung: exynos-arm64: Do not store ERR_PTR in data->clk
>         https://git.kernel.org/krzk/linux/c/d809eddb87122780b611a05e3223534198cdd96e
> [03/12] clk: samsung: artpec8: Terminate PLL rate table with sentinel
>         https://git.kernel.org/krzk/linux/c/bfdf1f907b6845893448ca0646b2680d234a68fe
> [04/12] clk: samsung: artpec9: Terminate PLL rate tables with sentinels
>         https://git.kernel.org/krzk/linux/c/df528ec0a5d5e8bb1c8d5a7e2a5342093223b792
> [05/12] clk: samsung: exynos5250: Terminate PLL rate table with sentinel
>         https://git.kernel.org/krzk/linux/c/a630e915b1846ddc80938d192750930d351b81b0
> [06/12] clk: samsung: exynos5260: Terminate PLL rate tables with sentinels
>         https://git.kernel.org/krzk/linux/c/927468d80fde959cf529ff69f1746030eafa1d36
> [07/12] clk: samsung: exynos5410: Terminate PLL rate table with sentinel
>         https://git.kernel.org/krzk/linux/c/1515365d0a2d44806c93f3256e73bb94aea6d85b
> [08/12] clk: samsung: exynos7885: Terminate PLL rate table with sentinel
>         https://git.kernel.org/krzk/linux/c/2eeb088d46d2958e88b4ba835e9c9ee5bb3a6b9e
> [09/12] clk: samsung: exynos850: Terminate PLL rate table with sentinel
>         https://git.kernel.org/krzk/linux/c/32769da72fd47a7a8dfb812c89538bf08b8d0487
> [10/12] clk: samsung: exynos8895: Terminate PLL rate tables with sentinels
>         https://git.kernel.org/krzk/linux/c/bdf2c06bc5fdd91fbf00b3d4f42ad696fb5d18f8
> [11/12] clk: samsung: exynosautov920: Terminate PLL rate table with sentinel
>         https://git.kernel.org/krzk/linux/c/540bbcf0ac8f2c3d167da6d455ea53564749768c
> [12/12] clk: samsung: fsd: Terminate PLL rate tables with sentinels
>         https://git.kernel.org/krzk/linux/c/eda1eb4ef988b0bf701c55a7699e868f60f80502

Super.  Thank you Krzysztof.

-- 
Lee Jones

