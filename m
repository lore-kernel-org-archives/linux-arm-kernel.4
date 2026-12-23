Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB0D6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3TYgqkkY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UxnFu15y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MD7nDw8LEEHhSomFmXDTVaqWAcyhAPvA/jshOP3jVBs=; b=3TYgqkkYUvICgDfpkKJGOFh0iz
	N0xek39xR6gvy9kI/Xxmyt76nH+gXtixrxfaOKxorzstwKzDegUlpUHfz58JUc4DHy9ifJqSIE25V
	9fOSiKQXb8jD0v3fJ9zs+vOYTEYHeG/i62tivCZugHPATwrKyK/SgQWcMHknOfGhqqZyAjSW2Teh/
	tktDqwCMb0PMvwyGP+VJ3F3n+veC+zcCVDvOVoIPyk+yADXv0hs3in6Faf0RwWqxZRkwNn94wp/3H
	6hdhp4J4TlYm04uvmk1YTe6OHLXQEx8Fhh27d6A2m5/Vy8GhaapeK5RgqAoT+Egb9cu3EDX0gbpaY
	ffIYqrIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLNL-0000000DCuV-2Iv7;
	Wed, 23 Dec 2026 12:23:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLNJ-0000000DCtH-2Hgg;
	Wed, 23 Dec 2026 12:23:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 336F6414E7;
	Wed, 23 Dec 2026 12:23:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EBBC1F000DD;
	Wed, 23 Dec 2026 12:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028601;
	bh=MD7nDw8LEEHhSomFmXDTVaqWAcyhAPvA/jshOP3jVBs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UxnFu15ysHuscu54KHJatDoBER4266WJUjc4x42KxKlH4rXw0f//P8RTOlvgcciq8
	 mtwC4gBbOoc5aThu8gwHwY97MuVkIJSzxVgEcUDC/obySLSrChJ4RUpjaCaU+B6V0r
	 CnAWk3rG7IdChAgXM4GURz1hXL2DWKhCxZCOCJ67a5l55ABtHltYgXmN71+ZhA7ITD
	 LhwsPVmvUBvG8c0FEBM+6hOx6XYxsImqzOcyGYE411eWnNy/3qqDyqOBvZb4jFCskN
	 7PdCNShsEVrULjIZKAwsMSSG7aDnE1uYthx6mu6P3BecbOk7EyheEqc3wbzEkZpbZP
	 4fOyf6lRGdB3w==
Date: Wed, 23 Dec 2026 17:53:10 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
Cc: Bin Liu <b-liu@ti.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Felipe Balbi <balbi@ti.com>, Hans de Goede <hansg@kernel.org>, 
	Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Maxime Ripard <mripard@kernel.org>, Kishon Vijay Abraham I <kishon@kernel.org>, 
	Andre Przywara <andre.przywara@arm.com>, linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH v3 3/3] phy: sun4i-usb: Fix phy2->clk2 reference
 imbalance in sun4i_usb_phy_init()
Message-ID: <ayu9INgFPN9NP7iW@debian>
References: <20261125-usb-sunxi-reset-fix-v3-0-855c43694f78@roadbobek.com>
 <20261125-usb-sunxi-reset-fix-v3-3-855c43694f78@roadbobek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261125-usb-sunxi-reset-fix-v3-3-855c43694f78@roadbobek.com>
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

On Wed, Nov 25, 2026 at 02:11:18PM +0000, Bobek Brzeczyszczykiewicz wrote:
> In sun4i_usb_phy_init(), the needs_phy2_siddq path enables phy2->clk2
> to access the REG_HCI_PHY_CTL PMU register for PHY2, but then disables
> phy->clk2 instead of phy2->clk2.
> 
> This leaks a prepare/enable reference on phy2->clk2 while prematurely
> disabling phy->clk2, causing a clock disable/unprepare underflow when
> sun4i_usb_phy_exit() later runs.
> 
> Disable and unprepare phy2->clk2 instead of phy->clk2.
> 
> Fixes: b45c6d80325b ("phy: sun4i-usb: Introduce port2 SIDDQ quirk")
> Signed-off-by: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்

