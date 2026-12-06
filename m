Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8380D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 23:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W4tI4bxG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUkWlXoh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NBuPKXt0laVJGOh1aSqA+6T6b/IUT69Fiw3sStz5Hus=; b=W4tI4bxGPCNg3ouVYQ1waflSMe
	VnC+6wqtk0RiJs7NB2wDtQ/Vna/wYTVae2fDa2gQFgZWLDSs0VLxR34XbzbZo57o2uHPrJbj5mHEq
	HgYIC1pOPtOv1cmOwyzsVhIFTcD8T43wz+yxO3KwvDIP2MMSsEmRz78wGmdmCBYUTfGnUcPke1Ume
	TcKWnoOt+yWgLv6RdJ4m+Q6Pi4htL8KcR3xTZv/iAKAU3mqEc14ODF3um3bLE+ezbAalxQV0zJuR0
	a9LBRoRBY5bVKfuQ4sjtYGHNtCrmtaoNuD6m6oExAslDo0aiOWBCesuCG0Nff5QUTubQDz++62y0n
	MplxdRQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLQZ-00000004Eps-1NVV;
	Sun, 06 Dec 2026 23:13:55 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLQX-00000004EpY-0JqT;
	Sun, 06 Dec 2026 23:13:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2AE1160F84;
	Sun,  6 Dec 2026 23:13:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 313AD1F0092B;
	Sun,  6 Dec 2026 23:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598831;
	bh=NBuPKXt0laVJGOh1aSqA+6T6b/IUT69Fiw3sStz5Hus=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=PUkWlXohCj9t2zCcIfQulp8AS4FIa5k2ILcXtv1A5Q7BETu2QSzsDMYqNSaF/pHY8
	 dMuozmCTLU71Yxv/2F0sWgcYYXMOQVkOZFOZ7YcUYhng9ul7Y09o7HM5K1pRPC/pD8
	 nBGsvlx/yzsNH8JJHr6kxki3G6myokbA/xreoNX1nk+L5jruA9Qpl6RoKMdO97NsoJ
	 J08dt0Mf55hRFc20QCBbRZFtc3YCN2IksYw5WUlJcO2P7p0nNhUif8AA+A7WRQ9Pgi
	 G1Z0P572mITHifFrrgALH/E3XiWUEZYisT6+qiDmNYQbV7h/zhGyBKky4n6vx4wbjV
	 IU4FYMYWjeJ/w==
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
Subject: Re: [PATCH v2 5/8] alarmtimer: Keep an RTC per suspend state
In-Reply-To: <20261116-b4-alarmtimer-rtc-priority-v2-5-b2c69721e489@iav.lv>
References: <20261116-b4-alarmtimer-rtc-priority-v2-0-b2c69721e489@iav.lv>
 <20261116-b4-alarmtimer-rtc-priority-v2-5-b2c69721e489@iav.lv>
Date: Mon, 07 Dec 2026 00:13:48 +0100
Message-ID: <87cxrekno3.ffs@fw13>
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
>  struct rtc_wakeup {
> -	struct rtc_device	*rtc;
> +	struct rtc_device	*rtc[PM_SUSPEND_MAX];

  rtcs[PM...]

>  static int alarmtimer_rtc_add_device(struct device *dev)
>  {
>  	struct rtc_device *rtc = to_rtc_device(dev);
>  	struct platform_device *pdev;
> +	unsigned long states;
>  	int state;
>  
> -	if (wakeup_ctl.rtc)
> -		return -EBUSY;
> -
>  	if (!test_bit(RTC_FEATURE_ALARM, rtc->features))
>  		return -1;
>  	if (!device_may_wakeup(rtc->dev.parent))
>  		return -1;
>  
> +	/* The first RTC for a suspend state wakes the system from it */

This comment is confusing at best. Something like:

        Check whether the RTC wakes up from an unassigned suspend state

perhaps?
        
> +	states = alarmtimer_wakeup_states(rtc->dev.parent) & ~wakeup_ctl.assigned;
> +	if (!states)
> +		return -EBUSY;
> +
> @@ -255,11 +278,6 @@ static int alarmtimer_suspend(struct device *dev)
>  	int i, ret, type = 0;
>  	struct rtc_time tm;
>  
> -	rtc = READ_ONCE(wakeup_ctl.rtc);
> -	/* If we have no rtcdev, just return */
> -	if (!rtc)
> -		return 0;
> -

Why not keeping the quick check

        if (!alarm_has_rtcdev())
        	return 0;

and avoid the extra work for nothing?

>  	/* Find the soonest timer to expire, frozen clock_nanosleep() included */
>  	for (i = 0; i < ALARM_NUMTYPE; i++) {
>  		struct alarm_base *base = &alarm_bases[i];
> @@ -293,6 +311,13 @@ static int alarmtimer_suspend(struct device *dev)
>  	if (min == KTIME_MAX)
>  		return 0;
>  
> +	/* No RTC wakes the system from this state for the pending alarm */
> +	rtc = wakeup_ctl.rtc[(__force int)pm_suspend_target_state];

These force casts are completely pointless.

