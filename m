Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 669C8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 17:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PCXqnPCD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odfVNaOb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dYfidPfrY38nSwSBR+8D3vkYVVKFIKQakqvojBUZlbE=; b=PCXqnPCDxNDlY+
	THAiP4ZESsHq8kMBTfQw8lcj601ibTlAI4j9d1/3iqOw8zBd8O/iZXrzg+aPNcOCfa6OYvym2dt6j
	hfArNPCtLfCjYuaJLRFMAsPBPmjDXLZtZWQZVRKzdAPoO0GV1G9/nOvajDwtvOvV4NkLrKKAp+JX5
	5MYPFVU6ID6JMdJifX6zT4lujEkBM92jFj6p89opP3CIfuX/WkMNgQlDYnbXi1An2F9KK4Wb/jJxs
	MXQF2yK31UzYHT7vh/XQ0mFYdLhNWhQBuXlhQExKAke7fQq0SKZhdcm4Bx7Tj8edyrE0lIZaOowzj
	JE08Dw+4zEdPiBufEJww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPmY-0000000DsHV-0tF2;
	Wed, 23 Dec 2026 17:05:42 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPmW-0000000DsHN-3BSa
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 17:05:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 83D1041493;
	Wed, 23 Dec 2026 17:05:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 270D71F000D9;
	Wed, 23 Dec 2026 17:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045540;
	bh=dYfidPfrY38nSwSBR+8D3vkYVVKFIKQakqvojBUZlbE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=odfVNaObuTWUKHgzZuUli6cpuI8+C+h+cl0tu50yXM51+525/WNi+6fodnHPCoDSZ
	 K4JQe9mMXMFZK6ndX8uhjckXvn5AnM3kM/yioWViOGnP48OK8ihPe8hO4MBFTSwWUz
	 saDVWEXg8ebDnDrzxUqGLCDkUz/W7k/hDQ7FAahQUQhKqrbHQUzrreYuHBNZkKmnI7
	 FkUUo1ezgmCzonvaQ6uGII4YtYgZKTDqcDZwMjCftj1bkFQVc1Pd766VqONypxpqeX
	 mrm4KCMtt4JdF4H+HNNRXYc1xwPopjJLF1k8EjAqEm7iFwdxk+KYRrCM8sSTn3h4vX
	 uKR3vV9rj0hTQ==
Date: Wed, 23 Dec 2026 17:05:31 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Varshini Rajendran <varshini.rajendran@microchip.com>
Cc: Andy Shevchenko <andy@kernel.org>, Eugen Hristev <ehristev@kernel.org>,
 David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Nicolas Ferre <nicolas.ferre@microchip.com>,
 "Alexandre Belloni" <alexandre.belloni@bootlin.com>, Claudiu Beznea
 <claudiu.beznea@tuxon.dev>, <linux-iio@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 2/2] iio: adc: at91-sama5d2_adc: do not expose the
 temperature channel to buffers
Message-ID: <20261223170531.61ea2493@jic23-hlaptop>
In-Reply-To: <20261223100052.3089935-3-varshini.rajendran@microchip.com>
References: <20261223100052.3089935-1-varshini.rajendran@microchip.com>
	<20261223100052.3089935-3-varshini.rajendran@microchip.com>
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 15:30:52 +0530
Varshini Rajendran <varshini.rajendran@microchip.com> wrote:

> The temperature channel has scan_index 31, so it shows up in
> scan_elements (in_temp_en) although it cannot be captured in buffered
> mode: it has no scan_type, so with storagebits 0 a temp-only scan is
> rejected by the IIO core, temp + voltage is rejected as well, and temp +
> timestamp is accepted but delivers only the timestamp, since the trigger
> handlers only walk active_scan_mask up to num_channels. It also places a
> scan element after the timestamp (scan_index 24), while the timestamp
> must be the last one.
> 
> Set scan_index to -1 for the temperature channel so it is not offered for
> buffered capture.
> 
> at91_adc_fwnode_xlate() looks channels up by scan_index, and device trees
> refer to the temperature channel as <&adc 31>. Add a special case there
> and match it on its channel number instead.
> 
> Suggested-by: Jonathan Cameron <jic23@kernel.org>
> Signed-off-by: Varshini Rajendran <varshini.rajendran@microchip.com>
https://sashiko.dev/#/patchset/20261223100052.3089935-1-varshini.rajendran%40microchip.com

observes that doing this after the prior patches leaves
a nasty corner case. I think mark this one as a fix too and
put it before that one.

Note I don't really care about the -1 case it mentions for the patch 2.
A phandle with a negative index would be a very odd firmware bug.
So that one probably doesn't need closing down.
If you want to shut that out that's fine though.

Jonathan


> ---
>  drivers/iio/adc/at91-sama5d2_adc.c | 14 +++++++++++++-
>  1 file changed, 13 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/adc/at91-sama5d2_adc.c b/drivers/iio/adc/at91-sama5d2_adc.c
> index 0467fe25aad0..cc0a4879bd99 100644
> --- a/drivers/iio/adc/at91-sama5d2_adc.c
> +++ b/drivers/iio/adc/at91-sama5d2_adc.c
> @@ -427,7 +427,7 @@ static const struct at91_adc_reg_layout sama7g5_layout = {
>  		.type = IIO_TEMP,					\
>  		.channel = num,						\
>  		.address =  addr,					\
> -		.scan_index = num,					\
> +		.scan_index = -1,					\
>  		.info_mask_separate = BIT(IIO_CHAN_INFO_PROCESSED),	\
>  		.info_mask_shared_by_all =				\
>  				BIT(IIO_CHAN_INFO_PROCESSED) |		\
> @@ -773,6 +773,18 @@ at91_adc_chan_get(struct iio_dev *indio_dev, int chan)
>  static inline int at91_adc_fwnode_xlate(struct iio_dev *indio_dev,
>  					const struct fwnode_reference_args *iiospec)
>  {
> +	/*
> +	 * The temperature channel cannot be captured in buffered mode, so it
> +	 * has scan_index -1 and at91_adc_chan_xlate() cannot find it. Device
> +	 * trees refer to it by its channel number (e.g. <&adc 31> for
> +	 * AT91_SAMA7G5_ADC_TEMP_CHANNEL), so match it on that instead.
> +	 */
> +	for (unsigned int i = 0; i < indio_dev->num_channels; i++) {
> +		if (indio_dev->channels[i].type == IIO_TEMP &&
> +		    indio_dev->channels[i].channel == iiospec->args[0])
> +			return i;
> +	}
> +
>  	return at91_adc_chan_xlate(indio_dev, iiospec->args[0]);
>  }
>  


