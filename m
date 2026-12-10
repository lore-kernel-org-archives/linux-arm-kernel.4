Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE30A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q5JGQ9jV;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UIUH/Rhg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:Date:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZmhWragc0xuxqpFhLXvrNKPcghfFSIv7jLK3vVcDF3o=; b=Q5JGQ9jVvBqC2s9RMNGoAGI61w
	3/DYhn5La2YC61wouaKkCj+DXMw3q0evh+oVtRfpau6yDWYm8s0DQ9KHhbWbL13OhJzqYZg5KiGPo
	wujtDcy5zq0TNyeuDBc04PRiwcoqtIojqLMvqL6Sntofls7w/PLNuYYqRaT2zAXeLnTv44dDYF4/X
	j3mxj1Vi40g+uiN2R2iPkYpgo+I5ipmoPEJbsIhm2BV9adenfH+koyFWtVKKmmC0IA2NKljWnhGt3
	CUpreAUA3hDsH871/XK+ZJMo2pCC5NMB5mJ1Uq5tdnJAujy8jqK419A8VMm4Ma7j4eB7ASeJ3ihBD
	KsxeQFJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg9m-0000000Flo9-25fE;
	Thu, 10 Dec 2026 15:34:06 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg9j-0000000Flms-1cg7
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:34:04 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-492690dd5daso695408f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 07:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796916839; x=1797521639; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZmhWragc0xuxqpFhLXvrNKPcghfFSIv7jLK3vVcDF3o=;
        b=UIUH/RhgT7rZN9omo94rGFpvP9iDA2Ve5kwXbOKhXV9GQ9ULW3m1PdXpaHg2yynlx5
         OHIphna4DRS6XvJS94aNBukjHzYL61Or5yI5mXxHuB5FT3Kk2bfOLZtZx+VOq/1T5d+D
         0HyEzAV710z3OBU437a8jvrmfdZgnxC+fm03xSdRPwARAyO+2gZ2cfL42IrImZj2L3NS
         oogagT/NwpJfnLnF7D0fDUEMfvWSFQ10jtVgIlegZIWUUPQDIzhyUQAMhHX4UNKOFXhD
         Ad/Dqnq/5QdToJ9GilxoIqlSHbsnEkpeg+ulrUI4xDDL8NBKhjj2q6yVtUYfdeBDjARt
         wCDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916839; x=1797521639;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZmhWragc0xuxqpFhLXvrNKPcghfFSIv7jLK3vVcDF3o=;
        b=My0Kl7bzzyhlsH7te6BFLCqkVztcQ2NHzEWmOJHs5hns4fE6tRCY9tCWzHWkrE8unP
         Q/ZIzYMgezj9BvMnuIKCfpxYLcR22YbKv6o/t7rdKP2oksaMZgDw21pYT80ZPLUkxW6r
         iEXnZVjJwNrfE6oJ84HVYpVolhLMSmueh90bCW563usDxM+e+SimFq9LeO3lhwtQiyol
         fsQ6NGp9NmZXCR/FuLnSGVKskxxhWKCeq/S0YgN+A1zRjVe8k3DReefv2SreFSa+iN60
         0wk4CcVfYpil+rHPcpo/vOUqAm6JOwIL1ilJj1phTTMa3reMN2WAnnY3K780PQv5Rp7k
         XNKQ==
X-Forwarded-Encrypted: i=1; AL+hErGY2m7YCTWztzA/bCgaEI5WVMo2NxyzzFcpRFKoOM4QGUK1VAs7Z3aK0QhMe0scC6BMeItBYtOblIiCoMqEkEJt@lists.infradead.org
X-Gm-Message-State: APuU4Z9quRbj7BB7Q+PA0qUf9H+h7Lv4ScDuh5v7v9BKklbMQAso+fhf
	tw8sq6EaV9VNeh8k5ChJoeJ8mDtfutfy3E+8MHVM4Jw6sL1fjysZ49vJ5AxUvsKHn3Y=
