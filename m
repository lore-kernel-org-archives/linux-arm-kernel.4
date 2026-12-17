Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0650606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v8kEIKUZ;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x/wZGBNz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WCVyx5ybitc3H9P/9Er13xHzV3I0H8m5np+26VBfwHQ=; b=v8kEIKUZrAp3eI
	VQGr2jFPVT+yEIwpH7F2I1e0vNstihesY0YniRUe0VX82kJ5VKvq7CQXYVv8SydZj91KBdtxMVyLA
	s4blLmM4T6bI4FVuCspFSw2j6xeZCQLOtHCvNjub/Gc4kmhmAr7oL4VraWiL21W1QOzKsdxqr592W
	bgDdjRQoPb9wYgL4R9ROA1eEWcAED354bIjwjNeUA6aoiHhQuhAIiXLyavEByZEMKNBPXZzUaAG+S
	8jz0HbO7s7AyCB8neqNCGu3qW5RIFQA97UuNfbMLk8rLpC+nI5+UmKzodtV41mzzu28QTKxB5fBlT
	amiylljRipsnWdaTex4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCrN-0000000H8Y5-0elL;
	Thu, 17 Dec 2026 14:53:34 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCrJ-0000000H8XG-22cn
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:53:32 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so660302f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797519207; x=1798124007; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WCVyx5ybitc3H9P/9Er13xHzV3I0H8m5np+26VBfwHQ=;
        b=x/wZGBNzA7PeVO2lC9zuc+6e2MO0ohLIIZNvK2eal3m5/k+v1UMQIYvWcWMiKXOKWQ
         OOE4CGBrSAOH+YTYbzYd5wN3yH09xsrfnTODhOmzLV2crZqfJtt9UH16X+EVsmKZkxAT
         4cV8z2UstmFyXauufbCeiiP+taNoH1EJE4uuc/+c4mWFm0UYve9qfUUAhnoi0wsv20EH
         y0AO/YDv9A4QY1CG3ZN69PFkngXXRZYF5/0+D10GHw6YvpQiU3zGfwLWU3PbJwjFwwkz
         kATXryxtdzMAu+nE30o0yWdB2B+2l6zb3TDye2kHIBsEjB1yhH88ZVoNesOf1FT/EqZl
         RG1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519207; x=1798124007;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WCVyx5ybitc3H9P/9Er13xHzV3I0H8m5np+26VBfwHQ=;
        b=HYR7VzCfEF+7C6SHDdPMCwAXn7nkAEiiCRXXomiH4uW6vvv81rdAv8q9mcGyx0b4xi
         uIvSSfq0DQPwJyBZBsjVKLcsdNIIOyCMG+kFRzNowqtED4zHcDeoWnrUIY6vCWVM01t6
         c2tX+ckEinl7neDeTpJvTFFQjJAXqago0uUX5hrMbI5QEwSsoHOvbH2+gPynuYfEHBIv
         +/ZTYVc1jkk3KjkvHKCvrDGPm8qemHhJUXVGkLYmiUJvUCsZQHADBNsyqkHDdDdf/rdM
         8c2lf1Vg1ExYo7bNr2QMIVDe7qU6mPaoPiPIHovLZ82a5u5QM3xC2j0PZucQb69tk+Ca
         sgIA==
X-Forwarded-Encrypted: i=1; AL+hErHwthyFNIKTt/zIwjni1Qn6fJw+RunZisMah9AfLt8w59eFZY6dPk2PSt6e5F4Ryf+wqwagGyhZ9N4Sq56KwcT4@lists.infradead.org
X-Gm-Message-State: AB4q+uFPDkq1DGhdsIL/36mlDqZA0IuM7cd1nZPuRIWRYxT0YOrMs+nP
	Rox3k8kS3ldSmvZIsAa8rTxJANuahyQbxfKo7O7GHLmjtRn0us3Xo7An1/ypxhCz9xuqMlnZXzn
	FQcxA9TA=
