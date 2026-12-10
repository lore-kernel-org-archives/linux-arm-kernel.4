Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2D9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EmeULjCT;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fuV/zPep
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RaOnGgR0KSUBHJM6O/5c3oCTnyx52ynL84kCMBJL0Vo=; b=EmeULjCTDTHoQM
	E7/xaQSol5QZ4hj41f/se/ZYFb84HctiD5VPJyx7aMdzsUlKBDOEDueuth/TXY2BjogO9YOA2+RuF
	S4zMscCin3EG7E8+BIV9z6xKrEylIFIcCSQZJnk46LzUn1uwZl7JFrfH0cgWIkfv5BwUA5brRXUwn
	WnbmhjEaXFASlMI/8lazfXpeZ0W9a2jTjArIpwLtij6eRV6ezvxcSr5eDajsOQB3S4r5mQhs6I7Kx
	svnKvJe2zhctoiqs9jBVUeAyu0ry1SCX9czXk0DjjVTaCkb9yffud83E8qKeZXx/omN+M6LqWLr+M
	GSbFuRLvrGMknRvCryOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbebp-0000000FLSn-1vXR;
	Thu, 10 Dec 2026 13:54:57 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbebm-0000000FLRD-1UBu
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:54:55 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A292E1476;
	Thu, 10 Dec 2026 05:54:48 -0800 (PST)
Received: from [192.168.178.23] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A88623F7B4;
	Thu, 10 Dec 2026 05:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796910891; bh=V/bkc28xkmmjr8VUr5Bc2JGDZgZRSI5oyO6JHO5TOec=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=fuV/zPepKPW9AtwKwKnggXkkldvaV/iNRg+6fk+RINEyzi1mVH6XDhfRf/OEa8Mla
	 9N+zJ+Vqs1yQ7WrdMIN9Nel6KiFWCj1LQSNCqkNWlT8zAdRAGMpuHlLac3a5NdJchY
	 DdvxjLNQH/qldPXdPHhFpgl7JS+2nxp50xBQXPjY=
Message-ID: <fe139625-2482-49d4-870a-71ae80ad491d@arm.com>
Date: Thu, 10 Dec 2026 14:54:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] pinctrl: sunxi: request the per-bank supply optionally
To: Yang Siyuan <hsyysy@163.com>, Linus Walleij <linusw@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>,
 linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261117091944.12082-1-hsyysy@163.com>
 <20261117231807.264348-1-hsyysy@163.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261117231807.264348-1-hsyysy@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_055454_563634_9B0063A6 
