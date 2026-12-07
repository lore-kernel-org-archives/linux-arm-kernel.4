Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF00606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0rG9S+Qq;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tEYD/XpB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yRbRzyD7GvuHoyIgpYUhbPWne3meGpteOEtRQ/pz6cQ=; b=0rG9S+QqQX/CmV
	4qlvc4YMJK0P0CIXZmnzexHqt8YMHFORIAkJFS/Wep2E10Jo8SGAiMMJ/GAdMF9E+QtrfAApGi3F/
	Uech/6B2GF9rkq/tVBz1ExFILQM/N6d3o5OQOmCoP/X1LPPc/vOw5zJNYg5bMYPpBxs/hGeuVuExv
	R4Z8+UKv0+Fq//Z/G0noA0eFJoKKtl7O0/tzAfAR3wqOjz9px3WXWcPnzF1M+PgOKXFaF2zifaiLG
	h9C5BJOWKHQIh5vNF1udwCuAjPoh/5TUBD4IqHPSWAEYpkXaO0vh6BSQK5anqwl/fZb8CU1wPLM5U
	ghkDbSLd5tBdNz45zGXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xae2A-0000000702Z-0UQN;
	Mon, 07 Dec 2026 19:05:58 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xae23-00000006zzF-2rUR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 19:05:56 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so3099938f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 11:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796670350; x=1797275150; darn=lists.infradead.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yRbRzyD7GvuHoyIgpYUhbPWne3meGpteOEtRQ/pz6cQ=;
        b=tEYD/XpBriLP6ew0jQeaAk8p0gr5pDLLqKaX2EpnW3/FGw99nEVKyySvEHtPCts+8Q
         u5ZS3qTjfkJX92KSoOicRsonpWr7awfwAouKQkMLaeOiperLMvoOAjn/l62+0wdAcnQj
         GOSQgeol0aQXLnwM6gREXBX/gi3Imn5e1tlqcG8X5AC1HgkEOfg0f4PCtubhoj1250kd
         dEQ8NMCOgQm5Jo3//5waNdQ6x3wY66QyW/tHS2UqBjkGRnw3Ex5PwmTeG3ugxCtMtrYL
         5QsNMMJEgMv/QnpqWpepxoDv61lhEPLbqea8bFy2hslwqPHtMtUqVEbegogzwUO/dE7U
         l7RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670350; x=1797275150;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yRbRzyD7GvuHoyIgpYUhbPWne3meGpteOEtRQ/pz6cQ=;
        b=07XHzLpvdYTR6CsfkSrOJ5DvWYYXG6PmS8As5LHePiFdKqF/3Xk2QgdJKXmQF4z85E
         qcqMG+LC7BqhwhPTKm7mp1dA0AZ1doUPBzLw83w5KQqrC4zvN2ZQnm/ofEAQn6zfLIq1
         JtdcSQYc2lI3Cw6K6NtRdYGGvJzPIRRUWW3TpkcXQdleliU52V5nbvH1qHQ2rGYHYikE
         z0L+yM4dtz5tlfqaaB++Nhvb5jfxqfVyAQP6C87CD8S/oZPGMT8P9zBVwNqmr4PZtEmc
         6HiqL8EFgk2jDDbvqLpUKo8R6+7YPOm89rO+3p+c2rnUH96XdffTy18LDCJhFgI0hB8v
         tPYw==
X-Forwarded-Encrypted: i=1; AL+hErFGt42zKLHABA5aENEOOs1a/mXmzQLHTyvR/p+wznd+b6PrVuQ+RSlSI6pSYh4PEr5On+K5sl/0KWOEjdsIgMLh@lists.infradead.org
X-Gm-Message-State: AB4q+uHPCwcnL5hn6XspQYwreLfWU/9EuhDO0nnfSsTKbb2YSjUWK5IW
	8cJp6reWSKJVYwJIamCKlLsOS4ZjG6hphT3kEHbZEsGBV3oi8r9ov7JNWTn3wudwbiU=
