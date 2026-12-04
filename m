Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C0A606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 00:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hxjX3joj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ABw48zUS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=70DIhahmYrixMPtw6VOesnLxh5Hy4yWpnfFN6SCGZ1I=; b=hxjX3joj8TK/HK6zMKWkSg30S7
	6zpHC4GxViunr1rt+b2km1khfx0BJD9IlLbh+fqf7nPZLI0UQg/HBlM247c7EEQ6DZF8eXA3s/07q
	prG0a/5dtMmGgwY3shUhUjC+n/8FDZ3Gzzpz4Cr3XnCtyWpkU1fjIieEhlf1iFIEz/8RTeqRz9Szo
	9jl962tp8rAZ/ojSWPFVYwIVpT6sLBuMPMsCbruWAGjzlKVtVhmYvSA5uADEx3z5c+J1zahKC1229
	P4hXzB5OZgCqe87zIN0sJkHCSNBAGKcBq1ybB8uuGUhiNnEf5pplqKA34DAnWIxeYXeHQ01J48uac
	kxmuKeLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGuq-0000000GDNc-0J3z;
	Fri, 04 Dec 2026 00:12:44 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGug-0000000GDNA-3MoX;
	Fri, 04 Dec 2026 00:12:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8C5A94221B;
	Fri,  4 Dec 2026 00:12:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36C261F000CE;
	Fri,  4 Dec 2026 00:12:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343154;
	bh=70DIhahmYrixMPtw6VOesnLxh5Hy4yWpnfFN6SCGZ1I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ABw48zUSHTSDsFSrN1OgaZEW0Y2HLDBAPlZOGDckq6jP57N669PzMc7rAoMrea3Qr
	 bkp3w4bM/Q3SL/iZnORyF2CzM8Slz7vOauixfq92XRkkf2A27aHWr7lLv/vXNgGgd1
	 CFeY3K4OPm8BBFEXyndZXYxsmMWiGSknZZXHwi75q3D1qlNZPCeNrmqyPVurrnWea5
	 JQDgsbd2SXxJF0OaxjuESAYbuNCQFLV7GnbZmt7c8/LLRBt6ObkPb29OdX1weOL3Hk
	 A2BNQMvK2AoBgNtH42E1YwqngAaqJKhob1BaJJklLWT7kHSuUafb9NguZJuArak5rd
	 3tjW5YIr25/8A==
Date: Thu, 3 Dec 2026 18:12:32 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Maxime Ripard <mripard@kernel.org>, dmaengine@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>, Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>, Ray Jui <rjui@broadcom.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	devicetree@vger.kernel.org, Stefan Wahren <wahrenst@gmx.net>,
	linux-rpi-kernel@lists.infradead.org,
	Saenz Julienne <nsaenz@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>, linux-kernel@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Subject: Re: [PATCH v4 06/28] dt-bindings: dma: brcm,bcm2835-dma: Allow the
 generic dma-channel-mask
Message-ID: <179634315162.1888419.9687349120575223163.robh@kernel.org>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-7-andrea.porta@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122236.4976-7-andrea.porta@suse.com>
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


On Fri, 27 Nov 2026 13:21:56 +0100, Andrea della Porta wrote:
> The available channels are currently described by the vendor specific
> brcm,dma-channel-mask property, while the generic dma-channel-mask
> property from dma-common.yaml carries exactly the same information.
> Allow the generic property and mark the vendor one as deprecated,
> requiring at least one of them, so that device trees can provide both
> for compatibility with older kernels.
> 
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---
>  .../devicetree/bindings/dma/brcm,bcm2835-dma.yaml  | 14 ++++++++++++--
>  1 file changed, 12 insertions(+), 2 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


