Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65AEA606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 00:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KBit0ihA;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=FgrJ29DO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e0KgQaQqau9ssIa/cRG7m+We/9rIzz3R17kfNUKLh8w=; b=KBit0ihAF8FML3
	h1S7LP9QUe/QVtAkyfguM/vVzSgEtNCdcKqPlJ/fBiiRsrm+InEaVnGbu5+5bR2xRwk2jHUdyJ34x
	BqRuYSmNfD96hqCvtF3huLgHLxh08Tpf9B+6R2FlhnG0WICVrfZvVZlFmcYCjpc68w6yBQOCWWqfF
	uCAO858RUH+fNOdw+hk0Uc2ZW1JrNiC2GgVDZHnJeoPNcdTBoxsrwyqjwh68Ol0lcboNrGKi/oEFl
	cgbv63qYULBIlRj9X4cGWQB3mRNZcyhIeRhvME5GJ/ap4/ol+OiExqv9IuURgPtOgbIulH+ejr3/d
	KLvWZfooC8iZ8iQplJ4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaijQ-00000007n6D-0Pyn;
	Tue, 08 Dec 2026 00:06:56 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaijN-00000007n5m-3KMM;
	Tue, 08 Dec 2026 00:06:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=e0KgQaQqau9ssIa/cRG7m+We/9rIzz3R17kfNUKLh8w=; b=FgrJ29DONuEx1LA2MtMHNMiPRQ
	4aBwDXj3kG+w9w4c2y2p/6KcTEB7IgIgOhnhdNhTbY5MFJYSbdUjO08CXAFfPHp8/PRDhbngH6ze4
	1v1h87kmrjV5XzAnmlPl5sDhp5JdBPD3s8+Ji21uirLnMa0b6x+9K5M71H6kteeVZ/VhgkZN6jccE
	2UBqVFgSSgwc+HUQUTFI9JA2PmtULrr66WRIBMIr7CNFBUX5Or5WCioNhssP0FVvmwhTA3P0WA+OX
	MEXN42zJaRbv0nlihYrO/KFp2yFPfuJFxlwMdBfIHxvvmA9cA/22w9vv+nlueLebmAIXEM7HVSYzx
	fdOZiAhw==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stefan Nagy <stefan.nagy@ixypsilon.net>,
	Dragan Simic <dsimic@manjaro.org>,
	Igor Velkov <iav@iav.lv>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: Lower the SPI flash frequency on ROCK Pi 4A/B/C
Date: Tue,  8 Dec 2026 00:41:27 +0100
Message-ID: <179668688572.2247511.531007898140373486.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202-rp4-spi-10mhz-v1-1-1aaeeee61442@iav.lv>
References: <20261202-rp4-spi-10mhz-v1-1-1aaeeee61442@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_160653_841645_24375AF6 
X-CRM114-Status: GOOD (  13.34  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 02 Dec 2026 07:30:37 +0000, Igor Velkov wrote:
> On a ROCK Pi 4A (XTX XT25F32B flash) running v7.4-rc3, reads from the
> SPI NOR flash come back corrupted from 16.5 MHz up. With clk_spi1 at
> 198 MHz, three reads at each of 9.9, 12.4 and 14.1 MHz match a 4 MiB
> test image written at 9.9 MHz byte for byte; at 16.5 MHz every read
> differs from it in 90k to 450k bytes, and at 24.75 and 33 MHz the JEDEC
> ID reads as ff, so the flash is not probed. spi-rockchip caps the bus
> clock at 50 MHz and divides clk_spi1 by an even number, so the 108 MHz
> now in the device tree becomes 49.5 MHz. Raising the drive strength of
> the SPI pins to 12 mA, or setting rx-sample-delay-ns on the controller
> (5 to 45 ns), does not make 16.5 MHz reliable.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: rockchip: Lower the SPI flash frequency on ROCK Pi 4A/B/C
      commit: 4293115a530807c207cc9a771b2d70e45b13a6bb

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

