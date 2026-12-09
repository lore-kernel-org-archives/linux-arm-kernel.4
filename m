Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650AA606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JwiZToxH;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bHndPj3G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:Date:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tXuMCcvX6yxB3rp0H6vc3QKfDHC0maPfnsWvus2z5rk=; b=JwiZToxHvJ72UM6fh3m7rwUMKO
	cDhQJ8ETtexpslGInkZ0/gA7aRCIR5+3ufnX0DLc5E8mzcS6nlMLwXuDHXzjnAf+k7LP8DmCYLPkM
	DBp1hp4GXeDoiHAGvKSUHfk0MxMExUMYvf1BxjHugUsZhrQpInFq9lwejnayzJPTWGpGTcERF5H7y
	Aqst8ZEWLRvVRvf+mViM0zsyx/eM4CpW9Fn7hPnPwv6jP50U64g/i9A04zD6QYjherbI5c6p6hi6W
	H4P4rLLjhvonx/y4iu8B5niWyOTc6++Z4uKT9JRbWuOIJxIG/QtiJyRBaaBvgga08sLMiiQBk9zDN
	zj5tlGfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIPV-0000000CDnV-2v90;
	Wed, 09 Dec 2026 14:12:45 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIPT-0000000CDmq-0eIQ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:12:44 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so7502165e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 06:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796825561; x=1797430361; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tXuMCcvX6yxB3rp0H6vc3QKfDHC0maPfnsWvus2z5rk=;
        b=bHndPj3G+vvsC16pVHietkjH48bi7sRXKVgAobpMxUr1qU7sePl7EUlXkc2KZ/vuUv
         1lLzucq21rHbKQRj/07onf52F5OrlnYeYQ7lBmM6Mt42IyGRTm/6oNec1o2cKQmH1Ozn
         1I322HN60qwWFxEKkFQCdd0w1iG3GaYPNAJfwt3fZD1TlIgDx9bkjbHFhMRq8XHR142/
         OqAUwn4jkIKEq6siJT99E2YPfge19on6EwctdvglrFO5eAIT4/bpZa8D6T6Jz/khhj67
         iEzeCEBU9CJ6TWJqf7lqXHSWCDoD7Y+QTwdpiA4/oZqBuNwxBWLZn4erca6dAMU61qqM
         8NQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825561; x=1797430361;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tXuMCcvX6yxB3rp0H6vc3QKfDHC0maPfnsWvus2z5rk=;
        b=An4uBOSG/t+R7RZ6QEPWN/1myc8Tz26GlJQ+j1/bqjYCuycABXBx3uyovx7opXbXhl
         DHLGZMLP8bBkQQQ4ImFGzy65A+UcUiP0aAE1oWN3HB+UJp87INyWv9ns0xg51eUq7lRe
         dMsrpR5d4tQUMHOgiE+Ve7kaOxzokgXbR0Kifm8xMcTfH1p3vnq+tMdyJ4C7utXZ7cvK
         SUnFmdGvJIMhb2NdPeqSvSD8X6O2pn3fq+l85aOgLADycCDzkJvBlpkRfQ0tsbKCwmGn
         Ff5IiD453mlWW2ruTtvZ8eCBTpX2X6157tT3KJ1IKXhe5Pvv2hiAegQSItOg76XRIW6q
         Zf0Q==
X-Forwarded-Encrypted: i=1; AL+hErFah2gr79y4v1uSxom0Asf+ZwY2OUSSLN2tVC7nMztoSxNoJx5bxvEoNg/8o6WnNzVXsc7vl3YC1rAbe0yI4fwY@lists.infradead.org
X-Gm-Message-State: APuU4Z+Ym3tg/UH85XEAYJPNk2WdknGJfEsVcROJkq7GIs8S3oxf+G07
	3j72aGIyDbL3V+JPphWt00tyv0SvPMLzY1z/VaFnhrg72QBISyzcp4+JVtY1HqQohso=
X-Gm-Gg: AZFdTZeAllBL6puDfDET2JFHdJWDDorhrOaIMFqlE+6TfJq1w9seQ3tOpV1dVyytT9L
	rUpEp7/JREVMB2pTbuGxxTZEtCpjpDVOLtVpTur4dvDHtILDgEVWoFee8svyf+GjDC7ynHiXUjb
	H8S6xshB2rDuSMQjnDH56U464yb3Ao3owCW+ZGkmlAqhy75vUd4NUWrSVw3Vfzb06KInGTdc63Z
	nR1jbiQu4Xs2OWDVrUTlzJk6DH5KeE34X9RsMyVR+S3sH1eeHSpMNyH72StX1BGxi3JyIgWbXQ6
	wShsCpLLzBJ/uJvpB6YyOynCCZ5RccANaffp3HuDwWRiTICIZ4aDx2Po6R4KlsoacNyUNt0z2C1
	th95hYcg2GPnCcO7DGiU2o8TSJqR/Glb2joAB+t87iCUPf2rdGSKyOkbIlSjGU93I7rDBPBzFGf
	GatdR8iucOJzWhWucmxlC2fNF79L8KVkCPMxH/E1hipHsJQW+qauN6ijfuwR6Rwg3vadDTWGOO0
	wb8Ug6Bvh6ZhS/rFDA/wDpSD/p6A4dd5hH9DyXWDCVuXg5YwgKqykl4jBLZWJDBwdjkCQzUkLlk
	Ai79GFizPIbv289MC3IoSm0Rr18t
