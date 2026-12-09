Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBD4606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NOehe17V;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HbgHsbcC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:Date:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cdO6Szv4lpGIm2LRm55kw9msi/XewasX//JUAXaZrBg=; b=NOehe17VFHc7iUTg8jUTbUtGMQ
	Les7tGiyBTorMlkKDScCCGhM6i3YkPmbSFisl55OiSBaM5eF4E89dEhhMLJkXw1fxBjMcM1NWrjV4
	g6awaH4rel9pzdBC5nnV5gaOXMY5WdP8EGAJ+hHIcPD6lkXh64qCzqscAP7oNXK3T/1BJ/rc/q/1y
	oP3McIxqEnB7Y8SahSjr71WNx3SdAznD3JXO38SD9yO0wOUmf0EevaUhptinuIVlchxYo+3qmaPoa
	q2jMVeSJ0iTIxttdQy6URHUQYfs9lDCb0IEEcg1pJ8LskMVXUb85Jej3AdnaNyphqd8DSZynwciOq
	rb3jjySA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbItz-0000000CKhP-12LR;
	Wed, 09 Dec 2026 14:44:15 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbItx-0000000CKgW-1j5x
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:44:14 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4c84abcb549so876397f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 06:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796827450; x=1797432250; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cdO6Szv4lpGIm2LRm55kw9msi/XewasX//JUAXaZrBg=;
        b=HbgHsbcCaFmvEnTZvSQ34jcHJNzlO8IbiwMebKbHkObgxPq0I07JroROwlsFf6YGJV
         //kpxQYCRN1+OjmCpp7dxbki9Vey7EqKi3cZZ8KSA9hl1LjUI2+YJaZBDqPLtpKtAqiQ
         ik825QxtfoxWTxsbBbxVBRySNxJ6ugPyT4P/T2I/G+yHqaEWNCloFTPeKVAQsPQBV0IO
         HscY/NN08oY4k2hu0QhOYy/VXG2hwGd4+VREmIvDpe0ajK5RiodL+G9RcFeZOudIeWRf
         eOz3/gyerwgK8f6HwYF289ONriZyL2qgzLOxHZxomjEEmGSO4gUbb+sl1/E1DsGivNix
         070w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827450; x=1797432250;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cdO6Szv4lpGIm2LRm55kw9msi/XewasX//JUAXaZrBg=;
        b=yHEH64JJNvm5JaELOSh/VUqefH1aBUHrhOM9d5rA9P51315g1xfjPm08mPBI10Yj5a
         ji6Gdg4NcQBgs2suiq7R2tVeGBIibDvFT6nC5Nvvd4waElY34hDUcE0X9QcSdmTRvULS
         qhdWBzo+xceQ+SKpe/W/gwbGLSli+fWHSTnfSEl+95XyU6bDBL7FaErRM/opTEmQFj6y
         xUb0ygh8uy/oYYD5tQnZ7UUU3LnaPhICfkzg62dO3SCsDugYgsw7omOpjX8YTcVPpUvo
         xmjdVYjqUDSnztFN1EAmlF4hycDmPvU3i12WRT39QgfQmfhayNrWC3wYgSYGptiOvwMN
         5K2Q==
X-Forwarded-Encrypted: i=1; AL+hErHqGtQW4nqH9opRbH8SSg68nvywnmUkjoFYUxkMxUFPaqysPfFcElS+WRO6c5Z2idWwQwlnUZNsRhe0TsA1epOd@lists.infradead.org
X-Gm-Message-State: AB4q+uF4bMBhUxGrRNHERpWDySKCqx70WXvf13hJqDTF23hQ1PXtpphq
	PICUw5u72RK3bEXDMZwOoeGEvikzi4IFy+ML02NOKjCT3Z7UAXrvtBILgX7nPk3kQXw=
X-Gm-Gg: AZFdTZfdd2MucP1RWgqX03ptXlL7hT8l2KV7ytC+fBF9HPJFRinVIxdKLWvJPZy3d8G
	7kSCMBmFD2bhWlOD6MhUbRoPNhVjga6QHMyJDNIRK6FPc/18F5+VHYNKASnBTBPMiedfHB530ys
	ceFmb6Do6xeQEfFDNQU2y3aaWs46TL8v8xgc8ikwb2DnJwgZD67ZJm7nypakOdgmi4iy9COK1aq
	lgiQjZsfBITjYJGNQTkz8abS2AuNoLfJRVGB8rq1WGN+1ZhxtuUWXZwH/Bq/MVBSAR3qeRGly76
	8xeigXxlRQSoIuogck3y1kS50ZP7VvFlk2ly2qDp9t7bdBNvIKA+teIlhzqPKJaWnfCkVaItqJd
	51COtWAMUEkEAdv4i9spjJn37a31zz1BoRFUgkO8vTY4TLHkjZ8GGLBV2bOKZaRdepeBqnTl5Tn
	crqDogrez/skp/gpRbBh3gHlWPY63XJImdgRdCc0zZsA2RsSKJVzML/wm67Rdd1lblSidjkEFR/
	m07Oy+OcizHfvplkemqXobkSC1dgFgEX7MbRSavCHufFiHpTFJtT1MqROtOVUFLtETYbaQUoTbq
	Th8X9nWbDNapWQM4QGRJ10/HmFw=
X-Received: by 2002:a5d:5f51:0:b0:4d6:2a4e:17a0 with SMTP id ffacd0b85a97d-4e04c2ffecemr5742694f8f.40.1796827450041;
        Wed, 09 Dec 2026 06:44:10 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad703sm6575825f8f.47.2026.12.09.06.44.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:44:09 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Wed, 9 Dec 2026 15:48:12 +0100
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Frank Li <Frank.li@oss.nxp.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, dmaengine@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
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
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 04/28] dmaengine: bcm2835: Add NO_WAIT_RESP,
 DMA_WIDE_SOURCE and DMA_WIDE_DEST flag
