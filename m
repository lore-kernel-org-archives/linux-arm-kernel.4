Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF1BC606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4yRCW7ld;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MmRj4gTM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/kD5ISNQKG5lJRFW6suyuroKbEXxaKY6g/48mR/33MA=; b=4yRCW7ldZPd8CIgj7+AUqojpTN
	S8L8159CAH5ZG/FltKGWIRHCC8gAC6MRcGubb4mOloBd+9BjTB6KvNX+qsR3NWOP2h6oVUm5crISR
	PuYhvjhfLOXFiKo5FcrBh+COmQK8JANyut+zzZylCkPCmv4jDr0rQeJ61Ov6DGYbUxEGtpwE2z3+X
	ym4IU20ZQIBsv5bBh8iHsPYtsBkaPMP2bzcOVytxZzm53+E1Kh/XIdMlWzZllRou4zF7ITNLpzZzA
	C5OTIdNdFCiSzHJMJueGzj9O8n1tI5rGvXLFJcrPSDMWyedb40VqMtG6eJYuqrdTL2piaG3E1zREN
	E4sbLDbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxK8-00000009SZi-2ae4;
	Tue, 08 Dec 2026 15:41:48 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxK6-00000009SYp-1XK4
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:41:47 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso39748325e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 07:41:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796744504; x=1797349304; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/kD5ISNQKG5lJRFW6suyuroKbEXxaKY6g/48mR/33MA=;
        b=MmRj4gTMXmlF7u6UfUxg/3LxmpkletMzGmdrFNAhvDpoK+qGbvEkiY4OGkEc6w8iUC
         keeLuN/7mUgo0CvO3FL9jBX+BwrsMvtqONsXtpjYbA712wP1KjyWLg39Xwl1jDpQZ7OZ
         HDxDTfOF3XVFappGCAVtPIbb8JnuBjGCMdFqDXIg1s1oJhpOZBVQ3vaPI9FFh5hhIVkm
         vx1rlwhzvvvWBRfhC6LANPfRky55fTnZkBCOx0DU1OK+DaXu9YXXnlGlgkcSuxT+4PqM
         KnxdSpEvtO7IwBH1HO44INjESo5438wduyHf4zZvtc1JPE0Cngo3IJ7VO3nnSsqVcNok
         jlkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744504; x=1797349304;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/kD5ISNQKG5lJRFW6suyuroKbEXxaKY6g/48mR/33MA=;
        b=cTNFncPHJxZkS3lv9Y6F4BwdeB0ljtx4IZ3zWgB+IGaH+C2ju5dQ479YsiPAYZcM1N
         UZCD2OwzfKnTwZ55Ry8UDifr6DORNZvqCqzdPncjfSe0T3nmboK32HpsBHfyyCCKVsTt
         U4dIvncvDL5D0hAKR3SIQtpOQU4WYMRT0aGO3NJaGmR12XdpRn7aMcCNUWAyl4FyvCcZ
         zeeNcPc2FAeXh1neNQuHb1XfGBcIWdTQDvYdW9UHQ0Qq8u5+kbaOonA2XWMI738ykdN0
         q2dwXT31XVpZuHWPdgBUYRfAcl/LtGKdRS6Bq2km3kXNa2j35OkYgPuTumzL6M3+PWZ/
         fdAA==
X-Forwarded-Encrypted: i=1; AL+hErFYZfV9wsZivFWD+WYApDlEyvQUfnydUYVdHv/dXgjRYaLWA1oUi5JHQ2zAMLlIfIKe6ozCEEWR9EemC2EqN74+@lists.infradead.org
X-Gm-Message-State: APuU4Z8PLKRPW6tr2wLbv/+OtY1bSu8plLJsL8IlT3hG++Hhqm6Ih7vd
	PKZ+RoV2WP8+YRLq5GsycMLU61gElNQ/bmTQFparJMKfJRaUeyo1qwcYYvDaUVby2Bs=
