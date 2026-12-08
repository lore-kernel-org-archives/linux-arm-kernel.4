Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6627960A2616
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ebU0mZjs;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Zq+oMJcB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/FFvcbrrNwFDplEoDpS8z7Aiq5ExO7OPIDP01VMz+Sw=; b=ebU0mZjsk6ZjOQl3vHqLMpyNDP
	BrHgcGXtAEstSi/OInJdmHSs5ofElGrSCYOuEjg5dj4VPOgSCy0hgctgUCddwzw9vUuE2CRzNBbWu
	djvfMx/KknfugShBZJVCRvkb4WFcMxQixQ0S0KQP3BxxkwfvicBvUYx8SScTbUWS0Ht27+rhoY85c
	1FwZimgPMUBYgh+cbjKBNNojD41Lzs37Xtn/G5KFXqkwDULzXLVvDeHzMl+TmHPYc33IZMeN9YNT1
	pO5ic0S4S163OWqs92VaH0GhSPXUWN7y8LUg9G1oKwgjY+yBzz0cmrNXg4Q+BLxhJ6XAae5phHUiJ
	Ub1W2J8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxCx-00000009R0e-1uGA;
	Tue, 08 Dec 2026 15:34:24 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxCq-00000009QzD-0e3M
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:34:21 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso54430865e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 07:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796744054; x=1797348854; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/FFvcbrrNwFDplEoDpS8z7Aiq5ExO7OPIDP01VMz+Sw=;
        b=Zq+oMJcBIrzCcilp1Bx0v3DFAXqUe/DNnv6Gl0YqMQnD3FyxvCbg02tZlUWGhx4htI
         flPrEK5FE4Ii8oMmHiSvfd8LjRHqJV2Ij86vhxDfZo2V/fDCLZl+0tySguSelfUv9MJ/
         tReJlrYf8G9zKFT6ID/Q0W+a69gQDKPnjZf3yogjJXsOPCL1D6eK+2hFCGWlLk1b+phq
         DsDEbIPMvFUEQFflYPUHDjZakKTkCrnmv8mU7bLGOHcqQ6hdRJFuuqFc2acneJk+eWHY
         wgijQsCcglC6dFisbHOU/ZaY0LaXs8zkyxgElgpTxQGz1qsr8KLpVpZofXoC9mEfnuyH
         TXLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744054; x=1797348854;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/FFvcbrrNwFDplEoDpS8z7Aiq5ExO7OPIDP01VMz+Sw=;
        b=EYgX9daNLhhtEtXg49a6U6PelyWXol5nQpvl8aA3rrKpk1puOl7w9o4rMrGl1495hk
         kfohl9PP+gUDvZXnqTNFWvGLDD98JGJK8HkUXoidme5SoJ4N3CRDcoYlNRqFpnQgkpfR
         ABhPhhB0OoW60l17BXv7ZMtoW2Yy86JGU09/fwO1kVCYyUXNe41k/CRmQqiwkRIKHL04
         qZgilPFaGFqAaPWhS7/N6Ir7OBM1yGDdKVrJ1MCCOkAX0yoBMzClVPbxWIvrVPqKHlRb
         t0Tc0O5TRlW8yudu0hen9J3Cz4OQzti10FpSiVn8LAdx4ZzBe2pN3e5JjIIynBAzbSPP
         xaJA==
X-Forwarded-Encrypted: i=1; AL+hErGgv41oFkyw+za+CIZ8OTT51GOQnZimHT9ewC/5zzDj42qpsCNNqFaQjELk5wFG/WxsJakIJon+Lmk0xe92/qva@lists.infradead.org
X-Gm-Message-State: APuU4Z9QSujMJfX1IczaW0+pVzeaY4pJDxBZwPQfI9WLWQX01cQFxAZw
	WrTrSl59IQPWUQA13pNCsPyF8VbeUgjAAHaCZMZRLKUWCQ6/nMqVn5xEy0HTSa7LlvA=
