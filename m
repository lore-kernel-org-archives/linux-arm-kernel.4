Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FC8606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CGvYNzyN;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gYYsr91j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZCYBuo9dfKD9FKTTmsDOgDa5NmMqpHQYnSVGfFvhsEw=; b=CGvYNzyNsP8zg1
	jtXmssf9t0TqPydLMPGtgepdvb0QhRH0t+XeyG5jJs4YwYI6iZDlpBsez9AL9PbMBFdSpeNmLBMti
	kDpYwjVFlXvpJck9G8x/o2s55Oeg94FA5YKcTTkKoUnD6QNbefP2obEXrVUI9zd8q3mTJlNEAVn3I
	W8Ze2yT3wAqVlzAbEekm5Nu81g/+uyQgR4pC2Tav2TL6fcaDI5bsgnXti/CGTNgOV84pBzLLczSFg
	Opba7fWgwyKHlzOYJVcwTi1qUpOzQWUYaFqoooOs989MzD3xEj9o3JVvyKjRlRIZxta5HregJdIFp
	H6lZKLv+c6hXtuLLWVZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn0Y-0000000DXUT-1QY3;
	Wed, 16 Dec 2026 11:17:18 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn0H-0000000DXGE-11Ue
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:17:12 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so15943585e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797419819; x=1798024619; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCYBuo9dfKD9FKTTmsDOgDa5NmMqpHQYnSVGfFvhsEw=;
        b=gYYsr91jffei2X8kD7EqVKl+XA7zTTvNJPyS2aqPy3e1/c5M548E4rvY4McpqAqpgc
         jlB4bG1i1XJ0QjLZgk/XdM26Klcu+twhPgM2w4C+XsGGgwrhlVYNi6G285VXdCUEoeho
         Du1ZMzQM7n69neq5cIIH9GqP0kLAryNcpArtjupuecDrxad2Y6oVYqSXwFkZZbQX8tkn
         TTR1tMo3hiMKsCFOCWiBeFRwzVmL7IL5LTnup7gafYL082iBAl6NczZM8XmbqR3V/Gfp
         HKUrVh8axaIilmTqiKUiKjOgTK8+oFwZ66DSuewtfuMzxguGuOyRlHk/pp+ETCAB7d+r
         ZjoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419819; x=1798024619;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCYBuo9dfKD9FKTTmsDOgDa5NmMqpHQYnSVGfFvhsEw=;
        b=gd2fazhZ9wg9LiqFy/Hth0lGNzEPGSdNzP8XxPvjhquFtEVzsjGFdQB9dOYd8c6P/R
         PTepNTJbP2NS7g66Akv1QNrM1t6FCzXjzi/RZ7KQzG0axEtcuSFOrrZNP9ShTjWjnY53
         ysL1xPOfLNITF8qavzWzGWVhxZ1RUML/rpw2bOCWb8qsRAaZFh5AAlRTvbVt2n/RC+ZP
         VfdsYzlMpPsZOzBl1O4s/mWHvFmH3gKd0B2wHO7qi0+PwUoeF3Tld1KddzjBwWUADEp2
         BoUQHSklkBfuCGfY+EKZYZDR1EbIVPh8szQwwia/NfWXe9mS4JupgYFSJ6CBrZwbeYxo
         0i9A==
X-Forwarded-Encrypted: i=1; AL+hErEMslyXbnAk0UuxhFHTE0xc3/fbONzMEh8ymlasgwxzyGXWWsCfGw6bATfkap3iRvIi0Rg4m4QAfHIAHjdV716/@lists.infradead.org
X-Gm-Message-State: AB4q+uEiiRxhjLQ2LLEWNfiGG8gR8p/zKXmTL55yr3UAv5XKu1o48KZe
	1u5Lj2Px/cqReoAM/LA4h9JvMOXXhtBGhXoFBLaVMfjDCVNbgQ81Y2pV83y5KQMZgbU=
X-Gm-Gg: AZFdTZdVUqIHErmy2iXfUWfztbUUxlJs4BoACCycF2KPrVFebquvCmikKVtharamE0q
	3kHgWGDeg0KJPM/ia1HoSWlvdTf+AbxYswcNheBEjcO2ko3TN1Lo6w4ju0CiJJFy8wGmD3Ao0MF
	JGm7XYjfJ+4vOtxWWZh+p5kRNZhTxPMBRe7nyu3HwGfEtxtYn/5FEEHPdTtV3zedxktK5VWQBY1
	jeMW5yCUwlN2NmPZtxh3Nfia2jt0kbNtx0gAPOttztUeZdqFHphw56OllaM/NLqODOjUAp/XNK3
	w67GswKcn5vGYpRwpvbnsJ8ICwHksknrlCgF8guwDVT2A6Cv9Gd7h89tznwjmKWUiSov6FPRqGa
	Ow6dESWovq9ZJ+6xDI1N5lJKbvgzk02mRAUODkKZDvRJPfSXviGxOAGfljPNO5bajxgUUAyJwbu
	IMLZ2BnQ5djtHRzGtF+RX7sHBD0bSvy9ijvP6F+2u595vlMGUcoCF8ZMceNaE+hQqkLpJ3WeGx8
	Pgbfzjm4bqGdmHxrtZ4UXlDOpK+VUglhV5yxr8mUlwoWzn3dcYk+PXBEAh6PnuGNYfiC74+8zLK
	QpIxzMjLkvif8CvMg6ptFnQB6rkW/9RqqGKweaAC9FTSPQ9IfixOglTfyL6T
X-Received: by 2002:a05:600c:628c:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bd9348e6b8mr36546535e9.1.1797419818630;
        Wed, 16 Dec 2026 03:16:58 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm108700965e9.4.2026.12.16.03.16.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:16:58 -0800 (PST)
Message-ID: <5cd93d0d-4d3f-4ece-be36-63a83aa4883c@linaro.org>
Date: Wed, 16 Dec 2026 13:16:54 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/7] thermal/drivers/samsung: acpm-tmu: add
 .get_trend()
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
 <20261215-b4-acpm-tmu-irq-storm-v4-4-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-4-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_031701_548210_46021B92 
X-CRM114-Status: GOOD (  10.30  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> +	bool enabled;

nit: unrelated change

>  struct acpm_tmu_priv {
> @@ -230,6 +231,30 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
>  		return ret;
>  
>  	*temp = acpm_temp * MILLIDEGREE_PER_DEGREE;
> +	sensor->temp = *temp;
> +
> +	return 0;
> +}
> +
> +static int acpm_tmu_get_trend(struct thermal_zone_device *tz,
> +			      const struct thermal_trip *trip,
> +			      enum thermal_trend *trend)
> +{
> +	struct acpm_tmu_sensor *sensor = thermal_zone_device_priv(tz);
> +
> +	if (sensor->temp == THERMAL_TEMP_INVALID)
> +		return -EINVAL;
nit: the THERMAL_TEMP_INVALID check can't trigger, since step_wise only
runs after a successful .get_temp() in the same tz->lock section. Fine
to keep as a guard.

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

