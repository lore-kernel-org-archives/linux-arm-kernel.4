Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD79B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 02:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QEoJ5r6S;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VabfLIy5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zBHGfcGZXtr+h4WW1tUXKS+TYEeac53Dmwau7qzNOq4=; b=QEoJ5r6SVDFCmHT1I5AUS3S1Yf
	OdEIX2FtsJlbLcl2TjWVmAQdV5iSFKgA02nt/WATE3tXJ0iB74k/nVg7wst/QHyUFBkEbbC3uRjh8
	dLvGbyfQcjYWTSECstetuUo8XZLQFRMUQkutDnqHyKQLEx1tYHEZCuMvodwv08YlWnfj8xWwt0gl9
	VB3QnlGv2JY2dRlVV55NuBQodPzQt1TiCMQOtJb0W8LKaT9HX1qTdrLOo0ycdHP5cfPQ35GcvnsKU
	JiltMGIN78OHW2IpWjSeuPI7ikxLFCa6UbtzxD7pQcQRDpxKURfdAXgkKBryFSGZADG1MJ6f/zBRG
	5fNBAJAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCBk-0000000ByZr-35al;
	Wed, 23 Dec 2026 02:34:49 +0000
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCBh-0000000ByZU-1EjU
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 02:34:46 +0000
Received: by mail-dl1-x1229.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1068023c88.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 18:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797993284; x=1798598084; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zBHGfcGZXtr+h4WW1tUXKS+TYEeac53Dmwau7qzNOq4=;
        b=VabfLIy5eByKPieuPcl4T3mmS11aXKLuv+XFjSsE7IXMxK1CWtnpO0+2OplIozv5WD
         j+IWrY/uOx6A8TukwS3/CD5OKABNFOiFTK3gDoCjtyHciW7bFS6tgo9mUYmOxHrdwmO9
         EHyy78fiHQXVh66BrMmwGkVMtA9avpnEptaIvuwTEaL5RPi7fLVrG+xMUTHbFjg/4SUS
         fKL2v8h5xmGII5DH9E9kP+8aOJj2Bv60JBD9KpRbmrlXBhy90H0GQrCcHB4jsIZfFGNU
         yuZz4Wa59HKd0PtI3kmslNsSpgVCqAmKytloi3ieBEkyTJl/EvqQqRrVLEnNIuRj07f8
         8tYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797993284; x=1798598084;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zBHGfcGZXtr+h4WW1tUXKS+TYEeac53Dmwau7qzNOq4=;
        b=v0JfC8lURS8jXjXDCa3B9hV74gL5Sjubogf4MbKDSdkjYHFY/i3qnQedKDdNOxZK4u
         uUNK/4zVY5fUxFTubBmxt9To0bPg0hKF6dStLIqUh1rNG1ZzeLT5fWYz5JXUCIo9U39I
         QIxSQqvXFrquOyM22nHtZIPjGyDl4Wbxc8GMOkpTOKazu9GfCBKQsCr/pcHWn1sekXZm
         Qy0PzCf/AQ1UBwscWQeJ8BPT4AtrhQhds/Chb66xEjdZCqPb8o2V2RjTLIlXNaost4PP
         DoMuX+QNxL/Sn69xnrZQSQD06BlW+j7E2M2v2YO7VGkPcV7oEewksWVqiDiD9J0T3T+a
         Y33w==
X-Gm-Message-State: AB4q+uEuYQ9K7J3sTTTCqXSzYwyYm1vb8dpSJry5Jl1GFTGAEDhizE/d
	QOL80XUFd/UJVJtFlA+s457Xc2F2eSzd8LZ3253iOs9R1FkNZtGsA9np