X-Gm-Gg: AZFdTZfN+7+xlFYzIuQY4OOMnm0/kBYp6NVCpxlH0/xVgb64dxk+WtgrIlp2zOVdpwl
	vNOtA9lTIYz5aJdlLYvkH2h7L/QKnqMtMercUhnjg1xZXSFYTzaxuwXRW7Wyl607fc110J6mfni
	w3wDdjxq/j0Ygu4BUs69tPHR1c7f0ptGU53UOYIrPWf+ldwKwhKKSbvxIkUUiutn7Resw1ti6l7
	C0WiabwVmXvdgX1IN8lsf3EIzNbnmeJf/OEiCATOscFyUFIFf/hQxBzT9DMkctFwfiKqyQ5E4Lw
	JsNwuX/aWrGzVzcyW6YH/ThjONyiGqLPsb0VlN6jsHYOFxo0VEDFiJZhgmpK9GDNOZSTKUwiK3s
	Q64QjtsWMx9GK3eSj2E3ilWffBtOGQ3C33CXDQdgBoyaOiaDDEZflyimVr0rjz+BS81ExCaykhL
	B9gaP+gFnJuCYo7tr1A/PxKDpdYq/TB3hD3TZ3Rps5Nt/HqCin7Dz/V2i2BgRrLM2oS6eXmnQHL
	Hh5ejwfx4cuLp1SEvWisHHl+NVs6dLRIzm/MKnh9XcmR5xaLulVaGrxuMRvzfmLqb/ogwffvicI
	HWZKVjEN+VHWZODJWPxwscHV80yTkYM4QnsRHY3vybWp6ScJ3fQmayI=
X-Received: by 2002:a05:6000:2509:b0:4e9:94b2:7bf2 with SMTP id ffacd0b85a97d-4ec1eae792cmr3807668f8f.35.1797519207683;
        Thu, 17 Dec 2026 06:53:27 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm12605645f8f.20.2026.12.17.06.53.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:53:27 -0800 (PST)
Message-ID: <907bae9f-51b8-4148-a932-39c862f6ed39@linaro.org>
Date: Thu, 17 Dec 2026 14:53:26 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] coresight: trbe: Enable runtime PM before registering
 sinks
To: Leo Yan <leo.yan@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Mike Leach <mike.leach@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Ulf Hansson <ulfh@kernel.org>,
 Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
References: <20261217-coresight_fix_pm_runtime_regression-v1-1-f5a6347b5bf6@arm.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261217-coresight_fix_pm_runtime_regression-v1-1-f5a6347b5bf6@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_065329_577349_FFAEF9A0 
X-CRM114-Status: GOOD (  17.10  )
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



On 17/12/2026 14:28, Leo Yan wrote:
> The TRBE driver registers with runtime PM disabled. When builds a trace
> path, coresight_get_ref() calls pm_runtime_resume_and_get() on that
> device. The call can return error, causing path setup to fail.
> 
> Mark the TRBE platform device active and enable runtime PM before
> registering the sinks so acquire its runtime PM reference.

"to acquire"?

Other than that:

Reviewed-by: James Clark <james.clark@linaro.org>

> 
> The devm helper automatically disables runtime PM and marks the device
> suspended on probe failure or driver removal.
> 
> Fixes: 8e3ac058be1b ("coresight: handle runtime PM resume failures")
> Signed-off-by: Leo Yan <leo.yan@arm.com>
> ---
>   drivers/hwtracing/coresight/coresight-trbe.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
> index eca8e13a97447b46a4b383049aacb3fa7ad3c329..46ff526181c9f96e02c73b6771988029aaa9f9e1 100644
> --- a/drivers/hwtracing/coresight/coresight-trbe.c
> +++ b/drivers/hwtracing/coresight/coresight-trbe.c
> @@ -18,6 +18,7 @@
>   #include <asm/barrier.h>
>   #include <asm/cpufeature.h>
>   #include <linux/kvm_host.h>
> +#include <linux/pm_runtime.h>
>   #include <linux/vmalloc.h>
>   
>   #include "coresight-self-hosted-trace.h"
> @@ -1593,6 +1594,12 @@ static int arm_trbe_device_probe(struct platform_device *pdev)
>   
>   	dev_set_drvdata(dev, drvdata);
>   	drvdata->pdev = pdev;
> +
> +	/* Enable runtime PM as required by coresight_get_ref() */
> +	ret = devm_pm_runtime_set_active_enabled(dev);
> +	if (ret)
> +		return ret;
> +
>   	ret = arm_trbe_probe_irq(pdev, drvdata);
>   	if (ret)
>   		return ret;
> 
> ---
> base-commit: c6ce787f576b493595a65dfd80e74955fbb0d118
> change-id: 20261217-coresight_fix_pm_runtime_regression-5361a3a900f8
> 
> Best regards,