X-Gm-Gg: AZFdTZe3bRpeLHY37Uw4emqZiUdklrGbhzzFIkvzkR98G2oleKLzCv3MjRx7QM9wyme
	SbY5JDOzOfGxw6HroC+lIyHZMf/Gbpr4VNZhqKizqqJT32mMk7L/mETcH88kz+RLJlQgLiTDGwJ
	9s4/qbYXdqlyEqYXiQ6DsSj2aEyEUw/lgK0ZZMMiVSPwEjXLdYECExayokpDF9LyPxP0+b6X7GZ
	sY/xgs9FANw9huM4ms5UKCwYuGNejDqV/Bpkr1hZfGcHVGU+aOcftBgiJZRKuNTL0aBFfa0E2hS
	wv1LB6n8zNtelUZIy8yBJYi/rz5cHmPQeAWMdjXrvn5yug9u6If/4HaFQopMsNMj3gD2mcSEPwQ
	OrXpGyBCaRvLx4zSMdQ7RvXvr3taedEHVwHEpcR6INg1swGHifyUPYkoMg9EMXrk//L1BMVHu7c
	NBLn8rv63hdZZCxRFAVL3WLv9KvuCiCO+o72frEXmA5X5rA1A7hz0VwzHhu9JdnRLHNPoLPOKGQ
	i4pTfmelnInVDVzZWrpQbOxBMlHyucx2jZCeSKrTtScqcuIHg09Zk+xiV9vVySv5gqsZL1Wruq3
	Lzb4NWNg1g/ZZu7X1cCdN803Wt2LsiYpV6osy9uzZbZ+R6NW2+OvpXY=
X-Received: by 2002:a05:600c:4f0f:b0:4bc:dc5:2d53 with SMTP id 5b1f17b1804b1-4bc0dc52dabmr18964355e9.13.1796744054211;
        Tue, 08 Dec 2026 07:34:14 -0800 (PST)
