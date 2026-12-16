Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0336606A329
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 16:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zzmY8WWc;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=KQI+JPUE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:Date:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WopnT5UUEsxIQV3zyBcgWUVJ3eOuofQ1YLKINyOLtzs=; b=zzmY8WWcURb9fzboonYfkAYPhh
	3MDjsI5NVkzCaUMQfFVlEyi/fTU8Rc22EDOA3oX7aoKcy17dnECU6mcgFBvunbnIWBvSv79szfU4Z
	sPndmaCHwN98ffBxKlHngYeO6pJ0DyJt7dpZ3OhA16ODtVK2bDVbSzslbXVn2fz0LhEFB+3wf4RC2
	cVgcqM0wQgcLeLi3PekBIEqzlUm9kbtLIHlNZmuDyVHlKOfD76Lv4EOXjmkgR1L0oBbwuqNIkoBmh
	cqcwdbm8iNyGEz5UDykpmdAbd10EYFpSp0i5j6NEeBFvFIMs9/W/O6Jf2jFVdSrDuZGgLJLF+C0Qx
	hIyesLnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xds1M-0000000ERtn-4AFD;
	Wed, 16 Dec 2026 16:38:28 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xds1J-0000000ERrl-0Si4
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 16:38:27 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bd999df950so565975e9.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797439103; x=1798043903; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WopnT5UUEsxIQV3zyBcgWUVJ3eOuofQ1YLKINyOLtzs=;
        b=KQI+JPUEFwXfr7cO3zUJ6ZfkWAcRTT2ZUu0nj1ZeKj/XSR7UoXDc137fAFua4J4iPa
         SvLEfgLHp7u50+LR/+553hpl4xguVBS1oGG0Re2cwfLMDRPjO8l4QyK3KqUKg49lw3VZ
         1PrpfJuoDQg0XK++siIgvZXhRUIU4Jjqmua2jA8Or0eUzPRFIHGrMowxi1o220Ig0okT
         mjnZog/MEV/NQIARLJqTbnIQSdT/CvhtuEdLiKbn5E1nN53hWODaoIc6e7eNK0f1h21V
         8WwAE85BnO4d/p5+1Fsgbq+InGESfJk0QtS4kgj688GtXSAjIZaLRFjizBNYjKxj775V
         qLUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439103; x=1798043903;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WopnT5UUEsxIQV3zyBcgWUVJ3eOuofQ1YLKINyOLtzs=;
        b=rHhqVMtBtkjifap00mU/a6789hPRPgOQmxaVwynEf2siHibueNHDU9AhYJilx/ay4e
         U4q/VYo/JqGdNuiZ1AMGrH/AiOLnoEiQ6F6A1SxW4T34kawebFlHKzRWhZjY/dGstITL
         3D71gRtaCGkuUpojrjFliZZrZO4HE3Y3nL+ZqCJ0F4RD/7LaqSF3OevtW+/IL9DLg+Py
         zoKuQ83cBetu7nqb4+Jf5fHVJBTIsmISk/jvYIjlAwojTKUV8DD+Zxy4GvFLnAQYKKel
         J2CJUe7LeKmfssrF2LxbGd/MwCATOQifIM5cqzAkhAR8+tzuIwIP6Meml/ggE77ZdRih
         9StQ==
X-Forwarded-Encrypted: i=1; AL+hErHg538JGfyjV943Q/35aLowJsS8CAYrYZueQhDW5quAH5sfrIe7PtsdcTpJ+BZMklkq1Tj6QJmb1H0qc/LdiEXP@lists.infradead.org
X-Gm-Message-State: AB4q+uH8RyLW5aUb3Z//pIBVWh51BjBBri495UQ0y4NDap95+Y2r15Bx
	vi04tH1Y/N07xeHun43sfMKxLFugZKDreUAYVrIWEqd09HsWELVE5hjxovLHHfED3gY=
