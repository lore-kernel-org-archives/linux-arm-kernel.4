Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E67606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 08:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Of+Yd6t9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLGHW4OD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fuZq2AyrsDK3UvExB1RwCJOUxYXJUzoSfoBzBEDeSBM=; b=Of+Yd6t9JcoKjwkuOs5YXHiJz7
	/I4EptHOJ36qwPTwaIUP+4xYdr+qCRV+bcMkptmvDaaxEwECkYpRp0/WQ9211/z8GOdhBNot8NtK3
	KzOTF/He+3iztC6aGMuj0gK+8x10O9rWYWH4GBfF8q29bZrGnRbsoN7tyGKiE7SrhGsH0s4Eu/6uC
	FBx15gqhYBPld56QjbzaKsNQ2pehqUdsbI1cJRWlZPKx7TN6UD2ikJs6M8u7Y8lCIIgXpv7jqansF
	gLqiSTh4q5sUo/zNH6lJxczU1VhE8dJYvvzvXPQPmxfatNMOuwK36PicqDbrLi//09zcFU2j0nvQM
	e3af26Pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfYp-0000000AdaS-3SYt;
	Wed, 02 Dec 2026 08:19:31 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfYm-0000000AdZa-1nfa
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 08:19:30 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f0414c1062so76528295ad.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 00:19:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796199567; cv=none;
        d=google.com; s=arc-20260327;
        b=EnDJBmUzpzNgpEkoOF/qfa80DXqVZUMOKPV4Jv9XDd/9v9m+RdqS1DatKPiY8jTDun
         DTiuoNzJI0UIQPhP85tuXrbl6jetcONMr6MrvpPC1qwjyEErSs3cR9iMQqvjkUFJvKCv
         0Ccaah0MR2iHn8NV+emFJRKXVbfbYxjXXc1YlEltAXdVUDoXk8nEV/3QQ+d3btx7sKPs
         BU7HATZp5r6EvB5t3RcMXZLiBSy/W2Q892pCopigM7IWu02yUklO+E9Ai4gvqfnXSVoy
         1iuiaG0XTgkgQkMI3NL3BJw9bMAWe3aczXm01HZ8ncs6rasCU5vpc7X6EDBFnJc/xGb7
         pSuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fuZq2AyrsDK3UvExB1RwCJOUxYXJUzoSfoBzBEDeSBM=;
        fh=c9+Jft1LtYrvmjgJvLpbNz2ViIF7uVRJpesHUZuzBis=;
        b=avozC93U60mCUfN+Prf4yFRCv6Ck6Xg9vI2dIXcS6ZJ3YiDo1DwW/BlEJBEAq8634K
         0BRd1mvjMpxc26nhysgnSViw2XFi7we7itno9gSjXDFMTG7OfpQpLeEZJGHWu1J0Fu6l
         F0dQZfMtYx1wDXbzAjLolKGGYvuQT23th5AXECl/6lA4IKMVp0rh7hv0tvBnslV8+38e
         2fFMzn64REB6g6q3u1LOMxFPe8Z1tyqqkz78N3IItj7V0yXL+b5e3DBJl6TTMVtQ2Y+s
         nc61JmTLFG/250ULM6H2QZQIseIZcnrjVPaUGMOHO9gcCggmansMkvhtNyfCRcjC5xMO
         Ez/w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796199567; x=1796804367; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fuZq2AyrsDK3UvExB1RwCJOUxYXJUzoSfoBzBEDeSBM=;
        b=JLGHW4OD1T0vhJiu+8gdTorcMMdZmbKh0tJLliFRFn/IL9OXF3lKRBVtjpUSh9g4op
         x5viuG9IwNrFv6nhYhVdv+mpnX1Cxyj25DVzimhWGVX46PYwlJeJsQ1Qbs1yOT9px1DK
         SLPYovqQvTItYtvhOVt/ThxdX0pwWtwSVx7oz1vilszoFLOH0dF4XsUvF/v93LZTI0GC
         NWBLSa5MYrsxd/WkTNkwxkhmvMsKrY1Z3cweBfrt5uKfPQzfdP376ShvqUBcGxBdCGxf
         11sQEcHfrW3J/QMVaIoTllbusSEjtVRBJZ+xhQTQpsTU6bI0KrfBV1+BhM8CtLlIDBY/
         UBxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199567; x=1796804367;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fuZq2AyrsDK3UvExB1RwCJOUxYXJUzoSfoBzBEDeSBM=;
        b=JGMzA63S6ajrf0WVQudRZZ/4QYvTGwfleVs5y2TPSb1Y3oUBotDNe+1xDJcVxnTzC6
         xRLfx+PSizu56lonir8uiTj8YljGUpAX5mzVWkp5dai17vpv8YmZcg9iPL4HcG+fPGAn
         xroYq6ibfblKby/x3tewyB44Jc6zGyjCDBGaheqibPAVEDf9j/aVaj0eGms/X7fp9VUY
         9sH2myRYtDkyUT7cvrAXHka/I0YhCPUAaMCT+jbqauY13i6/uLi25Yn7qGEM92H1ECen
         zr3Mfqul/acWuqNEy2YV31bgxCftJhNvEa+cPaNBmbUEtLyUXwySGCfq+TiIIBCvcQXs
         tv9Q==