Received: from draszik.lan ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06ba19desm66819485e9.3.2026.12.08.07.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:34:13 -0800 (PST)
Message-ID: <757e94397b394e69b12c3e541fa9e3d47dcbe427.camel@linaro.org>
Subject: Re: [PATCH v3 5/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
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
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Tue, 08 Dec 2026 15:34:38 +0000
In-Reply-To: <DNEQHF7AJ4YJ.33UJRY0P7MJON@linaro.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
	 <20261207-b4-acpm-tmu-irq-storm-v3-5-cf7a288d17cb@linaro.org>
	 <DNEQHF7AJ4YJ.33UJRY0P7MJON@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_073416_407319_CD481FD5 
X-CRM114-Status: GOOD (  23.09  )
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

Thanks for the review!

On Mon, 2026-12-07 at 19:05 +0000, Alexey Klimov wrote:
> On Mon Dec 7, 2026 at 4:53 PM GMT, Andr=C3=A9 Draszik wrote:
>=20

> > 2. All three GS101 CPU sensor groups consist of several probes (5, 2
> >    and 2). In 3315 logged ACPM_TMU_READ_TEMP replies,
>
> >    the firmware always returned the maximum across the group's probes,
>
> How did you find this information? Is it from ACPM spec?
> Just wondering.

I observed by dumping the raw 16-byte ACPM_TMU_READ_TEMP replies
on Pixel 6, not from a spec.

In struct acpm_tmu_rx (drivers/firmware/samsung/exynos-acpm-tmu.c),
byte 7 (rx.temp) is the reported zone temperature in =C2=B0C and
rx.data[0..6] (starting at byte 9) carry the individual probe
temperatures in =C2=B0C (as printed by the downstream driver's debug
trace in exynos_acpm_tmu_set_read_temp()).

Across 3315 unique replies logged on Pixel 6, the probes differed in
3220 of them and rx.temp matched max(rx.data[0..n-1]) in all 3315
(for example, on the 5-probe big cluster: rx.temp=3D76 with
rx.data[0..4]=3D[60, 70, 71, 74, 76]).

I will clarify this in the commit message for v4.

> > Both Cortex-X1 cores loaded for 8 s:
> >=20
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 step_wise=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 power_allocator
> > =C2=A0 before=C2=A0 22-37=C2=A0 99-100 =C2=B0C=C2=A0 1.14-1.18=C2=A0 31=
2-1471 83-84 =C2=B0C 0.51-0.69
> > =C2=A0 after=C2=A0=C2=A0 85-232 101-102 =C2=B0C 0.87-1.10=C2=A0 28=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 82-83 =C2=B0C 0.50-0.51
>=20
> This is confusing. The first column should show number of IRQs and commit
> title says "fix IRQ storm". The "after" line shows higher number of IRQs,
> so does it make situation worse than "IRQ storm"?
>=20
> Apart from that, it seems that "after" line has higher or the same
> temperatures and worse throughput. The 0.87 vs 1.18 and for
> the power_allocator it is 0.50 vs 0.69 -- quite huge loss of
> throughput.
> Therefore, the patch more bad things rather that "good" things?
> At least all of that is confusing, please clarify. Maybe there is some
> unclear trade-off somewhere.

Right, looking at that table in isolation is confusing, and for v4 I've
swapped the order of the two driver patches. Both governors behave
differently here:

- power_allocator: this patch stops the storm, dropping IRQs from
  312-1471 down to 28 in 8 s (IRQ-thread CPU time 112-695 ms -> 16 ms,
  kworker CPU time 82-304 ms -> 42-43 ms).

  These intermediate runs are on the un-tuned DT (250 ms polling, no
  sustainable-power), so power_allocator throttles the big cluster hard
  (851-984 MHz) whenever the zone crosses the 80 =C2=B0C switch-on trip.
  The 0.69 M iter/s "before" outlier happened because the 1471 falling
  interrupts kept unthrottling cpucl2 back to 2802 MHz immediately
  between 250 ms poll ticks (2.78 s at 2802 MHz in the 1471-IRQ run,
  1.37 s in the 312-IRQ run, vs 0.44-0.55 s once parked). With patch 2
  adding sustainable-power and 10 ms polling, power_allocator settles at
  4-6 IRQs and 1.03-1.14 M iter/s.

- step_wise: as Sashiko also pointed out, applying this patch *without*
  "add .get_trend()" genuinely regresses step_wise. With 250 ms polling
  and the default two-sample trend, stopping the sub-poll IRQ chatter
  removes the extra samples step_wise was accidentally relying on, so it
  overshoots into the 100 =C2=B0C slot-7 hot trip. There, the hardware-forc=
ed
  BIT(8) interrupts fire (85-232 in 8 s) and hardware throttling cuts
  throughput from 1.14-1.18 to 0.87-1.10 M iter/s.

Putting the v3 split measurements (patches 4, 5 and 7 from the same
250 ms boot) alongside the v3 cover letter's "patches 1-7" row shows
the full picture (columns are TMU interrupts, peak big-cluster
temperature and busy-loop throughput in M iter/s):

Both Cortex-X1 cores loaded for 8 s:

                step_wise                    power_allocator
  patch 4       22-37  99-100 =C2=B0C  1.14-1.18  312-1471 83-84 =C2=B0C 0.=
51-0.69
  + patch 5     85-232 101-102 =C2=B0C 0.87-1.10  28       82-83 =C2=B0C 0.=
50-0.51
  + patch 7     4-6    98-100 =C2=B0C  1.03-1.06  28       83-85 =C2=B0C 0.=
46-0.49
  patches 1-7*  3-4    93-95 =C2=B0C   1.08-1.18  4-6      89-91 =C2=B0C 1.=
03-1.14

All eight cores loaded for 60 s, step_wise:

  patch 4       (not collected in that run; see baseline aborts below)
  + patch 5     3700-4450 104-105 =C2=B0C 0.64-0.66
  + patch 7     9-95      100-101 =C2=B0C 0.72-0.77
  patches 1-7*  5         91-93 =C2=B0C   0.70-0.79

* Ranges from the v3 cover letter tables (next-20261123, 10 ms polling
  and sustainable-power). On next-20261202 the full v3 series gave:
  - dual-X1 8 s: 3 / 93-94 =C2=B0C / 1.13-1.19 (step_wise) and
                 4-5 / 91 =C2=B0C / 1.02-1.03 (power_allocator)
  - all-core 60 s: 5 / 92 =C2=B0C / 0.81 (step_wise) and
                   5 / 91 =C2=B0C / 0.76 (power_allocator)

In v4 I will reorder "thermal/drivers/samsung: acpm-tmu: add
.get_trend()" before "fix IRQ storm" and mark it Cc: stable as well,
so neither bisection nor a stable backport hits that step_wise
regression, and refresh the single-boot before/after tables in the new
patch order.

> > All eight cores loaded for 60 s under step_wise,
> > after: 3700-4450 interrupts, 104-105 =C2=B0C, 0.64-0.66 M iter/s.
>=20
> And "before"?

In the earlier baseline boots on the stock 105 =C2=B0C critical trip the
tests can not run to completion because of overheating / emergency
reboot. To avoid that, they abort at 101-102 =C2=B0C (after ~20 seconds
at most):

  boot 1  3372  101 =C2=B0C  0.82  (21.5 s)
          69    101 =C2=B0C  0.94  (0.32 s warm retry)
  boot 2  2030  101 =C2=B0C  0.87  (14.0 s)
          147   102 =C2=B0C  0.87  (0.55 s warm retry)

I will collect the full 60 s "before" cell on the 115 =C2=B0C critical trip
for v4 and include it alongside the reordered patch tables.

Best regards,
Andr=C3=A9

