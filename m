Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1092606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 17:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=clDkmbx8;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=aJb/QyFB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:Date:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HKO5fArd3KDf9p28kKBl+THaSpDK1psZzw4Df5kb0ec=; b=clDkmbx8LuK1ls1N/EPkSuDAxE
	70/VdOUhpHkES8c9Tzse1AfWDi9rUIuX8Bk+ODCjZoAhTcu7v1EMd9DfzN9GqI8wbPAnzkSVJK4ym
	zf/c1nKfLW3rS9VIDrQRUqKPKoCBIP0IydUPP0ujtjme848fo7O+5o3NWQVsY/1ZSJQpjITe3Csfu
	5Q/sdmgFAZQW6hSsUyt8q9Hfjfw7CJ6BJpswQ7XQpdlrCAMofHoy9GRFrY6ZLzhuK060vbhnSjSS8
	K2dAAFmhFL+KV4xMZwAF69Mjlu7YpIYIithxIJUnOlRdXDvZ4B3fZggso8QqNkjydrc3lrzHvC6G2
	FH/6VtVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhe8-0000000G5gs-09dE;
	Thu, 10 Dec 2026 17:09:32 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhe5-0000000G5gA-1fCt
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 17:09:30 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so500845e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 09:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796922567; x=1797527367; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HKO5fArd3KDf9p28kKBl+THaSpDK1psZzw4Df5kb0ec=;
        b=aJb/QyFBWTpBpz/Mz7y+Bh/jiQow7C4dFlpISEbpL+Tfr0tc/pgERdOHaDWiONgd0p
         7ty+nLvqtk4vpZWfZ1TwC3v2NQt5Ezwz0zWVsOGQlkp7O4v+o3XM631Ow06bPVZ7vjmK
         xyzv0E1xLtuacTL/us4hlI8CNpmbxjsUqgTHItKxFwcwOhsq0thPTYe94Jy6/JjXmmSv
         13qLF7Rl5De7rfGT2ujVjNtsy2zrUcu5Hn0RYFUsFQffuBGHeHE6047uQBv2eLNe8jYo
         MU1bZybIq3DIT67W7KvSdfLO5KCwqHDBTbtMu6AT5bJFAM4Op4UFN51yXookWrhPkWKV
         ZRqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922567; x=1797527367;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HKO5fArd3KDf9p28kKBl+THaSpDK1psZzw4Df5kb0ec=;
        b=WoJpxGilSQ5/c8n1fx30dpg+ZrxWv+puiAN2u6HIy1uICQ+a8DWZl/Pp9sipSb3LyI
         52+qaSJQfbmhtrOgowsIQhfPYtDAnQrrp/Zc509nTedVuP3L01Jk73QzZpc7BTm4R914
         Gv0yCZxx8tl4rEUh5iHFnjBIUCgNGJNZMfugn+8pjmzW/DuTjS8LxunRy0ZspaoMNZ/E
         H70f8Vr+WotouvnNCma4RKmT/JAcXHHy0jUJodNjrbZJd7wXgCT8hrlO3OzE0j1TvaGY
         boefV2I54LhiJY7wObQ3bM7y2SlSccWPJ2HMQVlgGnxA8UpEUe8YJUr98p2AVoZviI2v
         ZT6w==
X-Forwarded-Encrypted: i=1; AL+hErEZOHE4w+BtkEfXPX5hpA+2/Ily44whv4edNRgGloFbVIP/45kbQX0Ec/Rrn25PeIkDkWvffnnDKiXWhw6gd3V/@lists.infradead.org
X-Gm-Message-State: APuU4Z+20216/S3g8F5tO5y0Qwq16R+YX9XUQ36wo4SWUytUm6rQrdFL
	+8tS3EYXG9Qo8CjTXcvZB2etWSSM/mIpS7kuTjRkMSjrL5FDKlupzsWWgP0HqVVPQzo=
