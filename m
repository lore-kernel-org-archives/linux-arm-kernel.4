Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD3C8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JmEqBawZ;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=G949kSfF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:Date:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mQ3agzZ9iWs9jiijywwcQ7PjnsUrlGgnBCJciUlaZLA=; b=JmEqBawZwrtDIxohGP60Gb7lx5
	02/Ff5/VqeD9KklvrKdbqLudT7a9+IwYg+akDvK8M/FHodtDA98L80SW1zcOcniRQb4qra2AyQ0TQ
	rdVQITfqBziW55oLNfckxMTtbhqsiXGKKaPI3rMaMUUjz0WviDi7pFtRSwa8wkDlKIaZ1bVOaQZ/Y
	jCcY9c5S0UC9kn9o3Kwri6G/oJ59vCV8LRWdpE5m73hw5kVM+zd0LCMQ6ds8HkLscQOErEp9DJIOo
	ooUREmaBmAqUlUmx1ElZ9vxJWTpxLg0gt47/yyUwB2JQu+/Rvysy5oa+ZGVsAIuG7Pz39cRI1SDnO
	6GxTts4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcpj-0000000EuGC-1HZ9;
	Thu, 10 Dec 2026 12:01:11 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcpg-0000000EuFO-0Y1b
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:01:10 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1235897f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796904066; x=1797508866; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mQ3agzZ9iWs9jiijywwcQ7PjnsUrlGgnBCJciUlaZLA=;
        b=G949kSfFEpEPUH+Z6/2zR3LDwSYAIVvpbca0ES6m+g0QqUyv2S6kxJvSK7oX8j1iP4
         NjIlR8Au5Lqs66cU/VIh69HGvJNGBWexpeuPIjXpd2vtcd3D9klfYe/gVNtbVg0yPKsq
         obY7K8KrUZPqHhWphdlIBm6PT5KLagxEYSZuivCTfcpworsAxD64Hevw1W/cIL4pdUYb
         dbPZbEp2JoXEePGW5Tc2XnghYxrFjfC1OXczGNqaO5c7FvOJWb8lqLIunqF4TQ6surQc
         CH84f17SoahZhbiSJnN73xp7H5oT/bA+dYYMWWTCPKlLK+ZR58H48SnRmAmL9cs66nR2
         Wniw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904066; x=1797508866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mQ3agzZ9iWs9jiijywwcQ7PjnsUrlGgnBCJciUlaZLA=;
        b=f8EcgXmgcZOOnnnnt1UcSqn3VcSNxedsACTCpsefltkbrG38PDjgo0GwKf4GvLCmNE
         4+e9OBrT4tvI28iS+xd1fk7MtbE/aOEQ5JvyYVTQd/VepQ6d9kU5PbpdHA5J4q9JjA1a
         u+vtWZdNd66M5RVVL2qfuEAHzuUpLsyhwof2bLoOKZhpcRgyTSdXkGviO/IzvdGHZmmp
         wedKnC3z2rpjbCP8kip2ip1NRtN+h5mvEV9PT3zkD6rY/5/34UF8LBCtUERrZdPT8zHD
         ojNnTHetefc2c9prZGj2JXCZuOkREziR/EpYYHb3zYOxdeypz8aAT7E02OWoy9OrtYsV
         w5XQ==
X-Forwarded-Encrypted: i=1; AL+hErEwUmLYxct0GK7TlJUxaZYqTY8fiKPNKQV7cV/t8SPL5k0InNh3vs2MinB91IdyH6UELiGeTtzDK690mHn33pW+@lists.infradead.org
X-Gm-Message-State: AB4q+uF0j5xp1ilUxc8yzUxHJ0XH6aDbgkV39m2NfLUG92rYn+BId68G
	gfKeV4fnSG74z453I8RTtA3N0h2Koh2KhdC1A4beG2sjwjfWjPGhgjtY/tZ3V0NRHyY=
X-Gm-Gg: AZFdTZfXp3XBeHjUMWZ2X2FCwJQIx8KbzV3/OaEqpXwwlBNmbabAxTqtO/vNowobUaW
	GjRP996gFcPBr8VT45UkVgGIwKl5wuEvJxiDJG/QiClLI9V2z7K7eNHKkeDTX5uB3ExGc0lCojP
	VZuOxcBIXJk6i/ygYd0GpD7xeR7DI7Fn1NLuiNvIR3odHV7z+XVVQe/dUb12N5xr7cw8amJOrJQ
	Tm5M4K7hcyLXbL/pFrEPYL7xAKv8HWwbSz7jDs7iu4c6/1Zxj+HHrZFmb/icK/3V+NfwVUt/gUc
	WXolQsg6lYowr7vAs6FF47+bZulLLfRKp2wKeMwiNEg36FdJh0kgAKeikNhfQ80NgNHeBoq2xlW
	dI1w8C5bIg2mlHRC2KNqAchQY7T5atDrqIKJecgP9TOJJuHOjQqAA9uaUiDbxfXd1G+QRGhAKxP
	RTcdtvQyWdPaqLxqA4A4Z16GMq1r/CbZne/9Ict69Vznd4I8GzVd3KTKGnqjZLjYV595oE+rwbf
	ecTMf0ROjUApfbyENJ32xV3r28qA+6FBVHeRNaPBHWvNxjRxZbMecioTE4PstXNK7hpRWMLkTP/
	/6Lvuiu7mcoCG4f9PjaxwHYGS/olog==