X-Gm-Gg: AZFdTZcTXPlmhPX3AbPspB6wI55LcRI0i41K27r0W+7Ia2pls8rt/4WFXw+qsvwaciz
	/AxjXgz5lUfcVjYVcgkef00N2qGJ/U5W2EGlPZflxYJotSAgr6SDmO61MRcFKqqh4CPT5+P6BwF
	Lll6SVgpfWtWP8yRUE4T4R6clmNchrQdCW1skkWoiodIw1pmJiX9GEMpUeXeIzVkz4e3hxwfFHr
	Z7xWI0d6nsQXj/kVTW3mozkLHspCFIl4Yycn2sTz1msMBG8WefHFSHjyEHOWlNmQavP9/A5i1pX
	p8SP8BXCoquVRj3hqJyEwb6K1/vmyLEIJTWlfW4b/spjzpNWyxLHJ2V8KcWu4qj9+6nYBwhLPd2
	mQKD4QQBAlB3UxJNvUlK6bUpQH3J3L1g5pIK7k5e96qipe79rctVKdanP3jqnzppzZElS+OJAL9
	VVqAaONH6y48jN/hUXQ13CT1KRILuePKSfMdxTnARQt17h8HHnTWTjlija/vY0Zd5Uhr+/8eOdW
	9H8dTA681oRworGvWQnvHEot1jDNk7rQMAxv1LMQEA7C7lxLeY+Pq8njejyG+105A4w+1SgKfLE
	nxyyMUGOP8lzigdQI9DKZfyDrDvsvD/w4GE6Wew/pLSuS7pb2A==
X-Received: by 2002:a05:600c:a10d:b0:4bd:9759:e2d with SMTP id 5b1f17b1804b1-4bd9759104emr26525295e9.2.1797439103035;
        Wed, 16 Dec 2026 08:38:23 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd928130efsm53522955e9.0.2026.12.16.08.38.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:38:22 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Wed, 16 Dec 2026 17:42:28 +0100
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
Subject: Re: [PATCH v4 05/28] dmaengine: bcm2835: Support dma flags for
 multi-beat burst
Message-ID: <ayK_dMIvqaPo8fMX@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-6-andrea.porta@suse.com>
 <axCioYSJjW4EAXd8@SMW015318>
 <axqVdCya06yQCp6s@apocalypse>
 <axxwzJPaGfaXOhBM@SMW015318>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axxwzJPaGfaXOhBM@SMW015318>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_083825_322634_296B522E 
X-CRM114-Status: GOOD (  44.84  )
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

On 15:53 Fri 11 Dec     , Frank Li wrote:
> On Thu, Dec 10, 2026 at 01:05:08PM +0100, Andrea della Porta wrote:
> > Hi Frank,
> >
> > On 16:58 Wed 02 Dec     , Frank Li wrote:
> > > On Fri, Nov 27, 2026 at 01:21:55PM +0100, Andrea della Porta wrote:
> > > > From: Dom Cobley <popcornmix@gmail.com>
> > > >
> > > > Use bit 30 of the dreq value to enable multi-beat bursts on a channel.
> > > > This improves DMA performance and is required for HDMI audio.
> > > >
> > > > Signed-off-by: Dom Cobley <popcornmix@gmail.com>
> > > > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > > > ---
> > > >  drivers/dma/bcm2835-dma.c | 12 ++++++++----
> > > >  1 file changed, 8 insertions(+), 4 deletions(-)
> > > >
> > > > diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> > > > index 7bd1fbb2c36d..d65a93be5fa1 100644
> > > > --- a/drivers/dma/bcm2835-dma.c
> > > > +++ b/drivers/dma/bcm2835-dma.c
> > > > @@ -165,6 +165,8 @@ struct bcm2835_desc {
> > > >  			BCM2835_DMA_S_WIDTH : 0)
> > > >  #define WIDE_DEST(x) (((x) & BCM2835_DMA_FLAG_WIDE_DEST) ? \
> > > >  		      BCM2835_DMA_D_WIDTH : 0)
> > > > +#define BURST_LENGTH(x) (((x) & BCM2835_DMA_FLAG_BURST) ? \
> > > > +			 BCM2835_DMA_BURST_LENGTH(3) : 0)
> > >
> > > look like burst length is 2bit, why only use at bit30 to controller it?
> >
> > Actually, the burst length is 4 bits. I agree this is a little ackish (just
> > like all the other flags added to the DREQ cell of the DMA node, as already
> > pointed out by Stefan), and we should change thisi to allow for all the possible
> > burst values.
> > Moreover, this is the right moment to do the changes, before freezing the DT
> > bindings which are ABI: those flags are documented there. Regarding this, it
> > would be great to have a feedback from a maintainer to this:
> > https://lore.kernel.org/all/axa_JW8F6yQPeZHX@apocalypse/ - should we move the
> > flags out of DREQ cell adding a new dma cell? And in case we want to add the
> > new cell, should we maintain the downstream encoding as a (undocumented) fallback?
> 
> New cell look better.

