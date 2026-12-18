Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FDB606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 13:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cG7r76b1;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LxYEOa1d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/UXkZPhh3icCSvBJdZ6M7TpYiarZmDPJfkbz+cQdQpM=; b=cG7r76b142jnIxQz/wxLCOWUaD
	N04rl7JG/w7+Kee0DwCkrBLYLecfTImprwXxURCnNtB556CBeZQYBKUe9oPjUOXAF9fqydGQEYptV
	P6WBmJWb7HxSHP8S5Z/zQ2asjoGruDjHu/2yug4jgrhxpARfaJzvRSHyhs58Ua2o5zBo/WgLBnNRO
	RvC+rL0jCps6LKtYW3eEKanzZYA2NpsqEsoaD+CyINhJqXa652lqS4wV0TaAxG4AtuVcktBHgw3Ci
	8qo05C2HQiYccxyvD5EyrVA6SGHGr+VBPoet7Y/9tAUCHq/Xg7VbyMAE/pdEh5gLg/tRbS6TGjDI1
	Rb+wl+5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYRm-00000002gni-2vu1;
	Fri, 18 Dec 2026 13:56:34 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYRk-00000002gnL-1Unc
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 13:56:33 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so14426335e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 05:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797602190; x=1798206990; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/UXkZPhh3icCSvBJdZ6M7TpYiarZmDPJfkbz+cQdQpM=;
        b=LxYEOa1dqwlGcPi1nrHIUax/I4JBT/F0w7OyfZOERzEmcen7a1xLB/YabCF8NfqjiJ
         mXmMKEHuieXrZ3a1Wmwx217sM+13klcuJEwZ0+doe+yOLmg0gRbGodPxN9NIvaOqsegK
         6pX7cb0Gef3NVOLH8/kuvOhfCoGwhkhNns5i3bxuI+F04TeePWG0siv6DXPoQtQ1wZJc
         YTjYw/INdyP7qK8k4RwSCxH5P0ZcI5mGCf5Ittm36hT97SvNEAlPoz009E74DcRY6tUi
         xL9kA2cO37bifytZzrhgRpgoevbsTk+SoI0EW8xous9LMg3RHM7gfDLEQcjMK/+ThIrD
         N99g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602190; x=1798206990;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/UXkZPhh3icCSvBJdZ6M7TpYiarZmDPJfkbz+cQdQpM=;
        b=udlXPsOOUojrl6rIchZX7lw6yjtQeDYSrG3H2tbrhGSME/eILDDgaWZYeMXk9XIr9O
         bC/On5yrQ1KTpNIsa+61lA8X31G0pmzaWsu5OfyKXmvsOGRgqSVN1/U/cnAlB+WmEYtw
         WEjDWvV3eUd6VIcX8WsJKeSnyhHKPcwHEH4zvlmKcdLAv0LLCum+c2fUB8ScdAPoVRbO
         IN3nOauwMQ60pZANW7CFk6Kq7QUs+g92ikf7ACkSX2h/MB5cqqhcgv5xvF/I5MSGQ0Hi
         J0naH5IV3h5O3j809ZUGcg96CyFj8MtfQxFOOSXIG0WvxRA6aKKF95e2CyWejo2fpV5q
         ix4g==
X-Forwarded-Encrypted: i=1; AL+hErEJi1ZsLgV0c58XHCoZpVDZpkb47QzIW02mCojTDYgL6xF6KlmYt1r2EqK0mqx0ZcC5jjc93+k8ubTrhPd2mGsq@lists.infradead.org
X-Gm-Message-State: AB4q+uE3W+rlgxl3tnMO+vVizp73GF1gIOhXKTu9dNUhKFcxnvY+JGh8
	6Yx4dtjPASyiUCcHHTAEuDfjjvANi7+vQf6ZaH5mk8QoAgltAtihE5ioZeH23KDeWfQ=
X-Gm-Gg: AZFdTZeH+nICgw39orVwpMS+zBh8+YUpVosTwh9OzsTfjZPrE2AfzGoJPaWivMp5rwb
	qeNzpaFyddBioYtqJdX1qtmgcgxQY8How+SPtZCokwhfnjUsXb+0ymnPjQuJJvzCJCYhI77dvB/
	zsy/D38U9NYbGEwboLfHci4eot2keNPdCX//oqxIcJXHKfTZ2+uRsRoHZT9vgzI4D4SPy5TcNEX
	qnl8Zy1yOvushoIZDgm31iVbDyZ0IcemaRpvcxz59HXUVkeFRdkMC4+cMrWBmG6Y/LUyI1Ws0pt
	IUkdGQsIyxLt1VnnouFyxkbSnQ09pulZ+lHFSsdmMxH+VmyJGBK51Ru+6C1T/iqZETOn+AB6WDS
	DdSFTj+aKH8Sb7lblwZa6lAWzJpa5Q+3XC/n5w7cpvIBIPsI1WN4BLOFZwhQb09ekXQJ8bw9Q1e
	WOa/6T00hDOylZujVGK+Pd5FbV71uvDAp1I/Y3mfvgyW/ZvJeXPKoByUHm3CbvajVv0VnJCYqWY
	YM+cUOZUl9SETOox7WJ+9ApFuQSJYYfmDFuD2I5WVB4zoxphd+mEsFUor6DRP/oRydfjxPTRB/4
	hS2u9NiwZfXmqhJ1SR42rvwx0KNgSuYRVogFUEiye+d53Wc8QtQNGDhaPrGvVJGz54N1rwb6vS8
	4
