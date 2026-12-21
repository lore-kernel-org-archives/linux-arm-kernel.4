Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94975606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 00:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vLxgnYaS;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QGUgxlZ7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=duJJr3PiaCBR5pPtzK2KjqEmRhCUmeswrEMzVKg01DI=; b=vLxgnYaSh4qniN
	4ttRRTLzrTDGIO2EXfFvfhgg1t3N1MCpp6DVsh9reFg0MIrpmTY05GjetOr9S7vRcz/8JvSw2FWal
	znOMuUHFT9NVmpuSMhSgE45JpdzhGACRLRkCCKwCutOdNwtMqHRF/xUZ7ZqTDoBw6ERcN6gxWA7v3
	7UUmjuQ4X4ltQEUaHmvFFrUBk9H1wUmaGjkFhZcV5SYEKXfkU8EJtGFfgLRl2TrcIOix+rrUVH/iN
	dGktcaRrCW4GilV6egair7mkiLm0Y7GOdK9pOBG3igDB3hUQXR0Tx/mqo+sisy3WTP0PkHYBeOFxg
	hnKKSEZJocfH7VWrHs+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfROG-00000006zwe-2OkV;
	Mon, 21 Dec 2026 00:36:36 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfROC-00000006ztZ-01HU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 00:36:33 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AB3821477;
	Sun, 20 Dec 2026 16:36:27 -0800 (PST)
Received: from ryzen.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3035E3F85F;
	Sun, 20 Dec 2026 16:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797813390; bh=zBnewUpmIc5iMPKIEiuRNyM01NSN7N4UBKSiMU2KdBA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=QGUgxlZ7+4czuEm8g79au/VaTsrv3N0YFWzkGpNrp3FO1Z0Ian++BYsdVgOGG3Sm4
	 74Jcksivm+zaZrmpMSG3hAkIKLZZTHiQTSk+yQVoTV+0p0s+jwnydR+ZId4Hi9FBxv
	 TBGguv584XY1+f3wMO9mFqFR1L3D5Dk5cz/FRGXU=
Date: Mon, 21 Dec 2026 01:35:56 +0100
From: Andre Przywara <andre.przywara@arm.com>
To: Alexander Sverdlin <alexander.sverdlin@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, Stephen
 Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome
 Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/6] clk: sunxi-ng: a100: Allow audio codec clocks to
 set parent rate
Message-ID: <20261221013556.56e8d513@ryzen.lan>
In-Reply-To: <20261219203215.343285-3-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
	<20261219203215.343285-3-alexander.sverdlin@gmail.com>
Organization: Arm Ltd.
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.31; x86_64-slackware-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_163632_094470_A59C2BB2 
X-CRM114-Status: GOOD (  15.12  )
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 19 Dec 2026 21:32:05 +0100
Alexander Sverdlin <alexander.sverdlin@gmail.com> wrote:

Hi,

> The audio codec needs 24.576 MHz on its DAC and ADC module clocks for the
> 48 kHz family of sample rates and 22.5792 MHz for the 44.1 kHz family.

This explanation seems a bit incomplete? Maybe add a sentence about
that the mux clock alone cannot provide those frequencies, and we need
to access the parent PLL to program the right rate.

> 
> Set CLK_SET_RATE_PARENT on both clocks, as already done for the I2S module
> clocks of this SoC.
> 
> Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>

But the change itself is correct:

Reviewed-by: Andre Przywara <andre.przywara@arm.com>

Cheers,
Andre

> ---
>  drivers/clk/sunxi-ng/ccu-sun50i-a100.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/clk/sunxi-ng/ccu-sun50i-a100.c b/drivers/clk/sunxi-ng/ccu-sun50i-a100.c
> index 1f81c7ac41af4..1883b2508d65b 100644
> --- a/drivers/clk/sunxi-ng/ccu-sun50i-a100.c
> +++ b/drivers/clk/sunxi-ng/ccu-sun50i-a100.c
> @@ -616,14 +616,14 @@ static SUNXI_CCU_M_WITH_MUX_GATE(audio_codec_dac_clk, "audio-codec-dac",
>  				 0, 4,		/* M */
>  				 24, 2,		/* mux */
>  				 BIT(31),	/* gate */
> -				 0);
> +				 CLK_SET_RATE_PARENT);
>  
>  static SUNXI_CCU_M_WITH_MUX_GATE(audio_codec_adc_clk, "audio-codec-adc",
>  				 audio_parents, 0xa54,
>  				 0, 4,		/* M */
>  				 24, 2,		/* mux */
>  				 BIT(31),	/* gate */
> -				 0);
> +				 CLK_SET_RATE_PARENT);
>  
>  static SUNXI_CCU_M_WITH_MUX_GATE(audio_codec_4x_clk, "audio-codec-4x",
>  				 audio_parents, 0xa58,


