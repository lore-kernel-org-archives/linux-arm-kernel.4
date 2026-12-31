Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7ECB606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 12:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D/OPpvmw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E13Butlo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5qMOL6QCeyOHK8+nj3imu4d7MtcppPZLrEEKRl9MP64=; b=D/OPpvmwhQiwL4
	yVo4XfPEhsR6Wo+uxl5w0Eu9IunJ9xHGEAEse+9svU3E8H5vRtVElyuXTL/sugyoaO1OI7wDqI4f1
	Q+KDBFGGN3Wb/yqwSMEPKMknnQ8ekBe+oBdAoT/cCSt2FYbqmhX1eoON0vHeEUJuBaDJLX/5ASjJO
	ggDCqKVR9jg+C6/JEEJ3k6r+4pghgyRbM5zeve/FNiAdib/UjTmFJEjEx6ex5nvRAZi8O6CiUWxt4
	6y4Uv0K2dSfK988NCH/yVbAoc1s6N34ce9OZtbuhNFsOQCtGw63AgDmd8/ao5qTorkxaonj4IxWjN
	hUfCJysxeZmvsmiih1cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjF17-000000004ko-3hOj;
	Thu, 31 Dec 2026 12:12:25 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjF16-000000004kf-1V2f
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 12:12:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5DF7F60F13;
	Thu, 31 Dec 2026 12:12:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFBEA1F000DD;
	Thu, 31 Dec 2026 12:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798719143;
	bh=5qMOL6QCeyOHK8+nj3imu4d7MtcppPZLrEEKRl9MP64=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=E13ButloPJTgI4LDfOt2gumFvEM2d+VLViW4sDAsQKIPsuOnMu8VrqBI7QDlf/A9e
	 5XKa1JjMJxFTB5SHD19MLKtz70AYwyu4S2X9Xtu7ZqyP3+9Cc2MKQdWySuNPfL6Pbr
	 bGmv1APoKVj8XSLplqss3ZBcnvOSnOMrTms45FwP7tD5c68Uie4UGlya+EdgZdKOSq
	 iAj+5yFJYN/li9VEI2oFkdvG8lfuX8hXuqD/YsEqg+9wBYlF4CW+PMpAJ0HTTRiTTy
	 ToxlxaBKC02ghJLsavXvg9a5xmxVvqrOKgHVoAJUGhfSnewFh4PY7nz3gXBmFosGP8
	 dKLSA4eacBrsg==
Date: Thu, 31 Dec 2026 12:12:12 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Cc: maoyixie.tju@gmail.com, David Lechner <dlechner@baylibre.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>, imx@lists.linux.dev, Cai
 Huoqing <cai.huoqing@linux.dev>, Sascha Hauer <s.hauer@pengutronix.de>,
 Frank Li <Frank.Li@nxp.com>, Haibo Chen <haibo.chen@nxp.com>,
 linux-arm-kernel@lists.infradead.org, linux-iio@vger.kernel.org, Fabio
 Estevam <festevam@gmail.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH] iio: adc: imx8qxp-adc: clamp the FIFO count in
 imx8qxp_adc_isr()
Message-ID: <20261231121212.4ec537f8@jic23-hlaptop>
In-Reply-To: <20261231-imx8qxp-adc-fifo-count-v1-1-ca11d576d67d@gmail.com>
References: <20261231-imx8qxp-adc-fifo-count-v1-1-ca11d576d67d@gmail.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 31 Dec 2026 14:41:20 +0800
Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org> wrote:

> From: Maoyi Xie <maoyixie.tju@gmail.com>
> 
> imx8qxp_adc_isr() reads the 5-bit FCOUNT field of the FCTRL register
> and stores that many RESFIFO entries in adc->fifo[]. The array has
> IMX8QXP_ADC_MAX_FIFO_SIZE (16) entries and is the last member of the
> private data, so a count of 17 to 31 writes up to 60 bytes past it.
> This needs an ADC that reports more than 16 entries.
> 
> Clamp the count to the size of adc->fifo.
> 
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
Sashiko is assuming that there are devices that have large fifos, but given
the naming of the define, I'm going to assume that's not true.

So applied.

> ---
> Found with a CodeQL-based static analysis tool and compile-tested only
> with W=1.
> 
> I used an LLM to help write the harness and this patch.
> ---
>  drivers/iio/adc/imx8qxp-adc.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/iio/adc/imx8qxp-adc.c b/drivers/iio/adc/imx8qxp-adc.c
> index d7cc9774359e..b5ef5cc6a87c 100644
> --- a/drivers/iio/adc/imx8qxp-adc.c
> +++ b/drivers/iio/adc/imx8qxp-adc.c
> @@ -269,6 +269,7 @@ static irqreturn_t imx8qxp_adc_isr(int irq, void *dev_id)
>  
>  	fifo_count = FIELD_GET(IMX8QXP_ADC_FCTRL_FCOUNT_MASK,
>  			       readl(adc->regs + IMX8QXP_ADR_ADC_FCTRL));
> +	fifo_count = min(fifo_count, ARRAY_SIZE(adc->fifo));
>  
>  	for (i = 0; i < fifo_count; i++)
>  		adc->fifo[i] = FIELD_GET(IMX8QXP_ADC_RESFIFO_VAL_MASK,
> 
> ---
> base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
> change-id: 20261231-imx8qxp-adc-fifo-count-68cf0f9340a6
> 
> Best regards,


