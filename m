Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0707606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tl2LkVlf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmH4N53D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gf+BSLNCpy2fTQr4R+bMNS7bvE8Rrhx2sumSoW3YFmM=; b=tl2LkVlfhQbihf0zRHvF2vNYGK
	TNRIhFKI6IiuzVYgDByJ3pMs/VDmd4An8acc6GDi/m4Iis4oU6xxP7QJRLrPH7YQhH60NKJlfVVWv
	rcyZJZDtQKMD6i0snn4NWBe2c+rHrz00cFAWOj9Bir0B57wUtrp3+MxbkuxOb14TlcBoFXVXIrY4/
	PKCS5DvbOqOQMy8CCYDLDkfINOXkrvdgHJ/WCdxDbB7pFHjBa6Lvtp3gY/RJbXrHb+Mi7h1xU5T3O
	PVGfnr1iQrG02ez7o5sms13F7NkRGdUFFg/aDfqp7g9NLMOcsPsFaXqsS+AfFem6X+qOMP9JFDmq+
	9hm3A1Kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxgo-00000009XK2-0jKn;
	Tue, 08 Dec 2026 16:05:14 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxgn-00000009XJr-29G6
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:05:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A73136269A;
	Tue,  8 Dec 2026 16:05:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 275081F00936;
	Tue,  8 Dec 2026 16:05:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745912;
	bh=gf+BSLNCpy2fTQr4R+bMNS7bvE8Rrhx2sumSoW3YFmM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZmH4N53D+jd+xSUSImn72v6cYv/kh2Ft0TZR8OpUjbitciNoky8exhtEEjtdwBLPr
	 1Gq+vora0z10VWi/gA3gjrbi/ypulUIt+Z33YCTwwlVadWjuQUT6aX56o9oFn+AnlT
	 +2OFEmkPYCM+Y6eVBxAGx7MnqTi4vYSUuyRA9LH89Y37vn/wgq0C4/pvSAZ5cm3Uob
	 Jjf+3QlXVGUPh1OiQ5/VqZG677niD0mtjjsgiebT+Y5GPtjwJWIjD/+x4giyCMhZs8
	 MGbjJmE22yxmM7T45KBAROFXI6gIDqzUjLR2Zzr6q9M/E0LyfeQj+TmR8L7ctDmKTa
	 47NRiS2UhF/Sw==
Date: Tue, 8 Dec 2026 10:05:10 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: =?utf-8?B?S3J5xaF0b2YgxIxlcm7DvQ==?= <cleverline1mc@gmail.com>
Cc: linux-stm32@st-md-mailman.stormreply.com,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Le Ray <erwan.leray@foss.st.com>,
	Fabio Estevam <festevam@gmail.com>,
	Michal Simek <michal.simek@amd.com>,
	Fugang Duan <fugang.duan@nxp.com>, linux-serial@vger.kernel.org,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Matous Hybl <hyblmatous@gmail.com>,
	Lino Sanfilippo <LinoSanfilippo@gmx.de>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Miroslav Ondra <ondra@faster.cz>,
	Markus Probst <markus.probst@posteo.de>,
	Frank Li <Frank.Li@nxp.com>, linux-arm-kernel@lists.infradead.org,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Radu Pirea <radu_nicolae.pirea@upb.ro>,
	linux-kernel@vger.kernel.org, Jiri Slaby <jirislaby@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Richard Genoud <richard.genoud@bootlin.com>, imx@lists.linux.dev,
	devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	linux-spi@vger.kernel.org,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>
Subject: Re: [PATCH v2] dt-bindings: serial: Move rs485.yaml reference to
 serial.yaml
Message-ID: <179674590976.432675.18425873207809287611.robh@kernel.org>
References: <20261201-pl011-rs485-v2-1-35dd1fdf6d97@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201-pl011-rs485-v2-1-35dd1fdf6d97@gmail.com>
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
X-Spam-Status: No, score=-21.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 01 Dec 2026 08:32:29 +0100, Kryštof Černý wrote:
> RS-485 support is not specific to a particular UART. The rs485.yaml
> properties describe the transceiver attached to the UART and how it is
> wired, so a UART binding should not need to opt in to them, whether its
> driver supports RS-485 or not.
> 
> Reference rs485.yaml from serial.yaml and drop the now redundant
> references from the bindings that included it next to serial.yaml.
> UART bindings that reference only serial.yaml, such as arm,pl011, now
> accept the RS-485 properties; dtbs_check rejected
> linux,rs485-enabled-at-boot-time on the PL011 UARTs of a BCM2711 board
> used for RS-485.
> 
> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
> ---
> dtbs_check rejects RS-485 properties such as
> linux,rs485-enabled-at-boot-time on PL011 UARTs, although the driver
> supports RS-485. As Rob suggested on v1, the properties are not specific
> to a UART, so reference rs485.yaml from serial.yaml instead of from the
> individual bindings. Thanks for the suggestion.
> 
> An AI assistant (Claude) helped write the commit message and this
> cover letter, following the commit-message, find-fixes and stable-tag
> skills from Sasha Levin's agents branch
> (git://git.kernel.org/pub/scm/linux/kernel/git/sashal/linux.git agents,
> d8d07dd58c62).
> ---
> Changes in v2:
> - Reference rs485.yaml from serial.yaml instead of pl011.yaml and drop
>   the now redundant references from the other serial bindings (Rob)
> - v1 subject was "dt-bindings: serial: pl011: Reference rs485.yaml"
> - Drop the Fixes tag
> - Link to v1: https://patch.msgid.link/20261121-pl011-rs485-v1-1-0d18008f4a12@gmail.com
> ---
>  Documentation/devicetree/bindings/serial/8250_omap.yaml        | 1 -
>  Documentation/devicetree/bindings/serial/atmel,at91-usart.yaml | 1 -
>  Documentation/devicetree/bindings/serial/cdns,uart.yaml        | 1 -
>  Documentation/devicetree/bindings/serial/fsl-imx-uart.yaml     | 1 -
>  Documentation/devicetree/bindings/serial/fsl-lpuart.yaml       | 1 -
>  Documentation/devicetree/bindings/serial/maxim,max310x.yaml    | 2 --
>  Documentation/devicetree/bindings/serial/nxp,sc16is7xx.yaml    | 1 -
>  Documentation/devicetree/bindings/serial/serial.yaml           | 2 ++
>  Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 -
>  Documentation/devicetree/bindings/serial/st,stm32-uart.yaml    | 1 -
>  10 files changed, 2 insertions(+), 10 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


