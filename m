Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF0C606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Su3n31px;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hsgxwI9G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nvbXokpkANcw3JYxBu2Rm4lAge8ef8I9FlkzJSb23as=; b=Su3n31px3ZqjW5
	uML8520kGu92yFnIY5sfMjeDyU0M9PdbgbcjsJ7a6yM/Fmz61NB/8fHjY8g/GrqrxiGOrAuFWwJZc
	qgeh8qpqUfFG/TGXt/UVsnUxDtDp6goN6a4OwyqiIEHSMQ3AGi9u9GVprpkr0p2/kUqKFJ97zUOXT
	Nxvz029wUN0uD9tDNmNBx6KegSJAdoPtsM0J4AbfYvZFRB/SfBGE2Zlqn6WA1tKhsSPjf+KmCjy7T
	y/ao3d3gv+qcghB6eqTcNTrsJZIvwJzLuBrTGtAL3DFLhWgBKhX6LNXKV0LYNpwyBad1HSELy+8Aj
	lW3uIiaUrJcEb6fM7oTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnQC-0000000Dbw8-33ak;
	Wed, 16 Dec 2026 11:43:48 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnQA-0000000DbvK-1PKW
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:43:47 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1483310f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797421424; x=1798026224; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nvbXokpkANcw3JYxBu2Rm4lAge8ef8I9FlkzJSb23as=;
        b=hsgxwI9G8HNW2E/mTpaMEwOYewZ1qTf21YLnw9i7wOhTHWaFAbrun4kC2LFxIwsgsh
         QkxD+Q8diO5tYJmDGKswrWB9ffDpU+bZqzVZHDSDvLa8v03AErEVjjcZ+wtzjFlKVE9x
         tBiTLD+/kz4nyw+iiwpCzquUglB/dOMUD1NtGtsY4MTCVK0Myq1DdI9GlrkhGlt86+33
         2BW+d+SZRbqfe4Myan6vFlflHLjJMzPdjTM44TQqgdzevihAR4MuoQS17I5+WYAw1RXT
         OeToOXYsSLs5KPHJBAiMDAteikjVBc3SNecAphrvfTYkRAEgn2+32Sf23aFoxvE4N/BC
         6jpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421424; x=1798026224;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nvbXokpkANcw3JYxBu2Rm4lAge8ef8I9FlkzJSb23as=;
        b=drxjjtXPz4wFb7JAhg2xYKQrvqLErVgdVo9XilcE6YRURIEInFdvGFa5J0d/E97BK4
         P+oX1BPADGm7MZCBIIZii24eo2LB/4CaLoPZaI4teqwt5qUivkJ84KDZ8iLibucAz1A9
         oPJsZW9WswYwwvRyLyxBqgKdbDYX2UPKz/qxgHaU5IJ/umuCxeLlVsNGakuk4lQ3R16l
         jk0rqXAoAvDv+7y6S8nZlTcCBOzBEdCtKmv+KhxfmtzOgrinNjf+2STIUoWWOwrLdkZN
         PvD/N9tprs0F9tlhsaMDGhTbjeUuqgZ42FamgN5pk7I6VnR0XzQdPeN+CkpjPpA8yBMy
         u7Yg==
X-Forwarded-Encrypted: i=1; AL+hErEnZW1FqYZIAnSvFS2xViUGmEHk2l86e/UsBamcfQrtBhVeW7TtpdbKdO322GYVUszPH8DUwvIo76kjjKYeqiE1@lists.infradead.org
X-Gm-Message-State: AB4q+uFqovORrhxsWltBKDAH7cnsvxiditYi9LKkBiE0eq84DTXJv3wx
	UKldpOineQS8YndE9ZMGqGjzLdTRD/BkJR7/ID7WGDHDJTE5P+d7NOtrewkhvU312xw=