X-Received: by 2002:a05:600d:3:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bc155dbf70mr378485e9.26.1796825561161;
        Wed, 09 Dec 2026 06:12:41 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f233bc1sm54069275e9.3.2026.12.09.06.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:12:40 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Wed, 9 Dec 2026 15:16:43 +0100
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
Message-ID: <axliy_W_3n4D_MB-@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-5-andrea.porta@suse.com>
 <axChhqXuweWTVyNN@SMW015318>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axChhqXuweWTVyNN@SMW015318>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_061243_220975_E2A4CE49 
X-CRM114-Status: GOOD (  28.48  )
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

On 16:53 Wed 02 Dec     , Frank Li wrote:
> On Fri, Nov 27, 2026 at 01:21:54PM +0100, Andrea della Porta wrote:
> > From: Phil Elwell <phil@raspberrypi.com>
> >
> > Use bit 27 of the dreq value (the DREQ cell of the DT DMA specifier) to
> > request that the WAIT_RESP bit is not set.
> >
> > Use bits 24 and 25 of the dreq value to request that wide source reads
> > or wide dest writes are required.
> >
> > These bits are only interpreted by the driver, which translates them
> > into the corresponding bits of the TI register (or of the info field of
> > the control blocks): they are never written to the hardware as they
> > are.
> >
> > Signed-off-by: Dom Cobley <popcornmix@gmail.com>
> > Signed-off-by: Phil Elwell <phil@raspberrypi.com>
> > Co-developed-by: Andrea della Porta <andrea.porta@suse.com>
> > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > ---
> >  drivers/dma/bcm2835-dma.c | 22 ++++++++++++++++++----
> >  1 file changed, 18 insertions(+), 4 deletions(-)
> >
> > diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> > index 5a9854a3c08e..7bd1fbb2c36d 100644
> > --- a/drivers/dma/bcm2835-dma.c
> > +++ b/drivers/dma/bcm2835-dma.c
> > @@ -154,6 +154,18 @@ struct bcm2835_desc {
> >  				      BCM2835_DMA_FLAG_WAIT_FOR_WRITES | \
> >  				      BCM2835_DMA_FLAG_DIS_DEBUG))
> >
> > +/*
> > + * Flags of the DMA specifier to be translated into TI register bits. They
> > + * are never written to the TI register as they are, as they occupy bits
> > + * which are either reserved or have a different meaning there.
> > + */
> > +#define WAIT_RESP(x) (((x) & BCM2835_DMA_FLAG_NO_WAIT_RESP) ? \
> > +		      0 : BCM2835_DMA_WAIT_RESP)
> > +#define WIDE_SOURCE(x) (((x) & BCM2835_DMA_FLAG_WIDE_SOURCE) ? \
> > +			BCM2835_DMA_S_WIDTH : 0)
> > +#define WIDE_DEST(x) (((x) & BCM2835_DMA_FLAG_WIDE_DEST) ? \
> > +		      BCM2835_DMA_D_WIDTH : 0)
> > +
> >  /* debug register bits */
> >  #define BCM2835_DMA_DEBUG_LAST_NOT_SET_ERR	BIT(0)
> >  #define BCM2835_DMA_DEBUG_FIFO_ERR		BIT(1)
> > @@ -617,8 +629,9 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_memcpy(
> >  {
> >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> >  	struct bcm2835_desc *d;
> > -	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC;
> > -	u32 extra = BCM2835_DMA_INT_EN | BCM2835_DMA_WAIT_RESP;
> > +	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC |
> > +		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > +	u32 extra = BCM2835_DMA_INT_EN;
> 
> why remove BCM2835_DMA_WAIT_RESP?  or previous is wrong for extra?

You're right, there's no point in moving WAIT_RESP in info. Even though
it should only result in a performance issue (waiting for the response
on all frames instead of only on the last one), there's no point in doing
that.

I'll add WAIT_RESP on extra flag.

Many thanks,
Andrea

> 
> Frank
> 
> >  	size_t max_len = bcm2835_dma_max_frame_length(c);
> >  	size_t frames;
> >
> > @@ -648,7 +661,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_slave_sg(
> >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> >  	struct bcm2835_desc *d;
> >  	dma_addr_t src = 0, dst = 0;
> > -	u32 info = BCM2835_DMA_WAIT_RESP;
> > +	u32 info = WAIT_RESP(c->dreq) |
> > +		   WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> >  	u32 extra = BCM2835_DMA_INT_EN;
> >  	size_t frames;
> >
> > @@ -700,7 +714,7 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_cyclic(
> >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> >  	struct bcm2835_desc *d;
> >  	dma_addr_t src, dst;
> > -	u32 info = BCM2835_DMA_WAIT_RESP;
> > +	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> >  	u32 extra = 0;
> >  	size_t max_len = bcm2835_dma_max_frame_length(c);
> >  	size_t frames;
> > --
> > 2.51.0
> >

