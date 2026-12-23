Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0DDB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 10:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fAAoKA0a;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BgnfYQU6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=erUPD46ho4flBT7w4yFcele4eGqH0CwlRc9SZPsWtz0=; b=fAAoKA0arg37rl4YwPV4Hh/KVe
	3TNg5ExwNmhh7WW+gQ28SOnkjBufnp2YpfXZ8JS7pSCCc3NSvmxpjIUrI8P2YqVzEl+UvKzDuV4QX
	TDyTzry9Baxk8DIsrZlKgXN5+HFKzMEDkOaRg5s5e4tpcJ3abdGOKlgE6JQPl+nPT5DhyIB6H3HAe
	2HocOIA6EkbdwL/cvoV4SNIYClpkYksV3xBwgrhdsZYBAUgssnnZoCVs6vonpjqUDoo8X8GQ9LlEo
	EO1xrEr4GNLkTF0k76YH1izoKwvBiYfUvbg8erjglndBZw5RsU5ULv6p2q4bSw0xaOHNFTfee1CPS
	wYqmlDhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJg0-0000000CzBu-3D2y;
	Wed, 23 Dec 2026 10:34:32 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJfy-0000000CzBR-2si9;
	Wed, 23 Dec 2026 10:34:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 148E0436D9;
	Wed, 23 Dec 2026 10:34:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60ECA1F000DA;
	Wed, 23 Dec 2026 10:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022070;
	bh=erUPD46ho4flBT7w4yFcele4eGqH0CwlRc9SZPsWtz0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BgnfYQU6abYnvS1IkcJnmFEJmIDdeMDhyqhgOBjgS4KmtIU48nMSgIfhTJjqkr2+C
	 RjVj1AO6Oy4h9GTdSyn34IoCluROoKQjPhZsSQifijnX88+8nWCCJjen713SRDN1E1
	 Nrj0gxEJS6tvZkrAdqV4AQp6PL1zi3KyfLrGwUBVXSP3tI3CscX3RR4UQ4VvkCXIzW
	 eCaHsDmp0WPB4px+2/mlRtZP1Ugc34WM41tLzZB9Sw6TxmfHLb2KQEvqPGD//Ea278
	 9gF0vXPhxkMaiUE5+PPq+DwFCQHRXpn2QZbPprFZfJsIH6TRyFblw59LweK70mF6Wc
	 A9FTiTWgNd8RA==
Date: Wed, 23 Dec 2026 16:04:17 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Emil Renner Berthing <kernel@esmil.dk>, 
	Hal Feng <hal.feng@starfivetech.com>, Dominique Belhachemi <db@domibel.de>, 
	Andy Yan <andyshrk@163.com>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-riscv@lists.infradead.org, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Icenowy Zheng <zhengxingda@iscas.ac.cn>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, Joshua Peisach <jpeisach@ubuntu.com>, 
	Byron Stanoszek <gandalf@winds.org>, OOHehir <oo.hehir@gmail.com>
Subject: Re: [PATCH v8 2/5] phy: Add common Innosilicon HDMI PHY helpers
Message-ID: <ayujdMowd3Knmtrf@debian>
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
 <CGME20261124095556eucas1p13d3736e03b086733d417c7f4eafc6953@eucas1p1.samsung.com>
 <20261124-jh7110-inno-hdmi-phy-v8-2-5e3008122cba@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261124-jh7110-inno-hdmi-phy-v8-2-5e3008122cba@samsung.com>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 10:53:59AM +0100, Michal Wilczynski wrote:
> The Innosilicon HDMI PHY IP is used by several SoCs. They differ in
> where the PHY register block sits in the register space and in which
> pixel clocks they support, but the pre-PLL programming sequence and the
> layout of its registers are the same.
> 
> Add a small library holding that shared part: the pre-PLL configuration
> table format, a lookup, clk_ops determine_rate and recalc_rate helpers,
> and the pre-PLL register programming. Callers pass a regmap, a register
> offset for the PHY block, and their own pixel clock table and its
> size.
> 
> No driver uses it yet; the users are converted separately.
> 
> Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> Reviewed-by: Joshua Peisach <jpeisach@ubuntu.com>
> Reviewed-by: Heiko Stuebner <heiko@sntech.de>
> Tested-by: Byron Stanoszek <gandalf@winds.org>
> Tested-by: OOHehir <oo.hehir@gmail.com>
> Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்

