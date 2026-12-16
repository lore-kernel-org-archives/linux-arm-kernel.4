Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12DF606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 16:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zAQdf2/Y;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=KuvmsFeN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:Date:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cGf1eD1lODSpbSgJEEY6nx/13Rql3tG3fQl4lvgy3kA=; b=zAQdf2/YvzWBSpN8HZatK3Rcmd
	zQLLfbrzsa65YOsM5P07xVkM6fPdijbn+ngexu1w6S+AYHgFJ/q82PnePX7Q/bQ5nWl4+m23ndTDx
	gOnwqunoKC5DTUyWzpGnPdr0Vci4DLay0ifGkwm5pZ5wQzbVvmIw5bXEst+l+hYnipnCLV6MfcyZR
	zWZwghneLXHdLpTQWZYGhZwbW0P7mpb/iTd10oNMFBheHsWyIfKTjNJEGGfAzOgy7A52WFjOPBuWH
	283C01ijzhoC0otLeL80PP5ZoibEWVW8CXLhKPemSFixzbD5GPGKW+aPZzHMx7k8bZBb2FzgHySmI
	yuysJqsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdruA-0000000EOwk-2UtE;
	Wed, 16 Dec 2026 16:31:02 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdru8-0000000EOvk-0k39
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 16:31:01 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1602056f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797438658; x=1798043458; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cGf1eD1lODSpbSgJEEY6nx/13Rql3tG3fQl4lvgy3kA=;
        b=KuvmsFeNggbN+SdgSP5/qlqv1OuD3vtj3T1blI1MEdjjLOplwP7RsuYSj5h6UXUruO
         0M2Epsx0Hww6wFfF31hdx086SJvFLEd2uQdEnD0pnYFwTgTuqJtS+nKIEovw/C4U0MYV
         FJJs/J394EpVJt0T+HGMt/dtJdg/xLz9YsA+eDmEgEd16+hejndh5MvmugWDTKgyMOwG
         g3BV4hiV31ttam6ixJLHx6xmOCZt/6G5Fi4rMmFMv6KB31Fbu/E6ViXnsrXI3raQ2Ucx
         IUx7po8JdZ+UP6V76BZt1L5om7ux9D2gk1yCZKpM4VfxPS860cKjNcldEE3GZH4EG7za
         3X8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438658; x=1798043458;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cGf1eD1lODSpbSgJEEY6nx/13Rql3tG3fQl4lvgy3kA=;
        b=ZjOXpGn9XK7iYpsNBoydahCXl+T8kISsBuc8cPObZT6B1To7xxxvg8rqlffnf5G0k6
         S7Nsu0VgkNCgxqvV9E96LLHgCyzSoN9nvtvTym8Km1mB9jTIaZXoW1dSe44eUiZ30Tth
         FyGozEwiM9FflHee9DSh2ECehBrrFJ/Z7CCuXI02nE2Uyse1Ri7tOIoWqTvx9xL9W39K
         eSZB7wAsazDqeWSrqJgBskQqjKIU1WkFvHBVCz7Vl1fPpyDClNyn0QivbGJX6dZE7Lhi
         Dy6Ymz1d7gJ0sRR0ci1VvNhGpwZGbuyWzOnpsCTIIc3ZJAb7bN90crqEkjAVRpIsZdIx
         AmxQ==
X-Forwarded-Encrypted: i=1; AL+hErGhXJqLD98ueAQSpPBZQn/89/0PODGeOTtP9GPnvPCZYtZD6DQaxgeq2/jh2IHDNf5lOWVdUM68tei2V38c7TDz@lists.infradead.org
X-Gm-Message-State: AB4q+uFU9Po2fhujBMWlrx6J8ezXdCYecZJzwncxdaNhwpPn1BJdnCsQ
	tj23LdpTyh3IBBhqDZD5ljQ/x8Gz2+CmbUco2HJKn5oqCJZsTuEzNusyKXc1gubfWNo=
X-Gm-Gg: AZFdTZd206tS0UI2uJZpnxxLf1NWB5coSKw6aHrx6PSwCUc6D0EfGnop1/j7zMcKBZk
	Vi55rSFXD370Is3d+SDTXwxdAhf4IE59OjOm6y4f5iXCp2+hY2g/aBJ0iYXyE0Un4FjhjriVWQJ
	/bW4rpK18uScdXw+5s8L9GkvHyg+kmXuFZ0Ojct3Ot1pBSz9iCl1sSPAdwOPdcEvnr/Bovsvz3g
	euCxT5i+aO+qb6oF/HZz188EcncbTffsY5DpIVdahd2fedMwnvPfCjB1wPzdwCxiRy6CFQMtnlh
	Fv/6Fiyvk8si5dGfXqRGvI1uugkT0RPrccGYvQU6wDvE96jF5k2SveNZZjQdmYQ8Fs4oz8O+29m
	lX4+CYuK3xPrywX9SXS37OmY084RTQm0NQP+JzBjVNUMMw+ky4CA6k1+KMLAIJuE4EHEkHrLmPA
	K+nsXpKMsR21nMzHDldXcRgTqqh50oUiKu4E4U7lPh9Krxq8zuoPbKXTeommLEU92+6VGsKfehl
	fz9AxUtXwzZ+os3VyNvYBnTulf4enadfHbGZikSTMxlrinSa/xyNMzv+ffbApHJivdtKwmN32b7
	vORot9Uj+w8u96tKZm8DsMAKrMiTewP0XIwiInwlgE5QFNee0A==
