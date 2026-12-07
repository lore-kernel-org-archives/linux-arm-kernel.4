Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 604E5606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yzRAFlny;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KU5DzFTg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=izN3IiE9RcVAZ+PRPX+ZVfPlP/mjfQJWMCVoIGgGmLY=; b=yzRAFlnytw5mu9
	aOQPe0Wi/fzlXZUxFICtLlqgurEUyd5fK08SjDEo3CZ5Le6URUNhvaOUqDPLy5dJjLiBWQhDtNEqI
	NlWSX0clWbIQAAnyqjv56JpuxCfFz5MzdtSW0Wu+FKRnV5Sx4SZQ03nuoNVmKKdWQBjvfppTYmAR8
	n8PTF9QKmJKL/1nE93Sstt7qFkXT0/DiU693HxjLCeBQfNNxlY15y0K7FDSz04SiSRZBRJvX/QTyh
	BLXr/e3Wyc5yqHluVGUjs48It7wn5g4+i5S6DFjvuUVzVIuESWvg6wr+JUItKAvB0FiEImuWAnG9o
	+tM5K1Jt2M8yHiLYkVew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadBi-00000006qRP-00Wh;
	Mon, 07 Dec 2026 18:11:46 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadBe-00000006qQp-46fb
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:11:44 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so25487345e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:11:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796667100; x=1797271900; darn=lists.infradead.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=izN3IiE9RcVAZ+PRPX+ZVfPlP/mjfQJWMCVoIGgGmLY=;
        b=KU5DzFTg8TKcWheVYoeUXoXaof+IYI4fZskDbRHFnrGulJ3NIgpdXvTF8kTviXesf2
         2LvwvfiPCUNS+l4DvdKO18h39+hPsheh22sSVRIo8ND881ly4asV1cfAf2fv5au2lmYS
         VC3r/oETV/w+nAcPkf0denJuAWLR2W2bIN6EFyQUr2+Dtu7WKZNCSlLHdbjXOYdnqhqk
         RYO8RyBXP2RKvUaHW8YmgEw44qrWu9UA8jTjgaX4x4hkruh7vgaxBN7EjQkjZQmw+MeI
         Zwsr5PiP2NBRPsroCH/7cXPssan2r/5RyyfHE+FVXhwQ2QouoVLumsq8/lw763M+yGj5
         BApQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667100; x=1797271900;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=izN3IiE9RcVAZ+PRPX+ZVfPlP/mjfQJWMCVoIGgGmLY=;
        b=Bt99eoDi5z1oVTI51XK1M1z5lrwZm9SNBHYho9iglWBdJdI8CZtBgo4kr2v/a/pT/N
         btxfGPAHHh0ErAd0VnW4Oae73x/j06t8YE25vlUBz+Vn9XyagEiDonL8NJqJ/R67DcEd
         k3MfcCnzlXvruLo/acA6FwOVArfZ+4L7z7UrGy19EpQX2357LhnMjuG2JHYdZLOgoIJB
         MgJNwgsrjO9csORoaAwRRyM7gHn7z9PazPSJ0DILY757xHBGrFQ2+eth6STnfBTn0IIF
         d2GxUngGn6RkJlsrxkLaNssEYY+WdyiBxQegBvWuec3NGtn7CgGU1MFJrDHc0F8N8XvK
         3vHA==
X-Forwarded-Encrypted: i=1; AL+hErEDTVeQmnsd16RdHFXJ808rPZxCbRfOKnCTz3AVJf91AbxutGKuWNoLRtoyQmrpMV+AAApcMESpoXxZaeHRp93b@lists.infradead.org
X-Gm-Message-State: APuU4Z+C+JZ0CguLlKd+fM1sX9Iq6kDspJ+gg8p2WA7WpbCzAPXmy/4L
	Vvwhd741huHqDp1OIqZrMv1SU+4lHQ7kCcBa9m2LOOCIZSsEbTRp3cbpdfcRr4uy+2Cqa2iQ9vL
	wfedaq58=
