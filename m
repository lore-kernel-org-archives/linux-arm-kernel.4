Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D8A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 23:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pcU86uMM;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Vnw3voC2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zDe0sueKPyKHoI7YrLOtHAnAlCPMrfHLdJvL1YM43Ds=; b=pcU86uMMYtIhNr
	Ouuy9zAedHnPxYmQvXJevjHoXwmD1riC6eVopwHB0z6tV0Op3r9OhwVUOvCFCSiHfkbCMligqcirB
	HxXiLNd8b91mLfnPeAmc62bxx9r+8KY0qBb7aLHgwm16lZq5Y3USdzKcAsoqlBK3n9a52BYG2fhYu
	xsR/my+G/7Bl/oavnA/TZa/l6C8dR6/SvRWH+k8yt9kvHIDR+6CO2ckOi9ZuDttyrO2SieAi/N0Ug
	4GTq60Jl++W/CfSPMSIS+iVOsun1lTghL3CMrbbKf8bb4WjzFmXyU8D6JGh0iTrxQSwFjuhpC8wFM
	lAVGkJKR09pSJsvqd+5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcWPy-00000003jiU-34vX;
	Sat, 12 Dec 2026 23:22:18 +0000
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcWPw-00000003jhi-03QO
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 23:22:17 +0000
Received: by mail-yw1-x1134.google.com with SMTP id 00721157ae682-8b4d26094beso16274097b3.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 15:22:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797117735; cv=none;
        d=google.com; s=arc-20260327;
        b=clvebfe557WTXP+gIumb98NiJK06IVLUrSwGBFne0yoI+mk+M1jn3NHXNZY0Ra47Ja
         WmJgXaL3kx0yqhh0pOm5sYUenJTQtWK10OUAkrQbGWyE5sQocSLuhwWNFxvMp2lWwQDD
         wcTAO1TV0X0XCGnZGm1X3h0BT6wak7VyIGmxJDHPxLXIcN0Ajd2BA9NNhC5FjqbBm7o9
         gkFuSZZ2Yu2EqJQUaTw8kc6azSIqVvjHrdWue8ce3evnJHMW2zdGIY1NP8tJCCABsQSI
         gEhm9+SStrndPU2j3n7ubKtL/wWm5ZptrIdLQoICNuApYytGh9+q7R4lHGlikpUHY8kn
         miSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zDe0sueKPyKHoI7YrLOtHAnAlCPMrfHLdJvL1YM43Ds=;
        fh=2Rd8Kt5E93ZHssXNxh4OInJFtp+3bf+mFRyGBuOfTEY=;
        b=dqxTYdlXLOTtdeaqKCxgMRCJBxVS+YZ8ikpkm/DsS+7gGVGlPjJqwe7/hLqco0XTDG
         nGoROhXTrmiTVWV4tiM0VlqXeUH/bJ7owkUNVD4N5/9hbq9XG5UloCCRVxmhRRpyVdnX
         DRZ3qWcKsofQnPajxobODvMbEeW6MxTgLMbnDGJgOWpAAfb6pBhqC8AbGGiQ72MCfqen
         MFNtvIORnLSIAv1wh8EZJegCMCLOn2DCNnWnkIbaTv3ZlBqVU491d3jG3IhXgQi+6xwb
         9ntHuwCiaptVrpp6eYPy5zs0mE26pxZQcEab1ctmIT23KH31AnlhazmlDGiQmpcH2FXH
         ASlA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797117735; x=1797722535; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zDe0sueKPyKHoI7YrLOtHAnAlCPMrfHLdJvL1YM43Ds=;
        b=Vnw3voC2CV9fypowpY0+lx65e4eEhviQMy6yokKg+hYTwcwgwFkcwkQf/3po6S/94g
         6g51wfmulfHlZDoGFrJSHmwmfZPhRmEQ7stxpYyqyo4VLsBqcVeutYa1jNd9aMOv3TQl
         GAGLhLyydi1idu8R3Lag+bsL8SSHzzNK0zI62uhZTO9p2kaZCzSqoGcsJBQliHz9h9PH
         9fRgoPMDu17HXGqQibOH3MlwHq+cEm6/wCcczX2XMoABVpMHNNm7IIngLv+a5ObCE04b
         r6ZkDeku129cytWS/VpNC0fk3ScT+oovWv97aNeU/BdIpUXBIoEY8gNwiuooaUtHT9aI
         GfMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117735; x=1797722535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zDe0sueKPyKHoI7YrLOtHAnAlCPMrfHLdJvL1YM43Ds=;
        b=VjNc7dKvVYloiFduGfHt4F5xnBMkFYNDRaLV4lVumqQ01aJvtcRrfMDjkGJz3f4ff8
         /oOyly6lNaszJHCl9elcWAG+hLrmVnoHLBYFjMWtoeNMowpAfrvx7eMdWy6Uxrr34+Rp
         3Xf3HQ+5f0r7tP8x4MyNdTuqL3nEj9pA6jWtmOsiStYNcvX3l89xIgBTuRWVz7ofwn/q
         2ndpzrjfmQxgP7iM8eKHkXm197Iv1LZWu1hxMvLZ139Q0gshE+teW7bUbOVbOcUoHIuZ
         X16soRpN94E3Dv0cJMCtV8fNtm8uIdSlm1Bg26+gsb80L6iDujTxA55l6IHOSIDQhXwd
         zPig==
