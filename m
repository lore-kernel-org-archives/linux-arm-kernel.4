Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81F1F606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 23:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sxpZu7q3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVf4ucVg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n1CojedWwMO8dUV87Sm3sGh5obTX49LizTIRtQk2Ipw=; b=sxpZu7q39Ybv1K
	mMAEl3DEM2SJVRSp8G6IUQKI8khAqTMRsVTxtTKiqpDxfr9fUDBJSnNd96pj3R3Nke63bsl2Xe1Xa
	sfhPmUg/c3diGnqu011ZRN4RKLTgV40dJp8vSwJy9YH6CqBzBg5O/PpH1mqoITq0sfq0tnTyd4/sU
	yo0pDDmSkzLP5JldU0DHcNVQ7o/VdVWpsxWwUmsrnkqKV26utF9NCwqDP8OnqNx8RfqgJz563VvIc
	SSXiMMYTVDSSkY5KrMonMRnhGsHbic05wr639EXJzkJqOfW3+SjYWGSjoBiFkmbImrdGILlI83/0b
	nwEeRgn5rDAtKnV5FNYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXRwL-00000001Juy-2ifD;
	Sat, 28 Nov 2026 23:34:45 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXRwK-00000001Jug-29PK
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 23:34:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 47C2D411EA;
	Sat, 28 Nov 2026 23:34:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD6F91F000C1;
	Sat, 28 Nov 2026 23:34:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795908884;
	bh=n1CojedWwMO8dUV87Sm3sGh5obTX49LizTIRtQk2Ipw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lVf4ucVg2OdX4/fKPjbxWuZeNlhWk/TdszM1EFlYHfLZco9eTSobSSxi68tDZM/mi
	 QLbc+LImSA9MwCNt5QcyTJSW5KYPDIm1BQUxKk1vSfJS81OWW5eIAedG8HvvRYc1Qz
	 9RsbEKZ2fLB+a+sUn3xd2YadamSYKJ4ePyNburRd96t9+Y3xj9VErPUs5PKVordgMh
	 lEeq2xI+ak3DdwhSQQuGVQijipkKskQyzeGUabN5rjukY+4u1PjWQhQ/hG29k/XOqA
	 8PW8eP9YjmV4+P3gsGxeyvH5tPDMgHqJOTAdKUR42fG9i3mNJMXICkFiSRO20Jwx7X
	 ATuJXxicrJ4+A==
Date: Sat, 28 Nov 2026 23:34:36 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Cc: linux-iio@vger.kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
 andy@kernel.org, nicolas.ferre@microchip.com,
 alexandre.belloni@bootlin.com, claudiu.beznea@tuxon.dev,
 giorgitchankvetadze1997@gmail.com, amin.gattout@gmail.com,
 antoniu.miclaus@analog.com, gregkh@linuxfoundation.org, mripard@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 8/8] iio: adc: at91_adc: convert to device-managed
 resources
Message-ID: <20261128233436.56106280@jic23-hlaptop>
In-Reply-To: <20261123070101.53868-9-abdelnasserhussein11@gmail.com>
References: <20261123070101.53868-1-abdelnasserhussein11@gmail.com>
	<20261123070101.53868-9-abdelnasserhussein11@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 09:01:01 +0200
Abdelnasser Hussein <abdelnasserhussein11@gmail.com> wrote:

> Convert the driver to device-managed APIs so that all resources are
> freed automatically on probe failure and on driver detach:
>   - allocate and register the IIO triggers directly in at91_adc_probe()
>   with devm_iio_trigger_alloc() and devm_iio_trigger_register(),
>   dropping at91_adc_allocate_trigger(), at91_adc_trigger_init() and
>   at91_adc_trigger_remove() along with their manual rollback paths.
>   The st->trig array is no longer needed and is removed as well, since
>   the triggers are now owned by devres
>   - set up the triggered buffer with devm_iio_triggered_buffer_setup()
>   directly in at91_adc_probe(), dropping at91_adc_buffer_init() and
>   at91_adc_buffer_remove()
>   - allocate the touchscreen input device with
>   devm_input_allocate_device(), dropping at91_ts_unregister() and the
>   manual input_free_device() error path in at91_ts_register()
>   - register the IIO device with devm_iio_device_register()

This is too much information given we can just look at the patch.
Something that calls out the main topic then anything unusual.

Convert the driver to device-managed APIs so that all resources are
freed automatically on probe failure or driver detach.

Includes dropping redundant error messages and helpers.
The triggers are now only directly referred to in probe() so drop the
pointers from struct at91_adc_state.

> 
> Redundant allocation error messages ("Failed to allocate TS device!" and
> "Couldn't setup the triggers.") are dropped, and at91_ts_register() now
> uses dev_err_probe() to report its remaining error.  Errors from
> devm_iio_trigger_register() are reported with dev_err_probe() as well.
> 
> at91_adc_probe() no longer needs any error unwinding labels and
> at91_adc_remove() is removed together with the platform driver's
> .remove callback.
> 
> Suggested-by: Jonathan Cameron <jic23@kernel.org>
> Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>

Code looks fine to me but this is the sort of thing where Sashiko
really comes into its own wrt to catching corner cases humans miss.

Jonathan



