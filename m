Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913E6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ucH2IP+v;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=H1tG+Iqn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mPaSYpPhrC/WNRR4C0mPk4HVnyVxA6C9ronbnxUTaCM=; b=ucH2IP+v5hVhTQ
	rzktc/S+dE4rBXrTqePDULzdS424/6Ilb4NwLtVA/1DsBT0JB6a8sRhN3yzXUQ4DH2oLvIq3goQd4
	bGNqZYfRkkWjfZTHq0ldDUwmjsfshtXgRC1BvKwATltzOpiiYKYer4V2+XGm6qOx+uQuqG+8kEPM2
	EoQkJFQUbirsQIZ83NBGvq8MgrSur/pf/AnVXiCdqujbtVOwsEXc9UD01mPkuzSK7H00JPsyCrdVI
	4F403452seUeqicPwUgDyVB5iEwa6RhRJcJK1gDZ/yk20LQoj63KWMhtkQfjIWgC5JTMBmREYMGDy
	ZHe3wJLseiF486Yi8PLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8X6-0000000GOab-3WsK;
	Thu, 17 Dec 2026 10:16:20 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8X4-0000000GOZn-2xee
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:16:19 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so4736165e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 02:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797502576; x=1798107376; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPaSYpPhrC/WNRR4C0mPk4HVnyVxA6C9ronbnxUTaCM=;
        b=H1tG+IqnVTGRJWfDMFIL+DfnBsLubq+h76qlYMNQuBjX9JKnbrASmsez4YHlt2xh4n
         PoPvgOIK1Z7szBHD0PpFLUuUb16loQPUV3cZdkooY8C0Op6caCjCU6L2dQoKK8agcMus
         LiYaJONtl58KZP+rSFSDPKVNGbstXZ2bvZqRT/jficJ0ZBYYke6gMbv563+HnGXk+aBt
         lRH9HDV4TquPjShRaMsc4XKaEYrYzuLXEPeLIbUwWcNSvMbZiKFRK3hiwsogGU4xcVZE
         KXxla7/pItvMi7v0fKn5zQnlNQvk6mDx8B7ubfjR3E939nNOB/CBspxeYtzDmtLtfdfL
         7o8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502576; x=1798107376;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mPaSYpPhrC/WNRR4C0mPk4HVnyVxA6C9ronbnxUTaCM=;
        b=QPxrpHgAHlxkAyhL/i/0Hagsq+LMXP546bvoKRRxSbVAWqScRJrl0/9fcxaTbX2Ry5
         d8u786+fV9kpo5Zrx7PIHbp9RZMU77U3DGgKTlyksLNBLhV7EnLx+ZM3BNJmffkYZopJ
         XBAqzp+vetQ930xYF3Qwd0z+EVzD4ZGQC2HFh6QOSkx+fFTLsYRn2tEPtKS7NCmUkSoi
         +xWmSQQVNZl6Qabqk4vSGQUXyrZ7hEGBEcGMQHK9XWMp3CZZhk9iiYd1uUEg3kCuzA+A
         Q6A80nMHm/pZUD1hm9zyQggVFfhNzqoQeTmzzKz4sx+rI/VSh2j+mEmCBfoJt6E0TGiV
         tCbQ==
X-Forwarded-Encrypted: i=1; AL+hErHkcz6W+YDjZv3d4J5CYO/XswywMxK+qMbvHn+UYh5b9EIwUj2VlORB/GEzIhUMGCl7evAMKmiqLuDhDd9Fn8Vc@lists.infradead.org
X-Gm-Message-State: AB4q+uFrQMS9MFMxo5sJQ9+46Lxn3jM20W5ruiYTMUfOXw7YJkOaqIHb
	q5zLteIECJ6Guph6AkG1yAGoGdaxDwr2qgwGBEchfnmNldn+pf2GT7l4ldwvMsuj4y4=