X-Received: by 2002:a05:600c:3e19:b0:4bc:2553:87af with SMTP id 5b1f17b1804b1-4bd9e0f7d1dmr85957255e9.33.1797602190416;
        Fri, 18 Dec 2026 05:56:30 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm252567785e9.5.2026.12.18.05.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:56:30 -0800 (PST)
Message-ID: <0d7109ec56bbbdf465c28b032f89f11e22de96a3.camel@linaro.org>
Subject: Re: [PATCH v4 6/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, Krzysztof Kozlowski	
 <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar	
 <alim.akhtar@samsung.com>, Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki"	 <rafael@kernel.org>, Daniel Lezcano
 <daniel.lezcano@kernel.org>, Zhang Rui	 <rui.zhang@intel.com>, Lukasz Luba
 <lukasz.luba@arm.com>, Alexey Klimov	 <alexey.klimov@linaro.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, Juan Yescas
	 <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable+noautosel@kernel.org
Date: Fri, 18 Dec 2026 13:57:09 +0000
In-Reply-To: <a5645267-475d-4a78-886b-8d4b26f6d6a1@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-6-46402d9fa4d8@linaro.org>
	 <a5645267-475d-4a78-886b-8d4b26f6d6a1@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_055632_434542_9E59B6F9 
X-CRM114-Status: GOOD (  16.44  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tudor,

On Fri, 2026-12-18 at 11:38 +0200, Tudor Ambarus wrote:
> > Arm FALL[0] only if low >=3D 0 and the zone is not polled
> > (next.unpolled =3D !thermal_zone_is_polled(tz)). Store fall_low inside
> > struct acpm_tmu_hw_state (-INT_MAX while parked) so the rollback path i=
n
> > acpm_tmu_update_thresholds() keeps it synchronized with the programmed
> > hysteresis. Keep FALL[0] parked otherwise, which leaves behaviour under
> > load unchanged.
>
> With the rollback gone (see my reply to the previous patch), I'd
> update sensor->hw from next even when an IPC fails. The core has
> already recorded the new window by then, and the IRQ filter should
> compare against it: otherwise a failed set_interrupt_enable() after
> FALL[0] was armed leaves fall_low at -INT_MAX in the cache, and the
> cooling that FALL[0] then reports gets dropped.

Good point.

I'll update rise_high, fall_low, and unpolled unconditionally under
sensor->lock in acpm_tmu_update_thresholds() for v5.

> > - Earlier next-20261202 draft with counters added: 5 of 5 cool-downs
> >   restored the window 1 K below FALL[0], and user-space thresholds gave
> >   12-16 TMU interrupts/s while the zone stayed at 44-46 =C2=B0C (1079 o=
f
> >   1090 were dropped FALL[0]), each costing one READ_TEMP.
>
> Correctness beats silence :). It's probably acceptable. An alternative
> is to have a driver "soft poll". While unpolled with low >=3D 0, a delaye=
d
> worker calls thermal_zone_device_update() every P ms instead of arming
> FALL[0]. Do you think it is worth it?

I think keeping FALL[0] armed in this series is the better default:

- with a fixed soft poll, the TMU wakes every P ms for the entire time an
  unpolled zone has low >=3D 0 even when temperatures are far from low
  (on oriole, 250 ms polling keeps the TMU runtime-active ~25-40% of the
   time due to the 100 ms autosuspend delay and cost ~24 mA in earlier
   tests, while FALL[0] stays completely silent, resulting in 1 IRQ / 10 s,
   99% suspended, when no cooler probe is hovering right at low).

If hovering on user-space thresholds turns out to matter in practice, a
follow-up patch could temporarily back off FALL[0] to slow polling only
while a burst of dropped FALL[0] interrupts is actually happening,
leaving the quiet case interrupt-driven.

I'd like to keep patch 7 simple with FALL[0] armed for v5.

Cheers,
Andre'


