Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E9AA606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 18:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ncP1NDQt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INtywelb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ujjWsfVrfrOo/RTCheBOa1ddoDnXJEhOXxNM9oIaZrE=; b=ncP1NDQtGuiMj9
	rvCVAIQel9mV9JODJicbMWnDQl8XpY+JXh7xqPBhgXcfgg4cG0ozV3klzc2aZr1aOLWlhB55JLz/r
	OzFdeG4MtZp2vib1zYiKW31XReArnS67RS7ZntC+ERDH0YT/YYICK8IDKnvt3o2ZYo2cNcj0kT8SA
	RMLhFmd+YPTLYgi9a/J2CI5nhork3jcgfO5/eeyVVLu2q1ZZkjrBDZVknbHbWPLJRNVP3gMNGuIQB
	luE1J/H7Hvnko+7y9ASnMyETGxQgoHETxW4rGfv5t+nOBiniBOyKbo4AGGYi/7bLFQDKiJ+iBFNrx
	b6vUpLGeTdR2d0sFApTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFsC-00000002kCm-2ZjB;
	Mon, 28 Dec 2026 18:55:08 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFsA-00000002kCe-2qPB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 18:55:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B50C560FA1;
	Mon, 28 Dec 2026 18:55:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EA821F000D9;
	Mon, 28 Dec 2026 18:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798484105;
	bh=ujjWsfVrfrOo/RTCheBOa1ddoDnXJEhOXxNM9oIaZrE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=INtywelbfNtrfwjUdJGNrINbSgOscZQQizrH3lgCeu/2lPtzUJR4AqHqnTOMFgdb/
	 mKerogUEF+Hu9F6nIUhNeHg2VmxoUHbRxOmSL0mu8SE+5Io7LCWZ7i1QMy88IGmIW5
	 6IGvVStHqfkmzK8uqGyYlbLFk2wS0vb0Q3uJQzKLQDgfkgiJA+zWb8RU4xlDa2oN6V
	 8tDUJIhpQRueo8JRVYhBJVAPNZOb2WH7jav5inOp5+Q3tdXFTeqbBwLQafXaZDy/fn
	 Kp+9W9e+G2We/tBu7JwaTB9l0aRqikdCHkjQ13cA77qw2vW+QTLw6u5mNvbuYKCioB
	 /6/GVScWi8y/Q==
Date: Mon, 28 Dec 2026 18:54:55 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Michal Simek
 <michal.simek@amd.com>, Conall O'Griofa <conall.ogriofa@amd.com>,
 <linux-iio@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <git@amd.com>, Sai Krishna Potthuri
 <sai.krishna.potthuri@amd.com>
Subject: Re: [PATCH v7 4/4] iio: adc: xilinx-xadc: Add I2C interface support
Message-ID: <20261228185455.7ae9a98f@jic23-hlaptop>
In-Reply-To: <20261221-togreg-v7-4-543f4ae2a589@amd.com>
References: <20261221-togreg-v7-0-543f4ae2a589@amd.com>
	<20261221-togreg-v7-4-543f4ae2a589@amd.com>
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

On Tue, 22 Dec 2026 11:56:54 +0530
Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com> wrote:

> Add I2C interface support for Xilinx System Management Wizard IP along
> with the existing AXI memory-mapped interface. This support enables
> monitoring the voltage and temperature on UltraScale+ devices where the
> System Management Wizard is connected via I2C.
> 
> I2C path is read-only and supports only the internal System Monitor
> channels. These are converted continuously according to the System
> Management Wizard hardware configuration, so the driver does not program
> the channel sequencer, and VAUX channels and the external mux are not
> supported.
> 
> Key changes:
> - Implement 32-bit DRP (Dynamic Reconfiguration Port) packet format
>   as per Xilinx PG185 specification.
> - Add separate I2C probe with xadc_i2c_of_match_table to handle same
>   compatible string ("xlnx,system-management-wiz-1.3") on I2C bus.
> - Handle a missing get_dclk_rate callback in the sampling rate functions
>   and hide the sampling frequency attribute, to support interfaces
>   without clock control.
> - Create separate iio_info structure(xadc_i2c_info) without event
>   callbacks for I2C devices
> - Add xadc_i2c_read_transaction() to perform the DRP read.
> - I2C path still uses xadc_parse_dt() for channel setup, so the
>   external mux and xlnx,channels properties are still parsed, and an
>   invalid value fails probe. They have no effect on the I2C path, which
>   exposes only the internal channels.
> - Do not access the device at probe(). I2C path reaches the PL
>   SysMon indirectly through a DRP bridge that may not be up at that
>   time; a path that is not up shows as an I2C error on the first
>   register access, and the next access retries.
> 
> Co-developed-by: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
> Signed-off-by: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
> Signed-off-by: Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>
Hi,