X-Forwarded-Encrypted: i=1; AL+hErFnhtwaw3WjiOPp6kj8fUuGziVLWfsdS4FJ3UlKWUJdzrD71gFd+W+OD6Lu5tQ/lyrP+rzykUArl7xMNADSC99I@lists.infradead.org
X-Gm-Message-State: APuU4Z+OmFuXtuZDfzm8CiZg3l1YxQxJukAeGdoS80wr67cNnQEnG4sM
	zt12GpjQMPt9194NoDywfZNX8EKnjGyzcshFywSy1FGuagT/KnRvM99bZwZwK1ukEuTp5xaKavs
	mX/8cVRsLN8nEvN5s0kL6XtDyfT6yf9U=
X-Gm-Gg: AZFdTZfbdvFRHzUJg0Zbd5q0GdF1cYr6xuLPoU2MEKsB/GEKw50H/yzEeGm9Ron8LiV
	30MIU666m/BUVIEvWZLJ+Yp2BjmMnKh/3nm1wuXmicLhNCoI+a7gk1x8Ee6LAYnJG2g1OPD96Q5
	YYTrwPEkIRzam7bKJoiLuY5vUrLdZWDTLfCAxgc7zwCdBHM5uqQQZfdsJvfRZa34qT31Xz4cW5t
	fDIcvBrsn0ARapb5yl6DI1oj2AfIsiWlGZbEnr5X4oTOgi7thsczb34T3rQ7jBKkzL1x1SFBdTe
	cV26UXZvOisc+4klNCy5xUBGS7f/TkYGwRfjxrFlJN4d2k3DEoCUgFTG/5B4YaPkGn8RNUKnYHW
	B9nDmGqyUGFxOHRSKwxqyktKhOwhO8JqA4y+DZ2f/J4ME0K7umWflCFuqDab6WXXlB0qe9mZ734
	s1Rz1Jg/IQ/UuUF4+rsu8pkBTsrfjoqK1JnLVieklvliE93Oi4
X-Received: by 2002:a17:902:f70f:b0:2dd:ad73:5b68 with SMTP id
 d9443c01a7336-2f03f11823emr374354575ad.24.1796199567114; Wed, 02 Dec 2026
 00:19:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-s2p-d08-v1-1-e6905d3dc4e7@mbzuai.ac.ae> <wvxnbkdpSfydRP5z9FGUhg@collabora.com>
In-Reply-To: <wvxnbkdpSfydRP5z9FGUhg@collabora.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 2 Dec 2026 15:19:15 +0700
X-Gm-Features: Aa3M54oJYowR96tpiJq3QEwg4kFTVS6uepdpDQi3Svi8kDJel_pDOmReel91MMc
Message-ID: <CAABR9nE+YSjdWG4nLiGmZz-wtHhpE-cO4_4VrR3CL17v+hTKgg@mail.gmail.com>
Subject: Re: [PATCH] ASoC: rockchip: rockchip_sai: Fix hclk and runtime PM
 handling in probe
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Heiko Stuebner <heiko@sntech.de>, 
	Pei Xiao <xiaopei01@kylinos.cn>, Sugar Zhang <sugar.zhang@rock-chips.com>, 
	arina.kharlamova@mbzuai.ac.ae, linux-rockchip@lists.infradead.org, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_001928_497244_F6D8BCE1 
X-CRM114-Status: GOOD (  29.40  )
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nicolas,