X-Gm-Gg: AZFdTZfJwORwY/UPx7J6djhLgoScnvCKnkqaHbvBb8EvNgswR5mnvY5as+DXGzecV+Z
	LjCnfOpNNDjEOufN5PZlnQd4WfepDPapE+Y7gRY35LZnVRaHmnW5qE2y6U34ieQzG+5JTu41fZR
	pbb98IQsO2Dfc7iW8hOb8Xe+UjftSUz2Hap2HPyMjxV7maxxkZ2+7UdKRvSQtNhkLkF4NDtQJsS
	XmQ1TMrzDbGy+lIh4hKbWPg50crYnOofMOlzJxqZ/cwqCVzYDi6J9s6gvCVUoJ3gu/6gd/b9pQv
	G3neI8lA5KBCj6OiZ5u4mS29Rp9MujqLFngj6CysH9o96/bYAVoCCFzEnDLwe962lsQdoUPHqw3
	euNKcc/KYa8uvTXtHjGE8kF3IsbVONRWutze7vwYTvy4k4dMU5FAd8UOCWkkxyl3/m6O/rv5mg1
	ngXzI/73NDQ7j9LgDzSvgI1BYnCMlwaSxd8VZD7xSVm4P55F6xF6A9u29yfCE+8b/2IVcj4WQGq
	QbM1KMSB+EDIBgn14K+8yJ0RugL7kd1MbTV50Dw6dT/mr2K1M9lccDaxdPhLhe9qtAr+sd/3dIW
	peaewK3RhlY9NOxuw3m29p/8ZnE3XP5KZoTTys/kZfx1rdKw+N0iTgQPMqKndMlVvtspyq/rxdt
	OtJZn4h7VqE09B/rWIU0BzJ/8PCUQ0TaEwmqYmqKVzxW/94aalQ43lNTWzEV7jQ0nYa8MhKYNn0
	/RthVSDg==
X-Received: by 2002:adf:ea86:0:b0:48d:f996:1814 with SMTP id ffacd0b85a97d-4d1ec81dedfmr19977482f8f.57.1796670349505;
        Mon, 07 Dec 2026 11:05:49 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dd8da3e9cfsm612437f8f.32.2026.12.07.11.05.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:05:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 19:05:47 +0000
