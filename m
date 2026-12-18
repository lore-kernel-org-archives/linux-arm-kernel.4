Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DD4606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QG15rURf;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pp7OKhUJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5eBLxkJEqt6RQlx/cO2I4dk5Y7916rS0SdiMzGBndpA=; b=QG15rURfPk671s
	1FQhciVlsHOzgpuTkRZ81Sr/xHsVT8cKFaQxuenO5PiVSRg01B5ut5RNihiJhJOuK4S4YAcVqU67/
	lMTordO8JsOrhsbBUCbh23oFmVFRPh9ILjt6bhRApZ9NBY4isQYwW/WVQ3r/AyklKkry16lIMllPr
	6+1Yn3PGuBiF+XDH9mNd6ssQbsPYXe511PggUqs3mhvHE+RXkVviB9jQt7RUouhfnm3vKpXE0kCdt
	41TNStQJXN8Yzo2phb2bbn/1kGYefuE3yAF10cv3i/87HEawECps33GO5nXJoWEOoffi5SiHJxPLo
	8c+3vySydrq/dnXY4dSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUQf-00000001ruE-0mbQ;
	Fri, 18 Dec 2026 09:39:09 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUQQ-00000001rsC-3WVb
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:39:01 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso12824115e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 01:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797586733; x=1798191533; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5eBLxkJEqt6RQlx/cO2I4dk5Y7916rS0SdiMzGBndpA=;
        b=pp7OKhUJdLDLMdD8zUbcfLHR3DiZKfI+X5DyNXjrRFh/ql4OyGS/4SYrzFgSEe94bm
         sUxwyg1XBMt6i5oCcjInIQYMrNkN377zYHJQvztw696rsEOpF8y5iNmCK0qGX98pMhqd
         rR0Mo+zVMG3dd4ph12TWwv03ntzhCZ2DpTwUZYi0C5iHAz/7vhLH+xkuJr3tUA9OkdeP
         I5E5Ejr+6083/W4nvF25JacxVa1zMQZRFWHJccF7ErVugBCJrb/6UKwfx7YiesyRkeeY
         Wf9J5yTdmwsLZYzjeC1BmP6GOYmxUhDkJqARRA0YYOAtPmhEOPOApco/FIyCLfvEwhWh
         8tnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586733; x=1798191533;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5eBLxkJEqt6RQlx/cO2I4dk5Y7916rS0SdiMzGBndpA=;
        b=Dou6ji+K45ZOXGNobiYjzZvYJq8dChlPycBPrjBKmwC2yQ1ieZScjjtOf7Skifs2ks
         bw3EbkXLFIRPxkfG+cYgO0bpqqMuHOJvrupr16Ti01c0GY3fGuasooq+OKrq6tFWbGee
         vcRa1hxCxc8OXJ6FBxidSf/HPldMAkWFD8M2/d93+2JUV6LeK0yxZ0J8qxjy4hPsgU/k
         JTZ0wkFTT31OxQD9qpq37bqKrC5eXV8IrN6lqnpFGBU7WfXWractf8Lp3ijgJGd1Pyl0
         QUo5Szy85dgS/vkOZLOmDMDgrEDzVEsxLxWzeq+DfPLDrXqoUtQdR/BEU+ZU3hP9YzWf
         4ANA==
X-Forwarded-Encrypted: i=1; AL+hErErJ5er27KovpDE7uhRKFfUcWfBaqeIggFwT26i4Qrj2ZgrQPUcqzr0xmhRUKHkXoBegR0dZMaQbngzHSnLBKuD@lists.infradead.org
X-Gm-Message-State: AB4q+uEsExt1wpgyT9fNDN+VsRRX1Bdstnn+MVUBWZwQufSiVO2CxwBV
	RuEOdmEgwUjXqD9eopdjzfio4ATtxowjW8g1WG5pfy3i+nFRZY/X+/H5tNhkcITCbgw=
X-Gm-Gg: AZFdTZf2ijccA6UFBABB7Tc6wxZ0P5UmprU1g2nxs0RL2GEmI/77dogFgmO4S/6ht8+
	oXVeAuj2vaFOps23wDFkf/bT57YNyv1JO5He500vzuetFAum/giHagv2D24wzvrEI4jjb9saUaZ
	/61qdVHfxhH3uTIln0XjHiYlHnCK6UF8o1CxGhGAmLMobYPG4qU0fsO5WtTIwiM5pHmSVhY0Zdg
	+fp7dI1wq3h36EGAsHKR7BGj9pPMD25lOAU9ne2VxgORLv+JpHGH+RbYBxAY0wtD975UE4wIFbv
	0GEmKDMbN75YIhpTqCHzk8xv0GKSW9JXjKppfhCOvjGS/siBC+vEvWIQ9bA/4TePas137ZS3mAG
	WKIpBuqIPGn3fyVRXpx2OMwN58f25DX+KxKao9yxFqDTO0RZL19gzs04z1IGGq4pezfjB/FSNOi
	kv2nvfx3xnC5JhT1aIFFxk29gOlflQcQIhC7hppM7xtJWMSa47Mwmky/rq94C7oUcqwQENjUoL9
	wWY/Dji1iMoQZPmvwsyl5eTJRL/5CHPxVhiknSfeTAZoNlbQz1Ak3YbM+ztGMMtJ7Iv7JFRRtUI
	xvKZWQdR/WHYI6rjSGGKLZyo7k5rfD/A02nhcH+lrzmpYD1kEV8ZvKyFqP8L
X-Received: by 2002:a05:600c:83c8:b0:4bd:83a7:2ff4 with SMTP id 5b1f17b1804b1-4bd9e0efe8emr75484255e9.11.1797586732792;
        Fri, 18 Dec 2026 01:38:52 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8c775a68sm282535875e9.9.2026.12.18.01.38.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:38:52 -0800 (PST)
Message-ID: <ac7bddf8-e57c-4e2a-a4e5-0d7db5906520@linaro.org>
Date: Fri, 18 Dec 2026 11:38:50 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 7/7] thermal/drivers/samsung: acpm-tmu: honour low if
 unpolled
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable+noautosel@kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-7-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-7-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_013859_360334_D6AA42AD 
X-CRM114-Status: UNSURE (   8.73  )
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> Arm FALL[0] only if low >= 0 and the zone is not polled
> (next.unpolled = !thermal_zone_is_polled(tz)). Store fall_low inside
> struct acpm_tmu_hw_state (-INT_MAX while parked) so the rollback path in
> acpm_tmu_update_thresholds() keeps it synchronized with the programmed
> hysteresis. Keep FALL[0] parked otherwise, which leaves behaviour under
> load unchanged.

With the rollback gone (see my reply to the previous patch), I'd
update sensor->hw from next even when an IPC fails. The core has
already recorded the new window by then, and the IRQ filter should
compare against it: otherwise a failed set_interrupt_enable() after
FALL[0] was armed leaves fall_low at -INT_MAX in the cache, and the
cooling that FALL[0] then reports gets dropped.

> - Earlier next-20261202 draft with counters added: 5 of 5 cool-downs
>   restored the window 1 K below FALL[0], and user-space thresholds gave
>   12-16 TMU interrupts/s while the zone stayed at 44-46 °C (1079 of
>   1090 were dropped FALL[0]), each costing one READ_TEMP.
Correctness beats silence :). It's probably acceptable. An alternative
is to have a driver "soft poll". While unpolled with low >= 0, a delayed
worker calls thermal_zone_device_update() every P ms instead of arming
FALL[0]. Do you think it is worth it?

Cheers,
ta

