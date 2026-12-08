Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F64606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 13:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hg7cR8Nb;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=QBcAjPtE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d3SnnfUEuVknBZVI4dK4LMTzsqd3SmeK5kCWbFIqSCQ=; b=hg7cR8NbCudyV2F36kMeqXujMY
	DyUWAi7L3FIAikw7vsA7kQmsu2p2tv0x+YG67x0SMv/M1S3js+602lxcuhpsiNXDoo9DCb3OH3rw2
	pWmg81KeWvvjINF7VIcLkg6+rQwz8je7AQbnV0vvdbtTRaGdrZoZy6YCn3LwTqUP11Zqx/V23KzEG
	/JIq6HsBu7HUABRCYzrUXhR1B1rSIZhbcYi4k/7u0VMuxiQLb0iIQZQeqjeLaBUcu75sFPMshEi+S
	RgTtAfkkYUf26CZF+7dna/HWvRhyBWNHGFPf3Rmw1REM93RzafeO+1Bv06v0m4ftiNFgXC/a4+G64
	WRpPo9iA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavGk-0000000951F-0PFW;
	Tue, 08 Dec 2026 13:30:10 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavGf-0000000950g-0Pre;
	Tue, 08 Dec 2026 13:30:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=d3SnnfUEuVknBZVI4dK4LMTzsqd3SmeK5kCWbFIqSCQ=; b=QBcAjPtETpuQ38GrYsz7hHagLe
	NVSwrszgbmRMREcdP6Y9qqiqw6neulZxhQobZDzK1DwmX+aoEg4Hkr5cJNuBYxXTVhGdkLssuvRlp
	+qkHlc/lfjL8bhSgYob99bjlOAcstBkzH4z3PB9P/IQEXCGJwp2ypAd/YIq4pos/G6vX4W3npU/Yu
	WWuGsNBEuWoy43CwyKJBVRf8PogRP1s80gr8/eU/xSWB7oQPwBSOXu0OhHON4T4EfFDJ9ExX4pBwH
	jWOsh94NbNuFAkoYG2lInr2dXlJOyrnbquWJ+ElpKrtoDf0oNEU9kn5hlReSV7+Lew0WYx8GQiJzT
	Gd29oFoA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: founder@crepuse.com
Cc: conor+dt@kernel.org, devicetree@vger.kernel.org, krzk+dt@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-rockchip@lists.infradead.org, robh@kernel.org
Subject: Re: [PATCH v2 RESEND 1/1] arm64: dts: rockchip: Enable I2C2 on UNIHIKER M10
 V1.2
Date: Tue, 08 Dec 2026 14:29:56 +0100
Message-ID: <HVay8IgeRRCIP6PwgxTrcQ@sntech.de>
In-Reply-To: <179439927406.86676.11920437995901310527.i2c2-v2-resend-1@crepuse.com>
References: <179439927405.86676.18160135777424812496.i2c2-v2-resend-0@crepuse.com>
 <179439927406.86676.11920437995901310527.i2c2-v2-resend-1@crepuse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_053005_166957_153BDFC4 
X-CRM114-Status: GOOD (  10.36  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Mittwoch, 11. November 2026, 13:14:34 Mitteleurop=C3=A4ische Normalzeit =
schrieb Mizuno Miotsuki via B4 Relay:
> From: Mizuno Miotsuki <founder@crepuse.com>
>=20
> The onboard resistive touchscreen controller is connected to I2C2.
> Enable the controller at the tested 400 kHz bus frequency. Its GPIO2_A2
> and GPIO2_A3 pinmux is provided by rk3308.dtsi.
>=20
> Keep the bus enablement separate from the touchscreen device node so
> it can be reviewed without depending on the pending NS2009 binding
> and driver. The controller-only configuration was booted on M10 V1.2
> with no NS2009 device instantiated.
>=20
> Signed-off-by: Mizuno Miotsuki <founder@crepuse.com>

please combine that with the touchscreen addition itself once that
touchscreen is ready.

I don't see the value in adding an empty i2c bus.


Heiko



