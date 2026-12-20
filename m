Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D42606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 21:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u2NWNe/r;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=f7r2rrhV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nj44+q++GLOQz1/wbshPAWo1Fy4duIuoRhimtJojPA4=; b=u2NWNe/r076r2J
	XV0KYwOYmtZmF5zUFiC8OyTs6tEPcKhJBg3pXDNf2wBudCbPONzs2dxvHRSKM9Sas2dFOheRQGFxp
	9G68y+Q3tRQTugXQrrkkGmam0SkfjEj9p5i+DLG+CjfjFMN5+wPeuF7Sje+1bIQEw6tAG+Dw+D9E7
	LfUxp/1hf/TOqh3bI8RYuIVXX4fY0LpnRzjXJ5Uv3PT5p7p2dmhTgIsgP8UlGHDDnWBNPnlInkbch
	UjZulEtXQwbYFE7tV7FuXNQ2KvOZu6/jkUJSMkggXyWfYwIwprdvAgPJ60m2ohnjdvxnPn/coSiYD
	asMK+2vY8Z34TMLNuu7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfOEs-00000006ndu-3nwn;
	Sun, 20 Dec 2026 21:14:42 +0000
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfOEq-00000006ncu-2eFy
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 21:14:41 +0000
Received: by mail-yx1-xb129.google.com with SMTP id 956f58d0204a3-680c21f000eso3106252d50.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 13:14:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797801279; cv=none;
        d=google.com; s=arc-20260327;
        b=JNNO8wGJEI0bLeVZXmtJrFyGcGWt78j0XpEOAIvGbgGUO9I4KiDXfRsdkNTaCas8Y/
         UXI78IchoaE4gi7iajUUU763i/tWR3UZ0rCnstDDFn9E2GWSPaxa1o8Xpq4JTFaJAkI8
         pbrqmJVG6Hk5+5kbHcQKc7SDBgL8RHp6n6FVsqDrbzC4vk7w+ZVq9AkpJ/ct+Q3CxbDw
         5719fQsNh31zXt78BEjbYI9oWDl58u8eW98j9vyP1UPjJ0nDs1RDReFTWo074/86qmny
         A0s9lrRqaLU39Jo/SR1U/3WCKwommy++9UaQugt98s34C15qXsrqSfwdhGhqPcTGDk+S
         9C/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nj44+q++GLOQz1/wbshPAWo1Fy4duIuoRhimtJojPA4=;
        fh=iJ2Rm/fKntEIUB+d5KX8eMv9lmIYpG28MGkUwa2b2xc=;
        b=pSTYhxshO3Y6h3GSEh5CO6RKE8JMWs+nmW2THzbVuKA3gmIJn+sBKujeLH5z4e7dDb
         SRI87zj0h3P3sH7E5+uorkLtR9g7gkJRtX/H2ky8rws7Syo6fXzugSDXsac/kJg3ENcx
         +GJ1OREa268YK5laT1HmbvMH3CdghoX3GNMGxYpAhNG+JFxeiI4dCtf9AUGHXybNCrXk
         N+fAAXVbtsi2Sn6vKuw2cxF6bQk/Qew7DK45v1B5XeIVrNGW84/p2L2s2etVV83YOZ06
         T2/E9gDMXP00+OwcqesHLqPkNNQZdba6ODPsEgyKUVMFiExXpvsjJoGPORhP1F4y7gCT
         bTTA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797801279; x=1798406079; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nj44+q++GLOQz1/wbshPAWo1Fy4duIuoRhimtJojPA4=;
        b=f7r2rrhVTU3Hm2WMiCZ8y3Z+wycwv5iHoUzXw6yF/ObBB8nQSDY4ZirvldoyzgpE0O
         QUqWCDOcZrXvO4wExGLiftTkzyTUQnWlC4hKS0LJXnUVaqcZZ0tu40lgq5NIsj22GbUV
         5srbjObZFvxfVm+PlqoBBk3tBRID2UZPEbY1od2mLFUJcI+aNud4FIiPMjm5I683CPuH
         YJ2MdAALs/BaKqkVXH1a6lbs/V/MBz2Cdb7morseV7BCvc8/tjyF8JnJCIsY006FTmhz
         wrYq0oI5wjqITIHucpyRvyB8HtSr9cdQqOGgxDk9xjGAXjFaMdozPVDjWeK/k8nnp8Du
         b5VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801279; x=1798406079;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nj44+q++GLOQz1/wbshPAWo1Fy4duIuoRhimtJojPA4=;
        b=Q6hw/lfrGWJQjzDd/B+8DM/8eTmNve7JGUPJhrtXtiSUlRf7HD79UdjnwIKJbfjbpE
         iTtKr1L2S4KdPRbFnZtuT3JJ8pZyUj30lrAUTlAyxRHKzSEO/01fQKLJ572WmSJ1odjr
         b/4IBETM1VWY5K86Z99dHHi+V7stBSDdXbjZYyf58PW1CNIqtuIgBsoSiBuzs8xgHYtA
         lVxyv4oG0Ki5zy2DrzxoyWu1ikm47RuRQ6AaczL0OZX/XiM2exQsXisVVfju21US/jnQ
         Mjg6agHXX2PJLEyPcCwUkDl3S0CD1c5D+qS/w96y2cf2TnwSZJZeJBRXJ8A69+c69l6z
         MRPQ==
