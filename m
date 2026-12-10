Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34BAE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q4ffn6DD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FmCn9QlT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pMEM0b83D84is3dEJ42ct7u/kWyzXfwN/Ip/BBtFQXw=; b=Q4ffn6DDeGfe7z
	CDPI06ont6zENCZeslzHkEXrOatH6isjjG8VozJ8tIhIK9guHgcpl4wTX1gTkGrtbB/QOIgT8Vpwe
	tbRne8snG7110NhSa5swUb0RDYGJ/HAjNkUYWfRH1sn06LL3V+p/03H98PxX+3IrrVabNhczceLah
	ZFjGrqENrkYk0ATCm9k0hasJKYUmN7gqipVBW6l4Vex3ggaCrZ4Zus1iuFWiO2aJlbkF48rjGN3ZN
	0HUO9vYsrlg68pjR72443cbuh+6ygIag+EpsN86JLL03wv92CzFxWGEWuloxJnJrT9qmBQ4+Z59fI
	JcXjQiFat4dsZEGIhF0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcvG-0000000Evo4-1In9;
	Thu, 10 Dec 2026 12:06:54 +0000
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcvC-0000000EvnS-2Pct
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:06:52 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so468528b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:06:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904408; x=1797509208; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pMEM0b83D84is3dEJ42ct7u/kWyzXfwN/Ip/BBtFQXw=;
        b=FmCn9QlThiMNe7DC3U06CyhXXYNCg/hjdpBwrF4ENrYBokzOMx2ZVNJ452rBOem1aI
         YGWU9/u+3RQK7sxlselPnBt15ODrL28BFI2xkXooyDjZaHZ9sUqFcYXYST7gAjoqyJ5U
         nRU5XF93HQj30IalgmqWYtVkFNYVydOuvMKuZjxFPywYDcIO4UvlrhebkFdIiiKskq73
         OHvxCRKbs9Uqs8kMTxavN4r43AlEwznr0CB0+xtq4ycF8yV4uh0VydXOwsrCTk1IEExS
         kunc80mCiNPh9Ggxgy8BbgOQGuW1v7DUSuY6Sd6bZjMC6nkIY+0gQVYmuxyKvc7mcWYY
         dNnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904408; x=1797509208;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pMEM0b83D84is3dEJ42ct7u/kWyzXfwN/Ip/BBtFQXw=;
        b=pInfwSsd83ES4x80h8ymERH4QgC+LyH1FlJck/1Q/DxmVuGYL30NGaniTfNOvfe5gg
         KjbRiqMBjBMSDFaGVwAJzNfCAbwaCggitDhAQwhSseg97xYnPM8xl5WIpvFRnRn8+yn7
         /pUfcHgo4yEw9dxxtiOlpfxptgXjj1aL96PCNJYjf6tmUgCvuMpMKZ/4xrM/PLZSP/dy
         YnC+Np5CpogMnZFEAsHbx6pHGgAlmYt6F3IPMvzFp2uG9XCyAtafTZ+tIw8m+1VSySbK
         gWNtD39zAH8laKX5PB1VqgeHYgV0L6I2obiaMWoOOVljuLpb/IPsV9v9EP5ddWckYzz0
         LTYw==
X-Forwarded-Encrypted: i=1; AL+hErEHEFX1cbw5cxyeZjRdWIQvHZplSc46kD86kFpo/vC/4ncyfNW8KMkUc0E9W9agLRpL6tZ5m6ZorIqAnbFirmjB@lists.infradead.org
X-Gm-Message-State: AB4q+uGJFJm2Cq/TtAvT+lMV0hnx1CCbLn7YIRugZfAgSm5oY10qokZP
	LwCi8bPvzHUxzQkPLEbNLbmvz8X8+UGXuWrLBatDoCCRQfTSF7RIUH2h