X-Forwarded-Encrypted: i=1; AL+hErFWPxm3GLwfTYgcPNzyjIvM/Vm+FuJmsTRjQdGizLVJCdxjZnLd0wlKAZFuPlLkT5/nD/C/rEHUyz9P6mSINgNn@lists.infradead.org
X-Gm-Message-State: AB4q+uGpAzU5vMc3IM97IxPx7ldvHngsGWIpatK4uEZ5zu49nqgNQTRq
	7NzAb8YuHlcxvmuYlB+XlRXVBGAN9UT+Xc21wuu7M/GBjac7eMhwec8s7TvCgP96vphcCd3vK4G
	8VBUAiLpDMuJK3gsbx2SujXcMOH0UrBPaagpp
X-Gm-Gg: AZFdTZfQDU22dgDGWo1zGecX5XkHiqLGEizX1dCP1tI7PSczkm0OqK2vhK36E6IzXr+
	fdNaDLiV7AtbjEEt8Kip1dHX0VX5pq/WUEnrKYtq/GKNvswO42agLRStBZFZVVLUZU1dwK7CFDv
	Vfw/ds+hyrZlFlRExj6LpHtAdev0ELZd8Y+NuS6I/su0GYgLE8Jmved8ZctsaqIhk79x2D6uAjC
	Kyum5TwGQh718NZEtB3oRsemCLEco6cQdhWwBQf5tPfq3yTew+7AGZW5SSD3fscjW+x43B2dp/4
	V/KNndg75twT5w1N6C6Ppzs6v835pvP/feoXEkB57Skx99+LoOWFTjVKzsu890+hycl6uoRdAxC
	yKSi5mUoY43RSngBRltFhYa+kicDfzFfuIcGQkcHFSjokcQaNlMBdR/svobjUVS9clb4749E=
X-Received: by 2002:a05:690c:a213:20b0:8b4:c9bc:e129 with SMTP id
 00721157ae682-8b77272fa4dmr7062127b3.49.1797117734681; Sat, 12 Dec 2026
 15:22:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212055706.33695-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261212055706.33695-1-shanshanzhang711@gmail.com>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 00:22:04 +0100
X-Gm-Features: Aa3M54o4edtf75bcEdcJ9HEP5yE-j-Ry0Uuejgkbesf1QS5Qg9hcCEe3YWsd6E0
Message-ID: <CAFBinCAO+3t2DkNV8qXNybfcG-uQarLW=y32e_+a2jmg0AKCFw@mail.gmail.com>
Subject: Re: [PATCH] mmc: meson-mx-sdio: Use raw locking for IRQ context
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, linux-mmc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	Jerome Brunet <jbrunet@baylibre.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_152216_062521_DC2D1C07 
X-CRM114-Status: GOOD (  16.08  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 6:57=E2=80=AFAM ShanShanZhang
<shanshanzhang711@gmail.com> wrote:
>
> meson_mx_mmc_irq() is the primary handler of a threaded IRQ, so it runs
> in hardirq context.  It reads the IRQ status and command state, reads
> the command response if a command has completed, and acks the pending
> interrupts through the MMIO regmap.
>
> On PREEMPT_RT the default regmap spinlock_t is sleeping, so those
> register accesses can sleep in hardirq context.  Set .use_raw_spinlock
> in the regmap config; the MMIO bus uses fast I/O, which makes regmap
> select the raw_spinlock implementation.  The critical sections only
> perform short register accesses.
>
> host->irq_lock serializes the command register sequences between
> meson_mx_mmc_start_cmd(), meson_mx_mmc_irq() and the timeout callback.
> Since the hardirq path also takes it, convert the lock to a
> raw_spinlock_t and use the raw lock variants.  Behavior on non-RT
> builds is unchanged.
>
> Fixes: 59472e8c2943 ("mmc: meson-mx-sdio: Switch to regmap for register a=
ccess")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
Only two days before you've been working on the meson-mx-sdhc driver: [0]
You took Sebastian's comment for the meson-mx-sdhc driver and
incorporated it into v2 of your patch.
Did you consider using the same approach for this patch as well? Why
did you decide against it / why can't the same approach be applied
here?


[0] https://lore.kernel.org/all/20261209161130.Qz2Vnt0p@linutronix.de/

