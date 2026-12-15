Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BD5606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 00:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cbf68AJk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okRM+6ni
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3D0KSY8JwkOvBiRJFdVJpxbGE/zGBp+QplcKrqxSl4s=; b=Cbf68AJkuL6ymRp91qPz0vO9EJ
	cVd4auz4HgDTnnT+Y0BSUKEJ/Yn637UdXBlQGhq6gU7/hBk0tf/cdkHxtenOp5GIIpDM8BDOodXXb
	eiXemZZ5gbaeLZWA3vJn/UXrDBK33Zenj+BcfHGWq75CMK8WhQmqQcpOiihYb76jWNUI7WgXZvrCb
	baC9l67+kiy5Md2K2GnxYJEjTkGYxtScmn/5Tk5nQAsCuFcJo14InYRyThSf6oN7BQ1YugTf1n8+r
	aE69oRFtJ/ZIE+JfQCiwhTuMXHWQRqA1i7xgeVtYGq3q4SuBIemRW7GrhVXyWIvQ+Jp83Ha6KNy5Y
	GIjCh9og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdGOz-00000009JbB-17zo;
	Tue, 15 Dec 2026 00:28:21 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdGOy-00000009Jaz-11RG
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 00:28:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C7716453AA;
	Tue, 15 Dec 2026 00:28:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C87D71F00936;
	Tue, 15 Dec 2026 00:28:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797294499;
	bh=3D0KSY8JwkOvBiRJFdVJpxbGE/zGBp+QplcKrqxSl4s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=okRM+6ni3Eju53/donvx0rW5btt/6hp6M9k2jX/QGFfXpAFv45OeHd+K6QX0f3mjJ
	 SluCTqn1IhlUsg96DXSuJUlkjIQsmOv+AnN7ZR1khwET/h/u28Z1NOnyUvSx7oSwrd
	 z6AUWKrptNE/zFBgmsyShbTD47jbRdXfB7xy3+pu9hrfopABytVkEdPtz80QKPcC1D
	 wuu67e5EMXovAcCxCTRAQKwVBi252QJx8BGdv4hiMmF5010sIVmvva3MnXO5KK8eHL
	 ZhLJ5VREJtzmNh2iFY0CyTu4OtAcXUY/wlTPwXphpkRylnOUt3PnG2fnshX7UFVGcL
	 9poeaqC4hqLYg==
Date: Tue, 15 Dec 2026 01:28:15 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Qii Wang <qii.wang@mediatek.com>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, 
	Yao Yuan <yao.yuan@freescale.com>, Wolfram Sang <wsa@kernel.org>, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 4/4] i2c: imx: unmap DMA buffer on transfer timeout
Message-ID: <ayCJZSD93F4W1ud4@zenone.zhora.eu>
References: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
 <20261212004418.25588-5-gianfranco.mariotti94@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212004418.25588-5-gianfranco.mariotti94@gmail.com>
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gianfranco,

On Sat, Dec 12, 2026 at 01:44:16AM +0100, Gianfranco Mariotti wrote:
> When wait_for_completion_timeout() times out in i2c_imx_dma_write() or
> i2c_imx_dma_read(), dmaengine_terminate_sync() cancels the pending
> descriptor without invoking i2c_imx_dma_callback(), leaking the
> dma_map_single() mapping (and any SWIOTLB bounce slot).
> 
> Move dma_unmap_single() out of i2c_imx_dma_callback() into
> i2c_imx_dma_write() and i2c_imx_dma_read() after
> wait_for_completion_timeout() (and after dmaengine_terminate_sync() on
> timeout) so the mapping is always released exactly once.
> 
> Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

this issue has already been addressed here[*]

Thanks,
Andi

[*] https://patchwork.ozlabs.org/project/linux-i2c/patch/20261208181036.1795541-5-mehmet.fide@gmail.com/