X-Received: by 2002:a05:6000:993:b0:48d:f9dd:e3df with SMTP id ffacd0b85a97d-4e046db9c60mr10006935f8f.18.1796904066063;
        Thu, 10 Dec 2026 04:01:06 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e2b27704a2sm1147546f8f.47.2026.12.10.04.01.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:01:05 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 13:05:08 +0100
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
Message-ID: <axqVdCya06yQCp6s@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-6-andrea.porta@suse.com>
 <axCioYSJjW4EAXd8@SMW015318>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axCioYSJjW4EAXd8@SMW015318>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_040108_224281_0C6CDC53 
X-CRM114-Status: GOOD (  30.56  )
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

On 16:58 Wed 02 Dec     , Frank Li wrote:
> On Fri, Nov 27, 2026 at 01:21:55PM +0100, Andrea della Porta wrote:
> > From: Dom Cobley <popcornmix@gmail.com>
> >
> > Use bit 30 of the dreq value to enable multi-beat bursts on a channel.
> > This improves DMA performance and is required for HDMI audio.
> >
> > Signed-off-by: Dom Cobley <popcornmix@gmail.com>
> > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > ---
> >  drivers/dma/bcm2835-dma.c | 12 ++++++++----
> >  1 file changed, 8 insertions(+), 4 deletions(-)
> >
> > diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> > index 7bd1fbb2c36d..d65a93be5fa1 100644
> > --- a/drivers/dma/bcm2835-dma.c
> > +++ b/drivers/dma/bcm2835-dma.c
> > @@ -165,6 +165,8 @@ struct bcm2835_desc {
> >  			BCM2835_DMA_S_WIDTH : 0)
> >  #define WIDE_DEST(x) (((x) & BCM2835_DMA_FLAG_WIDE_DEST) ? \
> >  		      BCM2835_DMA_D_WIDTH : 0)
> > +#define BURST_LENGTH(x) (((x) & BCM2835_DMA_FLAG_BURST) ? \
> > +			 BCM2835_DMA_BURST_LENGTH(3) : 0)
> 
> look like burst length is 2bit, why only use at bit30 to controller it?

Actually, the burst length is 4 bits. I agree this is a little ackish (just
like all the other flags added to the DREQ cell of the DMA node, as already
pointed out by Stefan), and we should change thisi to allow for all the possible
burst values. 
Moreover, this is the right moment to do the changes, before freezing the DT
bindings which are ABI: those flags are documented there. Regarding this, it
would be great to have a feedback from a maintainer to this:
https://lore.kernel.org/all/axa_JW8F6yQPeZHX@apocalypse/ - should we move the
flags out of DREQ cell adding a new dma cell? And in case we want to add the
new cell, should we maintain the downstream encoding as a (undocumented) fallback?

We should also ponder about the cons, and I'm not only referring to
compatibility with downstream, which is a desirable 'feature' from the
user perspective. Please see below.

> 
> why not use dma_slave_config to set burst length?

We can easily implement the maxburst field passed via dma_slave_config, maybe
falling back to the proposed ackish beahaviour (if we decide compatibility
is important) in case maxburst is not set by the consumer.

In that case though, we'll have to fix all the consumer drivers:

- bcm2835-i2s.c: it sets maxburst=2 but DREQ threshold to 1, which is a bug
  to be fixed. 
- spi-bcm2835.c: dma_slave_config is allocated on stack and maxburst field
  are not initialized, so the DMA controller will set arbitrary value for
  the burst, causing all sorts of havoc.
- vc4_hdmi.c: it also currently sets maxburst=2, we should adjust that value
  based on the SoC: 1 beat on BCM28* and 4 beats on BCM27*, presumably
  discriminating based on compatible.
  

I think all the aforementioned issue are quite easy to be fixed, please let
me know what your preferences are.

Many thanks,
Andrea

> 
> Frank
> 
> >
> >  /* debug register bits */
> >  #define BCM2835_DMA_DEBUG_LAST_NOT_SET_ERR	BIT(0)
> > @@ -630,7 +632,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_memcpy(
> >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> >  	struct bcm2835_desc *d;
> >  	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC |
> > -		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > +		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> > +		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
> >  	u32 extra = BCM2835_DMA_INT_EN;
> >  	size_t max_len = bcm2835_dma_max_frame_length(c);
> >  	size_t frames;
> > @@ -661,8 +664,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_slave_sg(
> >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> >  	struct bcm2835_desc *d;
> >  	dma_addr_t src = 0, dst = 0;
> > -	u32 info = WAIT_RESP(c->dreq) |
> > -		   WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > +	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> > +		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
> >  	u32 extra = BCM2835_DMA_INT_EN;
> >  	size_t frames;
> >
> > @@ -714,7 +717,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_cyclic(
> >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> >  	struct bcm2835_desc *d;
> >  	dma_addr_t src, dst;
> > -	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > +	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> > +		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
> >  	u32 extra = 0;
> >  	size_t max_len = bcm2835_dma_max_frame_length(c);
> >  	size_t frames;
> > --
> > 2.51.0
> >

