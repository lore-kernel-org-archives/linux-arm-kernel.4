Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EEB3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a4j1J/1R;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uEtd+dnk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yGZhz2S6YDCtlyAbyUnAyYhjZU8tghvX5tx1HStS9Tk=; b=a4j1J/1RdjmWsm
	xd5dAdWJ4+mmn9qobY4uKkWPskFzJfZkBnj8FG9sFgCLsPIkHE7Ug+4/qokH3FViZ+9sULj/QpRfk
	j9FttyPpk47cQFJPPHAs62kwOLUncnv9zdk7OIb7zE/vwvYPPybxz2QsnUZlFIQe3Zr50gRfcUQvc
	skWj6GnjcbVB0sI1uCVh9Nbpkq2gbAi0w6MGGpGVXsIDCTbJ1HppXTuwz2BLF/rWVZWRu+JgBKiwS
	Jrc9HbF0o+EEUV1NsFxatUZJfhUK0zvSDpbtBbro6q9BF4ognIdOqHwLXtKCfKHLRJZtitYM1XP9r
	AtCJMiyn8RFWymbU8xzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxth-00000000Qnq-37aY;
	Fri, 11 Dec 2026 10:30:41 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxtd-00000000Qke-0s5L
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 10:30:39 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id ADCD71476;
	Fri, 11 Dec 2026 02:30:32 -0800 (PST)
Received: from [192.168.178.23] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 226623F86F;
	Fri, 11 Dec 2026 02:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796985035; bh=Affp5QlkZNAnG28ikVCeJgXZAJuhPTUdFnrP9wRZxvQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=uEtd+dnkIquxFoHp5ur+AkRuZjTp2sdqCywZdm8hWhj6uWioNv82zRevW1A1cUVWg
	 7K5bb0Lt2xD6AVYswug2WxRjUe9klKr6ilkh/C0mb+bG1+JbPFBvh+YvmftzmMgmVH
	 wSuQ+VJbSORJjNxUHQcE1SNN1xQFKUgJUp64L8tE=
Message-ID: <9cade694-e474-4636-9022-85f5e2b8b414@arm.com>
Date: Fri, 11 Dec 2026 11:30:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] pinctrl: sunxi: use new disabled mux value on NCAT3
 controllers
To: Alastair D'Silva <alastair@d-silva.org>, Linus Walleij
 <linusw@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>
Cc: linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261211090257.3110337-1-alastair@d-silva.org>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261211090257.3110337-1-alastair@d-silva.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_023037_302378_EC584C60 
X-CRM114-Status: GOOD (  16.19  )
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

On 12/11/26 10:02, Alastair D'Silva wrote:
> NCAT3 pin controllers (such as Allwinner A733) use 0xf
> (SUN4I_FUNC_DISABLED_NEW) as the reset pin mux value, matching NCAT2.
> 
> sunxi_pinctrl_irq_request_resources() only checks
> SUNXI_PINCTRL_NCAT2_REG_LAYOUT when selecting disabled_mux. On NCAT3,
> it compares against SUN4I_FUNC_DISABLED_OLD (0x7), leaves reset pins
> disabled, and fails gpiochip_lock_as_irq() with -ENODEV.
> 
> Check SUNXI_PINCTRL_NCAT3_REG_LAYOUT alongside
> SUNXI_PINCTRL_NCAT2_REG_LAYOUT so reset pins switch to GPIO input
> before locking as IRQs.

Ah, indeed, good catch!

> Fixes: 3fa025dfe1e7 ("pinctrl: sunxi: support A733 generation MMIO register layout")
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>

Reviewed-by: Andre Przywara <andre.przywara@arm.com>

Cheers,
Andre

> ---
> Discovery & testing:
> Discovered on OrangePi 4 Pro V1.3.2 (Allwinner A733) when requesting an
> IRQ on reset-muxed PD9 (HW IRQ 73, PD_CFG1 reset mux 0xf) for the
> HYM8563 RTC.
> 
> Before:
>    gpio gpiochip1: (2000000.pinctrl): gpiochip_lock_as_irq: cannot get GPIO direction
>    sun60i-a733-pinctrl 2000000.pinctrl: unable to lock HW IRQ 73 for IRQ
>    rtc-hym8563 1-0051: irq 195 request failed, -19
> 
> After (arm64 build on OrangePi 4 Pro V1.3.2):
>    PD9 switches from reset mux 0xf to GPIO input, locks as IRQ 195
>    (sunxi_pio_level, HW IRQ 73), muxes to EINT (0xe), and rtc-hym8563
>    probes cleanly.
> 
>   drivers/pinctrl/sunxi/pinctrl-sunxi.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.c b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
> index 44495de02573..b33503ebf063 100644
> --- a/drivers/pinctrl/sunxi/pinctrl-sunxi.c
> +++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
> @@ -1137,7 +1137,8 @@ static int sunxi_pinctrl_irq_request_resources(struct irq_data *d)
>   	muxval = (readl(pctl->membase + reg) & mask) >> shift;
>   
>   	/* Change muxing to GPIO INPUT mode if at reset value */
> -	if (pctl->flags & SUNXI_PINCTRL_NCAT2_REG_LAYOUT)
> +	if (pctl->flags & (SUNXI_PINCTRL_NCAT2_REG_LAYOUT |
> +			   SUNXI_PINCTRL_NCAT3_REG_LAYOUT))
>   		disabled_mux = SUN4I_FUNC_DISABLED_NEW;
>   	else
>   		disabled_mux = SUN4I_FUNC_DISABLED_OLD;
> 
> base-commit: 0caf783ff13f7742f816097f9beab830026a5983


