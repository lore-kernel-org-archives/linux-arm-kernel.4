Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D175606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 07:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k5ZMSz90;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=en/6Drz6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jQUuJzD/D44TBT20qjYLVKOU+AbfnsZXBap4Zu8TcE8=; b=k5ZMSz90Ui1NFP
	fcebUTBeQa11IZtqXFnD9/gohgIUSZ17icmURgqkCUQuMtZdlbqIq6vHq5g4N2n+RrunnCsmDawfH
	KO2SbLH61gP60Yq5QjDo+AfN1OP0GsTH4hQ95m68PGZ/9NfqTvaYVuRlst6a+ot1+WPbkaUM0jWDZ
	0f3xGq9JVVrBECSBNmSyOg7b4pFuJpPOZTzO2F/0x8yscdPJ6lkjqmZz6CGayqdD58S1s9hp6sjkS
	DIBwDVNLLyaKw+4SFhJ2+wEcj6C2MS2WFQF5Oc3XHMDsArWBF9rApqiIj1aw03Ah9m622pOsW72i5
	fqWCoI6UzSzZfKArokwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0pA-0000000DilF-1wLK;
	Thu, 03 Dec 2026 07:01:48 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0p7-0000000DikW-33Hi
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 07:01:47 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id E96C8403AD;
	Thu,  3 Dec 2026 18:01:35 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796281296;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jQUuJzD/D44TBT20qjYLVKOU+AbfnsZXBap4Zu8TcE8=;
	b=en/6Drz6DTt5A913PUpwoy5hdanKTugzkObzZSRbj5T2hWEAFkyq/lsW4fmNu9G81s5suf
	5ASrTVoul3sr8x5eMjUCv9IZMkGTNj21bDzSxZSBVqDs1m7RxkE6IZBTpnFhxAn6fd5bvf
	N8gqSYZwLlX1Tjl+5BuQsRTOirQ+D57a1n8FMvuVpRIXRYPfzO6FYqjqNjqjgmb867Rjlh
	nvB0VeslLh8UyjpZnJOeGZdbpPwDuS34/bRpAmqg1Qub3+Xdpj/sVYq6MMm+b3hd2GFVov
	XB6TkfbD1J7shK3zIgOW0PEvIy97Dtw2hQ618bqjbmDtvMv5NagiDHAgVNLJbg==
