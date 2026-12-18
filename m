Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 941ED606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 07:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=miip58qV;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=htFC9uvF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BI5QetyV0G0rgMFne1EdSRfotPfA05LnhSF8v0ksRKo=; b=miip58qVvCIR5i
	JH/xDqk7tTntu90DTj3IbyA15LdXn7MMJEu7QPhmkS8ViQYA3tWpbD3O07RM7A8zVksPSiNQ6x/ln
	AoJEomZt+uIr54aarMc6lXPYtmRlOdLrNRZ5U2ysRx/KblnUbEtSEHEEQudt7dAWRnkOChQygUSv2
	/VyzJsthrkuLp8NEU+Wk7YMneMrQX3TxZqGTqTbrwJ1AbCvhSoZW85770E7orlSmAZeyBbS8hUkze
	g+m22vKz27FGQ71iIg05g4zrrzjLsF2Qrs+5VJbRoWxXNrhAMRZJh/1P963P/PV0eNhXF8OEIRQ9K
	9BQt+LjLgA7EDBDQUUZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeShH-00000001V3K-2jpv;
	Fri, 18 Dec 2026 07:48:17 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSgb-00000001UvM-1Nj7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 07:47:31 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-49412eb1474so1025967f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 23:47:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797580044; x=1798184844; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BI5QetyV0G0rgMFne1EdSRfotPfA05LnhSF8v0ksRKo=;
        b=htFC9uvFZuIGToHPL2f163gyERpu5V1pnwz+NQ06T5C2FraWIzEcoOAdl2TdTFlWNr
         ABJkaWNTvJHrGMRNcS4f9otJI0qfW0lGCkYSs0OPr/K3mFNBMxntaiDRQV4a5AopYj57
         3xIufzEI2XSO2yFQBG0q6joEYsovoAESfzlt2jBWGp8P4jlWpDmwydASwank+Z27aK8k
         h8qu3O4wNwwBr88nlKxhMvqROrs7Y7uD/YC94n0TFuUqwjnx+Pyh7yo2WbYrtZVQe7et
         MSc1m5Hmc45BgkJtUvouK6tIBabot/KwUDn73DCt3OQaBtvcDS4JofbRSt5BsSkiqt9+
         O3jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580044; x=1798184844;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BI5QetyV0G0rgMFne1EdSRfotPfA05LnhSF8v0ksRKo=;
        b=XMrsFOeh+Smnw2LqHZtuNgi0b5xqORYStGNJiZu+Kcn6Zk/C+ncBBoLzRSgNiDqHwE
         pkPbrLCJojGjb2/UTNB48UCfP1RJRIaBB5lmJXyDUafVWQcgr7PXBhj/N54lGsncVBTn
         ESGpPBzhqHjkKsPNyqqQqVt7ax9Rhk41q6EAYspF8ooNwLgOAuNuJE6FgimuHS04MInk
         pSF7Uc9cWEUF9LWYqXX4yQZo7DesXEYgAav6V/wa2gR9gNq9/jYGDdmA9FOCMeG8zR6V
         7S8QVb6KwQbqUdZCwMy6vhPw+G24vxPlCfLNM+wIwP0Q+P01eiqKJN9IxKxTaM0zLrYp
         uACw==
X-Forwarded-Encrypted: i=1; AL+hErH4AZJS6QTeXwU15a0pZVM+jQKJ+rHa0pcl7ZbHklbz/lDL0iXqF3kSF+5/99Jo9HvalrREAr7fwoqhqjetWxA0@lists.infradead.org
X-Gm-Message-State: AB4q+uGhpgiYBpdn5RiUGSjUCEBi4lvsKL3wohtT2OZ2rUsd9KETbx8k
	GwU2JlsgGlkqHwK/mj1OWIgt+SyPMxWsSCdM10lAT9b4tbaOUWi5vAQZz+IrIp4Y6IQ=