X-Gm-Gg: AZFdTZfZb0cp57nY6fLTjM0NUYyyS7Kaa7VMooy+eKZnbUe8mMI4AbRIuOKcntVCO2E
	UZnPT/KNHD2Ej9EqVQCk6umP7HvE0xkle1sxCqqRHteAwwqnpW9u91LBJSx8E/Llagex7g/tki5
	lP2eSTwE6ZUz3uQCFnmbKH6t+MrefjArov3QrNWmLTJXZo6JCiPuNPsrchxCXvQpkKpIiwjkZmh
	cIUOzlnJFR51W0TEpJiy1Dv7ltUmUOrJvlp68fzJlj8qVSiijqxAKJLB/niQYB1umB/AoAQWXvf
	MD+zrqnwgpMuNxjmXGBW/tCQAy+mgUQ2MwrqPDng/Dm/K8mS2R69aXqBxwm7y4R3iGr1O4qhNCD
	dTtLSuG6J9R3gG3SHjz7Lhw275aLphcXR8RbZ/yKlTn3osuay80YmQJr+h44y33dea8X19Mm8p5
	KLJ6QkTaiSnCAQ/3T9MXpFg14gKmTMJqyqkmoVHJTj7QHllwfTN2Qj4xBuXDfyhy3lG+c0ezDlw
	HwFqPXGFtRKamIJe5d7PfNU3hlZaQJHZBf9z5xR6Ds87Z4m0Ia3e4ycS1rbWwYVrTrvxw/ojfG5
	V1RiIlG/5l8l+8bE+4e9OmnFnCMCiDGpO+bPnADNj1LE05FlAS767/o=
X-Received: by 2002:a05:600c:1988:b0:4bc:3399:c9ad with SMTP id 5b1f17b1804b1-4bd9e0badfbmr25468715e9.13.1797502576399;
        Thu, 17 Dec 2026 02:16:16 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm6611468f8f.25.2026.12.17.02.16.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:16:16 -0800 (PST)
Message-ID: <f0eb08ff-6474-40bb-ba69-83f7232acc17@linaro.org>
Date: Thu, 17 Dec 2026 10:16:15 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] coresight: catu: Avoid calling tmc_etr_get_buffer() under
 raw_spinlock
To: Eric Chan <ericchancf@google.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
 Leo Yan <leo.yan@arm.com>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Yabin Cui <yabinc@google.com>, coresight@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261216184318.704174-1-ericchancf@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261216184318.704174-1-ericchancf@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_021618_805613_6C74A3D6 