From: Alastair D'Silva <alastair@d-silva.org>
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Norman Herms <dockseed@proton.me>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH v4 1/3] pinctrl: sunxi: dt: number the IRQ banks from the first one that has IRQs
Date: Thu,  3 Dec 2026 18:01:35 +1100
Message-ID: <20261203070135.3740142-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203024338.13729-2-pmazzini@gmail.com>
References: <20261203024338.13729-1-pmazzini@gmail.com> <20261203024338.13729-2-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_230146_215365_367BEC1D 
X-CRM114-Status: GOOD (  25.85  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu,  3 Dec 2026 02:43:35 +0000, Pablo Mazzini <pmazzini@gmail.com> wrote:
> prepare_function_table() starts counting the IRQ banks at bank 0, so
> on SoCs without PortA the first IRQ bank gets number 1. On the A523
> and A733 this numbers PB to PK as 1 to 10, and PK is written past the
> end of irq_array. Start counting at -1 instead, so that the IRQ banks
> match the interrupts in the DT.
>
> irq_bank_map then maps them to the hardware, and both SoCs need one
> for different reasons. The A523 does not implement PortA, but has IRQ
> registers for it, which its map skips. The A733 uses the NCAT3 layout,
> where the IRQ registers are part of the GPIO bank registers, so its
> map gives the GPIO bank. Apply the map to that layout too, which so
> far ignored it.
>
> Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
> Tested-by: Norman Herms <dockseed@proton.me> # Radxa Cubie A7S (A733)
> Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
> Tested-by: Alastair D'Silva <alastair@d-silva.org> # OrangePi 4 Pro
> ---
>  drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c | 6 +++++-
>  drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c | 6 +++++-
>  drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c    | 4 ++--
>  drivers/pinctrl/sunxi/pinctrl-sunxi.h       | 7 ++++---
>  4 files changed, 16 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c b/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
> index 001bd42afa3e..9ebe0136d736 100644
> --- a/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
> +++ b/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
> @@ -17,7 +17,11 @@ static const u8 a523_nr_bank_pins[SUNXI_PINCTRL_MAX_BANKS] =
>  /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
>  	{  0, 15, 17, 24, 16,  7, 15, 20, 17, 28, 24 };
>  
> -static const unsigned int a523_irq_bank_map[] = { 0, 1, 2, 3, 4, 5, 6, 7, 8, 9 };
> +/*
> + * The A523 does not implement PortA, but has IRQ registers for it, so
> + * the map has to skip them.
> + */
> +static const unsigned int a523_irq_bank_map[] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 };
>  
>  static const u8 a523_irq_bank_muxes[SUNXI_PINCTRL_MAX_BANKS] =
>  /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
> diff --git a/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c b/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
> index 456d9170c2a2..1540a8420e13 100644
> --- a/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
> +++ b/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
> @@ -21,8 +21,12 @@ static const u8 a733_irq_bank_muxes[SUNXI_PINCTRL_MAX_BANKS] =
>  /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
>  	{  0, 14, 14, 14, 14, 14, 14, 14, 14, 14, 14};
>  
> +/* Maps from the interrupts in the DT to the GPIO banks. */
> +static const unsigned int a733_irq_bank_map[] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 };
> +
>  static struct sunxi_pinctrl_desc a733_pinctrl_data = {
> -	.irq_banks = 10,
> +	.irq_banks = ARRAY_SIZE(a733_irq_bank_map),
> +	.irq_bank_map = a733_irq_bank_map,
>  	.io_bias_cfg_variant = BIAS_VOLTAGE_PIO_POW_MODE_SEL,
>  };
>  
> diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c b/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
> index aeaf5534cf80..ea90eb28d9e7 100644
> --- a/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
> +++ b/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
> @@ -208,8 +208,8 @@ static int prepare_function_table(struct device *dev, struct device_node *pnode,
>  	 * Assign the function's memory and fill in GPIOs, IRQ and a sentinel.
>  	 * The extra functions will be filled in later.
>  	 */
> -	irq_bank = 0;
> -	last_bank = 0;
> +	irq_bank = -1;
> +	last_bank = -1;
>  	for (i = 0; i < npins; i++) {
>  		struct sunxi_desc_pin *pin = &pins[i];
>  		int bank = (pin->pin.number - pin_base) / PINS_PER_BANK;
> diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.h b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
> index 7c2f29e75519..09ebf67767c0 100644
> --- a/drivers/pinctrl/sunxi/pinctrl-sunxi.h
> +++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
> @@ -257,12 +257,13 @@ static inline u32 sunxi_irq_hw_bank_num(const struct sunxi_pinctrl_desc *desc,
>  
>  static inline u32 sunxi_irq_base_reg(const struct sunxi_pinctrl *pctl, u16 bank)
>  {
> +	u32 hw_bank = sunxi_irq_hw_bank_num(pctl->desc, bank);
> +
>  	if (pctl->flags & SUNXI_PINCTRL_NCAT3_REG_LAYOUT)
> -		return pctl->bank_offset + bank * pctl->bank_mem_size +
> +		return pctl->bank_offset + hw_bank * pctl->bank_mem_size +
>  		       A733_IRQ_REGS_OFFSET;
>  
> -	return IRQ_REGS_OFFSET +
> -	       sunxi_irq_hw_bank_num(pctl->desc, bank) * IRQ_MEM_SIZE;
> +	return IRQ_REGS_OFFSET + hw_bank * IRQ_MEM_SIZE;
>  }
>  
>  static inline u32 sunxi_irq_cfg_reg(const struct sunxi_pinctrl *pctl,
> -- 
> 2.52.1
>

Re-tested v4 on Xunlong OrangePi 4 Pro V1.3.2 (Allwinner A733):
- Both pinctrl controllers (2000000.pinctrl and 7025000.pinctrl) probe.
- MMC0 card-detect on PF6 (sunxi_pio_edge 134) fires on card insertion
  and hot-probes mmcblk0.
- Bridged PL6 -> PL7 on the 40-pin header via /sys/class/gpio with
  edge=both on PL7; toggling PL6 0 -> 1 -> 0 -> 1 fired 3 interrupts on
  sunxi_pio_edge 7.

Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Tested-by: Alastair D'Silva <alastair@d-silva.org> # OrangePi 4 Pro

