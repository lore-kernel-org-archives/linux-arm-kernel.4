Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A470F606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 19:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ke2IFSty;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hUn6Q6PO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7npkZah22f1685h/o0f1dkD7FYtEBiga7MxrdOY+nOU=; b=Ke2IFStyHIYy71
	kxi51CzrkN/pLlpUnxIN2jRlPlxRROyViZP81aZirJS76FSfYk7U6CjopI/4s4JAKWKa3EpEJDd4H
	vxwJvf6IbYfKtijSqbdRNzUgCmxY9PENPlnak5UTs2aCaoXeIkFU5u66kRXxWIFHZyganK6NavPSV
	GIxo4l+UViyjE6aICB6t7mTo24rLcKDafy+cRPtmaURiMBrEwNu2sb4xxDtPvqiUZXhpRESiFZN27
	v0GASD9CxF9lKNAx56io4bS3SE+PYFPNkzSh57ToPaOAJ5LJr8IVldFP9AX56+IcPtJEAN/Cb2tZE
	OtLyAGF4XcfmVHoB1qhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZ8j-00000001K2e-2O4y;
	Fri, 04 Dec 2026 19:40:17 +0000
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZ7w-00000001JlE-2YF0
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 19:39:42 +0000
Received: by mail-pg1-x52c.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so674907a12.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 11:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796413152; x=1797017952; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7npkZah22f1685h/o0f1dkD7FYtEBiga7MxrdOY+nOU=;
        b=hUn6Q6PO40cDi97x3AxaCd2MpC5ixTtiUYZWpTQKr94fgpkJA7qRUuEGZ5MazTFGpW
         Wv5fkpetVomlvy55HgdFxHRgO3RjJjIFJFAkBOUacy9YMkz9nlNwUt7pIM4+A6cn3sJZ
         qs9EL704iBhSGkz2tDERV8jJOeHt6TdAmviVEcB7kreShmwTzL1EIMZ5ktHPOHFvHXGe
         Vz90LbPKdDgWRbKelPgZv6hCaUb7l2behsewlDxko+0sJBjvw5O0uH8ubD0c8VzMZu82
         elGJR0QypC21Vh9ZyZu7LftND+D5mGWAwsCI6XemIDq5+NdOel6qSFQ9huq21S46QAoa
         xEUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413152; x=1797017952;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7npkZah22f1685h/o0f1dkD7FYtEBiga7MxrdOY+nOU=;
        b=EDCxQ9y1yk331FbPROfbcdA+PtyLTwnKb5H8jfkjanmUxFDcVNBi045fRYqcrTEWWY
         QTMpCY2O2CX8yWMVqHEN5taykRTXdKPKrEIJeN1XcB2SWZcHojwEK9xHUSNbXDOyrmQl
         Tf+DvO8VeWUhtesA+2ZIY3q/dheN+U6VI/rbj2AlsGkaYQAz+rMRgnqG++N/R71GVeA8
         2jT668VN+lGzROOfe9SLwAxp/DHJxHRCn67P2B/haocNe//zPY+zAyXNkFZzvKrA5QAf
         IuyGiT7nIJ8NN0eXm/ZB1cvtMVm0p/eFL4yjoc7sGKz7CjplGZLkHgeHCyRxSi6wOHtY
         diLQ==
X-Gm-Message-State: AB4q+uHsVHErKxCFx/Z7Iuq2k799mHgGy0B0EZW4K9adv+2Rqq0Cj0OH
	b08vXXHx/owqUP5eTdtkHxlhwlOrE5WVpJPDGeSo4PX/YfrBeB5SstRsK2TEGzhyJPk=
X-Gm-Gg: AZFdTZeaAt4L8aHETamv6vpXTGd9wZrdSx+3sbz99avVMzEHUCNgwCUsV4HKA8/beMz
	aJAWaAqjkLGsy1F1zdHPh9atdvjGdIWDW8wekH5TcggPsertlajPgT63n8l5sOC0l6RWSo9P9MR
	zc3r+8zBLfW5n3k8u2eUDoW149FmOgZ7Gh7XFPv5duF2QjIestQ7ooFT1eOfnPfDoUnSeav4zdJ
	7ckWiTbcas2XHGObuNxAQHRVWH6MCQZtKA0i7xUDUTlWNUiYNCnNR7URJFfns0pWK0yxB8qGmbP
	ne5o8ApbpC8orNMrK7/ZPySSPZ92t0zxEJh6i7EvIGtzDZig55MEK9C32sHXSphz9gfTX0fA6Od
	OSD/1FnFTEHMbGlyGA9cKvATb75+V3Up/U7raLjFhrF6KmAjN65DAP/vokoA5ulamVkSY0ZIFJk
	m6ioH1isHG1KSFo6MCD5+OV6CuysVq00qRMD7yevlbCvIaNNBg31Izf/koKyD1KVXaNYLEovwdJ
	esaGXas6KTcsnsa8jFF1GT8ppv6v4VqnwrXDjbe/zSdE89CI4DD5D52SL3gGvBWiFS7wLpmBpJK
	Gyk3mUG8KcVOa2ng8MF733Jgwg==
X-Received: by 2002:a17:90b:520e:b0:3b3:ffa8:6bc5 with SMTP id 98e67ed59e1d1-3b5e064ab95mr2516216a91.60.1796413152053;
        Fri, 04 Dec 2026 11:39:12 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5c7d486efsm10860619a91.9.2026.12.04.11.39.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:39:11 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Roger Quadros <rogerq@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Russell King <linux@armlinux.org.uk>, 
 Pengpeng Hou <hppiscas@163.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-omap@vger.kernel.org
In-Reply-To: <179635159347.74470.16721954824494760766@163.com>
References: <179635159347.74470.16721954824494760766@163.com>
Subject: Re: [PATCH] ARM: OMAP2+: display: use IS_ENABLED(CONFIG_FB_OMAP2)
Message-Id: <179641315124.2481230.2831160320368444690.b4-ty@b4>
Date: Fri, 04 Dec 2026 11:39:11 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_113940_889854_BF6E9455 
X-CRM114-Status: UNSURE (   9.32  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 04 Dec 2026 10:33:13 +0800, Pengpeng Hou wrote:
> OMAP platform setup does not create the display helper devices for a
> modular omapfb driver. The helper registration is built into platform
> code and is needed before the later driver can match.
> 
> Use IS_ENABLED while retaining the checks for a supported, available DSS
> device tree node.
> 
> [...]

Applied, thanks!

[1/1] ARM: OMAP2+: display: use IS_ENABLED(CONFIG_FB_OMAP2)
      commit: 7b5fc58bf4305c7d01cfcf559deeba07614f2696

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>