X-Gm-Gg: AZFdTZcB2SkQ8SiyiBYLZ0E8YP6o0vrUVoa2pcYNFT2UFaSBAabFJY8O2uzrg0g9Uwj
	VXdJkiDUUmgcCyAZR3ez1dCQX0NlAQvQIEbjFTZeQv4ISeHwEF1gX56BV9M3JLZlrUmd+9EV4gb
	PTFVMCe16SOWPaReXMXqlp/yIGqCNQ//RhA7SXRcGKOung3LLMSnoXVzpOCOkE2D5FRpi60bDI0
	Lmtwl/0VftkkZZCEMN16KQeKLpODGY1JhFUjvzvEDnxgYNqzQMbAcXk6vkrp50bj6nsQ3YBvOsQ
	fJ7XirpgsMLqAUE5fvDIP4Z4BI4gsRr7UjXQOdEOLSnL1NdkaLo55Gfw/co1MGtO+NUK2V2VcWm
	Z4fap32RJ6Xjy0J8kgvCO/tTHeQ+G4uQ0d80TNCT67F9iJY9h8znmky1beJ4B8fIXA3OzVVRTg9
	wsKAkxs8wuhUJLUoQ+TalU4dacfhsMAilVSvRKUKkI+wGEfOZjWLHW2fhj686zsSIKkLQaGdRMn
	NZ74+HL34PM3Fe8nTS1Jw2TDDMo07GyJDKtQXadA7fbU3WV7VWbf+Ie+vAhI8AQpT8DOMmhKDGR
	Tsr8ytJIkBZrDEoaKJslJXbWlaYI
X-Received: by 2002:a05:600c:4e46:b0:4a9:2a92:231f with SMTP id 5b1f17b1804b1-4bc0ed27e33mr120338775e9.7.1796916839365;
        Thu, 10 Dec 2026 07:33:59 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1be4dd2esm64727915e9.10.2026.12.10.07.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:33:58 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 16:38:02 +0100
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
Subject: Re: [PATCH v4 12/28] dmaengine: bcm2835: pass dma_chan to generic
 functions
Message-ID: <axrHWrhlrcw-raA-@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-13-andrea.porta@suse.com>
 <axDfCxbRwZRHB3OJ@SMW015318>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axDfCxbRwZRHB3OJ@SMW015318>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_073403_452064_9DAD4DFE 
X-CRM114-Status: GOOD (  18.32  )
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

On 21:16 Wed 02 Dec     , Frank Li wrote:
> On Fri, Nov 27, 2026 at 01:22:02PM +0100, Andrea della Porta wrote:
> > In preparation to support more platforms pass the dma_chan to the
> > generic functions. This provides access to the DMA device and possible
> > platform specific data.
> >
> > Signed-off-by: Stefan Wahren <stefan.wahren@i2se.com>
> > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > ---
> >  drivers/dma/bcm2835-dma.c | 26 +++++++++++++++-----------
> >  1 file changed, 15 insertions(+), 11 deletions(-)
> >
> > diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> > index 416d9882aeb2..42a7e6eaff9f 100644
> > --- a/drivers/dma/bcm2835-dma.c
> > +++ b/drivers/dma/bcm2835-dma.c
> > @@ -305,13 +305,14 @@ static void bcm2835_dma_desc_free(struct virt_dma_desc *vd)
> >  	bcm2835_dma_free_cb_chain(container_of(vd, struct bcm2835_desc, vd));
> >  }
> >
> > -static bool bcm2835_dma_create_cb_set_length(struct bcm2835_chan *chan,
> > +static bool bcm2835_dma_create_cb_set_length(struct dma_chan *chan,
> 
> No sure why need this change, dma_chan is embeded field in bcm2835_chan.

I think yu are right, abstracting through the use of dma_chan does not
buy anything, even in subsequent patches that adds specific platform support.
I'll drop this patch and adjust accordingly in v5.

Many thanks,
Andrea 

> 
> Frank