X-Gm-Gg: AZFdTZdLvvWIBFA6hr/d45ebIxplsmAdTyR/WZJQJLHx5EypuTNxfe/aawF/iwTqm5P
	Q9t5yy9nh18sofkKcsIARa2tisawuSfEhEaCL0p1x6ycKv9MzWH/vkfXflP34aWCP8iB24ydRzH
	vcIKdHdD4a9KUPrpUnptgE58gyq6ZCskztnM7j72Tg6iRFaKoYpU4DA4OpNzPyeD2g0WhURohdT
	tR7QV9lnKUCzL5+LHcOhAHzqe+NHTqjasesTtfXWUpllPVv+YrUZ0KL2NjIVFfLZ1ylgfYLHDmX
	c8CPJZMg+BPWpf1clnnbFVApnXyLGfT0lALNw59Br8k5iN2NdTO4P6VLkU/rABgltrNcXwL1/oW
	RcEBJ9j2ZZVVSuMEKMjcPVDqppCLFZ1bYOf2qRm2OtfRlpkFkYYXq5Ock7+UAZc/obsiPrWK/1q
	FfO42XJE0prNGARJkPoinyoHSyGX4nYuMhaugdysbLJ62A8ApPFHGvJtO6m6pUwdhIk126C1aKg
	UiMpuDKNZpzlMdlHGX8ZvhppolOVZ7qDSqAvjMI78eFVO2MB8nO5c1f9LNaWFXGJ8/Zb/M6Fn8l
	80d9nU2NlNBdxY81hU+Dsh5ey9ZFm/w0iO1+BWBiXE6qjmrorBoszOp10PMGuo0o3GqnX7UMWXv
	CSG9ABNbFr1brgb2NSXb22lT+7Mxxv9+DaHAE3A==
X-Received: by 2002:a05:701a:cbe2:10b0:1b6:195b:e76d with SMTP id a92af1059eb24-1c9b8b31cfdmr3756668c88.22.1797993283821;
        Tue, 22 Dec 2026 18:34:43 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:805a:cc78:fd7f:8838])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm37463208c88.7.2026.12.22.18.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:34:43 -0800 (PST)
Date: Tue, 22 Dec 2026 18:34:40 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: yogo.0917.sabu@gmail.com
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Russell King <linux@armlinux.org.uk>, Arnd Bergmann <arnd@arndb.de>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Linus Walleij <linusw@kernel.org>, 
	Drew Fustini <fustini@kernel.org>, Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, linux-mmc@vger.kernel.org, 
	linux-doc@vger.kernel.org, soc@lists.linux.dev
Subject: Re: [PATCH RFC v4 08/13] Input: add polled SiRF AT550 resistive
 touchscreen driver
Message-ID: <aysx1MHm8LKg3Md3@google.com>
References: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
 <20261220-at550-rfc-v1-v4-8-15a6f2a10d4e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220-at550-rfc-v1-v4-8-15a6f2a10d4e@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_183445_345251_207E0741 
X-CRM114-Status: GOOD (  32.48  )
X-Spam-Score: 1.5 (+)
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yuugo,

On Sun, Dec 20, 2026 at 04:02:38PM +0900, Yuugo Yoneda via B4 Relay wrote:
> From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
> 
> Add a polled input driver for the SiRF AT550 resistive touchscreen
> controller reporting raw ABS_X, ABS_Y, and BTN_TOUCH events.
> 
> Preserve firmware settling configuration, explicitly stop acquisition on
> close before clearing pending interrupts, reject streaming or AUX mode
> at probe, and rely on standard touchscreen properties with affine
> calibration handled in userspace.

This looks mostly good. Just a few nits + what Sashiko reported.

> @@ -119,3 +119,5 @@ obj-$(CONFIG_TOUCHSCREEN_IQS5XX)	+= iqs5xx.o
>  obj-$(CONFIG_TOUCHSCREEN_IQS7211)	+= iqs7211.o
>  obj-$(CONFIG_TOUCHSCREEN_ZINITIX)	+= zinitix.o
>  obj-$(CONFIG_TOUCHSCREEN_HIMAX_HX83112B)	+= himax_hx83112b.o
> +
> +obj-$(CONFIG_TOUCHSCREEN_AT550) += at550-ts.o

Why empty line?

Also this file is supposed to be sorted alphabetically. I know we did
not do that for the last few additions but it would be nice to move this
driver up closer to the beginning of the list.

> diff --git a/drivers/input/touchscreen/at550-ts.c b/drivers/input/touchscreen/at550-ts.c
> new file mode 100644
> index 000000000..80cd28047
> --- /dev/null
> +++ b/drivers/input/touchscreen/at550-ts.c
> @@ -0,0 +1,123 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/* SiRF AT550 coordinate acquisition. Layout cross-checked with AT551 draft. */
> +#include <linux/bits.h>
> +#include <linux/input.h>
> +#include <linux/input/touchscreen.h>
> +#include <linux/io.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +
> +#define AT550_CTRL1 0x00
> +#define AT550_CTRL2 0x04
> +#define AT550_INTR 0x08
> +#define AT550_COORD 0x0c
> +#define AT550_STREAM 0x44
> +#define AT550_DOWN BIT(31)
> +#define AT550_VALID (BIT(29) | BIT(30))

