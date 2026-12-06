Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF7460A2625
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 23:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HX1SzvLB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z3jifOw4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+BqBtdWos3Sl+/c2NqwK0wOQGBj1WSlxyEE4u+2t2UA=; b=HX1SzvLBp6l73w9dAtbib2QiQ4
	5UWhMhASOZkp2SkorC+ZwKwzLbVz5Uvqt99m5R8Lh9xwYLp3Ex97NXWn66l7UWck3+Sogjhlc9RYf
	3qR294WdQSmk2XgX8PmW5bo+BgDLhYeXQc+D2k73hXTM+TKgE9IZjV/mIxxAX6THLJoB0YbS3muyk
	wjkh90k4T27MknNDIsJO0RveAeu6VXEuRORnt9UmpKQjA44DFUY5t+Gv0K97Y7Mqt3jkmXBmpsPmG
	UfMAJblRmlqBL6yI7CwvQzvcmC3oCzYivN60rpFZLldc/M9H+mxB9W15h6PSxAj5A1sUxFndwndnd
	NSbb9q5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLIZ-00000004DhH-2mvP;
	Sun, 06 Dec 2026 23:05:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLIW-00000004DaN-3AJd;
	Sun, 06 Dec 2026 23:05:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 19B804194D;
	Sun,  6 Dec 2026 23:05:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B67A1F00A2D;
	Sun,  6 Dec 2026 23:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598336;
	bh=+BqBtdWos3Sl+/c2NqwK0wOQGBj1WSlxyEE4u+2t2UA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Z3jifOw4MBB+EmoK0c0N7ABl63brl5YfSvqDFTFs66I7P496iZVCjXeWbYl4AK/qy
	 JoXtLahDdkOqW516IH7ryo1jPMYrXRopo9AojvbYC3QH7FkCdI99zFBVjv4gjPSZK0
	 GqFsYHYC4uKYj2OF1azhspmPkvfgZKOeeFbYvdBljxgu1eR0ClHov5Q/C0zbKs6Miv
	 rXs8JK86PuQL83IK+JBaqFBxI75P0DajoEIOgdA1lzd2E3Ts5MHYDGE3I//0vcLZhh
	 DGEur97HLYkMwYA5Ks/q998xrIGcZgzkcrF0+KT8Ft7XXbD/CdiKtnCJZWs+iyRgRG
	 KXODvZ94LLqvA==
From: Thomas Gleixner <tglx@kernel.org>
To: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>, John Stultz
 <jstultz@google.com>, Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>,
 Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>, linux-rtc@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, Igor
 Velkov <iav@iav.lv>
Subject: Re: [PATCH v2 4/8] alarmtimer: Register the platform device without
 a parent
In-Reply-To: <20261116-b4-alarmtimer-rtc-priority-v2-4-b2c69721e489@iav.lv>
References: <20261116-b4-alarmtimer-rtc-priority-v2-0-b2c69721e489@iav.lv>
 <20261116-b4-alarmtimer-rtc-priority-v2-4-b2c69721e489@iav.lv>
Date: Mon, 07 Dec 2026 00:05:32 +0100
Message-ID: <87fqwako1v.ffs@fw13>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 16 2026 at 00:25, Igor Velkov via wrote:
>  
>  #ifdef CONFIG_RTC_CLASS
> +/* Suspend state names as in /sys/power/mem_sleep */
> +static const char * const alarmtimer_state_names[PM_SUSPEND_MAX] = {
> +	[PM_SUSPEND_TO_IDLE]	= "s2idle",
> +	[PM_SUSPEND_STANDBY]	= "shallow",
> +	[PM_SUSPEND_MEM]	= "deep",
> +};

Why has this to be copied from kernel/power/suspend.c? Just make the
array public there and avoid creating the link when CONFIG_SUSPEND=n.

The links are useless when suspend is disabled. No?

Actually the whole platform device along with the PM ops for the driver
are useless if SUSPEND=n. 

> +/* Bounds of suspend_state_t as integers for loops, bit masks and indices */
> +#define ALARMTIMER_STATE_MIN	((__force int)PM_SUSPEND_MIN)
> +#define ALARMTIMER_STATE_MAX	((__force int)PM_SUSPEND_MAX)

What's wrong with using the actual type for the iterator?

	for (suspend_state_t i = PM_SUSPEND_MIN; i < PM_SUSPEND_MAX; i++)
  
>  static int alarmtimer_rtc_add_device(struct device *dev)
>  {
>  	struct rtc_device *rtc = to_rtc_device(dev);
>  	struct platform_device *pdev;
> +	int state;
>  
>  	if (wakeup_ctl.rtc)
>  		return -EBUSY;
> @@ -96,22 +119,30 @@ static int alarmtimer_rtc_add_device(struct device *dev)
>  	if (!device_may_wakeup(rtc->dev.parent))
>  		return -1;
>  
> -	pdev = platform_device_register_data(dev, "alarmtimer",
> +	if (!try_module_get(rtc->owner))
> +		return -1;
> +
> +	pdev = platform_device_register_data(NULL, "alarmtimer",
>  					     PLATFORM_DEVID_AUTO, NULL, 0);
> -	if (IS_ERR(pdev))
> +	if (IS_ERR(pdev)) {
> +		module_put(rtc->owner);
>  		return PTR_ERR(pdev);
> -
> -	device_init_wakeup(&pdev->dev, true);
> -
> -	if (!try_module_get(rtc->owner)) {
> +	}
> +	/* Keep the device after the RTC in dpm_list, so it suspends first */
> +	if (!device_link_add(&pdev->dev, dev, DL_FLAG_STATELESS)) {
>  		platform_device_unregister(pdev);
> -		return -1;
> +		module_put(rtc->owner);
> +		return -ENODEV;
>  	}
> +	device_init_wakeup(&pdev->dev, true);
> +	wakeup_ctl.pdev = pdev;
>  
>  	WRITE_ONCE(wakeup_ctl.rtc, rtc);
>  	/* Hold a reference so it doesn't go away */
>  	get_device(dev);
>  
> +	for (state = ALARMTIMER_STATE_MIN; state < ALARMTIMER_STATE_MAX; state++)
> +		alarmtimer_link_state(state, dev);
>  	return 0;
>  }

Instead of cramming this all into this function, the whole pdev
management wants to be moved into a helper.

But it's going to go there due to the SUSPEND=n cleanup.

Thanks,

        tglx