X-Gm-Gg: AZFdTZfJnS1CbbZiXEysRPuYbOTqmJfcxoq8tGPJlN2gZF0nISzuNrAvsm95PSq6H1Y
	ztrnpdI9aEEvYOOUiffjEg8h69dCGxkWsp/vZwCzSiI5Z32S8zuTOzxebUrDLc9EK2ofFHFVxm5
	CTb5LoIMEfDMMNv94lGWI6+EcyArjUhp3BndgIuuMMptfHpvox2eNe+H6vzEu6wh/G2kLRsNSeF
	UJyJxlRGu6UoJSGMG/jCE/wzdQRWaYKjqkrgyWpX//SdIdFLec0y43izDVg6VpbbipkbfzzdMEF
	+nXCMhU/Xi3/C3GUv8fYZNHoUn3rYkSZ3z6iS76DSICi9mbfpWjDZsrnTa3YdXgjUQjFJhPpzIo
	TglZDThESz7WVRb1ynBWDIJZQbRu8YpsmaYMbD/hRwgmEFRdpdTzgcTxMKDrnaAUtu4lAuz60j5
	zeTufjSTyiQyJITmzCbRyQq3XifoiUsED3EAU23Or964Wpevkw4PR1dv//tva/xyqja2K3AeSWW
	ZJtG5xR0mIqeFEm9kFm2h5a77EfJHOTdzAGZBJ2CtF7fZ/jEpCJJsBJi9xawm6SeDVrk3wyv3oB
	TcIgI5t3L4C5RixrydNU6wtCa2A4JJ42VTahn9TL9YYk03WM5TNn6FRmIqxoJcZJfZ+9/o+HMbu
	S6A+RXUcV6og031S+/l02o0CS8bvTnF0TRKiSx7rg8CouENpQuYSi
X-Received: by 2002:a05:6a00:2ea7:b0:8e3:8df6:2d86 with SMTP id d2e1a72fcca58-8e4fb4c04e0mr6372036b3a.6.1796904408129;
        Thu, 10 Dec 2026 04:06:48 -0800 (PST)
Received: from [192.168.10.194] (M014010134098.v4.enabler.ne.jp. [14.10.134.98])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e653220303sm1832968b3a.17.2026.12.10.04.06.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:06:47 -0800 (PST)
Message-ID: <acd10066-fc1c-4095-838d-f31f5b74eb9e@gmail.com>
Date: Thu, 10 Dec 2026 21:06:42 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v3 10/13] mmc: sdhci-at550: add SiRF AT550
 programmed-I/O host driver
To: Adrian Hunter <adrian.hunter@intel.com>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Radu Rendec <radu@rendec.net>, Daniel Lezcano <daniel.lezcano@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Russell King <linux@armlinux.org.uk>,
 Arnd Bergmann <arnd@arndb.de>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Linus Walleij <linusw@kernel.org>, Drew Fustini <fustini@kernel.org>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org,
 linux-mmc@vger.kernel.org, linux-doc@vger.kernel.org, soc@lists.linux.dev
References: <20261127-at550-rfc-v1-v3-0-f2221008912b@gmail.com>
 <20261127-at550-rfc-v1-v3-10-f2221008912b@gmail.com>
 <4c6e8177-bd68-4ee9-8554-abacf1e2039f@intel.com>
Content-Language: en-US
From: Yogo Yoneda <yogo.0917.sabu@gmail.com>
In-Reply-To: <4c6e8177-bd68-4ee9-8554-abacf1e2039f@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_040651_279407_0109F2F4 
X-CRM114-Status: GOOD (  25.36  )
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Adrian,

thanks for the review.

On 03/12/2026 ..., Adrian Hunter wrote:
 >> +/* Standard SDHCI PIO only: do not assume CPU/PCI DMA address 
equivalence. */
 >
 > What has it got to do with PCI?

Nothing, the comment was wrong. For v4 I've rewritten it to say only why
DMA is not used: I have not verified yet at which addresses the
controller sees system memory, so the driver uses PIO for now.

 >> +    .quirks2 = SDHCI_QUIRK2_NO_1_8_V,
 >
 > But you are already using "no-1-8-v" property

Right, sdhci_get_property() already turns that into
SDHCI_QUIRK2_NO_1_8_V. As whether the IO lines can do 1.8 V is a board
property, I've dropped the quirk from the driver and kept no-1-8-v in the
board devicetree.

Thanks,
Yuugo