Message-Id: <DNEQHF7AJ4YJ.33UJRY0P7MJON@linaro.org>
Cc: "Christian Loehle" <christian.loehle@arm.com>,
 <linux-samsung-soc@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-pm@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: Re: [PATCH v3 5/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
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
 <20261207-b4-acpm-tmu-irq-storm-v3-5-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-5-cf7a288d17cb@linaro.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_110551_789145_42C04366 
X-CRM114-Status: GOOD (  28.75  )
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
> The driver raises a continuous stream of interrupts whenever a thermal
> zone is inside its [low, high] trip window or at or above its hot trip.
> On Pixel 6, 8 s of load on the two Cortex-X1 cores under power_allocator
> cause up to 2650 TMU interrupts, each of which makes the thermal core
> evaluate the zone again.
>
> Three properties of the hardware and the firmware cause this:
>
> 1. ACPM_TMU_INTEN enables both the rising (BIT(i)) and the falling
>    (BIT(i + 16)) comparator of each slot i in the mask, with
>    FALL[i] =3D threshold[i] - hysteresis[i] and a default hysteresis of
>    5 K. With low in slot 0 and high in slot 1, both RISE[0] (at low)
>    and FALL[1] (at high - 5 K) sit inside the window and fire
>    repeatedly while the zone operates there.
> 2. All three GS101 CPU sensor groups consist of several probes (5, 2
>    and 2). In 3315 logged ACPM_TMU_READ_TEMP replies,

>    the firmware always returned the maximum across the group's probes,

How did you find this information? Is it from ACPM spec?
Just wondering.


>    while each
>    probe has its own INTPEND register on the shared IRQ line and
>    ACPM_TMU_INTEN applies one mask to the whole group. A cooler probe
>    can therefore fire a falling interrupt at low while the reported
>    zone temperature remains above low: even in a single-slot test
>    (RISE[0] =3D high, FALL[0] =3D low), the zone read 2-10 K above low
>    (81-101 =C2=B0C) right after 32 of 35 sampled FALL[0] interrupts.
> 3. The firmware always sets BIT(8) in the interrupt enable register,
>    whatever mask is requested. BIT(8) was only seen pending around the
>    slot 7 threshold (zone readings of 98-105 =C2=B0C with the threshold a=
t
>    100 =C2=B0C), where it fires repeatedly. thermal_zone_device_update()
>    runs for any pending bit.
>
> Use slot 0 alone for the window: program RISE[0] =3D high (rounded up wit=
h
> DIV_ROUND_UP() so fractional-degree thresholds do not fire immediately
> at the truncated degree) and set hysteresis[0] =3D high via
> set_hysteresis(). The firmware then parks FALL[0] at its lowest code
> (0x0a4, roughly 10 =C2=B0C extrapolated from 30-100 =C2=B0C; behaviour wi=
th
> probes colder than ~10 =C2=B0C is untested). Give slot 7 the hot trip's
> hysteresis, and unused slots 0 K so their falling comparators do not
> wrap to the highest code. Notify the thermal core only if RISE[0]
> (BIT(0)) is pending, so that neither BIT(8) nor the parked FALL[0] wake
> it.
>
> Consequently, .set_trips() ignores low and relies on polling to detect
> cooling below low. Zones with polling-delay =3D <0> therefore need a
> passive lowest trip with non-zero polling-delay-passive (satisfied by
> gs101-tmu.dtsi), and while such a zone is not polled, the thermal core
> does not learn that it cooled below low.
> "thermal/drivers/samsung: acpm-tmu: honour low if unpolled" addresses
> that.
>
> This does not stop the BIT(8) interrupts themselves: while a zone sits
> at its hot trip, every probe still raises BIT(8) each time it rises
> above the slot 7 threshold. With the hot trip lowered to 85 =C2=B0C and b=
oth
> Cortex-X1 cores loaded, that is about 100 interrupts per second. The
> handler clears BIT(8) and notifies the thermal core only if RISE[0] is
> pending as well.
>
> Stopping the interrupts also removes the sub-poll sampling that
> step_wise relies on: with this patch alone, step_wise lets the big
> cluster run into the hot trip, where the BIT(8) interrupts take over.
> "thermal/drivers/samsung: acpm-tmu: add .get_trend()" addresses that.
>
> Pixel 6, non-debug kernel, 250 ms polling, one boot, 2 to 3 runs per
> cell. Columns are TMU interrupts, peak temperature of the big cluster
> zone and the throughput of a busy loop on the two Cortex-X1 cores in
> million iterations per second.
>
> Both Cortex-X1 cores loaded for 8 s:
>
>           step_wise                    power_allocator
>   before  22-37  99-100 =C2=B0C  1.14-1.18  312-1471 83-84 =C2=B0C 0.51-0=
.69
>   after   85-232 101-102 =C2=B0C 0.87-1.10  28       82-83 =C2=B0C 0.50-0=
.51

This is confusing. The first column should show number of IRQs and commit
title says "fix IRQ storm". The "after" line shows higher number of IRQs,
so does it make situation worse than "IRQ storm"?

Apart from that, it seems that "after" line has higher or the same
temperatures and worse throughput. The 0.87 vs 1.18 and for
the power_allocator it is 0.50 vs 0.69 -- quite huge loss of
throughput.
Therefore, the patch more bad things rather that "good" things?
At least all of that is confusing, please clarify. Maybe there is some
unclear trade-off somewhere.


> All eight cores loaded for 60 s under step_wise,
> after: 3700-4450 interrupts, 104-105 =C2=B0C, 0.64-0.66 M iter/s.

And "before"?

> Fixes: 50a2c5d4062a ("thermal/drivers/samsung: Add Exynos ACPM TMU driver=
 GS101")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  drivers/thermal/samsung/acpm-tmu.c | 91 +++++++++++++++++++++++++-------=
------
>  1 file changed, 61 insertions(+), 30 deletions(-)

[..]

Best regards,
Alexey