X-Gm-Gg: AZFdTZdP7k8GolJcwoOSacg7+YkLFEdye7HsvEqvBgcrAW2LGZyn64YB7QmDjI9OJxx
	tJj8ds+8pqQxUgdFX0ocbKsn9nWeSJFxVw5cP48KWX7WQahdm1kvHgsI+rbTrS/iC8aHnqQmHG4
	YoHnUInOZUCMYzeFBN367w1dxd6v8SvtPhsOXF5nA4ldxx5sUuAiMfbD0gosnCo3lA0hAfm+zSj
	bTOOKQEN0icuDyThp65dyQVm7cw20dz4skbJUGqSmjEJr7E/f5nly2SLtfQT+rRa3hL8z769Pu/
	bD5r0N6rLFL2CiRreJsrnntPrFx42/7twYrMAwRsJX2M/jM4fffh7k4h23EeBss+n2TVMswHhgT
	ePdne5o1KjSNP0TQwh3j7M/BVqzDogOnUr2UICtdArtC1sIEgV89ACiVnL+x+mHDiqQOdpvfxJV
	3Ug7jpu3lM0H9jWYxwu6yZdHlT8jTHUaKvKEBJfSQMXVqmNYgCfNOgdfzkdRkqDps3WxC3/B5EH
	CVDIeHQ8OelJ5HysyAMxxjMGqbaqXdk2ZphLubcgTJj30Bc8n08Q4UjTAcwyX/kK9ClHSJFIXkl
	D7xvR8QyuUd+rZXoit6guJw7bs298jl4RmSpaxgrqOw2NR9nhHJx9RT1vgMu8osQT1PBZsavMAC
	4q/uXKWSwq/UVFspBaNHQN+oaeuZWhg0g3gv0+nSTee/9+OESgmY5qH9FNpCVa0e9gN/HoetZnd
	ZLOLljCJN8YH1ZTwHX9c+j/9k2rg==
X-Received: by 2002:a05:600c:8b48:b0:4a1:dbdf:17a8 with SMTP id 5b1f17b1804b1-4bbeb6ee379mr259407765e9.2.1796667100530;
        Mon, 07 Dec 2026 10:11:40 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c51f77sm8921675e9.12.2026.12.07.10.11.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:11:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 18:11:39 +0000
Message-Id: <DNEPBYTHMCUT.1MHINXXD4EL0M@linaro.org>
Cc: "Christian Loehle" <christian.loehle@arm.com>,
 <linux-samsung-soc@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-pm@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 7/7] thermal/drivers/samsung: acpm-tmu: add
 .get_trend()
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, "Tudor
 Ambarus" <tudor.ambarus@linaro.org>, "Krzysztof Kozlowski"
 <krzk@kernel.org>, "Peter Griffin" <peter.griffin@linaro.org>, "Alim
 Akhtar" <alim.akhtar@samsung.com>, "Bartlomiej Zolnierkiewicz"
 <bzolnier@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, "Daniel
 Lezcano" <daniel.lezcano@kernel.org>, "Zhang Rui" <rui.zhang@intel.com>,
 "Lukasz Luba" <lukasz.luba@arm.com>, "Alexey Klimov"
 <alexey.klimov@linaro.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>
X-Mailer: aerc 0.21.0
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
 <20261207-b4-acpm-tmu-irq-storm-v3-7-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-7-cf7a288d17cb@linaro.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_101143_079355_8D1613A1 
