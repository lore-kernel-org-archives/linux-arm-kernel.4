Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40EEF606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 14:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LA/Xrj7/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZri3GVC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=40rdGzP7J89o+GNyB0OLXqB6nASGNNq1higDlOj8bwo=; b=LA/Xrj7/QhmYjvSrAi91Ci4Hk3
	krW4BBC3EOKzOnv0wwag+t7XZDlNoDulDxbBKE7XgPsDW4fFeB/9kGgeZU2bmxF2FRUGXhNGTC7W2
	0ANaEE7UtDvRcCe7HXjmHUAoDtTu93ykyj4NrDdZlFg8XAwlwV6QgA1RdlwnpbBXIM/ZueOG9mAyL
	8rlAMLGjv7PTua2XLkCVAjVQ59oaaaAUo2YxivXUKFRyyRRBcQh+rw53DUEXuqcS22f9FHD6Q2sZ2
	yMinOV3fhJ8DPuj2TfbnUDlcmFKX3rDrnG2KV/bW6pj5zA2UDxVfMRIP8kEn5YMgdim7+8aDf/Yki
	eUK4P3pQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN5b-0000000DbGf-03H5;
	Wed, 23 Dec 2026 14:13:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN5Z-0000000DbGW-11qI;
	Wed, 23 Dec 2026 14:13:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AF85261D1D;
	Wed, 23 Dec 2026 14:13:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CB5D1F000D9;
	Wed, 23 Dec 2026 14:13:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035187;
	bh=40rdGzP7J89o+GNyB0OLXqB6nASGNNq1higDlOj8bwo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YZri3GVCoosw2h1rgBQG/MoLPK/CNKnluYd1ByCyVOHAD/6G4xx+Pn89O61JA33CK
	 ZH8JXOaq4MoLEnHVm62gwuO54mY7XdADN6/oOO1QypRk+14qwgv7xI8dGBLpideOhN
	 gZV4nClOenlplzeYjW1LmwQmVQ8bZi3l/6+LZmUJmbZ5Z9GlaonOFQMij8O9nYWS8A
	 riap2KhKbteO27GDPUk7LxqBTq3cwCu7lYnLuaIzPd3bhciTsZvc4zd4Zu6WarYcxh
	 f+5QY39TLtjrbe9hcmnqMAdsVVIeQzi1vwDLGHxuYM3ET0mnHQNkdXZk+JRpxsNgzM
	 RPp3b71U6FLSQ==
Date: Wed, 23 Dec 2026 19:42:59 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, Frank.Li@nxp.com, 
	s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com, 
	linux-phy@lists.infradead.org, imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: freescale: imx8qm-hsio: select REGMAP_MMIO
Message-ID: <ayvWpZ0CXhK59nij@debian>
References: <20261130131057.80313-1-hppiscas@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261130131057.80313-1-hppiscas@163.com>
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

On Mon, Nov 30, 2026 at 09:10:57PM +0800, Pengpeng Hou wrote:
> phy-fsl-imx8qm-hsio.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but PHY_FSL_IMX8QM_HSIO does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 82c56b6dd24f ("phy: freescale: imx8qm-hsio: Add i.MX8QM HSIO PHY driver support")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்

