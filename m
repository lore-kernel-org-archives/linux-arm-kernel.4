Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C63B1606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 16:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TGKYpIv3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWAotUvR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TRriIocoKmX85JJcTtmw1bCo2lRiujJAuFSh4xU7zIw=; b=TGKYpIv3+gnUf8L9+p88YEvsEy
	GmwiuuuhBaEF0Bh59NZzEqA4EUTB2796I4GQC/J3lxx/6O+jttwvRMQk8kDkf4jvkv6FVeQUezLyX
	3fVDy+zIwYkpS1azi/AVL8+dwp1ytA3QZv8WmyWoo/P6GXxercpZb5hQsqoVhusydXYDRQ8Yl3kbD
	C7ES3CidzweoQapoQinWJ3cn2GSW3gGe+3tn6oFzNrJkQ0hiZ+3UJguJoY0nJY2cv+8qCXizkJATo
	9J18HHATwdHAZ1fQWTCJfYCpFsSa81O47SbruFNHptJTOcBWlva/yNug84390bGlGzYtWgf6hyGKU
	Kd0h4Q3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgP30-0000000DnHu-1QPh;
	Wed, 23 Dec 2026 16:18:38 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgP2z-0000000DnHf-28Hm;
	Wed, 23 Dec 2026 16:18:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 158A1433AB;
	Wed, 23 Dec 2026 16:18:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 157511F000D9;
	Wed, 23 Dec 2026 16:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042717;
	bh=TRriIocoKmX85JJcTtmw1bCo2lRiujJAuFSh4xU7zIw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VWAotUvRv6hqKL52OYBXN3e7ETn9WyutEiX5XMazxi0IJ7+9qO4+tH3weXJXRAqaq
	 RUx3KyF4BGNRAIayLUdSOqVnGcB76nWWYAQOppWOzkwaxWSu3dt87VTRFZWGBS+NWi
	 SXFmyqbSDae2E59tetjIdn4F8k38JeO7+Vxy/fdeb1fzSjb3q3k+12+qrW0wTNwB6U
	 CzIfWT0egwDuO/rnxE0I8AXqn1yRNiWJkalARfeffYUHNUA1b3pCgkPPNZlL/4w8uZ
	 YY7FEqCR6hhgO4uJSmC+v7bq9cRGOKqQCmMS/UyfdPvCQnpRsfXEWqKJ7KZ/TFLcc3
	 0sDfQ04shQ/CA==
Date: Wed, 23 Dec 2026 21:48:29 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Xia Yan <yanxia@cmss.chinamobile.com>
Cc: vkoul@kernel.org, linux-phy@lists.infradead.org, 
	neil.armstrong@linaro.org, heiko@sntech.de, p.zabel@pengutronix.de, ayaka@soulik.info, 
	kishon@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, yana06070@163.com, 
	sebastian.reichel@collabora.com
Subject: Re: [PATCH v3] phy: rockchip-usb: fix reset control leak
Message-ID: <ayv0Tl-22gRC86c0@debian>
References: <20261202073210.a9da63275a6d9eff.patch@cmss.chinamobile.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202073210.a9da63275a6d9eff.patch@cmss.chinamobile.com>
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

On Wed, Dec 02, 2026 at 03:32:10PM +0800, Xia Yan wrote:
> rockchip_usb_phy_init() acquires a reset control from each PHY child
> node but never releases it on probe failure or driver detach.
> 
> The leaked exclusive control prevents a later probe from acquiring
> the same reset. Since lookup errors are converted to NULL, subsequent
> PHY reset calls silently skip the hardware reset.
> 
> Move the lookup after devm_phy_create() and use
> devm_reset_control_get_exclusive() with the PHY device. Its firmware
> node is the original PHY child node,
> so this keeps the lookup on the same node and releases the control
> when the PHY device is released. Keep the existing handling of lookup
> errors.
> 
> Found during review of reset-control lifetimes.
> 
> Build-tested the driver object directly on x86_64 with W=1 and reset
> support enabled. No ARM or hardware testing.
> 
> Fixes: 0f74ab59ce87 ("phy: rockchip-usb: use rockchip_usb_phy_reset to reset phy during wakeup")
> Signed-off-by: Xia Yan <yanxia@cmss.chinamobile.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்