X-Gm-Gg: AZFdTZcTtbyd0yjYsaCApQMW2F+mQVncctpvMl/Pq4WxscmaHuAGx+WON/nxlcizZ1W
	yGHPYEKB1GAMfMce+A89vwUXV+hO8LyDHDd/3trxHszHjCIkPicSu4h4GLXotev86lK+E14JsbN
	EYjkltKwX6E45mzc0d1IKRj24/r9F4OZBpRoyOgGovCCG2JMZx7QlSC9EnK1La/pPoJCBN/zgXl
	Shfgl68KRKLcqKzgORHIix6PFIxGr7JNgfvFeQxBbMVMfQWm41g3/c+Mr6wk67IFDCY2UvdZnjx
	AFXJg8QeQy+aNIm3JN2ko2atMwWyIMHhd0bwc483sReuOoC8nifUKdcV6hi812vAweUyT3OWiU8
	44HY1TCPSaUbplZPM/0QzVzPh9IMhFng6Y2b3doS+EMlUk7HLz8gCMa6ncNPrKQxl+WKDnINn/c
	nf/M4vSOOPtm3EIqpeB9pWJnwza8MagpkTp0N5RJUq915G0rdqIAJI5Rnja8CdqKU7fv2GE7Fbg
	bWl4BfNpMHvNbeTSncc17fgcRcqU4LCqa9ng3QIxJ3RlOtKeHPY1QHpT9szR8qXBcUlEcZoZl/H
	UgC4tXG4V+Qou0MjhRd8Kd70r7aj
X-Received: by 2002:a05:600c:698c:b0:4bb:ef0d:80ea with SMTP id 5b1f17b1804b1-4bc0ed14adcmr118078085e9.8.1796922567348;
        Thu, 10 Dec 2026 09:09:27 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2704c668sm4281445e9.4.2026.12.10.09.09.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:09:26 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 18:13:29 +0100
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Andrea della Porta <andrea.porta@suse.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	Stefan Wahren <wahrenst@gmx.net>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
Subject: Re: [PATCH v4 15/28] spi: bcm2835: Pass the CPU physical address of
 the FIFO to the DMA engine
Message-ID: <axrduQnUtOfH5HYd@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-16-andrea.porta@suse.com>
 <axDnQnO-R2jQOxB6@SMW015318>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axDnQnO-R2jQOxB6@SMW015318>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_090929_468125_16D056FA 
