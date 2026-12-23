Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 419C8606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 16:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qo1/w6H2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=am79lMMf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QS7ZGWxpCkM8UIgYQxDlUIhnVnaER17IkVVMqFJ2rzc=; b=qo1/w6H2NbtdV8LtrVLG1mxM69
	1CTiiKYwgHvUi57TBQabfEL7vYADHNbcvESpudCAR9Rh+Upk7zuXpIfXFJ8e8Q+2RYni3qFmvBe3h
	zO6S/TqBlLQBosFM3H5MzS43DdG4HCLDe8i4dhcIykMJzzhhySN6qXZN5zFS+kDQ0WLg3FPpLF9F/
	UovI5O90haPSq/NcAMYXWSwcwWkT5ovrzOZ2vizsvCmlxLILmifIUjXwo8O4WQpbvZTj0C+yevb13
	X+ypVKbnmXPnGwIESPmDpnhuxdgwTc8pSbMcULPvmVTaAWXfwFkR581vsUk/msOUp03H+R0kY9Cwl
	Q3GDLT3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPIV-0000000Doui-0HWd;
	Wed, 23 Dec 2026 16:34:39 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPIT-0000000DouU-3RI3;
	Wed, 23 Dec 2026 16:34:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 40F3161B54;
	Wed, 23 Dec 2026 16:34:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E40C1F000D9;
	Wed, 23 Dec 2026 16:34:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043677;
	bh=QS7ZGWxpCkM8UIgYQxDlUIhnVnaER17IkVVMqFJ2rzc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=am79lMMfN3jlrsSh+07Z4zqKIeC4lO6Gr7RnFxvN8JlIcaA5/X/vzpfKuo0rgfDXd
	 4nMXetVkHx8ap/y9tqzSKflbUH6Ed0FRzxZOSpRp++bGLdv944rti3yTpw5uQZlfal
	 QSjIztcP8ORoGItryO8dvEeBUGBSRdPlSimkbeiZONvFJsK2JiJiCnXOl3m/VTr7VN
	 YGbhnSlBzIVDKu09ncwgSWcu4NgVKJW+RbNkrBBOlZfT+OH2AfsS3f/DfRtbUasPof
	 jbjhrm3CSoDQjnfheONzJdkMSZdba0VavgnsgAsU1MSCSVPW7w+9SeleS1plCxV0qy
	 hDRuvS7hQ19ag==
Date: Wed, 23 Dec 2026 22:04:26 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jason Yang <jason98166@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v9 03/10] phy: rockchip-samsung-dcphy: Unwind power-on on
 PLL lock failure
Message-ID: <ayv3-EyqIq9V9c3s@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-3-fad1cfe7f536@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204-dcphy-rx-v1-v9-3-fad1cfe7f536@gmail.com>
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

On Fri, Dec 04, 2026 at 11:18:53AM +0800, Jason Yang wrote:
> samsung_mipi_dphy_power_on() returns on a PLL lock timeout with PLL_EN
> set and m_phy_rst still asserted, and the PHY core does not call
> power_off after a failed power_on.
> 
> Today the APB reset at the start of the next power_on cleans this up.
> 
> A later change moves that reset to runtime resume, so the leftover
> PLL_EN would stay set, and regmap_update_bits() would not even write
> it again.
> 
> Unwind the power-on before returning the error.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/linux-phy/sashiko-outbox-174059@kernel.org/
> Signed-off-by: Jason Yang <jason98166@gmail.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்

