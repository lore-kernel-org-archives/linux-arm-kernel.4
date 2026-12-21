Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 731A1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 12:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xR8pAlKV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKlo+9wZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K/Rb7zMrQih+DrrmntL2aIMGzFeq69yrVS15/W+HO3w=; b=xR8pAlKVVEaXo9VIX1r8PCxvOj
	Yzr8VDaKaGPpPuENMrcOMo+Of4QKXMYoZwz4SSWbNEwZKFfS2XLrrHwIaSAHjQ25zFaUWJpeB/u1n
	LYmgsZJwDsKBAJul9DoBJdL2JzpmQdTYwqbvnqdd6+q9YtyDfWp8+uwz08XOm+D04fZYuTHiClFre
	9JfDc6CX3UaLkOqERCb6RoHASwKiQRvzZLlFiic5TTa7+l/3WXXLoLvqccpLTy83swxdFs6lM/15l
	LrVF3bQui88G9nQpVSS0kUbmYgWljJ2rGPG8rBRohn/zaT7yM0KdlOObN6HKK+0CMKWP5+ynulRi0
	D6l7wiLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcES-00000007xDW-1kyP;
	Mon, 21 Dec 2026 12:11:12 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcEP-00000007xCt-2AI2
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 12:11:11 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c59b602888cso144419366b.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 04:11:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797855068; cv=none;
        d=google.com; s=arc-20260327;
        b=Vg89bD/xLFwCc77Gz0eYjL9oeZpQbt7v3VnjdNvC0Pb9cAHt8cm6o6E9DuRtgUgh50
         poeXhdJEI8WqhhoN0iDeO0HS0gB2DTyJwKSKhP4l/eKIOl5hwzLnjelraJOpqckmvBKe
         XmAhmrmJWmy7TqTOxsSnnCtIxjeV6Ntu/NhgO2L736D6YDHFvAavVcbk1deeJPmcW9FJ
         QHOuzZsVO+ABXeYeF9ILlHjJIg4dQvdF2PPKdzHelSfJGom6NDIDBvjweIOrYyYF4GY/
         SdSZcujGLTYCOSlwosUpaphtHwcn5A9KfGbeHcdMev2KfTgSaphfCI76u9skbe31yETL
         m5cA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=K/Rb7zMrQih+DrrmntL2aIMGzFeq69yrVS15/W+HO3w=;
        fh=1w8NlIeuNkAEdH/LcVsX5YI7pr6MSLDtp2SUngINjVg=;
        b=aDRApq82nY1VzUfZTJRL7YQgfwkRL4Dy5+tpwIoFGQ/TbW7A4YyI7H7vZ6KVdvqblO
         uDT9x88wgHy8uvma9XQ3q3djpYlLxzse3aRYSNNPVP8TAXX5twDokc1kFbu8UuVbotA3
         8Rg1dw+8OUvf+KMqeGLgjPf+nEfjs9C4bbFwOyBeuelvS1fzcOlyTNP+9uC81EhzSXDZ
         TujzyetGvHckhqql7jXoYDjBrwRE2cdYGM8TdS5Sh8SI47QMWFT+QCorOBVk+ow2B9Ll
         dMhbFqs7B5FoOw2jD6FZEGGPHfCPFbG2ZRbekNklsKCMRQn6G8IVOBhiWOYd6QrstW85
         9ydQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797855068; x=1798459868; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K/Rb7zMrQih+DrrmntL2aIMGzFeq69yrVS15/W+HO3w=;
        b=jKlo+9wZGg0uoiB0JlwVE6X2qoE1OrXsT2xPeM6ZvicmnN/M5a1RlIQTd9/RvllqSY
         s+eSnO4e76O8iYyWYGLQL04u/Xa6GuhNrqyjAznxPJeggtPnkbhyObcG2clx78kd5vaN
         oz3x2E7JW6QEHuB3hYXUVKxLBvKwQNSApObPw5e7kdrMu8K3kCcDCGA2PI+Jj2uUcsx6
         F7IZD9Q/jPmfTafHH4gRR+QX49XscRfNa5HyZ1VuZYX2x/88qkivMZQBM1hDIkpvOr/X
         H+CQasKSJ4wwZy8ofK66H5WmthRV6F0CY+s/D9PRmmsUVd+aLKVi1MJRcWajG452T0cV
         QLhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855068; x=1798459868;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K/Rb7zMrQih+DrrmntL2aIMGzFeq69yrVS15/W+HO3w=;
        b=X/b+5/aJzfQrXUyEu2QatAOb8Xq8SyEEmmh/8T2cZmA1AupsvB0p/Lh/ix3JHdCNC1
         Ne5CnbczmDhcKc0Re/oExgOqoDbslYQ7iGvBgWf2F3JgyJ9Y9RPd+zozEFILNI8xzzlW
         iuI5xOrjzN2H3DJ/D1zINorJlSZ1sDupCR5YTlx/qNknRiBKSZee2W6qwclCRD6ZQikN
         LHnaPqsM+LIhEF6rH5oFAROEXQ9b/ARUAQ/gWBuhlRZWW9L0Gazi/w90UtXeTN7nZ6mR
         yGn9WqC84jYqWNt+/weVXbPhCF68R7tfDgr9OdJlNXlJhOc3IRqZz3+BeDl5TasO6euG
         XGGw==