Ack.

> 
> >
> > We should also ponder about the cons, and I'm not only referring to
> > compatibility with downstream, which is a desirable 'feature' from the
> > user perspective. Please see below.
> >
> > >
> > > why not use dma_slave_config to set burst length?
> >
> > We can easily implement the maxburst field passed via dma_slave_config, maybe
> > falling back to the proposed ackish beahaviour (if we decide compatibility
> > is important) in case maxburst is not set by the consumer.
> 
> I perfer use standard dma_slave_config()

Fine. I'll fix all the affected drivers then. For all changes, I'll assume
the kernel can't be used with downstream DT.

Regards,
Andrea

> 
> Frank
> 
> >
> > In that case though, we'll have to fix all the consumer drivers:
> >
> > - bcm2835-i2s.c: it sets maxburst=2 but DREQ threshold to 1, which is a bug
> >   to be fixed.
> > - spi-bcm2835.c: dma_slave_config is allocated on stack and maxburst field
> >   are not initialized, so the DMA controller will set arbitrary value for
> >   the burst, causing all sorts of havoc.
> > - vc4_hdmi.c: it also currently sets maxburst=2, we should adjust that value
> >   based on the SoC: 1 beat on BCM28* and 4 beats on BCM27*, presumably
> >   discriminating based on compatible.
> >
> >
> > I think all the aforementioned issue are quite easy to be fixed, please let
> > me know what your preferences are.
> >
> > Many thanks,
> > Andrea
> >
> > >
> > > Frank
> > >
> > > >
> > > >  /* debug register bits */
> > > >  #define BCM2835_DMA_DEBUG_LAST_NOT_SET_ERR	BIT(0)
> > > > @@ -630,7 +632,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_memcpy(
> > > >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > > >  	struct bcm2835_desc *d;
> > > >  	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC |
> > > > -		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > > > +		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> > > > +		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
> > > >  	u32 extra = BCM2835_DMA_INT_EN;
> > > >  	size_t max_len = bcm2835_dma_max_frame_length(c);
> > > >  	size_t frames;
> > > > @@ -661,8 +664,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_slave_sg(
> > > >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > > >  	struct bcm2835_desc *d;
> > > >  	dma_addr_t src = 0, dst = 0;
> > > > -	u32 info = WAIT_RESP(c->dreq) |
> > > > -		   WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > > > +	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> > > > +		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
> > > >  	u32 extra = BCM2835_DMA_INT_EN;
> > > >  	size_t frames;
> > > >
> > > > @@ -714,7 +717,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_cyclic(
> > > >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > > >  	struct bcm2835_desc *d;
> > > >  	dma_addr_t src, dst;
> > > > -	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > > > +	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> > > > +		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
> > > >  	u32 extra = 0;
> > > >  	size_t max_len = bcm2835_dma_max_frame_length(c);
> > > >  	size_t frames;
> > > > --
> > > > 2.51.0
> > > >