X-Gm-Gg: AZFdTZcALADYjq1YHjHoL6wIB46ayEUxvpWxMLAz+cOY3zYpUhwH8c0n2HZwdbCxQot
	eu/ab5sDrUWO7QUyu8nV1E4TSPpA+LECuSNnS2p4xbRJpPDm97J1EeSI/1cFTMTN+raIhd4mXpI
	c5p23gAQ2jA+WShF9oqp9o8BR7BGkWb7iQH0rsDBmFGGoDi7D5l0JKJ/2lPTdj28pmu/umXTfnp
	dalWXxw7XIlFJWzP2v+6PNHcy6rOvav6Ft+1FbvU2+vHYInXyYRT1G1OG+Ry+wD1WAlAPBsPF3O
	uCZSs+eEJjckBCIcPQChyKxf9q7hQvBJQJejIUhjbK5BCF/4u4/lH2DsTiBpuy0bRdadPvVzvRD
	n25nSuo5c8wOXtxw0SKeWewwnVmfoKx+UYI5ucC0qE0UImsVge0UH8lHZerhyGGXXXAEeLfigg/
	j3DQDg+v+geTmHrWuIBMVvYRzebQHFVOYxcdKistaDp0ehAytiYFVgG7Fi0P68R10v3LmeC1fJg
	WqNp2X11OZdFKfRdWFAT9hFTDj+2HukE1JOFEhTtkST+cqwmyUybWIHH6//rPr+9x1sgnXUMBJ4
	ipMRGt+7b7b78XNB3g8a7i4sq8Nl4Gfv+uo=
X-Received: by 2002:a05:600c:3104:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bbeb8c8fcamr310064285e9.12.1796744504379;
        Tue, 08 Dec 2026 07:41:44 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c12652sm83922165e9.5.2026.12.08.07.41.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:41:44 -0800 (PST)
Message-ID: <3b188c335f8bfbd68d6861de0d661a72bf001876.camel@linaro.org>
Subject: Re: [PATCH v3 7/7] thermal/drivers/samsung: acpm-tmu: add
 .get_trend()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Alexey Klimov <alexey.klimov@linaro.org>, Tudor Ambarus	
 <tudor.ambarus@linaro.org>, Krzysztof Kozlowski <krzk@kernel.org>, Peter
 Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Daniel Lezcano	 <daniel.lezcano@kernel.org>, Zhang Rui
 <rui.zhang@intel.com>, Lukasz Luba	 <lukasz.luba@arm.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Tue, 08 Dec 2026 15:42:09 +0000
In-Reply-To: <DNEPBYTHMCUT.1MHINXXD4EL0M@linaro.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
	 <20261207-b4-acpm-tmu-irq-storm-v3-7-cf7a288d17cb@linaro.org>
	 <DNEPBYTHMCUT.1MHINXXD4EL0M@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_074146_447296_7A51AB18 