X-Forwarded-Encrypted: i=1; AL+hErGGkqOWhKY8/CnMA1hQtQgTCVpf0T2+GLZge57BOaPZR3j/47JpE82lNbdyYMl+/WzlQplrAFn0iIZ1L15YRd7l@lists.infradead.org
X-Gm-Message-State: AB4q+uE+poo/oof9PQS80rZEB336iyb3Kzpe6pPbW0xc3ANwqMdeNWSp
	Zs9OBSJtV3eIA9ROw+YwFhOkkzocs2xvPEpipe+GhAndkWODdq3mVJ6TaVkMGkkyQT3ODD6qREh
	myqhClGxmRHdQP+G1weWysi4bsPAhuc1kI8udpQs=
X-Gm-Gg: AZFdTZdRFwbImK9ZoP3sD9RcfegYvyl5pibX1VCkHNENWf3v9A3j2KqnnVIRY65Iuke
	1DS8b9mWhwfGXjCoPqRzI09Kqr6F9VfkBdI7YsrMQyKliBEnNyFu1EWjCry6Z0YRoWtP0MRHs4n
	OiaEcMxjM710w5JxVY50F/CUOk+X2zgLQ7KQeesrrDrk3df4ljfU3e+SR0xu23VSONEoYTYg8Lv
	8vOPTj6HwLkghD784JRRcT7Z8CpjK33O5f1lF5viCqSalchh1bzEHacLtqWKpCMKhMQQdPh1HxN
	h45CMSIMklg+SMOBNGk7j6gSbhUh5rinVVprx1ScpjYecdr2NkuH9efmBPlBk9YVz3KRGUTpEkZ
	Sy76HoUVN3IsTN/jauVnV/1XV1LTYpLIm1a5yEJrK03AGBL3JIrJJIaGbcA==
X-Received: by 2002:a17:906:100b:10b0:c56:4f24:7459 with SMTP id
 a640c23a62f3a-c599c69a6b2mr258007066b.25.1797855067445; Mon, 21 Dec 2026
 04:11:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220221714.982616-1-matjss3346@gmail.com> <ayjZcIqAa4DD2QzZ@monoceros>
In-Reply-To: <ayjZcIqAa4DD2QzZ@monoceros>
From: Mateusz <matjss3346@gmail.com>
Date: Mon, 21 Dec 2026 13:10:54 +0100
X-Gm-Features: Aa3M54qgEa6nGo6SOSucmDVRXUY7pwWZ8Y5leP6doZJ9pOzyHmaQhiQUblR1R7o
Message-ID: <CAHuHQG1Z5Xf8d_zAsPMd5K0Mk1R=vqBFmLi_9ziEyO0yjLzbsw@mail.gmail.com>
Subject: Re: [PATCH] pwm: samsung: keep the output running after a polarity change
To: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>
Cc: krzk@kernel.org, alim.akhtar@samsung.com, peter.griffin@linaro.org, 
	linux-pwm@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_041109_570777_A8160E0C 
X-CRM114-Status: GOOD (  12.27  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Uwe,

> > $An AI assistant (Claude) helped to find the bug, write the patch and
> > test it.
>
> Did it help hitting the bug, or only fixing it?

Only fixing it. Rani Hod hit the bug with an oscilloscope while testing
the PWM support for the SF21 in OpenWrt. The assistant found the cause in
the code, wrote the patch and tested it on the board. So my sentence was
misleading (and the "$" in it is a mistake of my script). If you want to
change it when you apply the patch:

Reported-by: Rani Hod <rani.hod@gmail.com>
Closes: https://github.com/openwrt/openwrt/pull/27465#issuecomment-7895131898

An AI assistant (Claude) found the cause, wrote the patch and tested it.

I can also send a v2 with that. The next merge window is fine for me.

Best regards
Mateusz

