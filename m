Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBBF606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 17:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d5UWyUpe;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=WlSnQPQd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:Date:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m6h4chllMwUN8beKwtF44tn2jptuE83RJMo11bA8yMg=; b=d5UWyUpevGS/zPpasiRP9A/lI6
	8pDDyy8ksz2ZVMWTS9nqzyHvVhzxcd7xDErY3O+39V7n5YIfgfDy11geo1kRQlyJpJWXxTWv9O3Nt
	sKhH3ZnhR8tha3eyG6RqMAu09XHtsKqSo/IM+GnpwH/76acWUHybk9x6H8SUyn0+xujb7m7wnMgq1
	6IEjkeSDA1U3TzWyyBXRo6BhaerFWG3pKNiackqkBJB/OoTRv+TmwlNJ0M343mFo8aVpiFUG4bJdu
	xVvW2R+VAJy5Hc4fg9dmHUGcczDfodkutUtfM2dIIgpghK/qOPjYLSaZtMrXb28dYT5K7bLqodh2A
	dkgtJ3cA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhjg-0000000G6xF-0t8G;
	Thu, 10 Dec 2026 17:15:16 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhjd-0000000G6w6-0X7j
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 17:15:14 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso867011f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 09:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796922911; x=1797527711; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m6h4chllMwUN8beKwtF44tn2jptuE83RJMo11bA8yMg=;
        b=WlSnQPQd0snrR5nzbeYx/YWpshcZw5GMt2ZBT/sQXbRU15JrS78WW6jI6ZFTkQGiQq
         Tm31j0F0cNmPg7WaS062UNYx5T/0iq1tT9+w/1iafh7VylVaC0JFC1ubcJl2mAsi+wHn
         LZwLktswcw5/XbHSIL1c5iBESVZ8J8/AmYnDq15mJx8suMlnrVaMn21Rv/qC7wKOxoku
         FFl9sjm3hFqals0oULNwOVfej9hSiIkWVOr4YH2F3q2fBdIXBCvZzlaRU5GUAtJMc0FB
         vXOaz6GXUsPuBin2mICdL14Uq4Jj4Ji6ICIzfFLzjyFS4Sk9ScEbkYP+Ds3s3XFpRZV9
         3vHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922911; x=1797527711;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m6h4chllMwUN8beKwtF44tn2jptuE83RJMo11bA8yMg=;
        b=gBK0n7A2Rjk2tpSu5UkT4Mz3sVlL9Ljkj6yQa6MwhZmS0T7Inbw54SlJOKFFpN63l+
         IHLXUdeICWwr1aoJXbAY5p2iE+lH44RRF9dd+Z1RgrPWPH4N6PW/lWJQPpeLCkIzmZRn
         5S5deUZPF54ScbWDskbEUJ9LlYtlunxT32RSYQM4Y3rNfuM+BJNY3DWhGSVj3QXajEMk
         L0r5+g596PsgTgbNABLXRRxdns/IW09EYhXzyF3mBKjXzobXqD10fiZZgVLjhEeeiRty
         hJpwMCaQ/pTtD1+BGT24I7wqm3vPzuj435+IIVB75Ivk6kg8yACgWy7OJMmg5u1SV8Ap
         PsZQ==
X-Forwarded-Encrypted: i=1; AL+hErGyVzG0RUKo0n9eXTuYDT8P7ip7v0WvxciUIWKM/UMYFBPNQ/2D9irdWWDIr/ILlwoFDvrBWK1N678cl231qx4/@lists.infradead.org
X-Gm-Message-State: AB4q+uElbqwO02X+CNtPOptcw1N1Sr9hiPKbJ0bYjvm1l9O5H0U36lz1
	RQJIqPR9iaN/pPwQdT0olepdnoLNQqNZ6Py5ZlXPbjFCR4xw4OGqHxY3gby7k2G9sl4=
X-Gm-Gg: AZFdTZetxVVXBHjStMQOIxKkGqlUqpKZ1r8Wd/BVpvOYJBE0rsGvDKuxnI5YkJqiZfm
	qfZ7j9KOawcJnIBEiL68uhiRTRV4Rt3pj+E/XE377Puq2/jWlmWA2Sthgl70jUY4sQsRfKq8Sq9
	hk+34pCPleGSaGSG+5oV1U/ya1JSJ4o2wVbKMtN43lrya5mn3yWU4WhG8hwFTGEZ7Nn959Puw+V
	ZeIQU4QezehT3sIaIdAWyQ3K6PehmUINk+y9z4qSQmr84IbRgBY3K0do2P2BfscBXlNC2GfVE2F
	vODdZsJAQKi+Pu/aaKsuFLGh8b9G61cVrmGdHegJpVWsGTZqoxWCrg74HQMP7Maev99e1vBOs4t
	+o3ZeLQr80F/9mR+Af8UnYI3V9NxyqlTUpBy1jzVGA6zH8Fh4t4fKWAQES6a6O97iRf61KbhWlh
	bs4kwbaCPQQUuG8Kx7UnzdjqCJ5vVTEgwE0sWIBGEymrbFABnRbLZC+pLCTA86cg4/jNNayWSpX
	bf8WF9FcnDwrBqoyaahNLOBMiZl9m+yVRNLasA0WfK8QeyJv8yS/ChmIjIn3qEDHXZ/zVO5g7zK
	NgqZotswJMczVdpK3kamuiR4hR0YxA==