X-Received: by 2002:a05:6000:4211:b0:492:3176:3d6f with SMTP id ffacd0b85a97d-4ea5de0967dmr6275122f8f.47.1797438658208;
        Wed, 16 Dec 2026 08:30:58 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm8009802f8f.29.2026.12.16.08.30.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:30:57 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Wed, 16 Dec 2026 17:35:03 +0100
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
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 04/28] dmaengine: bcm2835: Add NO_WAIT_RESP,
 DMA_WIDE_SOURCE and DMA_WIDE_DEST flag
Message-ID: <ayK9t9H5s7O3nAnu@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-5-andrea.porta@suse.com>
 <axChhqXuweWTVyNN@SMW015318>
 <axliy_W_3n4D_MB-@apocalypse>
 <axlqLPbuTvcK6c_t@apocalypse>
 <axxxP6H1wmOuK6mN@SMW015318>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axxxP6H1wmOuK6mN@SMW015318>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_083100_241136_AA58997A 
X-CRM114-Status: GOOD (  39.69  )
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Frank,

On 15:55 Fri 11 Dec     , Frank Li wrote:
> On Wed, Dec 09, 2026 at 03:48:12PM +0100, Andrea della Porta wrote:
> > Hi again,
> >
> > On 15:16 Wed 09 Dec     , Andrea della Porta wrote:
> > > Hi Frank,
> > >
> > > On 16:53 Wed 02 Dec     , Frank Li wrote:
> > > > On Fri, Nov 27, 2026 at 01:21:54PM +0100, Andrea della Porta wrote:
> > > > > From: Phil Elwell <phil@raspberrypi.com>
> > > > >
> > > > > Use bit 27 of the dreq value (the DREQ cell of the DT DMA specifier) to
> > > > > request that the WAIT_RESP bit is not set.
> > > > >
> > > > > Use bits 24 and 25 of the dreq value to request that wide source reads
> > > > > or wide dest writes are required.
> > > > >
> > > > > These bits are only interpreted by the driver, which translates them
> > > > > into the corresponding bits of the TI register (or of the info field of
> > > > > the control blocks): they are never written to the hardware as they
> > > > > are.
> > > > >
> > > > > Signed-off-by: Dom Cobley <popcornmix@gmail.com>
> > > > > Signed-off-by: Phil Elwell <phil@raspberrypi.com>
> > > > > Co-developed-by: Andrea della Porta <andrea.porta@suse.com>
> > > > > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > > > > ---
> > > > >  drivers/dma/bcm2835-dma.c | 22 ++++++++++++++++++----
> > > > >  1 file changed, 18 insertions(+), 4 deletions(-)
> > > > >
> > > > > diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> > > > > index 5a9854a3c08e..7bd1fbb2c36d 100644
> > > > > --- a/drivers/dma/bcm2835-dma.c
> > > > > +++ b/drivers/dma/bcm2835-dma.c
> > > > > @@ -154,6 +154,18 @@ struct bcm2835_desc {
> > > > >  				      BCM2835_DMA_FLAG_WAIT_FOR_WRITES | \
> > > > >  				      BCM2835_DMA_FLAG_DIS_DEBUG))
> > > > >
> > > > > +/*
> > > > > + * Flags of the DMA specifier to be translated into TI register bits. They
> > > > > + * are never written to the TI register as they are, as they occupy bits
> > > > > + * which are either reserved or have a different meaning there.
> > > > > + */
> > > > > +#define WAIT_RESP(x) (((x) & BCM2835_DMA_FLAG_NO_WAIT_RESP) ? \
> > > > > +		      0 : BCM2835_DMA_WAIT_RESP)
> > > > > +#define WIDE_SOURCE(x) (((x) & BCM2835_DMA_FLAG_WIDE_SOURCE) ? \
> > > > > +			BCM2835_DMA_S_WIDTH : 0)
> > > > > +#define WIDE_DEST(x) (((x) & BCM2835_DMA_FLAG_WIDE_DEST) ? \
> > > > > +		      BCM2835_DMA_D_WIDTH : 0)
> > > > > +
> > > > >  /* debug register bits */
> > > > >  #define BCM2835_DMA_DEBUG_LAST_NOT_SET_ERR	BIT(0)
> > > > >  #define BCM2835_DMA_DEBUG_FIFO_ERR		BIT(1)
> > > > > @@ -617,8 +629,9 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_memcpy(
> > > > >  {
> > > > >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > > > >  	struct bcm2835_desc *d;
> > > > > -	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC;
> > > > > -	u32 extra = BCM2835_DMA_INT_EN | BCM2835_DMA_WAIT_RESP;
> > > > > +	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC |
> > > > > +		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > > > > +	u32 extra = BCM2835_DMA_INT_EN;
> > > >
> > > > why remove BCM2835_DMA_WAIT_RESP?  or previous is wrong for extra?
> > >
> > > You're right, there's no point in moving WAIT_RESP in info. Even though
> > > it should only result in a performance issue (waiting for the response
> > > on all frames instead of only on the last one), there's no point in doing
> > > that.
> >
> > ... or so I thought. Checking downstream though, I've found that
> > there is one specific commit that fixes exactly this (moving the WAIT_RESP
> > flag from extra to info), for no spcified reason.
> > I guess that not waiting for the response from every frame on a multi
> > frames mem2mem transaction could led to instability (or maybe saturation)
> > on the bus. After all, waiting for the response is already done in slave_sg
> > and cyclica as well.
> >
> > This fix is needed though, maybe it's better to split this patch into a
> > separate one dealing with only this bug.
> 
> Yes, don't mix change, otherwise we don't know the reason why need such
> change.

Ack, I'll split into two patches in the next release, thanks!

Andrea

> 
> Frank

