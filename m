Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E362B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 12:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3J0KNQjI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSWetif/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oypTiGgdrWteEq+Z2BedTDu7CKq7WBUtSpu1d0wjZ9c=; b=3J0KNQjIvtzkOX
	H8O/0cT8d9AF73eMo8zWNYAwZUEXkt0knHnsp2lw4OdliAwATQYuB0F6WSENMCX/GF4gLirYkO1xS
	5cvvdW3if+MdzdAFbDQfOs9wuOUgE2eE+WD0ivQdb0OnalRX9iy9rpZ+tn+b4P8sdm6Vq9xIq+UY8
	nKFusVjJIGW0/9tvGjykiT0DHLLMA4diDDSLQEzyisijIo1L7SAdCFnjutEdmQsRTy9Hh5b14Z4wf
	1om/pqLfWWyDi4IELaiWhMX2b535VNGSZRHvpENTsSZuyoQuOqHlX6WuvyxxmdenZKYzwC/PlebTy
	47gZFsqacJn3LkXi1vaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGVW-00000006Ch6-3zsx;
	Sun, 20 Dec 2026 12:59:22 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGVV-00000006Cgy-1bes
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 12:59:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6096960D2F;
	Sun, 20 Dec 2026 12:59:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 768D71F000DA;
	Sun, 20 Dec 2026 12:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797771560;
	bh=oypTiGgdrWteEq+Z2BedTDu7CKq7WBUtSpu1d0wjZ9c=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gSWetif/QDxkNnQXqj+pENOE0SmrJaYMhm5fVZj3szRn1OiUy3q7OVvcNrwXAsMrQ
	 T/tz5dhWEttKTcB02nLqI447Z2XbKdySBBasuINvyP4vsvfzblT1O6jGWVy8RUMiEn
	 daEruMTG5rmjZPc3BIADY8utJdeQeGxA9iwmEvzXol/VXV9Caj2ZSAXj9/rv7udtRk
	 CtN7hoq9SRKNcpJ2lMBefg3wCN7PUecteRdvzA2EqBnz/D6evvVTyeemt6cDNbNqag
	 DwgylV0L4byG9Yy2iWDeNjmnxqnCUUqSo5q7/1BQgBggmTBlTopy1BSKpzICxbg+rA
	 ibNE1+B1V+Dcw==
Date: Sun, 20 Dec 2026 12:59:13 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Nicolas Ferre
 <nicolas.ferre@microchip.com>, Alexandre Belloni
 <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Maxime Ripard
 <mripard@kernel.org>, linux-iio@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v7 05/10] iio: adc: at91_adc: convert to
 device_property_*() APIs
Message-ID: <20261220125913.786e1369@jic23-hlaptop>
In-Reply-To: <20261220-at91-adc-v7-v7-5-9ef936d4e3d9@gmail.com>
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
	<20261220-at91-adc-v7-v7-5-9ef936d4e3d9@gmail.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026 14:21:19 +0200
Abdelnasser Hussein <abdelnasserhussein11@gmail.com> wrote:

> Replace the OF-specific of_property_read_bool() and of_property_read_u32()
> calls in at91_adc_probe() and at91_adc_probe_dt_ts() with the
> firmware-agnostic device_property_read_bool() and
> device_property_read_u32() equivalents, so that the driver does not
> depend on device_node based property accessors.

Is this just modernisation or is there an expectation that the driver will
be used on platforms with different firmware types?

One trivial thing inline.

> 
> Rename at91_adc_probe_dt_ts() to at91_adc_probe_ts() since it no longer
> takes a device_node, report the actual property-read error along with
> the property name instead of a hard-coded -EINVAL, and use the local
> struct device pointer for the property accessors.
> 
> The atmel,adc-use-res string property is converted separately.
> 
> Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
> ---
>  drivers/iio/adc/at91_adc.c | 58 ++++++++++++++++++++++++++++++----------------
>  1 file changed, 38 insertions(+), 20 deletions(-)
> 
> diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
> index b6a665a1a29d..f69ec5653546 100644
> --- a/drivers/iio/adc/at91_adc.c
> +++ b/drivers/iio/adc/at91_adc.c
> @@ -791,13 +791,14 @@ static u32 calc_startup_ticks_9x5(u32 startup_time, u32 adc_clk_khz)
>  	return ticks;
>  }
>  
> -static int at91_adc_probe_dt_ts(struct device_node *node,
> -	struct at91_adc_state *st, struct device *dev)
> +static int at91_adc_probe_ts(struct device *dev, struct at91_adc_state *st)
>  {
> +	const char *propname;
>  	int ret;
>  	u32 prop;
>  
> -	ret = of_property_read_u32(node, "atmel,adc-ts-wires", &prop);
> +	propname = "atmel,adc-ts-wires";
> +	ret = device_property_read_u32(dev, propname, &prop);

Small thing that isn't worth a respin, but I'd not have bothered with
propname for the times where the value set it is used only once like here.
It neither saves on repetition nor makes the code more readable.

>  	if (ret) {
>  		dev_info(dev, "ADC Touch screen is disabled.\n");
>  		return 0;
> @@ -815,15 +816,21 @@ static int at91_adc_probe_dt_ts(struct device_node *node,
>  
>  	if (!st->caps->has_tsmr)
>  		return 0;