X-CRM114-Status: GOOD (  32.75  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

sorry for the delay, somehow the original message never reached my 
inbox. I saw the LinusW applied them already, but anyway ...

On 11/18/26 00:18, Yang Siyuan wrote:
> The per-bank "vcc-pX" supplies are optional in the device tree: the
> binding documents them, but notes that many boards do not describe them.
> sunxi_pmx_request() uses regulator_get() anyway, so the regulator core
> falls back to a dummy regulator and warns for every bank that has no
> supply:
> 
>    sun50i-h616-r-pinctrl 7022000.pinctrl: supply vcc-pl not found, using
>    dummy regulator

And this in intended: every pin group should have its supply specified. 
Missing this was apparently not too critical in previous SoCs, but in 
newer SoC we hit issues with the voltage withstand mode being programmed 
incorrectly, leading to broken functionality. For instance on A523 
boards having the supply for PortC or not makes the difference between 
the eMMC working or not, same with some board's Ethernet.

So I don't think it's a good idea to just drop the warning: yes, we get 
warnings, but this gives an incentive to people to provide the right 
supply regulator.

> The H616 R_PIO is such a controller, and its PL0/PL1 pins drive the
> R_I2C bus, so every H616 board hits the warning during boot.

PortL is indeed the only problematic one: since that typically drives 
the PMIC, and the PMIC provides the voltage, this provides a circular 
dependency. We have this in the comments of most DTs.

So if this somewhat unavoidable message bothers you, can't you simply 
provide a dummy fixed regulator with the right voltage, to silence that 
message? And document the reason with a comment in the DT? Should we 
indeed do this for all boards' DTs?

Or does someone have a clever idea how to fix this problem in a better way?

Cheers,
Andre.

P.S. I just test-booted my OrangePi Zero3 with vcc-pl-supply pointing to 
ALDO1, and it worked without complaints, actually, though I don't 
understand why. Have you tried supplying a vcc-pl-supply from the PMIC? 
Does it really fail probing both the pinctrl and PMIC then, effectively 
breaking the system?

> Use of_regulator_get_optional() instead.  A bank supply that is described
> in the device tree is still acquired and enabled, as it powers the
> physical VCC-Px rail, but one that is absent is skipped without a
> warning.
> 
> The OF-only lookup matters here: regulator_get_optional() also falls back
> to a global regulator-name lookup, which could bind a regulator that
> merely shares the name with an absent bank supply and is not the supply
> of this bank.
> 
> Skip the free path for a bank that never obtained a supply, so the
> refcount is only decremented when it was incremented.
> 
> Signed-off-by: Yang Siyuan <hsyysy@163.com>
> ---
> Changes in v4:
> - Drop the supply_absent flag and the early return that tested it.  The
>    result of the OF lookup cannot change at runtime, so repeating it for
>    every pin request is harmless and caching it only complicated the code.
>    Suggested by Jernej Skrabec.
> - Link to v3: https://lore.kernel.org/linux-gpio/20261117091944.12082-1-hsyysy@163.com/
> 
>   drivers/pinctrl/sunxi/pinctrl-sunxi.c | 21 +++++++++++++++++++--
>   1 file changed, 19 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.c b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
> index 31cd142..1fcab0d 100644
> --- a/drivers/pinctrl/sunxi/pinctrl-sunxi.c
> +++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
> @@ -912,6 +912,7 @@ static int sunxi_pmx_request(struct pinctrl_dev *pctldev, unsigned offset)
>   	unsigned short bank_offset = bank - pctl->desc->pin_base /
>   					    PINS_PER_BANK;
>   	struct sunxi_pinctrl_regulator *s_reg = &pctl->regulators[bank_offset];
> +	struct device_node *np = dev_of_node(pctl->dev);
>   	struct regulator *reg = s_reg->regulator;
>   	char supply[16];
>   	int ret;
> @@ -924,12 +925,24 @@ static int sunxi_pmx_request(struct pinctrl_dev *pctldev, unsigned offset)
>   		return 0;
>   	}
>   
> +	if (!np)
> +		return 0;
> +
>   	snprintf(supply, sizeof(supply), "vcc-p%c", 'a' + bank);
> -	reg = regulator_get(pctl->dev, supply);
> -	if (IS_ERR(reg))
> +	/*
> +	 * Use the OF-only lookup: regulator_get_optional() also falls back to
> +	 * a global regulator-name lookup and could bind a same-named
> +	 * regulator that is not the supply of this bank.
> +	 */
> +	reg = of_regulator_get_optional(pctl->dev, np, supply);
> +	if (IS_ERR(reg)) {
> +		if (PTR_ERR(reg) == -ENODEV)
> +			return 0;
> +
>   		return dev_err_probe(pctl->dev, PTR_ERR(reg),
>   				     "Couldn't get bank P%c regulator\n",
>   				     'A' + bank);
> +	}
>   
>   	ret = regulator_enable(reg);
>   	if (ret) {
> @@ -959,6 +972,10 @@ static int sunxi_pmx_free(struct pinctrl_dev *pctldev, unsigned offset)
>   					    PINS_PER_BANK;
>   	struct sunxi_pinctrl_regulator *s_reg = &pctl->regulators[bank_offset];
>   
> +	/* The per-bank supply is optional, so this bank may not have one. */
> +	if (!s_reg->regulator)
> +		return 0;
> +
>   	if (!refcount_dec_and_test(&s_reg->refcount))
>   		return 0;
>   
> base-commit: 091b06388b117fefdcb63336ac09956a4914b961


