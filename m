Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D62606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 07:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z2kTqQ+a;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUlnO1yK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lKQpI66uXMP4stp2wO5/w54EMKQWISZvv5E6BjOKBQ8=; b=z2kTqQ+aRoO5sPdcgKHUMiI4Q4
	RZ5B1dyx5czzGNsrKCxR/XLkUUNilWiH5g6ZMZmpMyqUTGftlZ+/NKNecTGHFlsE6jNTqfdmFPoxl
	7y3sG3Tj7Jcq10waf6Ub1D8sIeQrmu7H2bZBANQ8dVMCmiKoJXaBToV0KGCaj7HZAQeFoWeqoe6Uu
	b+181anZQ26FQ1AChiwlfhkkQnFJv+ADUzdEPNaPyC9xyC5HvNE/iiu/Q90wNHikk5eHRVmG0TB3V
	rXD6RBfEaKtmujKQuEGR/lPQp7ESwORwYmk+UFsKhKAR6icj/0BMLTJZVLTO+g/irIrmqorc/nR9l
	gIFYBqCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCTI-0000000B9EV-0f3i;
	Wed, 09 Dec 2026 07:52:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCTG-0000000B9EC-1v4l
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 07:52:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D3E3E40509;
	Wed,  9 Dec 2026 07:52:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4B181F00A07;
	Wed,  9 Dec 2026 07:52:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796802733;
	bh=lKQpI66uXMP4stp2wO5/w54EMKQWISZvv5E6BjOKBQ8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kUlnO1yKTwtm3cn+j1vFXRTSE3SfeMxMOO8cV2iWN/4LUtZatx0da1jVL11ySLTcK
	 U8EPFR94BHFhWu4G3hYJz2pjsFWZH/TEF6ZN/NmTULsMzBKG2mtb5haLpFwagd/C+E
	 aCb6dJSnKgNmD2gyol3q9CZ1PXD3a7AsKaKoJb7bzkT8+TGitSiEJYuUBhISM6ltYU
	 JiIqcWvKW/AL9ESOoa4q9trw84HeYKnThkO20mNmhsNV2HEYCJf6GrV2OuwbcSsacy
	 9PKS7hD7kbaIp/JevX5Qiuo7ZExH2QjN7kfc/qCUcSAyWend3D2Q0j8QhRVx+EWkgX
	 lQ2z5IDG7533g==
Date: Wed, 9 Dec 2026 08:52:09 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Alexander Dahl <ada@thorsis.com>
Cc: Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Ryan Wanner <ryan.wanner@microchip.com>, Srinivas Kandagatla <srini@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, 
	"moderated list:MICROCHIP OTPC DRIVER" <linux-arm-kernel@lists.infradead.org>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, open list <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v5 07/16] dt-bindings: nvmem: microchip-otpc: Add
 required clocks
Message-ID: <20261209-literate-majestic-oryx-f0ee0c@quoll>
References: <20261207091603.37152-1-ada@thorsis.com>
 <20261207091603.37152-8-ada@thorsis.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261207091603.37152-8-ada@thorsis.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:15:33AM +0100, Alexander Dahl wrote:
> The OTPC requires both the peripheral clock through PMC and the main RC
> oscillator.  Seemed to work without explicitly enabling those clocks on
> sama7g5 before, but did not on sam9x60.
> 
> Older datasheets were not clear and explicit about this, but recent are,
> e.g. SAMA7G5 series datasheet (DS60001765B),
> section 30.4.1 Power Management:
> 
> > The OTPC is clocked through the Power Management Controller (PMC).
> > The user must power on the main RC oscillator and enable the
> > peripheral clock of the OTPC prior to reading or writing the OTP
> > memory.
> 
> Confirmed by Microchip based on vendor internal documentation (see link).
> 
> Since these properties become required for the already-documented
> microchip,sama7g5-otpc compatible, this is an ABI break for any
> devicetree using this binding without specifying them.
> 
> Link: https://lore.kernel.org/linux-clk/ec34efc2-2051-4b8a-b5d8-6e2fd5e08c28@microchip.com/T/#u
> Signed-off-by: Alexander Dahl <ada@thorsis.com>
> ---
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


