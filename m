Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C4C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=igTO0j6/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cxohkppt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6G2I3D4FNYrbJQHxbCnOIwdpWWwSRkOFRmSTDjY2o+A=; b=igTO0j6/5XjYZ0YewEd9N8zyXo
	r/TWk5cLuZft/2yGQfUkda73QWSRzEC3G6+sUzsIJ6aciZV1yrgAKYPnLXOsl3DKqciGP/NuSSt+7
	CxaR/sW25MSBWO2I36uMVVuJ1laUrFV+3V70ffq4ipTBgtJOpYKcxN5K6LwH/EqV/Ps+nvnqf/Meu
	CQtDdbqnoi8waoMfqja7+c4VLkFKqk9P6+85Qb4K1zifkL8a9bRrk64rlVi/34LbWfhYEIdst1fj2
	fX6PjfxYurKYeKg9tTApj+Jxq8AqRJOhSkSxIbHDXUEwI8IWESKdu3D8KJVbUKgM4/iRSZ0wbBanf
	mgS49f4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabcG-00000006U7L-2E8Q;
	Mon, 07 Dec 2026 16:31:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabcG-00000006U7C-072p
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:31:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BCAD142248;
	Mon,  7 Dec 2026 16:31:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76E121F0093B;
	Mon,  7 Dec 2026 16:31:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661063;
	bh=6G2I3D4FNYrbJQHxbCnOIwdpWWwSRkOFRmSTDjY2o+A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Cxohkppty/+7+gwsxsmREFSBDt0XzHo6YFCO4qxbwKpUvo4yJ2F/zW3vdtWRn3F6G
	 7phBc9O7j4TJB3SUtA2/OvSuqUDG68J5POlhP3RJUZwYyMXxIZuuChfkcn3Twcb0kD
	 2RO9OIIovTJ+e6yp8nDjTRC7cmQ/dcqa44Pr2JZd2kMjEJ9CLhrs7harkLQiRgb5Ag
	 ohujweRPpGiEl6n7OV8GrDfB8UF/sJhE/pb9Njn1Fw6nBnHLavgYL+Dvw/xSbuFyVb
	 5W3Mvribx1kAwxi5QqWBm/F2HJkMTri7nT2wbOhliOP3ZJsyTpGlI2k5ciKKZFSKQg
	 EXkFH1Kc6aHSA==
Date: Mon, 7 Dec 2026 11:31:01 -0500
From: Brian Masney <masneyb@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Chanwoo Choi <cw00.choi@samsung.com>, linux-clk@vger.kernel.org,
	Sylwester Nawrocki <snawrocki@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [GIT PULL] clk: samsung: improvements for v7.5
Message-ID: <axbfRcZbylapnPYo@x1g10>
References: <20261207050942.576027-2-krzk@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207050942.576027-2-krzk@kernel.org>
User-Agent: Mutt/2.4.3 (2026-10-09)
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
X-Spam-Status: No, score=-23.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 06:09:42AM +0100, Krzysztof Kozlowski wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/krzk/linux.git tags/samsung-clk-7.5
> 
> for you to fetch changes up to eda1eb4ef988b0bf701c55a7699e868f60f80502:
> 
>   clk: samsung: fsd: Terminate PLL rate tables with sentinels (2026-12-01 05:57:43 +0100)
> 
> ----------------------------------------------------------------
> Samsung SoC clock drivers changes for v7.5
> 
> 1. Several fixes for old issue of missing sentinel in PLL rate tables.
>    These were present in almost every driver and went unnoticed for
>    several years.  New drivers also copied the pattern.
> 
> 2. Reduce boilerplate with subsys_platform_driver_probe().
> 
> ----------------------------------------------------------------
> Brian Masney (1):
>       clk: samsung: exynos3250: convert to subsys_platform_driver_probe()
> 
> Lee Jones (13):
>       clk: samsung: exynos5420: Terminate PLL rate tables with sentinels
>       clk: samsung: exynos5-subcmu: Detach power domain on add failure
>       clk: samsung: exynos-arm64: Do not store ERR_PTR in data->clk
>       clk: samsung: artpec8: Terminate PLL rate table with sentinel
>       clk: samsung: artpec9: Terminate PLL rate tables with sentinels
>       clk: samsung: exynos5250: Terminate PLL rate table with sentinel
>       clk: samsung: exynos5260: Terminate PLL rate tables with sentinels
>       clk: samsung: exynos5410: Terminate PLL rate table with sentinel
>       clk: samsung: exynos7885: Terminate PLL rate table with sentinel
>       clk: samsung: exynos850: Terminate PLL rate table with sentinel
>       clk: samsung: exynos8895: Terminate PLL rate tables with sentinels
>       clk: samsung: exynosautov920: Terminate PLL rate table with sentinel
>       clk: samsung: fsd: Terminate PLL rate tables with sentinels
> 
>  drivers/clk/samsung/clk-artpec8.c        |  1 +
>  drivers/clk/samsung/clk-artpec9.c        |  3 +++
>  drivers/clk/samsung/clk-exynos-arm64.c   | 26 +++++++++++++++++---------
>  drivers/clk/samsung/clk-exynos3250.c     |  8 ++------
>  drivers/clk/samsung/clk-exynos5-subcmu.c |  9 ++++++---
>  drivers/clk/samsung/clk-exynos5250.c     |  1 +
>  drivers/clk/samsung/clk-exynos5260.c     |  2 ++
>  drivers/clk/samsung/clk-exynos5410.c     |  1 +
>  drivers/clk/samsung/clk-exynos5420.c     |  4 ++++
>  drivers/clk/samsung/clk-exynos7885.c     |  1 +
>  drivers/clk/samsung/clk-exynos850.c      |  1 +
>  drivers/clk/samsung/clk-exynos8895.c     |  5 +++++
>  drivers/clk/samsung/clk-exynosautov920.c |  1 +
>  drivers/clk/samsung/clk-fsd.c            |  6 ++++++
>  14 files changed, 51 insertions(+), 18 deletions(-)

Pulled into clk-next

Brian

