Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E79606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qJgcJX4B;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVVx4OyA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iiOa9ke833IFDwNFUr5AdDxL7zuFpIGjO1nZeAWArG8=; b=qJgcJX4BpzDYG4Efyoug5VUUka
	5irwubfLt8HhcfoPAZHeccwfOWzBVrKYA652SMdiMoFrDZVhiXn7332w/TYUYygL5XactWu2YldA3
	zCQZTW/ZWPvhdqlhhmRzQkteGsKSjMghThr9ZhxyCbd5Eby3YcfTPIzN/4qMR0WTmgEhwLWq83L11
	oYwEFDsPka080JAfrMkulVZ/v1Iy53Bz+TsBTr7UXsfDutJ8xwfbz37a7uYuv/WUO9sKge58o8E67
	l0c2tJrvFEkfZnjN12foluqMZehRiWMw5XRjiNRZDpLp1fGMaTD/lx6tg4746Ret/NiW6ufpY+N/L
	OQSvKHWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZlx-0000000EDke-2Lfx;
	Thu, 10 Dec 2026 08:45:05 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZlw-0000000EDjb-1bVv
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 08:45:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2302A408D6;
	Thu, 10 Dec 2026 08:45:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 490791F00936;
	Thu, 10 Dec 2026 08:45:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892304;
	bh=iiOa9ke833IFDwNFUr5AdDxL7zuFpIGjO1nZeAWArG8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IVVx4OyAwlbGVmRi0jcszZpN6XxcWbDMCbwew3RLYRYdfAZ7M6YaYOsCh+CDuP6Ia
	 8L43b1uCkS0xm3IBknjbPSeAeU0N8wWiAkfQ2Vr1weKy5MVn/FIQUOYM17QvGHI9V0
	 csX6+jmV96gKP0Y6uayDtQ3vH32WJLa80veOn+CkxVsKx2rIKccD2dlOgrEx8y0/7w
	 gCAX7pkTTy/jMA8pMQUY9na+iLJ8Fr63bYBHye1ql6pyIgtPFICB2Z6Jhf25jgLTDD
	 xQkRMblCPQyKpb58dsEnd/rGysY/eY7WjshShbqLOA/XJ0v6zgmBxwsLqMKFsRnxEj
	 0Et38jRDvZz9A==
Date: Thu, 10 Dec 2026 09:45:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Shaunak Datar <shaunakkdatar@gmail.com>
Cc: lee@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, nicolas.ferre@microchip.com, alexandre.belloni@bootlin.com, 
	claudiu.beznea@tuxon.dev, devicetree@vger.kernel.org, mfd@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] dt-bindings: mfd: atmel,at91sam9260-smc: Convert to
 DT schema
Message-ID: <20261210-secret-doberman-of-piety-bc2e81@quoll>
References: <20261207213950.415419-1-shaunakkdatar@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261207213950.415419-1-shaunakkdatar@gmail.com>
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

On Tue, Dec 08, 2026 at 03:09:50AM +0530, Shaunak Datar wrote:
> Convert the Atmel SMC binding to DT schema format.
> 
> Changes during conversion:
> - Add the "atmel,at91sam9260-smc" fallback for sam9x60, as used in DTS
> - Add "simple-mfd", interrupts, clocks, #address-cells, #size-cells,
>   ranges and the ecc-engine child node, as used on sama5 SoCs
> 
> Signed-off-by: Shaunak Datar <shaunakkdatar@gmail.com>
> ---
> Changes in v2:
> - Drop the ecc-engine child from the example, its compatible is not yet
>   documented in DT Schema
> 
>  .../bindings/mfd/atmel,at91sam9260-smc.yaml   | 99 +++++++++++++++++++
>  .../devicetree/bindings/mfd/atmel-smc.txt     | 22 -----
>  2 files changed, 99 insertions(+), 22 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
>  delete mode 100644 Documentation/devicetree/bindings/mfd/atmel-smc.txt

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


