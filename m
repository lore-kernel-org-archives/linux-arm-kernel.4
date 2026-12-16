Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FB0606A326
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 14:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0XRJCave;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=XSjQGC31;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=DbjO1LMz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c0LtgWqxf74lTO7Ba7Slx5woh1FI06yWbMZwFdrIBuo=; b=0XRJCavebJYJgJeseLAnMCECDQ
	2rtJ8XZdQcL6GBDZB7bTyHi1sNlYR4/t1iYwD7ZqZLrbdPNpifQ2CPnSF9ykEDgF6bSbRhsWz5eiJ
	3Gw7/IhlDrzJVhxe9YyWZDMB+d63wOk9h+MJaTGqG/cnq0pHVrzsohysHbMjhD3tzjs8k++jJvuVC
	bE1t3hr69VpI9OpDmjNpASdgwQq8/aF2nKvtEgMYnkET9C3yPXw8kFc4tk9deT0q5nl305jjn4s5M
	oteNsPkfeOR+8MFaaAPI7JctTH8jnCzvsxIBbGN4yLYbssxGJhh/Uu6UZQ4vBgdYdG3yYlBn7zduq
	EZNntwAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpba-0000000DyYo-49wB;
	Wed, 16 Dec 2026 14:03:43 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpbX-0000000DyXj-0Ebs;
	Wed, 16 Dec 2026 14:03:40 +0000
Date: Wed, 16 Dec 2026 15:03:34 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797429816;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=c0LtgWqxf74lTO7Ba7Slx5woh1FI06yWbMZwFdrIBuo=;
	b=XSjQGC31OO6q5DT0XEwI4gu/zdIO1ymLN6U3ctfwmInrq0290j+CLe+bQu3PlHzPQuN+wf
	TD5CBJ7ZaltjU69TV3dknzWe0i2SVdQYRFt4NiRVE4NECzlV5G66k9kLP3NqPe4AiYSY6T
	GzsSaoOTdkfySW5OSi2LlX3nvqxFOryD+A9VFmA7ledtR1yVi11V9g1O6wZQwPLMJiDbSy
	CoEhxDHFPVS5ddyGAkkiU8zF3du0zNL1L7eRP7l+pUksE6cOS4ax/3Ai7shw1qahrbWsMh
	O6X+/3YpiX3i7goMeVyxPrE3O7phSloQSckl3AtZmk/QXww+lBBY7zOjCa20+g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797429816;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=c0LtgWqxf74lTO7Ba7Slx5woh1FI06yWbMZwFdrIBuo=;
	b=DbjO1LMzMaCsDcHtTfEUZN3QcnxqoDw0UrdUM2ZX9mh1k+YEgjojYuy7XOwuXKQRHtbRQg
	IeO3n2+hlpcksPBg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Xin Yin <yinxin_1989@aliyun.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v3] mmc: meson-mx-sdhc: Move IRQ handling to threaded
 handler
Message-ID: <20261216140334.5Buc99Uy@linutronix.de>
References: <20261216094840.149097-1-shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216094840.149097-1-shanshanzhang711@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_060339_350640_112B8093 
X-CRM114-Status: GOOD (  22.65  )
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 17:48:40 [+0800], ShanShanZhang wrote:
> meson_mx_sdhc_irq() is registered as the primary IRQ handler and reads
> ICTL and ISTA through the regmap before waking the threaded handler.

> On PREEMPT_RT a threaded IRQ handler runs in a kworker with sleeping
> allowed, but the primary handler runs in hardirq context, where the

Where on earth is this coming from?

> regmap access takes the regmap spinlock_t, which is a sleeping lock on
> PREEMPT_RT and causes an invalid wait context.
> 
> The handler only checks status bits and wakes the IRQ thread, so it can
> run entirely in the threaded handler.  Register the IRQ with a NULL
> primary handler so all IRQ handling, including the regmap accesses,
> runs in the threaded handler where sleeping is allowed.

No. Provide only a threaded handler.

> Drop the raw-spinlock regmap configuration introduced earlier: with all
> regmap accesses in the threaded handler the generic sleeping regmap
> lock is safe, as requested by Martin Blumenstingl.

This makes me wonder if you wrote the commit description or your static
analyser. Because I would have put this part a little shorter into the
changelog.

> This was found by static analysis; no runtime trace is available and no
> Meson SDHC hardware was available for runtime testing.  The
> meson-mx-sdhc-mmc object was built with COMPILE_TEST=y and
> CONFIG_PREEMPT_RT=y under W=1 without warnings, and checkpatch.pl
> --strict is clean.
> 
> Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
> ---
> Changes in v2:
> - Merge the primary IRQ handler into the threaded handler and request
>   the IRQ with a NULL primary handler (Sebastian Andrzej Siewior).
> 
> Changes in v3:
> - Drop .use_raw_spinlock from the regmap config: with a NULL primary
>   handler all regmap accesses run in the threaded handler, so the
>   generic sleeping regmap lock is safe (Martin Blumenstingl).
> 
> Link: https://lore.kernel.org/all/20261210070207.367475-1-shanshanzhang711@gmail.com/
> Link: https://lore.kernel.org/all/CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com/
> 
>  drivers/mmc/host/meson-mx-sdhc-mmc.c | 31 ++++++++++------------------
>  1 file changed, 11 insertions(+), 20 deletions(-)
> 
> diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
> index fb49ea71289e..aef00aec1d16 100644
> --- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
> +++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
> @@ -534,11 +534,11 @@ static u32 meson_mx_sdhc_read_response(struct meson_mx_sdhc_host *host, u8 idx)
>  	return val;
>  }
>  
> -static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
> +static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
>  {
> -	struct meson_mx_sdhc_host *host = data;
> -	struct mmc_command *cmd = host->cmd;
> -	u32 ictl, ista;
> +	struct meson_mx_sdhc_host *host = irq_data;
> +	struct mmc_command *cmd;
> +	u32 ictl, ista, val;

why not keep the cmd init?

>  
>  	regmap_read(host->regmap, MESON_SDHC_ICTL, &ictl);
>  	regmap_read(host->regmap, MESON_SDHC_ISTA, &ista);
> @@ -833,9 +824,9 @@ static int meson_mx_sdhc_probe(struct platform_device *pdev)
>  		goto err_disable_pclk;
>  	}
>  
> -	ret = devm_request_threaded_irq(dev, irq, meson_mx_sdhc_irq,
> -					meson_mx_sdhc_irq_thread, IRQF_ONESHOT,
> -					NULL, host);
> +	ret = devm_request_threaded_irq(dev, irq, NULL,
> +					meson_mx_sdhc_irq_thread,
> +					IRQF_ONESHOT, NULL, host);

could the handler be moved one line up? From here it does not look like
you would a 80char barrier

>  	if (ret)
>  		goto err_disable_pclk;
>  

Sebastian