Most of the comments in here are about splitting a few things out as precursors.
The more interesting one perhaps is that ops->type is becoming rather unwieldy and
you already partly fixed that via has_adc_b.  Would it be a problem to encode
the other places that enum is used in a similar feature specific fashion and drop
that enum entirely?  That approach of a type enum very rarely scales well as a driver
gets more complex and supports more parts and now seems like a good opportunity to
get rid of it!

> diff --git a/drivers/iio/adc/xilinx-xadc-core.c b/drivers/iio/adc/xilinx-xadc-core.c
> index 7c12a1d94839..eb136a0ec56f 100644
> --- a/drivers/iio/adc/xilinx-xadc-core.c
> +++ b/drivers/iio/adc/xilinx-xadc-core.c

> @@ -747,7 +765,7 @@ static const char *const xadc_type_names[] = {
>  	[XADC_TYPE_US] = "xilinx-system-monitor",
>  };
>  
> -struct iio_dev *xadc_device_setup(struct device *dev, int size, enum xadc_type type)
> +struct iio_dev *xadc_device_setup(struct device *dev, int size, const struct xadc_ops *ops)
>  {
>  	struct iio_dev *indio_dev;
>  
> @@ -755,8 +773,8 @@ struct iio_dev *xadc_device_setup(struct device *dev, int size, enum xadc_type t
>  	if (!indio_dev)
>  		return ERR_PTR(-ENOMEM);
>  
> -	indio_dev->name = xadc_type_names[type];
> -	indio_dev->info = &xadc_info;
> +	indio_dev->name = xadc_type_names[ops->type];

Are there many uses of ops->type?  Ideally I'd prefer to see the differences encoded
as specific entrees like you've done for has_adc_b.  The name could definitely be stored
their directly.  This sort of magic enum tends to end up as insufficiently flexible as
more variants are added.

> +	indio_dev->info = ops->info;
>  	indio_dev->modes = INDIO_DIRECT_MODE;
>  
>  	return indio_dev;
> @@ -783,6 +801,22 @@ int xadc_device_configure(struct iio_dev *indio_dev, int irq,
>  }
>  EXPORT_SYMBOL_NS_GPL(xadc_device_configure, "IIO_XADC");
>  
> +int xadc_common_init(struct device *dev, struct xadc *xadc, const struct xadc_ops *ops)

See below. I'd have this as a precursor patch.
Nice to not touch the platform driver at all in the patch that is adding
i2c support.

> +{
> +	int ret;
> +
> +	xadc->ops = ops;
> +
> +	ret = devm_mutex_init(dev, &xadc->mutex);
> +	if (ret)
> +		return ret;
> +
> +	spin_lock_init(&xadc->lock);
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_NS_GPL(xadc_common_init, "IIO_XADC");
> +
>  MODULE_LICENSE("GPL v2");
>  MODULE_AUTHOR("Lars-Peter Clausen <lars@metafoo.de>");
>  MODULE_DESCRIPTION("Xilinx XADC IIO core driver");
> diff --git a/drivers/iio/adc/xilinx-xadc-i2c.c b/drivers/iio/adc/xilinx-xadc-i2c.c
> new file mode 100644
> index 000000000000..1b82e3e4398b
> --- /dev/null
> +++ b/drivers/iio/adc/xilinx-xadc-i2c.c
> @@ -0,0 +1,156 @@

> +
> +/*
> + * Only the internal channels, which the IP sequences by default, are
> + * exposed. xadc_parse_dt() still reads the external mux and xlnx,channels
> + * devicetree properties, but they have no effect because the driver does
> + * not program the channel sequencer.
> + */
> +static int xadc_i2c_setup_channels(struct iio_dev *indio_dev,
> +				   unsigned int *conf, int irq)
> +{
> +	int ret;
> +
> +	ret = xadc_parse_dt(indio_dev, conf, irq);
> +	if (ret)
> +		return ret;
> +
> +	indio_dev->num_channels = XADC_NUM_INTERNAL_CHANNELS;
> +
> +	return 0;
> +}
> +
> +static const struct xadc_ops xadc_system_mgmt_wiz_i2c_ops = {
> +	.read = xadc_i2c_read_transaction,
> +	.setup_channels = xadc_i2c_setup_channels,
> +	.type = XADC_TYPE_US,
> +	.info = &xadc_i2c_info,
> +	.has_adc_b = false,
> +	.temp_scale = 509314,
> +	.temp_offset = 280231,
> +};
> +
> +static int xadc_i2c_probe(struct i2c_client *client)
> +{
> +	struct device *dev = &client->dev;
> +	unsigned int conf0, bipolar_mask;
> +	const struct xadc_ops *ops;
> +	struct iio_dev *indio_dev;
> +	struct xadc_i2c *xadc_i2c;
> +	struct xadc *xadc;
> +	int ret;
> +
> +	ops = device_get_match_data(dev);
> +	if (!ops)
> +		return -ENODATA;
> +
> +	indio_dev = xadc_device_setup(dev, sizeof(*xadc_i2c), ops);

See below. I think perhaps pass in the iio_info as well.

> +	if (IS_ERR(indio_dev))
> +		return PTR_ERR(indio_dev);
> +
> +	xadc_i2c = iio_priv(indio_dev);
> +	xadc_i2c->client = client;
> +	xadc = &xadc_i2c->xadc;
> +
> +	ret = xadc_common_init(dev, xadc, ops);
> +	if (ret)
> +		return ret;
> +
> +	ret = xadc_device_configure(indio_dev, 0, &conf0, &bipolar_mask);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to setup the device\n");
> +
> +	return devm_iio_device_register(dev, indio_dev);
> +}

> diff --git a/drivers/iio/adc/xilinx-xadc-platform.c b/drivers/iio/adc/xilinx-xadc-platform.c
> index 5ffab93da59e..6650fda5db0c 100644
> --- a/drivers/iio/adc/xilinx-xadc-platform.c
> +++ b/drivers/iio/adc/xilinx-xadc-platform.c

There are various changes in here that to me don't seem related to adding
i2c as such and should either be pushed back into existing earlier patches
or on their own.

> @@ -437,6 +437,8 @@ static const struct xadc_ops xadc_zynq_ops = {
>  	.update_alarm = xadc_zynq_update_alarm,
>  	.setup_channels = xadc_parse_dt,
>  	.type = XADC_TYPE_S7,
> +	.info = &xadc_info,
> +	.has_adc_b = true,
>  	/* Temp in C = (val * 503.975) / 2**bits - 273.15 */
>  	.temp_scale = 503975,
>  	.temp_offset = 273150,
> @@ -544,6 +546,8 @@ static const struct xadc_ops xadc_7s_axi_ops = {
>  	.setup_channels = xadc_parse_dt,
>  	.flags = XADC_FLAGS_BUFFERED | XADC_FLAGS_IRQ_OPTIONAL,
>  	.type = XADC_TYPE_S7,
> +	.info = &xadc_info,
> +	.has_adc_b = true,
>  	/* Temp in C = (val * 503.975) / 2**bits - 273.15 */
>  	.temp_scale = 503975,
>  	.temp_offset = 273150,
> @@ -560,6 +564,8 @@ static const struct xadc_ops xadc_us_axi_ops = {
>  	.setup_channels = xadc_parse_dt,
>  	.flags = XADC_FLAGS_BUFFERED | XADC_FLAGS_IRQ_OPTIONAL,
>  	.type = XADC_TYPE_US,
> +	.info = &xadc_info,
> +	.has_adc_b = false,
>  	/**
>  	 * Values below are for UltraScale+ (SYSMONE4) using internal reference.
>  	 * See https://docs.xilinx.com/v/u/en-US/ug580-ultrascale-sysmon
> @@ -606,7 +612,7 @@ static int xadc_probe(struct platform_device *pdev)
>  	if (!ops)
>  		return -ENODEV;
>  
> -	indio_dev = xadc_device_setup(dev, sizeof(*xadc), ops->type);
> +	indio_dev = xadc_device_setup(dev, sizeof(*xadc), ops);
>  	if (IS_ERR(indio_dev))
>  		return PTR_ERR(indio_dev);
>  
> @@ -619,10 +625,12 @@ static int xadc_probe(struct platform_device *pdev)
>  			return irq;
>  
>  	xadc = iio_priv(indio_dev);
> -	xadc->ops = ops;
>  	init_completion(&xadc->completion);
> -	mutex_init(&xadc->mutex);
> -	spin_lock_init(&xadc->lock);
> +
> +	ret = xadc_common_init(dev, xadc, ops);
> +	if (ret)
> +		return ret;

This wants to be a separate patch factoring out this function of potentially just
move it back to where this code is first introduced in the file split up.
My preference would be separate patch given it's not strictly speaking a move.

> +
>  	INIT_DELAYED_WORK(&xadc->zynq_unmask_work, xadc_zynq_unmask_worker);
>  
>  	xadc->base = devm_platform_ioremap_resource(pdev, 0);
> diff --git a/drivers/iio/adc/xilinx-xadc.h b/drivers/iio/adc/xilinx-xadc.h
> index 4bb6a33972a3..423d1ef1fb6d 100644
> --- a/drivers/iio/adc/xilinx-xadc.h
> +++ b/drivers/iio/adc/xilinx-xadc.h
> @@ -18,6 +18,7 @@
>  
>  struct iio_dev;
>  struct clk;
> +struct iio_info;
>  struct xadc_ops;
>  struct platform_device;
>  
> @@ -86,6 +87,8 @@ struct xadc_ops {
>  
>  	unsigned int flags;
>  	enum xadc_type type;
> +	const struct iio_info *info;

Possibly split this out as a precursor.  It isn't yet obvious to me that
this wants to be in ops at all as it is more about which bus driver
than which device. Maybe just pass it into the core init alongside ops
as a separate parameter.

> +	bool has_adc_b;

I'd split the has_adc_b out as a precursor.  

>  	int temp_scale;
>  	int temp_offset;
>  };
> @@ -216,7 +219,12 @@ static inline int xadc_write_adc_reg(struct xadc *xadc, unsigned int reg, u16 va
>  #define XADC_FLAGS_BUFFERED		BIT(0)
>  #define XADC_FLAGS_IRQ_OPTIONAL		BIT(1)
>  
> -struct iio_dev *xadc_device_setup(struct device *dev, int size, enum xadc_type type);
> +#define XADC_NUM_INTERNAL_CHANNELS		9
> +
> +extern const struct iio_info xadc_info;
> +extern const struct iio_info xadc_i2c_info;
> +
> +struct iio_dev *xadc_device_setup(struct device *dev, int size, const struct xadc_ops *ops);
>  int xadc_parse_dt(struct iio_dev *indio_dev, unsigned int *conf, int irq);
>  int xadc_device_configure(struct iio_dev *indio_dev,
>  			  int irq, unsigned int *conf0, unsigned int *bipolar_mask);
> @@ -224,5 +232,6 @@ int xadc_read_samplerate(struct xadc *xadc);
>  int xadc_write_samplerate(struct xadc *xadc, int val);
>  int xadc_setup_buffer_and_triggers(struct iio_dev *indio_dev, int irq);
>  int xadc_postdisable(struct iio_dev *indio_dev);
> +int xadc_common_init(struct device *dev, struct xadc *xadc, const struct xadc_ops *ops);
>  
>  #endif
> 


