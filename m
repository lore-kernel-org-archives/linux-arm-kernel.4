Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57CE5606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 14:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3tlAu2zB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPwm/pFE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MjWAL2C0sLFQPC3QI5JMZSc2CjhMF+jpZRItD4ub4Vw=; b=3tlAu2zB2YvdRByjLXhzvwJfoK
	SMl61sX2U2+3I8/7T5yNzOjK7M60u36w8if+oQbupzFltbTqxuZekS3W0wmX46aONirSTkOk0rnK3
	U0XDqVD0E25Rqeu64S/NjjymG1EkgFKvPuKBiLxS8Yd6VifCvzAMnAwkuIgfaNAeHWf0Kp+xp7hAz
	xKbV2ZX22742b7ARlyTcAe2pFmZdcWO6Vq70WPs+pnWtAdpBZCwTZTXO2N33+rhJwUz/LIVStUluy
	fV7a9v8z8EtnVvGrnGRFRkdV4jS9arRxeGnaPR+UcrbIh0yjUUULAN0nqsMpL8pgQtEZm4KmqYrVY
	k++fP9XA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZqde-00000002Wtf-0Uo5;
	Sat, 05 Dec 2026 14:21:22 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZqdd-00000002WtX-0hTf
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 14:21:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EDB134357C;
	Sat,  5 Dec 2026 14:21:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B1EE1F0092B;
	Sat,  5 Dec 2026 14:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796480479;
	bh=MjWAL2C0sLFQPC3QI5JMZSc2CjhMF+jpZRItD4ub4Vw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gPwm/pFE6LX3QY2x9I5NT/KhQyqnafeR1OPDtIUneWDPmjes4xES66X7q7fKNB2IL
	 gUVvelc6VLq/n7/H9/ksOlHZ697BQeFs/sXkI0ivx2lSYBkovnNKEMVZbfnLWqRvO/
	 9l6bJswSbn2bQZd3eErg2Pm1AxxeBWPkJOCjEk0EXB2fXajAUx4ONtem7kB8VJW6vq
	 XQ23Q3bb4ZA09XH1CKghVm4AwidxI9c8vdtrI5SxztQL+k311dbA5V6NbuFqeiLy7z
	 CUtEjrbJUdvBSxD8PFnnAenaY6/Py5J9GDBnVApqTDAmlZGEbYNFkLxn2yK8mPAzoH
	 TapqEG0z8v37Q==
Date: Sat, 5 Dec 2026 15:21:15 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Shaunak Datar <shaunakkdatar@gmail.com>
Cc: lee@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, nicolas.ferre@microchip.com, alexandre.belloni@bootlin.com, 
	claudiu.beznea@tuxon.dev, devicetree@vger.kernel.org, mfd@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] dt-bindings: mfd: atmel,at91sam9260-smc: Convert to DT
 schema
Message-ID: <20261205-comical-adept-guan-2eaef7@quoll>
References: <20261204213115.366227-1-shaunakkdatar@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204213115.366227-1-shaunakkdatar@gmail.com>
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 03:01:15AM +0530, Shaunak Datar wrote:
> Convert the Atmel SMC binding to DT Schema format.
> 
> Changes during conversion:
> - Add the "atmel,at91sam9260-smc" fallback for sam9x60, as used in DTS
> - Add "simple-mfd", interrupts, clocks, #address-cells, #size-cells,
>   ranges and the ecc-engine child node, as used on sama5 SoCs
> 
> Signed-off-by: Shaunak Datar <shaunakkdatar@gmail.com>
> ---
>  .../bindings/mfd/atmel,at91sam9260-smc.yaml   | 105 ++++++++++++++++++
>  .../devicetree/bindings/mfd/atmel-smc.txt     |  22 ----
>  2 files changed, 105 insertions(+), 22 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
>  delete mode 100644 Documentation/devicetree/bindings/mfd/atmel-smc.txt
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