X-CRM114-Status: GOOD (  30.81  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 7, 2026 at 4:53 PM GMT, Andr=C3=A9 Draszik wrote:
> While a passive trip of a CPU zone is crossed, the falling comparator
> is parked and the thermal core only samples the zone at its passive
> polling period and when the zone reaches high. Because cluster
> temperatures swing by 15 K or more within 15 ms (heating under load or
> hardware-throttling at the hot trip), the core's two-sample trend lags
> the zone and step_wise lets the big cluster run into the hot trip,
> where the hardware throttles it.
>
> Add .get_trend() to report rising at or above the trip and dropping
> below it, caching the last .get_temp() reading under tz->lock.
>
> Pixel 6, non-debug kernel, 250 ms polling, one boot, 2 to 3 runs per
> cell, measured without
> "thermal/drivers/samsung: acpm-tmu: honour low if unpolled". That patch
> never arms the falling comparator with the trips used here, so it does
> not change these runs. Columns are TMU interrupts, peak temperature of
> the big cluster zone and the throughput of a busy loop on the two
> Cortex-X1 cores in million iterations per second.
>
> Both Cortex-X1 cores loaded for 8 s:
>
>           step_wise                    power_allocator
>   before  85-232 101-102 =C2=B0C 0.87-1.10  28 82-83 =C2=B0C 0.50-0.51
>   after   4-6    98-100 =C2=B0C  1.03-1.06  28 83-85 =C2=B0C 0.46-0.49
>
> All eight cores loaded for 60 s under step_wise:
>
>   before  3700-4450 104-105 =C2=B0C 0.64-0.66
>   after   9-95      100-101 =C2=B0C 0.72-0.77

So, the advantage of adding this implementation of ->get_trend() is
the lower temperatures, lesser number of irqs while maintaining the
same or better throughput (except for power_allocator case),
right?
This should be added to commit description clearly.


> "arm64: dts: exynos: gs101: tune CPU thermal zones" tunes DT polling and
> sustainable-power for power_allocator.
>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  drivers/thermal/samsung/acpm-tmu.c | 25 ++++++++++++++++++++++++-
>  1 file changed, 24 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung=
/acpm-tmu.c
> index 6331bec60b43..c6dd81d529cb 100644
> --- a/drivers/thermal/samsung/acpm-tmu.c
> +++ b/drivers/thermal/samsung/acpm-tmu.c
> @@ -80,9 +80,10 @@ struct acpm_tmu_sensor {
>  	enum thermal_device_mode mode;
>  	bool enabled;
>  	int fall_low; /* -INT_MAX while FALL[0] is parked */
> -	/* Last requested window, protected by the thermal zone lock */
> +	/* Protected by the thermal zone lock */
>  	int low;
>  	int high;
> +	int temp;
>  };
> =20
>  struct acpm_tmu_priv {
> @@ -235,6 +236,26 @@ static int acpm_tmu_get_temp(struct thermal_zone_dev=
ice *tz, int *temp)
>  		return ret;
> =20
>  	*temp =3D acpm_temp * MILLIDEGREE_PER_DEGREE;
> +	sensor->temp =3D *temp;
> +
> +	return 0;
> +}
> +
> +static int acpm_tmu_get_trend(struct thermal_zone_device *tz,
> +			      const struct thermal_trip *trip,
> +			      enum thermal_trend *trend)
> +{
> +	struct acpm_tmu_sensor *sensor =3D thermal_zone_device_priv(tz);
> +
> +	if (sensor->temp =3D=3D THERMAL_TEMP_INVALID)
> +		return -EINVAL;
> +
> +	/*
> +	 * Cluster temperatures swing faster than polling can track, so a
> +	 * two-sample delta is unreliable.
> +	 */
> +	*trend =3D sensor->temp >=3D trip->temperature ? THERMAL_TREND_RAISING =
:
> +						      THERMAL_TREND_DROPPING;


1. Why THERMAL_TREND_STABLE is not used? Is it because you want to push
the temp down below trip temperature explicitly?

2. Example. If in physical reality the previous temperature is 82 C
(let's say two second ago), the sensor->temp read one second ago contains
81 C and trip temperature is 80 C, then this func will write
THERMAL_TREND_RAISING, however in reality it very much could be
THERMAL_TREND_DROPPING.
Why THERMAL_TREND_RAISING is used for such case?

3. FWIW, if you have base addr of TMU block, you can try to find registers,
if they are present, for direct reads, that track so-called PAST
temperatures. Their names might be P(0~15)_PAST_TEMP0_1 and so on.
You can get up to 15 previous temperatures. I am afraid that some dancing
with calibration and trim data might be needed to get meaningful data out
of that.

Is it worth to use them for getting the trend?
Or maybe ACPM has a call for this?

Thanks,
Alexey