X-Received: by 2002:a05:6000:4285:b0:4e3:842:23a7 with SMTP id ffacd0b85a97d-4e3084223demr1039313f8f.12.1796922910827;
        Thu, 10 Dec 2026 09:15:10 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671555sm13554810f8f.25.2026.12.10.09.15.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:15:10 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 18:19:13 +0100
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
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
Subject: Re: [PATCH v4 02/28] dt-bindings: dma: brcm,bcm2835-dma: Document
 the flags of the DREQ cell
Message-ID: <axrfESaJUwTs5e-W@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-3-andrea.porta@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122236.4976-3-andrea.porta@suse.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_091513_216401_1B4679C9 
X-CRM114-Status: GOOD (  24.51  )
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

Hi,

On 13:21 Fri 27 Nov     , Andrea della Porta wrote:
> The single specifier cell is not limited to the DREQ number: the upper
> bits carry per-channel flags (AXI priorities, wide accesses, burst and
> write-response handling), which the downstream Raspberry Pi device trees
> have been using for years and which the driver is going to support.
> 
> Document the meaning of those bits and add a header defining them, so
> that device trees do not need to open code them.
> 
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---
>  .../bindings/dma/brcm,bcm2835-dma.yaml        | 13 ++++++++-
>  include/dt-bindings/dma/brcm,bcm2835-dma.h    | 27 +++++++++++++++++++
>  2 files changed, 39 insertions(+), 1 deletion(-)
>  create mode 100644 include/dt-bindings/dma/brcm,bcm2835-dma.h
> 
> diff --git a/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml b/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> index c9b9a5490826..f81740e49301 100644
> --- a/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> +++ b/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> @@ -37,7 +37,18 @@ properties:
>      maxItems: 16
>  
>    '#dma-cells':
> -    description: The single cell represents the DREQ number.
> +    description: |
> +      The single cell contains the DREQ number in bits 0-4, optionally
> +      combined with the following per-channel flags, which are defined in
> +      include/dt-bindings/dma/brcm,bcm2835-dma.h:
> +        bits 16-19: AXI priority
> +        bits 20-23: AXI panic priority
> +        bit 24: use wide (128-bit) source reads
> +        bit 25: use wide (128-bit) destination writes
> +        bit 27: do not wait for AXI write responses
> +        bit 28: wait for outstanding writes before signalling completion
> +        bit 29: do not pause the channel when the debug signal is asserted
> +        bit 30: use multi-beat bursts

Please wait to accept this patch, ongoing discussion here:
https://lore.kernel.org/linux-arm-kernel/axqVdCya06yQCp6s@apocalypse/

Thanks,
Andrea

>      const: 1
>  
>    brcm,dma-channel-mask:
> diff --git a/include/dt-bindings/dma/brcm,bcm2835-dma.h b/include/dt-bindings/dma/brcm,bcm2835-dma.h
> new file mode 100644
> index 000000000000..ace34c32a860
> --- /dev/null
> +++ b/include/dt-bindings/dma/brcm,bcm2835-dma.h
> @@ -0,0 +1,27 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> +/*
> + * Flags of the DMA specifier of the BCM2835 DMA controller. They are ORed
> + * with the DREQ number in the single cell of the specifier.
> + */
> +
> +#ifndef _DT_BINDINGS_DMA_BRCM_BCM2835_DMA_H
> +#define _DT_BINDINGS_DMA_BRCM_BCM2835_DMA_H
> +
> +/* AXI priority (0-15) of the channel */
> +#define BCM2835_DMA_FLAG_PRIORITY(x)		(((x) & 0xf) << 16)
> +/* AXI panic priority (0-15) of the channel */
> +#define BCM2835_DMA_FLAG_PANIC_PRIORITY(x)	(((x) & 0xf) << 20)
> +/* Use wide (128-bit) source reads */
> +#define BCM2835_DMA_FLAG_WIDE_SOURCE		(1 << 24)
> +/* Use wide (128-bit) destination writes */
> +#define BCM2835_DMA_FLAG_WIDE_DEST		(1 << 25)
> +/* Do not wait for the AXI write responses */
> +#define BCM2835_DMA_FLAG_NO_WAIT_RESP		(1 << 27)
> +/* Wait for the outstanding writes before signalling completion */
> +#define BCM2835_DMA_FLAG_WAIT_FOR_WRITES	(1 << 28)
> +/* Do not pause the channel when the debug signal is asserted */
> +#define BCM2835_DMA_FLAG_DIS_DEBUG		(1 << 29)
> +/* Use multi-beat bursts */
> +#define BCM2835_DMA_FLAG_BURST			(1 << 30)
> +
> +#endif /* _DT_BINDINGS_DMA_BRCM_BCM2835_DMA_H */
> -- 
> 2.51.0
> 

