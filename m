Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7043F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 17:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lpxqf5zw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPl14CTF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r+2D6yj59hZ7HqdmiJNciPQSUyR2gEBGx8vi1e/Na04=; b=Lpxqf5zwfsenTWdQh+BF2wIZv+
	NYFSckTT2Ha715gjUoqcZ6HZWwVSC0Hkz52f3CsfwqzsC95yVosjK7xMYvyxHyAZOZSkNYeoSkOMF
	UpBV8cl+tDM9rGyA0jcuBouP7DnrsX/FSL1L1nIJkvfkOjXhdoL9jofdD/jQP2mWAkhVtuwpBDS63
	k9DKd5q9/dzfV0VG4r3IpvFw4vNBnp5Sq9tLyOGjIxOM5YEsz4VqFgDwu58wi04qwTmiLBzBh9enx
	ukR9721tucvzGJ30G3rhlZ8PDx9ZYsmF5GOdKg0E08N/8Hq5qJfqlbGW/AkLfkg0drFvjJZAsNjpR
	Sma9z2ww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlxb-0000000Br4N-2Yf8;
	Wed, 02 Dec 2026 15:09:31 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlxY-0000000Br11-2uid
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:09:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 26DA26280C;
	Wed,  2 Dec 2026 15:09:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 406D01F0092B;
	Wed,  2 Dec 2026 15:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224167;
	bh=r+2D6yj59hZ7HqdmiJNciPQSUyR2gEBGx8vi1e/Na04=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gPl14CTF2d6gcGoPqAjWC72Ae6dqqZG3fIJcHywZuNLaMnpTKCAcAiysW/Ugy7qlQ
	 aWHJjoLrbsM6Rzt41bO4LvwTXbrcSKML67okefTRM9XxYdxg/9uCmTR6QkhIYiXFeA
	 S88/ANLdiAWzNFfFgWYrM72EUYwGIeA/kdVMU+QP/FO7sYA2DSel5498vlEXw5335O
	 qI5VvBeKiCIHjpgNyIPLbz0ZllAnECg7VL2htA5AXAqjOrS4K+qk1a5Ah2fJ/Pz0dz
	 8PrFjH0oBaxmHW0/wlTgMGG1DB4OZxTnJmLabds9UC2mYmo1OHoFgVLf4ueRj+5vqI
	 JTIu+djfDmShQ==
Date: Wed, 2 Dec 2026 16:09:25 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Zi-Yu Chen <zychennvt@gmail.com>
Cc: linux-i2c@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Jacky Huang <ychuang3@nuvoton.com>, 
	Shan-Chun Hung <schung@nuvoton.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Andrew Jeffery <andrew@codeconstruct.com.au>
Subject: Re: [PATCH RESEND v12 2/3] i2c: ma35d1: Add Nuvoton MA35D1 I2C
 driver support
Message-ID: <axAxYeQGI5HEZ-yi@zenone.zhora.eu>
References: <20261130032346.1720769-1-zychennvt@gmail.com>
 <20261130032346.1720769-3-zychennvt@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130032346.1720769-3-zychennvt@gmail.com>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Zi-Yu,

...

> +	if (!device_property_read_u32(dev, "clock-frequency", &val)) {
> +		if (val != 0 && val <= MEGA)
> +			busfreq = val;
> +	}
> +	/* Calculate divider based on the current peripheral clock rate */
> +	clkdiv = DIV_ROUND_CLOSEST(clk_get_rate(i2c->clk), busfreq * 4) - 1;

I would use DIV_ROUND_UP() here: rounding the divisor to the
nearest integer can make SCL exceed the requested bus frequency.

Andi

> +	if (clkdiv < 0 || clkdiv > 0x3ff)
> +		return dev_err_probe(dev, -EINVAL, "invalid clkdiv value: %d\n",
> +				     clkdiv);