X-Gm-Gg: AZFdTZfzbNyYLG41ERV7OF79YjZ70Ju/dUIff4TJRUhj03ow3QrDx3Q1SWms4H+iWhr
	nFVKKXFjkOibSX7oLoMsZ/0zF4yFhLDaYh530LT+bMiit9wU7Cok7YozNcrsZHqkOwQI0Z/A9H9
	MNIx13mIEc4BsvhryI+hZJhp7NOqyKeuYvmGuzicyN7q0GkUKo3NA+9tZf920hTDxNSHqg4qaz5
	KkpZSrDtkGSxLfT6PwrXEL3/yPlLYbsj67A1DkCVLjqJ5Gzd7PAhToU92uMpibHGLmnits2ej92
	TyO1bjwITukb4zm8ydfSkGn3SAHPNbZsQ/xYJPgXyyHhhN0PlXCrGM/yBvcnl6J10Tu1wmeVvPQ
	P77OBRG4dPmScQ3H6nFj9nV7oYYswbB0S+oDI7ml8WieHjPxSJBlBKNKjfUSrykO8tGG0+mkRvc
	hk5IrPVq9FbUKnlTAy44nRgsdZjrN0EVeRpPgdReyOoAHj1embOkmaw+OQ+rRt+Jec5F4rY8wEC
	ym80rqogafupjPDcSEqL+7MlkrRPOS5B46fpn0mHEifxj4+FV9CYzxZSFIAtudZNjvapUr3od91
	jhqiDkdSuWo282Rdf7DqYC1MkB9g4gV2ZfPNppxtHpP47c8mD6FXgDFX6hOI
X-Received: by 2002:a05:6000:4210:b0:4a6:d298:832e with SMTP id ffacd0b85a97d-4ed71b4aafamr1449042f8f.45.1797580044441;
        Thu, 17 Dec 2026 23:47:24 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6a1sm17971534f8f.23.2026.12.17.23.47.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 23:47:24 -0800 (PST)
Message-ID: <a5645267-475d-4a78-886b-8d4b26f6d6a1@linaro.org>
Date: Fri, 18 Dec 2026 09:47:22 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 6/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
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
 <20261215-b4-acpm-tmu-irq-storm-v4-6-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-6-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_234730_383380_57BEAFDE 
X-CRM114-Status: GOOD (  12.30  )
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


> probes colder than ~10 °C is untested). Give slot 7 the hot trip's
> hysteresis, and unused slots 0 K so their falling comparators do not
> wrap to the highest code. The thermal core has no callback for a
> changed hysteresis, so a new hysteresis of the hot trip takes effect
> the next time the thresholds are programmed.

The hysteresis of DT trips is read-only in sysfs (thermal_of only sets
THERMAL_TRIP_FLAG_RW_TEMP), so the last sentence doesn't apply here and
could go. Nit: FALL7 ends up at hot - hyst, the only falling comparator
inside the operating range. That's harmless today (INTEN bit 7 is clear,
and pending doesn't latch for disabled sources), but parking it like
slot 0 (hysteresis[7] = threshold[7]) would make every slot follow the
same rule, and would matter if bit 7 is ever set for THERM_TRIP.

cut

> RISE[0] enabled. If any threshold, hysteresis or interrupt-enable IPC
> fails, roll back via acpm_tmu_restore_hw_state() (clearing INTEN first

I wouldn't do the rollback:
1/ thermal_zone_set_trips returns void, the core does it at best effort.
There's no other driver doing a rollback.
2/ the core has already recorded the new window when .set_trips() fails,
so rolling back to the old one doesn't match the core either. If a
recovery is needed then it is better suited in the thermal core.
3/ firmware IPC failures are exceptional, I doubt retrying would fix
anything.
4/ it is unrelated to the storm, the threshold/inten path was already
partial on IPC failure before this series

I'd drop the rollback, has_hw_state, the INTEN-first ordering and the
threshold/hysteresis copies, and keep the v3 error handling

Cheers,
ta