X-CRM114-Status: GOOD (  32.99  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Frank,

On 21:51 Wed 02 Dec     , Frank Li wrote:
> On Fri, Nov 27, 2026 at 01:22:05PM +0100, Andrea della Porta wrote:
> > The addresses in struct dma_slave_config are CPU physical addresses, and
> > the DMA controller driver is responsible for translating them into its
> > own view of the bus. The driver instead reads the untranslated address
> > out of its reg property, which only happens to be what the BCM2835 DMA
> > controller expects because the DMA engine driver used the address
> > verbatim.
> >
> > Now that the DMA engine driver translates slave addresses itself, use the
> > CPU physical address of the register resource, which also gets rid of
> > the open coded parsing of the DT node.
> >
> > Also zero-initialize the slave configuration: the TX channel only sets
> > the destination address, while the DMA engine driver now maps every
> > address that is provided.
> >
> > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > ---
> 
> This is correct direction. Does it break bisect? SPI function before this
> commit?

Bisectability is preserved, patch 14 implements bcm2835_dma_legacy_bus_addr()
which will pass the bus address described in the DT as it is, making the old
SPI driver work.

Regards,
Andrea

> 
> Frank
> 
> >  drivers/spi/spi-bcm2835.c | 27 ++++++++-------------------
> >  1 file changed, 8 insertions(+), 19 deletions(-)
> >
> > diff --git a/drivers/spi/spi-bcm2835.c b/drivers/spi/spi-bcm2835.c
> > index cc5748973281..c40157e4516a 100644
> > --- a/drivers/spi/spi-bcm2835.c
> > +++ b/drivers/spi/spi-bcm2835.c
> > @@ -24,7 +24,6 @@
> >  #include <linux/kernel.h>
> >  #include <linux/module.h>
> >  #include <linux/of.h>
> > -#include <linux/of_address.h>
> >  #include <linux/platform_device.h>
> >  #include <linux/gpio/consumer.h>
> >  #include <linux/gpio/machine.h> /* FIXME: using GPIO lookup tables */
> > @@ -888,23 +887,12 @@ static void bcm2835_dma_release(struct spi_controller *ctlr,
> >  }
> >
> >  static int bcm2835_dma_init(struct spi_controller *ctlr, struct device *dev,
> > -			    struct bcm2835_spi *bs)
> > +			    struct bcm2835_spi *bs, phys_addr_t phys_base)
> >  {
> > -	struct dma_slave_config slave_config;
> > +	struct dma_slave_config slave_config = {};
> >  	struct device *tx_dma_dev;
> > -	const __be32 *addr;
> > -	dma_addr_t dma_reg_base;
> >  	int ret;
> >
> > -	/* base address in dma-space */
> > -	addr = of_get_address(ctlr->dev.of_node, 0, NULL, NULL);
> > -	if (!addr) {
> > -		dev_err(dev, "could not get DMA-register address - not using dma mode\n");
> > -		/* Fall back to interrupt mode */
> > -		return 0;
> > -	}
> > -	dma_reg_base = be32_to_cpup(addr);
> > -
> >  	/* get tx/rx dma */
> >  	ctlr->dma_tx = dma_request_chan(dev, "tx");
> >  	if (IS_ERR(ctlr->dma_tx)) {
> > @@ -926,7 +914,7 @@ static int bcm2835_dma_init(struct spi_controller *ctlr, struct device *dev,
> >  	 * or, in case of an RX-only transfer, cyclically copies from the zero
> >  	 * page to the FIFO using a preallocated, reusable descriptor.
> >  	 */
> > -	slave_config.dst_addr = (u32)(dma_reg_base + BCM2835_SPI_FIFO);
> > +	slave_config.dst_addr = phys_base + BCM2835_SPI_FIFO;
> >  	slave_config.dst_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
> >
> >  	ret = dmaengine_slave_config(ctlr->dma_tx, &slave_config);
> > @@ -967,9 +955,9 @@ static int bcm2835_dma_init(struct spi_controller *ctlr, struct device *dev,
> >  	 * RX FIFO or, in case of a TX-only transfer, cyclically writes a
> >  	 * precalculated value to the CS register to clear the RX FIFO.
> >  	 */
> > -	slave_config.src_addr = (u32)(dma_reg_base + BCM2835_SPI_FIFO);
> > +	slave_config.src_addr = phys_base + BCM2835_SPI_FIFO;
> >  	slave_config.src_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
> > -	slave_config.dst_addr = (u32)(dma_reg_base + BCM2835_SPI_CS);
> > +	slave_config.dst_addr = phys_base + BCM2835_SPI_CS;
> >  	slave_config.dst_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
> >
> >  	ret = dmaengine_slave_config(ctlr->dma_rx, &slave_config);
> > @@ -1355,6 +1343,7 @@ static int bcm2835_spi_probe(struct platform_device *pdev)
> >  {
> >  	struct spi_controller *ctlr;
> >  	struct bcm2835_spi *bs;
> > +	struct resource *res;
> >  	int err;
> >
> >  	ctlr = devm_spi_alloc_host(&pdev->dev, sizeof(*bs));
> > @@ -1377,7 +1366,7 @@ static int bcm2835_spi_probe(struct platform_device *pdev)
> >  	bs = spi_controller_get_devdata(ctlr);
> >  	bs->ctlr = ctlr;
> >
> > -	bs->regs = devm_platform_ioremap_resource(pdev, 0);
> > +	bs->regs = devm_platform_get_and_ioremap_resource(pdev, 0, &res);
> >  	if (IS_ERR(bs->regs))
> >  		return PTR_ERR(bs->regs);
> >
> > @@ -1394,7 +1383,7 @@ static int bcm2835_spi_probe(struct platform_device *pdev)
> >
> >  	bs->clk_hz = clk_get_rate(bs->clk);
> >
> > -	err = bcm2835_dma_init(ctlr, &pdev->dev, bs);
> > +	err = bcm2835_dma_init(ctlr, &pdev->dev, bs, res->start);
> >  	if (err)
> >  		return err;
> >
> > --
> > 2.51.0
> >