X-CRM114-Status: GOOD (  23.39  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 16/12/2026 18:43, Eric Chan wrote:
> Commit a03a0a08c6fe ("coresight: catu: Introduce refcount and spinlock
> for enabling/disabling") wrapped catu_enable_hw() in
> guard(raw_spinlock_irqsave)(&catu_drvdata->spinlock). However, since
> commit 6148652807ba ("coresight: Enable and disable helper devices
> adjacent to the path"), catu_enable_hw() calls tmc_etr_get_buffer().
> 
> In CS_MODE_SYSFS, tmc_etr_get_sysfs_buffer() allocates and frees ETR
> buffers with GFP_KERNEL (which may sleep, e.g. via cma_alloc() in flat
> mode) and takes the ETR spinlock. Calling it under
> catu_drvdata->spinlock triggers "BUG: scheduling while atomic" and nests
> the two spinlocks.
> 
> Move coresight_find_input_type() and tmc_etr_get_buffer() into
> catu_enable() before acquiring catu_drvdata->spinlock and pass etr_buf
> to catu_enable_hw(), matching how tmc_enable_etr_sink_sysfs() prepares
> its buffer before entering the spinlock critical section. In
> CS_MODE_PERF, tmc_etr_get_buffer() only does an atomic pointer lookup on
> the pre-allocated perf buffer. This also avoids leaking the claim tag
> when tmc_etr_get_buffer() fails, as the error path now returns before
> coresight_claim_device_unlocked().
> 
> Fixes: a03a0a08c6fe ("coresight: catu: Introduce refcount and spinlock for enabling/disabling")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Chan <ericchancf@google.com>
> ---
>   drivers/hwtracing/coresight/coresight-catu.c | 31 ++++++++++----------
>   1 file changed, 16 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/hwtracing/coresight/coresight-catu.c b/drivers/hwtracing/coresight/coresight-catu.c
> index d1f9c89dfeee..15934913a64d 100644
> --- a/drivers/hwtracing/coresight/coresight-catu.c
> +++ b/drivers/hwtracing/coresight/coresight-catu.c
> @@ -394,18 +394,12 @@ static int catu_wait_for_ready(struct catu_drvdata *drvdata)
>   	return coresight_timeout(csa, CATU_STATUS, CATU_STATUS_READY, 1);
>   }
>   
> -static int catu_enable_hw(struct catu_drvdata *drvdata, enum cs_mode cs_mode,
> -			  struct coresight_path *path)
> +static int catu_enable_hw(struct catu_drvdata *drvdata, struct etr_buf *etr_buf)
>   {
>   	int rc;
>   	u32 control, mode;
> -	struct etr_buf *etr_buf = NULL;
>   	struct device *dev = &drvdata->csdev->dev;
>   	struct coresight_device *csdev = drvdata->csdev;
> -	struct coresight_device *etrdev;
> -	union coresight_dev_subtype etr_subtype = {
> -		.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_SYSMEM
> -	};
>   
>   	if (catu_wait_for_ready(drvdata))
>   		dev_warn(dev, "Timeout while waiting for READY\n");
> @@ -420,13 +414,6 @@ static int catu_enable_hw(struct catu_drvdata *drvdata, enum cs_mode cs_mode,
>   	if (rc)
>   		return rc;
>   
> -	etrdev = coresight_find_input_type(
> -		csdev->pdata, CORESIGHT_DEV_TYPE_SINK, etr_subtype);
> -	if (etrdev) {
> -		etr_buf = tmc_etr_get_buffer(etrdev, cs_mode, path);
> -		if (IS_ERR(etr_buf))
> -			return PTR_ERR(etr_buf);
> -	}
>   	control |= BIT(CATU_CONTROL_ENABLE);
>   
>   	if (etr_buf && etr_buf->mode == ETR_MODE_CATU) {
> @@ -456,12 +443,26 @@ static int catu_enable(struct coresight_device *csdev, enum cs_mode mode,
>   		       struct coresight_path *path)
>   {
>   	int rc = 0;
> +	struct etr_buf *etr_buf = NULL;
> +	struct coresight_device *etrdev;
>   	struct catu_drvdata *catu_drvdata = csdev_to_catu_drvdata(csdev);
> +	union coresight_dev_subtype etr_subtype = {
> +		.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_SYSMEM
> +	};
> +
> +	etrdev = coresight_find_input_type(csdev->pdata,
> +					   CORESIGHT_DEV_TYPE_SINK,
> +					   etr_subtype);
> +	if (etrdev) {
> +		etr_buf = tmc_etr_get_buffer(etrdev, mode, path);
> +		if (IS_ERR(etr_buf))
> +			return PTR_ERR(etr_buf);
> +	}
>   
>   	guard(raw_spinlock_irqsave)(&catu_drvdata->spinlock);
>   	if (csdev->refcnt == 0) {
>   		CS_UNLOCK(catu_drvdata->base);
> -		rc = catu_enable_hw(catu_drvdata, mode, path);
> +		rc = catu_enable_hw(catu_drvdata, etr_buf);
>   		CS_LOCK(catu_drvdata->base);
>   	}
>   	if (!rc)

Reviewed-by: James Clark <james.clark@linaro.org>

We can ignore the sashiko comments. Discarding unread data on busy isn't 
an issue because it would have discarded anyway if it wasn't busy. It's 
doing what the user asked in either case.

Not freeing after allocating on busy isn't a new issue either. It 
already does that if the claim tag is set. It will be freed at some 
point later so it's harmless. And fixing that would be a bigger change 
than should be on a fixes: commit.


