Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEAFE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 09:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B+G0lGXh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krdwL8XK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sElWTHU6BSS2smUPd+KOX4QDbMJi59jb85eDE5HgDG0=; b=B+G0lGXh6C+jvs
	/VWCGDqQyRxOFD8LZMxWBzeJlCi/TxnoK8LD51YIIqR3TyHpxCEeW4pJkHWzzoNVzK/FufEsGQHq1
	A3NCXZmEzHUCM2LscY0bik/ZP7WkksQ31IrUeIcJYSgO+EYuDppS0q7bf1ohMfIhEkh1UpYcDzZLx
	Xs0eA6bWHdxqv/uvsO/fJ0brhQCC1wSG3EyuY8Yw0aXEKDUq113ydqgR2A3kdEhD6iMRul9cawWzJ
	8s0g6h8Qz9oIeTOAoVQjtCQLbFxET0TwSmRm9zclJpqMYg15Y90oHtHqK8/Ye7SwHTqpGk4zgCkbu
	ERX+aBsvIY3Nv9rQYgvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvk0-0000000AAxd-0qOU;
	Tue, 22 Dec 2026 09:01:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvjz-0000000AAx8-1pZ7
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 09:01:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 30D7540576;
	Tue, 22 Dec 2026 09:01:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B76001F000DA;
	Tue, 22 Dec 2026 09:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930063;
	bh=sElWTHU6BSS2smUPd+KOX4QDbMJi59jb85eDE5HgDG0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=krdwL8XKh/E4GIV0O+52lhwPVbeVUBcSmebWzGPwmK7LEHNbAXTNE89XYC/NHlVUT
	 nZO+7rPRWRo2EgEnQMiKndK11xD7Brc1IW8PjuOl/lSb7cxXSYoAuuq0+yhdG+XR5Z
	 AY0OOXvLRYNF/DdgnXpTIbdwbgbTa0/SgmCaKUs0x3Kv6mcHnUfrtY8PcaCrE+goxS
	 XZ/0kyxUtbUgGEBAR8AbAnyt1we8WyO/ZoZJBMyk8HLrYXg2TQZ1jVZtpl9Gz7nn7I
	 4IOzeNQsYFuhk8t/SvF1hfYzNhP7Le8hvY5SGTkJJIa/azbM1LQzgBUMQ0g4JVrbi4
	 ClCc8QHgrw2pQ==
Message-ID: <97b54e81-d704-4ba2-be8b-d089fcc2d2d0@kernel.org>
Date: Tue, 22 Dec 2026 10:00:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v7 1/4] iio: adc: xilinx-xadc: Add helper functions for
 the device setup
To: Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Michal Simek <michal.simek@amd.com>,
 Conall O'Griofa <conall.ogriofa@amd.com>
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, git@amd.com,
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
References: <20261221-togreg-v7-0-543f4ae2a589@amd.com>
 <20261221-togreg-v7-1-543f4ae2a589@amd.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261221-togreg-v7-1-543f4ae2a589@amd.com>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22-Dec-26 7:26, Dileep Kumar Nagavarapu wrote:
> Refactor the platform driver probe function by extracting device
> setup and configuration logic into reusable helper functions:
> xadc_device_setup(): handles IIO device allocation and basic setup
> xadc_device_configure(): handles device tree parsing and bipolar mask
> configuration
> 
> Move the bipolar channel mask calculation immediately after
> xadc_parse_dt(), as the channel information used to build
> the mask is populated there and remains unchanged before it is consumed.
> 
> This refactoring reduces code duplication and prepares for sharing the
> common setup logic between platform and I2C drivers.
> 
> Co-developed-by: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
> Signed-off-by: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
> Signed-off-by: Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>
> ---
>  drivers/iio/adc/xilinx-xadc-core.c | 115 +++++++++++++++++++++++++------------
>  1 file changed, 79 insertions(+), 36 deletions(-)
> 
> diff --git a/drivers/iio/adc/xilinx-xadc-core.c b/drivers/iio/adc/xilinx-xadc-core.c
> index 8463b6268c89..60aa4e6ef52d 100644
> --- a/drivers/iio/adc/xilinx-xadc-core.c
> +++ b/drivers/iio/adc/xilinx-xadc-core.c
> @@ -899,7 +899,7 @@ static int xadc_read_raw(struct iio_dev *indio_dev,
>  			return ret;
>  
>  		val16 >>= chan->scan_type.shift;
> -		if (chan->scan_type.sign == 'u')
> +		if (chan->scan_type.format == IIO_SCAN_FORMAT_UNSIGNED_INT)

I'd probably do a separate patch which changes sign to format. These changes aren't even
mentioned in the commit message.

...

>  static void xadc_cancel_delayed_work(void *data)
>  {
>  	struct delayed_work *work = data;
> @@ -1293,15 +1355,19 @@ static int xadc_probe(struct platform_device *pdev)
>  
>  	ops = device_get_match_data(dev);
>  	if (!ops)
> -		return -EINVAL;
> +		return -ENODEV;

Should be -ENODATA really.

> +
> +	indio_dev = xadc_device_setup(dev, sizeof(*xadc), ops->type);
> +	if (IS_ERR(indio_dev))
> +		return PTR_ERR(indio_dev);

-- 
Kind regards,
Joshua Crofts