X-Gm-Gg: AZFdTZealWEFbS7hkZP7zUIxMdX2PG9rzGKB9oJKxMh9dErYo2w5OJ42IHOxuuemLYc
	SFVQnWRaGarqNLQKMA5iQZIMAi3jb3jS3UOwZRI1MmsMsYxFBwqccV30vrVN7KBmfj4prT9R7ke
	7g0EuRbkkkiMPMjS1bJRyIbBr+x5mF2CstWVqzrNxfuInhV8C78NmGPyGBzjPQQSoZhVt8ohiQF
	FC7uBRSXokrOXosD28Uo+jBgNVvXTQTCDshcOjrdG0BZvyd+ijZzqos2ktqkR2xohu+TXM4ZUdT
	DmGVU97tjOXx+uX7MKfYcwQ3xdBU2r/QZP21l3lIChVzVMWc4fot6s2TQu44KUrSWX0Ek+4O7Dr
	ExVjZ8Tarl93b2pQkc8dK/mJ8Zk8qBUqydmtgQ/+x5I7CxdVvKyxYs3xm9L4weJ5uyqDid9FwG5
	nUwgBhoGkhrqe190CxKhnbyY780gH0APdiyigf6DcvK1kNB52KNgNar5CknRdugBfnZLa5f/FmO
	4dp6YEAdZb7xR0Hcm24r6rtO24MISKh8gywi0XpJ9I439+NfchYA0uEIts9UoQkctHzTvHcimYd
	a+j8yhIS5JyyWEQJP1ZlvelqgOT5lpcnmXYGmAxSfEbkIeC34LTKcb073iOVuJ0xfiH6XBEtnCf
	MAAnB
X-Received: by 2002:a05:6000:4b1a:b0:4a6:d298:8328 with SMTP id ffacd0b85a97d-4ea5cea91a0mr4767218f8f.54.1797421424333;
        Wed, 16 Dec 2026 03:43:44 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm4626922f8f.43.2026.12.16.03.43.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:43:43 -0800 (PST)
Message-ID: <e2b7bf5b-1abe-4625-a574-c2dd7e51df40@linaro.org>
Date: Wed, 16 Dec 2026 13:43:41 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 5/7] thermal/drivers/samsung: acpm-tmu: OR pending bits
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
 linux-kernel@vger.kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-5-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-5-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_034346_395837_4DFC45C2 
X-CRM114-Status: GOOD (  10.73  )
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

 
> -static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
> +static u32 acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)

nit: now that it returns the bits, acpm_tmu_get_and_clear_pending_irq()
would say so


>  {
>  	struct acpm_tmu_priv *priv = sensor->priv;
>  	const struct acpm_tmu_ops *ops = &priv->handle->ops->tmu;
>  	unsigned long mask = sensor->group->mask;
> -	bool pending_irq = false;
> +	u32 pending = 0;
>  	int i, ret;
>  	u32 val;
>  
> @@ -433,16 +433,13 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
>  	for_each_set_bit(i, &mask, EXYNOS_TMU_SENSORS_MAX_COUNT) {
>  		ret = regmap_field_read(priv->regmap_fields[i], &val);
>  		if (ret)
> -			return false;
> +			return 0;
>  
> -		if (val) {
> -			pending_irq = true;
> -			break;
> -		}
> +		pending |= val;
>  	}
>  
> -	if (!pending_irq)
> -		return false;
> +	if (!pending)
> +		return 0;
>  
>  	ret = ops->clear_tz_irq(priv->handle, priv->mbox_chan_id,
>  				sensor->group->id);
> @@ -450,10 +447,10 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
>  		dev_err_ratelimited(priv->dev,
>  				    "Sensor %u: failed to clear IRQ (%d)\n",
>  				    sensor->group->id, ret);
> -		return false;
> +		return 0;

nit: if the clear fails, the bits are still pending, but returning 0
makes the handler return IRQ_NONE. The level IRQ refires and retries,
which is fine for a one-off failure, but repeated failures get the
line disabled as spurious.

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