X-CRM114-Status: GOOD (  23.63  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexey,

On Mon, 2026-12-07 at 18:11 +0000, Alexey Klimov wrote:
> On Mon Dec 7, 2026 at 4:53 PM GMT, Andr=C3=A9 Draszik wrote:
>=20
> So, the advantage of adding this implementation of ->get_trend() is
> the lower temperatures, lesser number of irqs while maintaining the
> same or better throughput (except for power_allocator case),
> right?

Yes, exactly.

> This should be added to commit description clearly.

Agree.

For power_allocator specifically, it does not call get_tz_trend() at
all (drivers/thermal/gov_step_wise.c is the only caller in the kernel),
so the 0.50-0.51 vs 0.46-0.49 M iter/s difference is just run-to-run
variance on the un-tuned 250 ms DT. I will state the benefits and that
point more explicitly in the v4 commit message (and move this patch
ahead of "fix IRQ storm" with Cc: stable so neither bisection nor
stable sees the step_wise regression).

> 1. Why THERMAL_TREND_STABLE is not used? Is it because you want to push
> the temp down below trip temperature explicitly?

That was an oversight. Looking at the logs, I can see that without
THERMAL_TREND_STABLE, step_wise can never hold an intermediate cooling
state right at the trip temperature and steps cur_state by +/-1 on every
poll. In the v3 KASAN+lockdep trace with polling-delay-passive =3D <10>:

  load / zone          cdev_update / updates
  dual-X1 8 s, cl2     483 / 495 (98%)
  all-core 60 s, cl2   3414 / 3417 (99.9%)
  all-core 60 s, cl1   25 / 3438

(In the corresponding non-debug 60 s all-core run, 22 of 57 hot samples
read exactly 90 =C2=B0C.)

In v4, acpm_tmu_get_trend() will return THERMAL_TREND_STABLE when
sensor->temp =3D=3D trip->temperature (and RAISING if >, and DROPPING if <)=
.

> 2. Example. If in physical reality the previous temperature is 82 C
> (let's say two second ago), the sensor->temp read one second ago contains
> 81 C and trip temperature is 80 C, then this func will write
> THERMAL_TREND_RAISING, however in reality it very much could be
> THERMAL_TREND_DROPPING.
> Why THERMAL_TREND_RAISING is used for such case?

Because of what step_wise does with the trend in
gov_step_wise.c:get_target_state() while a trip is active
(throttle =3D=3D true):

- THERMAL_TREND_RAISING  -> cur_state + 1 (more throttling)
- THERMAL_TREND_STABLE   -> keep cur_state unchanged
- THERMAL_TREND_DROPPING -> cur_state - 1 (less throttling)

In your example (82 -> 81 =C2=B0C, trip at 80 =C2=B0C), reporting DROPPING =
tells
step_wise to reduce cooling even though the zone is still above the
trip.

On GS101 cluster temperatures jump by 15 K or more between reads,
and hardware throttling at the 100 =C2=B0C hot trip temporarily dips
the reading by a few degrees (say 102 -> 101 =C2=B0C). With the core's
default two-sample delta, every small dip above the 90 =C2=B0C passive trip
triggers cur_state - 1 and raises the CPU frequency again, and a flat
reading (e.g. 99 -> 99 =C2=B0C) holds the current state unchanged instead o=
f
bringing the temperature back down.

Comparing sensor->temp against trip->temperature steers the zone toward
the trip setpoint instead: raise cooling while above it, hold when equal
(in v4), and step down when inside the hysteresis band below it. This is
similar to ACPI thermal's .get_trend() with tc1=3D0, tc2>0 in
drivers/acpi/thermal.c and downstream gs_tmu_v2.c's gs_get_trend() when
its vendor PI controller is off.

> 3. FWIW, if you have base addr of TMU block, you can try to find register=
s,
> if they are present, for direct reads, that track so-called PAST
> temperatures. Their names might be P(0~15)_PAST_TEMP0_1 and so on.
> You can get up to 15 previous temperatures. I am afraid that some dancing
> with calibration and trim data might be needed to get meaningful data out
> of that.
>=20
> Is it worth to use them for getting the trend?
> Or maybe ACPM has a call for this?

There is no ACPM IPC call for a trend or temperature history.

The downstream exynos_acpm_tmu.h protocol defines INIT, READ_TEMP,
AP_SUSPEND, CP_CALL, AP_RESUME, THRESHOLD, INTEN, TMU_CONTROL,
IRQ_CLEAR, EMUL_TEMP, HYSTERESIS, REG_READ and REG_WRITE.

The PAST_TEMP1_0..15_14 registers exist in the downstream gs_tmu.h
header, but gs_tmu_v2.c never reads them for temperature or trend (the
only two references are offset bounds checks in its debug register
read/write module parameters).

As you say, using raw PAST_TEMP codes would also need per-probe
calibration/trim conversion from firmware. More importantly, even an
accurate multi-sample slope has the same control issue under step_wise
as the two-sample delta above: once the zone is hovering or dipping
while still above the trip temperature, a derivative-based trend tells
step_wise to hold or unthrottle too early.

Cheers,
Andr=C3=A9

