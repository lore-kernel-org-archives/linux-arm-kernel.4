Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04053606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 00:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B5LLxfeo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JuAJfuiQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XHwQiXV/U+yV1mrrL9daXC2BkeXWHoDEM5zYHlQGEPM=; b=B5LLxfeo4ztPoHbWw9NmhEeePS
	PlPhZjn7raJNqH4hDfNgSN2QUs4QvER4/R4wkJq2mmNOYkG+NgPTRm7NJ3bmImJt+PHG/4aqTcbL/
	Eom8c6ut0t+biJXImYgPKJ2qNyq94poLalBRa24Pd4qYd9QmvWJsCO4+5zQ5W74uvE0ExrSACq8ze
	FMBTc7j2yr3DBspM4P23A37JJBej3fct9f4f5kaSKfppxqEpgCRI9XlD2S1K6Pmlf5JSGmP2wO7uI
	IYq2QO7/wpH5oR2iLGPRRkjX6fKr1mDTYH91VZ8nMSPGuhjO9Fu2mOjeTIKXyBkuYel6MAYUgdM4U
	quNCxMvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGu7-0000000GDIh-3YmX;
	Fri, 04 Dec 2026 00:11:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGu4-0000000GDIH-2uD5;
	Fri, 04 Dec 2026 00:11:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7178641787;
	Fri,  4 Dec 2026 00:11:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 177E21F000C2;
	Fri,  4 Dec 2026 00:11:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343116;
	bh=XHwQiXV/U+yV1mrrL9daXC2BkeXWHoDEM5zYHlQGEPM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JuAJfuiQiJFm7rbBu0rnypenCOq1DClOOOQTXNNTVs5BhNNghvDG3/LziyqDeOW14
	 lGwwnqb8EE36UWThB9ilGDSXQWVdKyIDlU1jPKjRBGIuJ2+1H5qydBD8O17NQh0BDe
	 jlH7G7kjp3uz5tW8+HS29Jp6+zKWiAlwp+GuGmFBQKO+MoI2qtLXujM+erRVC30AEA
	 l2zfbQe0Pcv5tGCN0SqfizPo9BzFdLwh6XqDwNS2gSIBHvPD8QyZPElCkKgN8Db55N
	 lNd9RjHrSAH6q4x+4BYA6OtpwGMEZGgo0JHWbWKrLGqp3F+m1Viq1XwbGzS1bjZaWh
	 p0WYZT3CBJI3g==
Date: Thu, 3 Dec 2026 18:11:50 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Maxime Ripard <mripard@kernel.org>, dmaengine@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	linux-kernel@vger.kernel.org, Dom Cobley <popcornmix@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Phil Elwell <phil@raspberrypi.com>, devicetree@vger.kernel.org,
	Saenz Julienne <nsaenz@kernel.org>,
	linux-arm-kernel@lists.infradead.org, Ray Jui <rjui@broadcom.com>,
	Vinod Koul <vkoul@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Frank Li <Frank.Li@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stefan Wahren <wahrenst@gmx.net>,
	linux-rpi-kernel@lists.infradead.org,
	Scott Branden <sbranden@broadcom.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>
Subject: Re: [PATCH v4 02/28] dt-bindings: dma: brcm,bcm2835-dma: Document
 the flags of the DREQ cell
Message-ID: <179634310975.1881530.1431613097411405813.robh@kernel.org>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-3-andrea.porta@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122236.4976-3-andrea.porta@suse.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 27 Nov 2026 13:21:52 +0100, Andrea della Porta wrote:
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

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


