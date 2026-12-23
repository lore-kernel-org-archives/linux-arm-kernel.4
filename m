Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0602F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 14:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M44b3qE8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l5959Nf7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BWkYKC037fCUgosoGsg4lgjDQwgY17GJaaQmjABBOMo=; b=M44b3qE8Pp6Pj4VwqwMcLcd0ju
	xVuVxiY9gypJ9H7sgSzs/i9U6Vp0GDNUhVx4Luu4isZAaywzJpirbd2TzLdaniCVRilqfISeojJyH
	8ifirZSpfOuhOYtTNb/lLqYSiJ+FOh27ToR7z9su+65WTdUgf1SkjsWPZ14IpjyBO8Q8aylXCFI+T
	ojDTL5OgkZl1dS64w4z3M21h3zO/GXxRD2ESV8HLXU5QsVGQ/NEOuQ38wDi+htuYwVqMnh1sgtp0H
	VY/h2SfsPe6sfX+otC+Lh9NhSLbDnt2N/DTwmM5SAnKN1/K6dGn4mSRzThFj4XCNXADw9ysHbkdaC
	ZSFJObAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMzf-0000000DaXT-3TG4;
	Wed, 23 Dec 2026 14:07:03 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMze-0000000DaXB-0Pvf;
	Wed, 23 Dec 2026 14:07:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3AA7041167;
	Wed, 23 Dec 2026 14:07:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D6A71F000D9;
	Wed, 23 Dec 2026 14:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034821;
	bh=BWkYKC037fCUgosoGsg4lgjDQwgY17GJaaQmjABBOMo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l5959Nf7QnMWn8GKkg3OHrDEvnCYoasPS4bwtJiDvcQZezh7WzyW/48SOMolXAPur
	 K4Q1Bz9b0UqxA27vgxBMDkGEH4E7KjbNz4KDoLPCW6Ruoh8DVXeR8PlNhHfcFgdc4V
	 ZuKZ5ToTTwmL7f8qMmsHLcp644FCdl48P7eQVJCyrZmh5ox3Itnl+BqFO8edXDsEZJ
	 Q/hFKjGtuhwFddgX9qJvNXy7thkAwjPVUijqPDYxeKMsGkYCIQGAsce1e5lLQyqOSW
	 j7Jy7aaCZ2GSiOXp6M5iKqtzLcGfl16Dzhp47jFqOhhYzWtPKlHL70V1NEOxwAq+Dk
	 b7e75BH/tLdbw==
Date: Wed, 23 Dec 2026 19:36:51 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Hongliang Yang <hongliang.yang@cixtech.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Gary Yang <Gary.Yang@cixtech.com>, 
	Fugang Duan <fugang.duan@cixtech.com>, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	cix-kernel-upstream@cixtech.com
Subject: Re: [PATCH v9 2/2] phy: cix: Add CIX Sky1 USB3 PHY driver
Message-ID: <ayvT_HXqKt7A2wDk@debian>
References: <20261130013200.2967788-1-hongliang.yang@cixtech.com>
 <20261130013200.2967788-3-hongliang.yang@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261130013200.2967788-3-hongliang.yang@cixtech.com>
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

On Mon, Nov 30, 2026 at 09:32:00AM +0800, Hongliang Yang wrote:
> Add a driver for the Cadence SD0803 USB3 PHY integrated in the CIX
> Sky1 SoC. The driver enables the APB and reference clocks, releases the
> resets, programs the register sequence of the PHY, and exports a single
> PHY instance for the two lanes of the block. The PHY core reference
> counts phy_init() and phy_exit(), so the sequence is programmed once and
> the block stays powered while any of its consumers is active.
> 

When you place the clk,reset handling in the init/deinit callbacks, you cannot
control them from PHY consumer's PM callbacks. PHY consumers are supposed to
call only power_on/off callbacks from their PM callbacks, not init/deinit.
Latter is only called once during consumer probe/remove.

If that is not your concern, then leave it as-is.

> Signed-off-by: Hongliang Yang <hongliang.yang@cixtech.com>

Driver looks mostly good to me (just one comment inline). But you need to get
the binding reviewed first.

[...]

> +static int cix_u3phy_probe(struct platform_device *pdev)
> +{
> +	struct cix_u3phy *u3phy;
> +	struct device *dev = &pdev->dev;
> +	struct phy_provider *phy_provider;
> +	struct phy *phy;
> +
> +	u3phy = devm_kzalloc(dev, sizeof(*u3phy), GFP_KERNEL);
> +	if (!u3phy)
> +		return -ENOMEM;
> +	u3phy->dev = dev;
> +	u3phy->reset = devm_reset_control_get_exclusive(dev, "core");
> +	if (IS_ERR(u3phy->reset))
> +		return dev_err_probe(dev, PTR_ERR(u3phy->reset),
> +				     "failed to get core reset\n");
> +	u3phy->preset = devm_reset_control_get_exclusive(dev, "apb");
> +	if (IS_ERR(u3phy->preset))
> +		return dev_err_probe(dev, PTR_ERR(u3phy->preset),
> +				     "failed to get APB reset\n");
> +	u3phy->num_clks = devm_clk_bulk_get_all(dev, &u3phy->clks);
> +	if (u3phy->num_clks < 0)
> +		return dev_err_probe(dev, u3phy->num_clks,
> +				     "failed to get the PHY clocks\n");
> +	if (u3phy->num_clks != 2)
> +		return dev_err_probe(dev, -EINVAL, "expected 2 PHY clocks, got %d\n",
> +				     u3phy->num_clks);

Driver is not a DT validator, so please drop the 'u3phy->num_clks != 2)' check.

- Mani

-- 
மணிவண்ணன் சதாசிவம்

