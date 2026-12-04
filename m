Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2052E606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 00:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KcrSq92W;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZIK4NmTF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5z6KznWpyhqmPsgVyvMAStGSvo7JHpZ3UYLUKPgCygA=; b=KcrSq92Wcd2H2dwJkzuFh/J9T4
	PuYzY95BRhu9bKitR2UVMNM9SpHsANUEajZ6/58wUZJRcbNm220SwgqbdQ3xItUDpDlOvYAkhCSsW
	7ahXc8stzfIIbIxNA1CNXZCWe4xQ5rjllTeKdceJsE01hQfWwNB6YZeH3mYRcfWa60S9MS2Ns+8iT
	s+4IbKWUdBzy3lB+EoBpwDEOtrt/KdFqjN5swR68rm1PtWrEo6aeMzf3k3rKf4hv6lJRDEHHUn5kh
	M8GwLeOdxRvR/ri+wcOFjdJo/WvIsaOCi0QGCw8jPgW2doE9zXWAA2X0siV1EmQMLdGc1TjEdW0u8
	/6+PP25w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGxs-0000000GDeT-12wh;
	Fri, 04 Dec 2026 00:15:52 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGxr-0000000GDdx-321O;
	Fri, 04 Dec 2026 00:15:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2464E6133C;
	Fri,  4 Dec 2026 00:15:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BDC71F000C2;
	Fri,  4 Dec 2026 00:15:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343350;
	bh=5z6KznWpyhqmPsgVyvMAStGSvo7JHpZ3UYLUKPgCygA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZIK4NmTFmdq+vXKJd//pUQWXONJjkak5UW1RXWMtBwa6nj09s2sCxTCD6mLfnhChq
	 9aTG+L5oubM2G10xQ3fV0CV6HrvmI1UKn/mVx6BW3+Zlwb9e3Rlp064vbWOb4EF+dk
	 lnS2pky4QtdC7155/Z7jY52Id40iPlKlAGhbH9I+arMn7WS8bf9w0xssdjuMGBc2Kb
	 aOuyfFOsFvuJiB6txMjao08EqC7I+NdYwlxP3X8X/+D63UG/efDRp7+tRvSTMU5KGC
	 klhIcZ9EsQo2UzIdLASej7PljaVTd/jQQ16ojT9kqxgb0yuLKMZrhSh62HsUoYR0xO
	 GCWgp3W2HbHdw==
Date: Thu, 3 Dec 2026 18:15:49 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Dom Cobley <popcornmix@gmail.com>, Stefan Wahren <wahrenst@gmx.net>,
	Frank Li <Frank.Li@kernel.org>,
	Scott Branden <sbranden@broadcom.com>, dmaengine@vger.kernel.org,
	Phil Elwell <phil@raspberrypi.com>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	linux-rpi-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Vinod Koul <vkoul@kernel.org>,
	Maxime Ripard <mripard@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 24/28] dt-bindings: dma: brcm,bcm2835-dma: Add BCM2712
 40-bit DMA
Message-ID: <179634334831.1907582.16132825881081395111.robh@kernel.org>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-25-andrea.porta@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122236.4976-25-andrea.porta@suse.com>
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


On Fri, 27 Nov 2026 13:22:14 +0100, Andrea della Porta wrote:
> BCM2712 has six DMA channels (6 to 11) with the same 40-bit programming
> model as the BCM2711 ones, each with a dedicated interrupt. Add a
> compatible for them.
> 
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---
>  .../bindings/dma/brcm,bcm2835-dma.yaml          | 17 ++++++++++++++++-
>  1 file changed, 16 insertions(+), 1 deletion(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


