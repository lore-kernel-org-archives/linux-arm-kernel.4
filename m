Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F22606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l0U9AmUw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ysh/g7lR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XfT6x3CVzwY1D4PO7UfEDjsvYzVFC4lu/QSAm6TZQoE=; b=l0U9AmUwMtNGSbuI7eucasKmef
	UmWFMV/b+zfTF1WuYScAvXYL4q06ZoQoFmLw40ivGO4gQaG8kya36GBttdJhAyIuah122MEXrR6Ql
	o1p1/bDO/hgy1Z38IPgcqH4c9++8m337aO8Ph/MZw+upxJtmM5GcgZUA0bX1e5JMqNa8gKsmhat+r
	vYMTGpW5qPfPMr/5YPYaEOVPyZnZBonBbvVyMZDIeQP4wfCf5Yp+7QnNP0Y4sS5vdKQLwoPw+yW6z
	AKQzjWWezsOkI++nnH7eYhNKOaPcjPHGz4Ed1zcbQwnHD+vWskgpjclGdwGqDDasoHtetB1zw4aQE
	oHcfJEVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKwc-0000000ClHP-0nTa;
	Wed, 09 Dec 2026 16:55:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKwb-0000000ClFk-0jKU;
	Wed, 09 Dec 2026 16:55:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E8A6140914;
	Wed,  9 Dec 2026 16:55:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 054361F00936;
	Wed,  9 Dec 2026 16:55:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835304;
	bh=XfT6x3CVzwY1D4PO7UfEDjsvYzVFC4lu/QSAm6TZQoE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ysh/g7lROfWMNnIq9PSDjbtXAhwbaDst+TO5Pa9BFoTULbnK185IoQOLVjzVmtYSU
	 XAcz0YO1w8VcrEY1FTn3YYP/EWbDrfVkO5Z3q3u61VbOCYIQHTJK8UWsPoiZYADRhy
	 syq/oeUiQ71Us3R0fmO3ivbwV6h+V7Wm5M4ZiMFLBTwJUT96/G3dsvuwUCr+3e9vyp
	 nEiKsdvZMM2C5ryi5Grn5tTy5rnaLKYSb4iVkh8/MpsOIAMGWQL1biYnpJXE0a7R+R
	 0rCld8RztAFTAef3I8rHjYHvbemSbDDwanXPYAf2kvl1tmm6LR3sIPL17YrDo8yRD0
	 y6GFJomCkLcwQ==
Date: Wed, 9 Dec 2026 17:54:59 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Wilfred Mallawa <wilfred.mallawa@wdc.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	James Le Cuirot <chewi@gentoo.org>, stable@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH] PCI: dw-rockchip: Clear stale link down interrupt before
 unmasking it
Message-ID: <axmH4_PRhFT0Pdr1@ryzen>
References: <20261123121217.1107902-2-cassel@kernel.org>
 <179680191957.82809.8414332996685211269.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179680191957.82809.8414332996685211269.b4-reply@b4>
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

On Wed, Dec 09, 2026 at 01:08:39PM +0530, Manivannan Sadhasivam wrote:
> On 2026-11-23 13:12 +0100, Niklas Cassel wrote:
> > PCIE_LINK_REQ_RST_NOT_INT is set by smlh_req_rst_not, which according to
> > the RK3568 TRM "is asserted after power-on reset until first link up".
> > The bit is thus already pending when the driver unmasks the interrupt
> > after resetting the controller, both in probe and in .reset_root_port(),
> > so the interrupt fires as soon as it is unmasked, even though the link
> > is up. Since each recovery resets the controller again, this results in
> > an endless loop, as seen on a Quartz64 Model B (RK3566):
> > 
> >   pcieport 0000:00:00.0: Recovering Root Port due to Link Down
> >   pcieport 0000:00:00.0: Root Port has been reset
> >   pcieport 0000:00:00.0: AER: device recovery successful
> >   pcieport 0000:00:00.0: Recovering Root Port due to Link Down
> > 
> > Clear the bit before unmasking the interrupt, and in .reset_root_port()
> > only unmask it once the link is back up, like in probe. Also keep the
> > interrupt masked while .reset_root_port() resets the controller, so the
> > link down caused by the reset itself is not reported.
> > 
> > Fixes: b376b3ff9cb0 ("PCI: dw-rockchip: Implement .reset_root_port() and use for link down")
> > Reported-by: James Le Cuirot <chewi@gentoo.org>
> > Closes: https://lore.kernel.org/linux-pci/08cc96c5171fc969b074371692e6d95d46eba60b.camel@gentoo.org/
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Niklas Cassel <cassel@kernel.org>
> 
> Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

Since this is a recent bug, it would be nice if this patch could be picked
up during this release (7.4).


Kind regards,
Niklas