X-Forwarded-Encrypted: i=1; AL+hErH+mZwMcsFbtcpotQ0m+fzWA8RRfUErA2nVh07UEfsX/Q2eYursT04xqwbhi2s4ZDyotNXmwDCDbazAQBseULtg@lists.infradead.org
X-Gm-Message-State: AB4q+uHGpDbhLv/Twg4+lTWObDeDgs4AZi5gb8a0+GSVsDvx0RK5EGfw
	EB0NjALcVc8eeR5r00drQdOyR8wGhDU+5k7u8JlgVxm4j8Q1GvqGj/yo6o0ofUuskwOjTTM9QcN
	5Wxy4UhDBVw3vArIc3S72OWab8r3ZLA4=
X-Gm-Gg: AZFdTZc1GOz6pdIas9ncivPvXlvoUu3hs16g40UjHEBvXvioFHhdPgh57MUp62jis7B
	1uC6lQ18Zw+lkXX5ijoiWr5BzzaGKPu5vaQZubqjls+TV8O3dBbL9Y8vxl+7HOvAqZpYZBw535i
	CodE1kdVy3CvIFF9Kd6FtwLawDjyrWPlDqin1/MNAQNHYa7SNQDcrg0D0ggGk/tk7OCdsU0hHu4
	oTvpuNzVyhDfHIkKk2jeNhNvgOdzZkDVCQn/WIkSxY50GnmMae+hDCxR1i9vGDIJ8UBfLeSVG1T
	KpFjnu5jhefcIogJvpwufoQyln93fzo/fWGD/76iww1qrY9Hje5XVhe4haSorlwhV2rHbm74C7c
	iRSWGRTsJpbIE1DT9aI/JP8k8bshVt6pNISgeodvX+Yfc2EUzc26TBbkagedal5wL8AJjh2xpYx
	JIzqHgyppovHgo/59T+9O4auotj5rdlPUtnn+x
X-Received: by 2002:a05:690e:134f:b0:67b:ed25:6981 with SMTP id
 956f58d0204a3-681d9e6acc3mr1829651d50.77.1797801279277; Sun, 20 Dec 2026
 13:14:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com> <20261217-audin-increase-reg-range-v1-1-701446172a8a@baylibre.com>
In-Reply-To: <20261217-audin-increase-reg-range-v1-1-701446172a8a@baylibre.com>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 20 Dec 2026 22:14:28 +0100
X-Gm-Features: Aa3M54p0YXmfV3Rr00YXiW1zFtFZkGkjZEURVx5T3QLSx1FlqBUTEtvSi77Ksqo
Message-ID: <CAFBinCARe+02EEow6vnpdCK3LKc3todJE=Zg6EHkFBk63Upj7w@mail.gmail.com>
Subject: Re: [PATCH 1/2] ASoC: dt-bindings: amlogic,gxbb-audin: extend
 register range to 1KB
To: Valerio Setti <vsetti@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_131440_720837_99256FCF 
X-CRM114-Status: UNSURE (   8.54  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 11:53=E2=80=AFAM Valerio Setti <vsetti@baylibre.com=
> wrote:
>
> Following an offline discussion with Amlogic engineers, it turned out tha=
t
> AUDIN actually takes the full 1KB range. Update the example
> accordingly.
>
> Fixes: 7894dc80c49c ("ASoC: dt-bindings: add amlogic,gxbb-audin")
> Signed-off-by: Valerio Setti <vsetti@baylibre.com>
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>

