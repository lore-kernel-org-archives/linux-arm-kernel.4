Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ACB8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 22:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p+TJs2cL;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Bbw53RM6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yDHOgJS77zdw3YxkRvTBTF0lRGHzcRN1MsKkbXUV2Ro=; b=p+TJs2cLzxIPiSI4wPGsvo39q4
	mGqiO8O8HQL69cdfBAEdg35BoSAK0RcJsHQk7u8YaqgJD53/8D8+E+AB3IAKgg67swKdArzWfZLP6
	/5+MjjlIGBEMhx76V9N1UBI5Bihj9Ay/c1IZJ6NnL8Ft1xQNs/gEoJa40fkTtM4xbhlkzblhTtpdM
	elY3CGSOZ8g7qAxwE1ZBhO1R0R3BF3JJ1350qwIjia7Tr3cfs18Qly5cB1ni8yWiCvoaySX93GkgE
	AOPHVuxEGs8Uv1QqtN3D/31S6Yr/U4MhT1FDSU8YhuHQbeSur+eaEXxcx+QRhTwZz+O3Uqs1l+L/i
	XbLOs52Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbmo4-0000000GnJu-48oB;
	Thu, 10 Dec 2026 22:40:08 +0000
Received: from zeus03.de ([194.117.254.33] helo=mail.zeus03.de)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbmo1-0000000GnHf-1LSD
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 22:40:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=yDHO
	gJS77zdw3YxkRvTBTF0lRGHzcRN1MsKkbXUV2Ro=; b=Bbw53RM6a+2/ITHGLFsx
	fdgyMkXCCuhUPP1xd9NO7pXi+oH5b8Cdi9T57zkxAmi88FNnZoUtRlGSSqshKOOd
	HKgito6h5FOATRE7xK22pyOrCuj90CrwwfT7fcMIfhJ2Qb+bBDmJYGH1nW9xxZuT
	q9b+gHYNfIMDQ5a6dOHV1SJV86fSbj6afGmRkWj7cP8l5WAASf2sSqAJeY+wBT3+
	utN1zqR0S4pGuaYw7l5ZvennBC//GUaU8Yu7Qi+79SXbmuIqSVx/2YWatqw8l4tM
	O2cz0lyQ7OnMKLaF8IXVc1mI+9ajmAN4hzEC2w9ZNfZEMdx4vP5ue33sMijAWRnT
	Ig==
Received: (qmail 940739 invoked from network); 10 Dec 2026 23:39:57 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 10 Dec 2026 23:39:57 +0100
X-UD-Smtp-Session: l3s3148p1@OnY8QU9igIQujnuq
Date: Thu, 10 Dec 2026 23:39:56 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Frank.Li@oss.nxp.com
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Andi Shyti <andi.shyti@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	"open list:FREESCALE IMX I2C DRIVER" <linux-i2c@vger.kernel.org>,
	"open list:ARM/FREESCALE IMX / MXC / LAYERSCAPE ARM ARCHIT..." <imx@lists.linux.dev>,
	"moderated list:ARM/FREESCALE IMX / MXC / LAYERSCAPE ARM ARCHIT..." <linux-arm-kernel@lists.infradead.org>,
	"open list:RENESAS R-CAR I2C DRIVERS" <linux-renesas-soc@vger.kernel.org>,
	"open list:DMA BUFFER SHARING FRAMEWORK:Keyword:bdma_(?:buf|fence|resv)b" <linux-media@vger.kernel.org>,
	"open list:DMA BUFFER SHARING FRAMEWORK:Keyword:bdma_(?:buf|fence|resv)b" <dri-devel@lists.freedesktop.org>,
	"moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:bdma_(?:buf|fence|resv)b" <linaro-mm-sig@lists.linaro.org>
Subject: Re: [PATCH v2 1/1] i2c: use dmaengine_get_dma_device() instead of
 chan->device->dev
Message-ID: <axsqPDbGlw7tpjQE@shikoro>
References: <20261210033236.569603-1-Frank.Li@oss.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210033236.569603-1-Frank.Li@oss.nxp.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_144005_655486_9B4DA424 
X-CRM114-Status: GOOD (  13.48  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:32:34PM -0500, Frank.Li@oss.nxp.com wrote:
> From: Frank Li <Frank.Li@nxp.com>
> 
> Replace direct dma_chan::device::dev access with the proper
> dmaengine_get_dma_device() for consumer API.
> 
> chan->device->dev is not always the device used for DMA mapping.  Some DMA
> engines support per-channel IOMMU mappings, so different channels may use
> different DMA devices.  dmaengine_get_dma_device() returns the correct
> device for each channel.
> 
> This also prepares for making the DMA engine provider data structures
> private.  DMA consumers should not access DMA engine internals directly.
> 
> Signed-off-by: Frank Li <Frank.Li@nxp.com>
> ---
> change in v2
> - update i2c-imx

This is not helpful information. But the code looks okay.

> - use dma_dev var for i2c-rcar.c (Wolfram) and i2c-sh_mobile.c

But this is and the new code looks much better.

Applied to my for-andi branch, thanks!


