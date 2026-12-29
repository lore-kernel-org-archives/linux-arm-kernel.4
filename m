Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3226606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 08:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Clihn1YT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0KndTXQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+53GnAtV9xDX4vJIYu9UvyaEHl8oL4tlqj5S3fIcvco=; b=Clihn1YT9BH5GkOQcsZj/llrUq
	rgwjQArXC5ieEDpzsQn0XqJpnhAIQNvG9TylBkw1/DULGyLbnoFwnm+pX6XHApgd/X5HOEiUosg+g
	oa/f/0s18V/xLu5tiiC0eyvp4NSr0EXT4cAx0EJ8g+qIHWjv1q9P9hBymliTWrPt0CYjapaIfPOlw
	hdBznPGA7ZpyJPeB1kEB79K+2wwhHRHp5/rjsFt1gpgfO12A0HbRWRVgGsP70P7Ej0t+khEokR8S9
	kU686svLjExmIUnp7sVFkc1hUf8unGd/gjKJOgjzt3sd9agdvLi4qvgCiKxWmpIvprXPlMa2tC3pw
	yTogVCBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSfj-00000003c3o-0TY7;
	Tue, 29 Dec 2026 08:35:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSfi-00000003c3a-1mks
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 08:35:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BE9BC43F18;
	Tue, 29 Dec 2026 08:35:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FA431F000D9;
	Tue, 29 Dec 2026 08:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798533305;
	bh=+53GnAtV9xDX4vJIYu9UvyaEHl8oL4tlqj5S3fIcvco=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V0KndTXQdcVhlHchttjtJ7yohOraN77PGpi0B8yLJu/Ydu78n7XTmPWon0sHkSgWG
	 kRV6DVAlIj9DQBW8mIwx+3ECwo/1p3OHYYxPQQRiZgSdpAm34XuajwO8GKw+FGv06A
	 sMxxTeTyprS+r3vyFP6baXbuK38PO8MbxBnGIIcSInn43gCE4p7moo+vYjzcsLdaV8
	 QpCQhgHs3nf7zDp+ffyEhZmIdN0S0p1AZQxHTNXV3xcmPDl+CjEOBA1TeFR9hFuyNA
	 lKsyZOYArVYAZa+ZuWakU7KBe0RRhep2HD73B2CMCmu7Umc4AVaax34qjZO7xAgR3U
	 BfQdV9fJkUlbg==
Date: Tue, 29 Dec 2026 09:35:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Xingjian Du <xingjian.du97@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Uwe Kleine-Koenig <u.kleine-koenig@baylibre.com>
Subject: Re: [PATCH v2 1/2] regulator: dt-bindings: add Intersil ISL6271A
Message-ID: <20261229-quick-cougar-of-cookies-dc6637@quoll>
References: <20261228-b4-series-2-isl6271a-v2-0-f2a5cc874aec@gmail.com>
 <20261228-b4-series-2-isl6271a-v2-1-f2a5cc874aec@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261228-b4-series-2-isl6271a-v2-1-f2a5cc874aec@gmail.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 28 Dec 2026 12:04:21 -0500, Xingjian Du wrote:
> Add a binding for the Intersil ISL6271A I2C voltage regulator used with
> Intel/Marvell PXA27x SoCs.
> 
> The chip provides one programmable core buck converter (core-buck,
> 0.85 V to 1.60 V in 50 mV steps) and two fixed LDO outputs (ldo1 at
> 1.1 V and ldo2 at 1.3 V).
> 
> Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>
> ---
>  .../bindings/regulator/isil,isl6271a.yaml          | 74 ++++++++++++++++++++++
>  MAINTAINERS                                        |  5 ++
>  2 files changed, 79 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