Please aling values with tabs.

> +
> +struct at550_ts {
> +	void __iomem *base;
> +	struct touchscreen_properties prop;
> +	u32 ctrl1;
> +	u32 ctrl2;
> +};
> +
> +static void at550_ts_poll(struct input_dev *input)
> +{
> +	struct at550_ts *ts = input_get_drvdata(input);
> +	u32 data = readl(ts->base + AT550_COORD);
> +
> +	if (!(data & AT550_DOWN)) {
> +		input_report_key(input, BTN_TOUCH, 0);
> +		input_sync(input);
> +		return;
> +	}
> +	if ((data & AT550_VALID) != AT550_VALID)
> +		return;
> +	touchscreen_report_pos(input, &ts->prop, data & GENMASK(11, 0),
> +			       (data >> 12) & GENMASK(11, 0), false);

I think FIELD_GET() will work nicely here.

> +	input_report_key(input, BTN_TOUCH, 1);
> +	input_sync(input);
> +}
> +
> +static int at550_ts_open(struct input_dev *input)
> +{
> +	struct at550_ts *ts = input_get_drvdata(input);
> +
> +	/* Polling keeps the interrupt sources disabled. Preserve CE settling. */
> +	writel(ts->ctrl2 | GENMASK(15, 14), ts->base + AT550_CTRL2);
> +	writel((ts->ctrl1 & GENMASK(7, 4)) | BIT(11) | BIT(10),
> +	       ts->base + AT550_CTRL1);
> +	writel(3, ts->base + AT550_INTR);
> +
> +	return 0;
> +}
> +
> +static void at550_ts_close(struct input_dev *input)
> +{
> +	struct at550_ts *ts = input_get_drvdata(input);
> +
> +	writel(ts->ctrl1 & GENMASK(7, 4), ts->base + AT550_CTRL1);
> +	writel(ts->ctrl2 & ~GENMASK(15, 14), ts->base + AT550_CTRL2);
> +	writel(3, ts->base + AT550_INTR);
> +}
> +
> +static int at550_ts_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct at550_ts *ts;
> +	struct input_dev *input;
> +	int error;
> +
> +	ts = devm_kzalloc(dev, sizeof(*ts), GFP_KERNEL);
> +	if (!ts)
> +		return -ENOMEM;

Please spare a few empty lines to separate logical blocks.

> +	ts->base = devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(ts->base))
> +		return PTR_ERR(ts->base);
> +	ts->ctrl1 = readl(ts->base + AT550_CTRL1);
> +	ts->ctrl2 = readl(ts->base + AT550_CTRL2);
> +	if ((ts->ctrl1 & ~0xffffU) || (ts->ctrl2 & ~0xc2ffU) ||
> +	    readl(ts->base + AT550_STREAM))
> +		return dev_err_probe(dev, -ENODEV, "unexpected TSC state\n");
> +	input = devm_input_allocate_device(dev);
> +	if (!input)
> +		return -ENOMEM;
> +	input->name = "SiRF AT550 touchscreen";
> +	input->id.bustype = BUS_HOST;
> +	input->open = at550_ts_open;
> +	input->close = at550_ts_close;
> +	input_set_drvdata(input, ts);
> +	input_set_capability(input, EV_KEY, BTN_TOUCH);
> +	input_set_abs_params(input, ABS_X, 0, 4095, 2, 0);
> +	input_set_abs_params(input, ABS_Y, 0, 4095, 2, 0);
> +	touchscreen_parse_properties(input, false, &ts->prop);
> +	error = input_setup_polling(input, at550_ts_poll);
> +	if (error)
> +		return error;
> +	input_set_poll_interval(input, 10);
> +
> +	error = input_register_device(input);
> +	if (error)
> +		return error;
> +
> +	return 0;
> +}
> +
> +static const struct of_device_id at550_ts_of_match[] = {
> +	{ .compatible = "sirf,at550-ts" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, at550_ts_of_match);
> +
> +static struct platform_driver at550_ts_driver = {
> +	.probe = at550_ts_probe,
> +	.driver = {
> +		.name = "at550-ts",
> +		.of_match_table = at550_ts_of_match,
> +	},
> +};
> +module_platform_driver(at550_ts_driver);
> +
> +MODULE_DESCRIPTION("SiRF AT550 resistive touchscreen");
> +MODULE_LICENSE("GPL");

Thanks.

-- 
Dmitry

