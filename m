Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37731606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 00:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qmKlF9aA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4GTGaJx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=We/P3+pyJ7hEHTXG7rj1csLHRFaiMqCGUBVHvtQ6kbw=; b=qmKlF9aA4aQZSmrOoAPDHkyX38
	rlTku5TKf/J4HePxJ58Y7kwsuqFWAL/4Ryi8A01jp9CEhAeNYyK9XajsNVL3mbeXQzPkP6JfM36fn
	+kde+isXXVmumCfR5Dsm9/DCAum/n+rPTUHnfgbs4silIZ2j9RvDazS+0DXnD6vwH3lQM0G+9EeTM
	EnIIUJ50AUn/utL+Ub0+OxkAId28pFxq0mJjhbSQZp1wRTncYuV81zMYdexOlIdKArkV3cmoMOmgm
	It/ye8HZ8tmO3+3VRoyjok6ZqLeoS8yFc+eXc3viXcvf4H+XYPY1jCJjr5J5WrMwgMTW3Di0yQ676
	1LwjshqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGx2-0000000GDa8-3iBR;
	Fri, 04 Dec 2026 00:15:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGwy-0000000GDZN-0K2s;
	Fri, 04 Dec 2026 00:14:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3DE2C612F3;
	Fri,  4 Dec 2026 00:14:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1DE51F000C2;
	Fri,  4 Dec 2026 00:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343295;
	bh=We/P3+pyJ7hEHTXG7rj1csLHRFaiMqCGUBVHvtQ6kbw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h4GTGaJxilvMI1JISB1yI5Q28qDBupGyGGWOg+ULc6o/eu28jO7clJsRI2I0qGZ9A
	 gELQCwLmGjG3awjK63QDMnzsFY5iERRH/fj0+ae0r68M52W3T/0ZEnLY1NJdXw26y+
	 Q/l29r4EeYR3MHofRd/pUl7i5R0lnyi5Q29dvaKufwOFnia6/Qs32xvYLCFKU1VuOB
	 jAvM/CDSJvRoUPB3l9jdZVjqT1RWSFvM+Ri+KhCLov2yPd/Fhy2vK3gaqkHpjG/dCW
	 hDWOLUDXzRPfbayX6apAb6rmaQFycb9YWMNOFWa9zCBSa1be+04oIKsB0F2T1/YYOR
	 Ku1SpHFc6mnqQ==
Date: Thu, 3 Dec 2026 18:14:52 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Phil Elwell <phil@raspberrypi.com>, dmaengine@vger.kernel.org,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Dom Cobley <popcornmix@gmail.com>, Stefan Wahren <wahrenst@gmx.net>,
	linux-arm-kernel@lists.infradead.org,
	Scott Branden <sbranden@broadcom.com>, Ray Jui <rjui@broadcom.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Maxime Ripard <mripard@kernel.org>,
	Saenz Julienne <nsaenz@kernel.org>
Subject: Re: [PATCH v4 21/28] dt-bindings: dma: brcm,bcm2835-dma: Add BCM2711
 40-bit DMA
Message-ID: <179634329146.1906126.9804544773992784867.robh@kernel.org>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-22-andrea.porta@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122236.4976-22-andrea.porta@suse.com>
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


On Fri, 27 Nov 2026 13:22:11 +0100, Andrea della Porta wrote:
> On BCM2711 the last four channels of the DMA block (11 to 14) have a
> different programming model allowing them to address 40 bits, and are
> described by a separate node with their own compatible. Each of them
> has a dedicated interrupt.
> 
> Constrain the interrupt names, whose numbering refers to the whole DMA
> block also for nodes describing a subset of the channels, and require
> them for the new compatible.
> 
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---
>  .../bindings/dma/brcm,bcm2835-dma.yaml        | 47 ++++++++++++++++++-
>  1 file changed, 45 insertions(+), 2 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