>
> I'll leave reviewing this one in-depth up to bui duc phuc, who has been
> sent hardware (by me) that uses this driver and has done work wrt runtime
> PM handling in this driver already.

Thank you for personally sending me the board. I really appreciate
your generosity. Having real hardware to test this driver on means
a lot to an independent developer like me. It's still in transit, so I don't
have it yet and can't test Arina's patch on it.

> > From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> >
> > Probe powers the device up by calling rockchip_sai_runtime_resume()
> > directly, but runtime PM is not told about it and the status stays
> > suspended. The pm_runtime_put() at the end of probe then does nothing,
> > so the mclk and hclk enables taken by that call are never dropped: both
> > clocks stay on while the device is idle, and mclk stays on after unbind.
> >
> > hclk is also got with devm_clk_get_enabled(), although probe drops its
> > own enable with clk_disable_unprepare() once the device is registered,
> > so devres disables it a second time at unbind. With CONFIG_PM the two
> > bugs cancel out for hclk; without it hclk is disabled once too often.
> >
> > Get hclk with devm_clk_get() and enable it by hand, as before the
> > conversion, and disable it on the probe error paths. Resume the device
> > first, mark it active and only then enable runtime PM. Use
> > pm_runtime_put_sync() on the error path, so the device is suspended
> > before devres disables runtime PM.
> >
> > The two fixes go together: either one alone leaves hclk unbalanced.

As for the review: The analysis is correct, and I checked that the clock
enables counts balance on all paths, with and without CONFIG_PM.

FWIW, it addresses the same two issues as the patches I first posted in
June, which haven't been reviewed yet:

Fix unbalanced clock reference count:
https://lore.kernel.org/all/20260722115250.62588-1-phucduc.bui@gmail.com/ (v2)

Runtime PM status fix:
https://lore.kernel.org/all/20260722115250.62588-2-phucduc.bui@gmail.com/

Arina's version does both in a single bisectable change with Fixes:
tags, so I'm fine with taking it instead of mine.

> >
> > Fixes: cc78d1eaabad ("ASoC: rockchip: add Serial Audio Interface (SAI) driver")
> > Fixes: 03b778d19948 ("ASOC: rockchip: Use helper function devm_clk_get_enabled()")
> > Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Reviewed-by: bui duc phuc <phucduc.bui@gmail.com>

> Entirely possible that instead of this
> mess there's a much simpler solution here, like setting up and enabling
> RPM earlier so this manual accounting during probe doesn't need to be done
> at all.

Agreed. Enabling runtime PM right after getting the clocks and using
pm_runtime_resume_and_get()/pm_runtime_put_sync() around the register
accesses removes the manual accounting and the manual hclk handling.
For !CONFIG_PM, the device is powered up by hand and a devm action
powers it down, which also replaces .remove. It also moves the IRQ
request after the device setup, since the IRQ is IRQF_SHARED and the
ISR reads registers.

Roughly:
-----------------------------------------------------------------------
static void rockchip_sai_runtime_suspend_action(void *data)
{
        if (!pm_runtime_status_suspended(dev))
                rockchip_sai_runtime_suspend(dev);
}

rockchip_sai_probe()
{
        /* resets, regmap, irq = platform_get_irq_optional() */
        /* mclk, hclk = devm_clk_get(): no manual enable */

        devm_add_action(dev, rockchip_sai_runtime_suspend_action, dev);

        devm_pm_runtime_enable(dev);
        if(!pm_runtime_enabled(dev)) /* !CONFIG_PM */
                rockchip_sai_runtime_resume(dev);

        pm_runtime_resume_and_get(dev);

        /* on error above: pm_runtime_put_noidle() and return */
        regmap_read(SAI_VERSION);
        rockchip_sai_init_dai();
        rockchip_sai_parse_paths();
        if (irq > 0)
                devm_request_irq(..., IRQF_SHARED, ...);

        pm_runtime_put_sync(dev);

        devm_snd_dmaengine_pcm_register();
        return devm_snd_soc_register_component();
}

/* .remove is dropped: the devm action powers the device down if it is
 * still on, which is always the case with !CONFIG_PM */
-----------------------------------------------------------------------------

As this is untested and changes more behaviour than Arina's patch,
I'd suggest taking hers as the fix for stable. Once the board arrives,
I'll test her patch first and then send this as a proper patch on top.

Best regards,
Phuc