Message-ID: <axlqLPbuTvcK6c_t@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-5-andrea.porta@suse.com>
 <axChhqXuweWTVyNN@SMW015318>
 <axliy_W_3n4D_MB-@apocalypse>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axliy_W_3n4D_MB-@apocalypse>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_064413_515318_E4D35764 
X-CRM114-Status: GOOD (  35.23  )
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

Hi again,

On 15:16 Wed 09 Dec     , Andrea della Porta wrote:
> Hi Frank,
> 
> On 16:53 Wed 02 Dec     , Frank Li wrote:
> > On Fri, Nov 27, 2026 at 01:21:54PM +0100, Andrea della Porta wrote:
> > > From: Phil Elwell <phil@raspberrypi.com>
> > >
> > > Use bit 27 of the dreq value (the DREQ cell of the DT DMA specifier) to
> > > request that the WAIT_RESP bit is not set.
> > >
> > > Use bits 24 and 25 of the dreq value to request that wide source reads
> > > or wide dest writes are required.
> > >
> > > These bits are only interpreted by the driver, which translates them
> > > into the corresponding bits of the TI register (or of the info field of
> > > the control blocks): they are never written to the hardware as they
> > > are.
> > >
> > > Signed-off-by: Dom Cobley <popcornmix@gmail.com>
> > > Signed-off-by: Phil Elwell <phil@raspberrypi.com>
> > > Co-developed-by: Andrea della Porta <andrea.porta@suse.com>
> > > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > > ---
> > >  drivers/dma/bcm2835-dma.c | 22 ++++++++++++++++++----
> > >  1 file changed, 18 insertions(+), 4 deletions(-)
> > >
> > > diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> > > index 5a9854a3c08e..7bd1fbb2c36d 100644
> > > --- a/drivers/dma/bcm2835-dma.c
> > > +++ b/drivers/dma/bcm2835-dma.c
> > > @@ -154,6 +154,18 @@ struct bcm2835_desc {
> > >  				      BCM2835_DMA_FLAG_WAIT_FOR_WRITES | \
> > >  				      BCM2835_DMA_FLAG_DIS_DEBUG))
> > >
> > > +/*
> > > + * Flags of the DMA specifier to be translated into TI register bits. They
> > > + * are never written to the TI register as they are, as they occupy bits
> > > + * which are either reserved or have a different meaning there.
> > > + */
> > > +#define WAIT_RESP(x) (((x) & BCM2835_DMA_FLAG_NO_WAIT_RESP) ? \
> > > +		      0 : BCM2835_DMA_WAIT_RESP)
> > > +#define WIDE_SOURCE(x) (((x) & BCM2835_DMA_FLAG_WIDE_SOURCE) ? \
> > > +			BCM2835_DMA_S_WIDTH : 0)
> > > +#define WIDE_DEST(x) (((x) & BCM2835_DMA_FLAG_WIDE_DEST) ? \
> > > +		      BCM2835_DMA_D_WIDTH : 0)
> > > +
> > >  /* debug register bits */
> > >  #define BCM2835_DMA_DEBUG_LAST_NOT_SET_ERR	BIT(0)
> > >  #define BCM2835_DMA_DEBUG_FIFO_ERR		BIT(1)
> > > @@ -617,8 +629,9 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_memcpy(
> > >  {
> > >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > >  	struct bcm2835_desc *d;
> > > -	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC;
> > > -	u32 extra = BCM2835_DMA_INT_EN | BCM2835_DMA_WAIT_RESP;
> > > +	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC |
> > > +		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > > +	u32 extra = BCM2835_DMA_INT_EN;
> > 
> > why remove BCM2835_DMA_WAIT_RESP?  or previous is wrong for extra?
> 
> You're right, there's no point in moving WAIT_RESP in info. Even though
> it should only result in a performance issue (waiting for the response
> on all frames instead of only on the last one), there's no point in doing
> that.

... or so I thought. Checking downstream though, I've found that
there is one specific commit that fixes exactly this (moving the WAIT_RESP
flag from extra to info), for no spcified reason.
I guess that not waiting for the response from every frame on a multi
frames mem2mem transaction could led to instability (or maybe saturation)
on the bus. After all, waiting for the response is already done in slave_sg
and cyclica as well.

This fix is needed though, maybe it's better to split this patch into a
separate one dealing with only this bug.

Thanks,
Andrea

> 
> I'll add WAIT_RESP on extra flag.
> 
> Many thanks,
> Andrea
> 
> > 
> > Frank
> > 
> > >  	size_t max_len = bcm2835_dma_max_frame_length(c);
> > >  	size_t frames;
> > >
> > > @@ -648,7 +661,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_slave_sg(
> > >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > >  	struct bcm2835_desc *d;
> > >  	dma_addr_t src = 0, dst = 0;
> > > -	u32 info = BCM2835_DMA_WAIT_RESP;
> > > +	u32 info = WAIT_RESP(c->dreq) |
> > > +		   WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > >  	u32 extra = BCM2835_DMA_INT_EN;
> > >  	size_t frames;
> > >
> > > @@ -700,7 +714,7 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_cyclic(
> > >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > >  	struct bcm2835_desc *d;
> > >  	dma_addr_t src, dst;
> > > -	u32 info = BCM2835_DMA_WAIT_RESP;
> > > +	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > >  	u32 extra = 0;
> > >  	size_t max_len = bcm2835_dma_max_frame_length(c);
> > >  	size_t frames;
> > > --
> > > 2.51.0
> > >