On 2026/12/03 17:16, Adrian Hunter wrote:
> On 27/11/2026 12:13, Yuugo Yoneda via B4 Relay wrote:
>> From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
>>
>> Add a platform SDHCI host driver for the SiRF AT550 using programmed
>> I/O, as CPU-to-controller DMA address translation is not yet validated.
>>
>> Use sdhci_pltfm_init() with default platform ops and
>> sdhci_pltfm_remove(), leaving bus width, clock limits, and
>> card-discovery constraints to the device tree.
>>
>> Signed-off-by: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
>> ---
>>   MAINTAINERS                    |  1 +
>>   drivers/mmc/host/Kconfig       | 10 +++++++++
>>   drivers/mmc/host/Makefile      |  2 ++
>>   drivers/mmc/host/sdhci-at550.c | 50 ++++++++++++++++++++++++++++++++++++++++++
>>   4 files changed, 63 insertions(+)
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 1164152dc..9d02a79a2 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -25858,6 +25858,7 @@ F:	Documentation/devicetree/bindings/timer/sirf,at550-timer.yaml
>>   F:	drivers/clocksource/timer-at550.c
>>   F:	drivers/input/touchscreen/at550-ts.c
>>   F:	drivers/irqchip/irq-at550.c
>> +F:	drivers/mmc/host/sdhci-at550.c
>>   
>>   SIS 190 ETHERNET DRIVER
>>   M:	Francois Romieu <romieu@fr.zoreil.com>
>> diff --git a/drivers/mmc/host/Kconfig b/drivers/mmc/host/Kconfig
>> index 79bfc425e..72e7c279a 100644
>> --- a/drivers/mmc/host/Kconfig
>> +++ b/drivers/mmc/host/Kconfig
>> @@ -1125,3 +1125,13 @@ config MMC_LITEX
>>   	  module will be called litex_mmc.
>>   
>>   	  If unsure, say N.
>> +
>> +config MMC_SDHCI_AT550
>> +	tristate "SiRF AT550 SDHCI host"
>> +	depends on MMC_SDHCI_PLTFM && OF
>> +	help
>> +	  Say Y to enable the AT550 removable SD host using programmed I/O.
>> +	  Firmware must configure the peripheral clock and pin multiplexing.
>> +	  DMA address translation is not supported by this initial driver.
>> +	  Card discovery and bus frequency are configured by the device tree.
>> +	  To build as a module, choose M; it will be called sdhci-at550.
>> diff --git a/drivers/mmc/host/Makefile b/drivers/mmc/host/Makefile
>> index fd043afab..6f7b0dd14 100644
>> --- a/drivers/mmc/host/Makefile
>> +++ b/drivers/mmc/host/Makefile
>> @@ -115,3 +115,5 @@ endif
>>   
>>   obj-$(CONFIG_MMC_SDHCI_XENON)	+= sdhci-xenon-driver.o
>>   sdhci-xenon-driver-y		+= sdhci-xenon.o sdhci-xenon-phy.o
>> +
>> +obj-$(CONFIG_MMC_SDHCI_AT550) += sdhci-at550.o
>> diff --git a/drivers/mmc/host/sdhci-at550.c b/drivers/mmc/host/sdhci-at550.c
>> new file mode 100644
>> index 000000000..c1f7399ad
>> --- /dev/null
>> +++ b/drivers/mmc/host/sdhci-at550.c
>> @@ -0,0 +1,50 @@
>> +// SPDX-License-Identifier: GPL-2.0-only
>> +/* Standard SDHCI PIO only: do not assume CPU/PCI DMA address equivalence. */
> What has it got to do with PCI?
>
>> +#include <linux/mmc/host.h>
>> +#include <linux/module.h>
>> +#include <linux/platform_device.h>
>> +
>> +#include "sdhci-pltfm.h"
>> +
>> +static const struct sdhci_pltfm_data at550_sdhci_data = {
>> +	.quirks = SDHCI_QUIRK_BROKEN_DMA | SDHCI_QUIRK_BROKEN_ADMA,
>> +	.quirks2 = SDHCI_QUIRK2_NO_1_8_V,
> But you are already using "no-1-8-v" property
>
>> +};
>> +
>> +static int at550_sdhci_probe(struct platform_device *pdev)
>> +{
>> +	struct sdhci_host *host;
>> +	int ret;
>> +
>> +	host = sdhci_pltfm_init(pdev, &at550_sdhci_data, 0);
>> +	if (IS_ERR(host))
>> +		return PTR_ERR(host);
>> +
>> +	ret = mmc_of_parse(host->mmc);
>> +	if (ret)
>> +		return ret;
>> +
>> +	sdhci_get_property(pdev);
>> +
>> +	return sdhci_add_host(host);
>> +}
>> +
>> +static const struct of_device_id at550_sdhci_of_match[] = {
>> +	{ .compatible = "sirf,at550-sdhci" },
>> +	{ }
>> +};
>> +MODULE_DEVICE_TABLE(of, at550_sdhci_of_match);
>> +
>> +static struct platform_driver at550_sdhci_driver = {
>> +	.probe = at550_sdhci_probe,
>> +	.remove = sdhci_pltfm_remove,
>> +	.driver = {
>> +		.name = "sdhci-at550",
>> +		.of_match_table = at550_sdhci_of_match,
>> +		.pm = &sdhci_pltfm_pmops,
>> +	},
>> +};
>> +module_platform_driver(at550_sdhci_driver);
>> +
>> +MODULE_DESCRIPTION("SiRF AT550 SDHCI PIO host");
>> +MODULE_LICENSE("GPL");
>>

