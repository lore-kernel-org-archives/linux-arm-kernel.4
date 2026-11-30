Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A35B606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 10:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zApH6RYT;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=msJSbwTr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Nri9SJQ4KYKqugozf0mDSD2zXcmyiYzCvEcOIXd2SyY=; b=zApH6RYTHPYNht
	FHm9VWFtHgSDn+CmHRJZr7IcqLoBAxNnY/9jitRj45zjzUbN/Zn/1A36Gn+BSSKZCtAofr11gz3mf
	UIdcsacd9zn9JpxphDF0EvMiOWKhUlBbDo5v+miV1bthYu9tW1h7RFv7X+KElqZeo+emlX0wiyul1
	8bBEIdpIK3tGSCuW6o2IumikgXVWIG8OKqx6eI5/TY8HjWrfXdTar79f87ap+9bWxI0iRJTyQjc8Z
	SewTJuFtTGP2ZkZlt8KrWTWyDVYi2tjNHetv0JfI6xdXj2uEcVj/29Ac/P/zx/5jXJr4Pul4rElnj
	/FquKiOIaiEDiXYszDpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyqc-00000004BXt-1vPS;
	Mon, 30 Nov 2026 10:43:02 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyqS-00000004BVT-2nA6
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 10:42:53 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-49412eb1474so6850415f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 02:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796035370; x=1796640170; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nri9SJQ4KYKqugozf0mDSD2zXcmyiYzCvEcOIXd2SyY=;
        b=msJSbwTr1GHqf3xsX57zJq0r/wEPunXH/fiofjj5M7vlyBMaLUwYQUpoxG6s81kmLz
         AsWfxEVamPZg1u/fwvEkWJkXYpMINyYhM6zvVo/XuIh4uMJtPQ8DIuRN5tG6IBCjG/G5
         K95LvwdIPXA808YzsVNeTB4BSPyj8XYVSbiz24B6PT4sJASDRwTCCrzwENgeuSNvgCZy
         timIv6MOm/cdo2Z3aeF+dTfzNd78q1MvVvWv2hoHWxyyNXgNnycVRBISB3xhtcO4L6nc
         xEw79eRc2tXb+9QmevoDCxrokCMTlo54URSeBXUnbs8TO400a593aOkw8/d4Zlp83Vvn
         Rvig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035370; x=1796640170;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nri9SJQ4KYKqugozf0mDSD2zXcmyiYzCvEcOIXd2SyY=;
        b=xek+ZzJqXZ7pnTwgrBg/YdpY0Kblq5999nyZHWiWTtcCpvPgqS0ivz3TM/iMYG5nz/
         75OPsiBSYtZi9rBP0PvC4XpaX80kRgccupuAi8/J85vzcySD3VnK+nL1nBaRhitwSFk6
         E1ECdnFol6pUdge6OvnYgaFkpJmbbubf9JnHalWhde73GzcDAvdJMozybnApYUBbnurP
         xzVMtDr9cwJu3+7KjRNG8U/igFPZMdBIJ8xd961boCDxdH++Zcd4J2+XrsMsHV6o0GLr
         trYbHjhApdK+acqrlR/cer843XtRUCN0dX9xO54HRHU5UwaU+vgxy75ViKqNLb/aIlgg
         4ZGg==
X-Forwarded-Encrypted: i=1; AL+hErFfFwuwk8U2k/AZmRkIRatXO/YOOlM3ip6FViORdBGL5pM1w5+fx0SfyHQDFqmf9T9GKTGYrZCieAR1HISKanca@lists.infradead.org
X-Gm-Message-State: APuU4Z++GdHJcERECIL8F1/ZR5ihwkelgsu3bZfDBtUwEFyJFeokQDbE
	OVHNEYFG6rUiErjeeUb3N7HsNop5sx7SR5Sc9gd+MBu4hjYNX4idYNyspS9EsqmEadk=
X-Gm-Gg: AZFdTZeo2WqW3N5rr69S2P760sM3e+X/hpZYtr8s+dY+Ojskgf2qdTQ9qAdwR1GoOrh
	II9ydNL8mYD0QIIkL1CmUBiVnJEnpY2PxDQTkggMNYHVPNG5ZI14VIYsDZvBX2nEurabyluptcv
	wBGvd0xQhKlNT/FJDYkqjmpdaE+nurlwPqKPqdEwJk3WOOJ7k+mrT0rZFIDrN4R7rNgMN8K5mQ0
	6FK1ASvyo515ggIMduvUnKhKcdZ6HkHr3KNEipbJmOzYJN5M35rvquCRHDYuXY8f/QR0ny/UMQF
	vBJHcOsJSk0XNSNqJPay35eBe5K13JgWUnZXm3yNV7ygJBcKY+3NaYMTIAbK00srNuepw8h/qSs
	33MSuoBS+bG7BKYK7mmEHRoAJEbRmSC4bWMl3t1o5bzON1Dq7uoR/JkVnjQQldQkyfORqY6fVRQ
	jg+DGCn/toQdA58OsdAlH+PKp4/ekr2cheo9O5R66M2Mkzlzk9KyawCoojiE7xXLztwmQSjnt1d
	NKzcS5ELU+aTLs1L2vLLbcWbRgLcyJ0/BQNQorv3Eg3Gk5WF/BVl5KQUm2O0wbwOlsbibpJjKI6
	jPd8umqS+Qm75Ur0fdAmF81upD7OYRnigQ==
X-Received: by 2002:a05:6000:188b:b0:4af:e519:ccd7 with SMTP id ffacd0b85a97d-4afe519cf33mr56103819f8f.3.1796035370279;
        Mon, 30 Nov 2026 02:42:50 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf685asm65837916f8f.20.2026.11.30.02.42.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 02:42:49 -0800 (PST)
Message-ID: <da259d87-6b50-4598-9c7b-8f2aa978d8a1@linaro.org>
Date: Mon, 30 Nov 2026 10:42:48 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] perf: arm_spe: Validate the inverse event filter
 against PMSNEVFR_EL1
To: Ping Li <leeonion.muyu@gmail.com>, Leo Yan <leo.yan@arm.com>
Cc: robh@kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 will@kernel.org, mark.rutland@arm.com
References: <20261130061331.90095-1-leeonion.muyu@gmail.com>
 <20261130061331.90095-2-leeonion.muyu@gmail.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261130061331.90095-2-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_024252_737943_0CB84F1F 
X-CRM114-Status: GOOD (  23.45  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 30/11/2026 06:13, Ping Li wrote:
> config3 is validated against the mask probed from PMSEVFR_EL1, even
> though it is written verbatim to PMSNEVFR_EL1. Implementations are
> expected to use the same bit positions for the two registers, but the
> borrowed mask also lets an invalid config pass the early check when
> FEAT_INV_FILT_EVT is absent, deferring the error to the later
> PMSFCR_EL1.FnE feature check.
> 
> Probe the supported filter bits of PMSNEVFR_EL1 separately and
> validate config3 against its own mask. Keep a full mask when the
> feature is not implemented so that any attempt to use the inverse
> event filter is rejected at the earliest opportunity.
> 
> Fixes: 8d9190f00a975 ("perf: arm_spe: Add support for SPEv1.2 inverted event filtering")

I don't think this actually fixes anything or is required. The ARM 
states that the availability of filters are based on the existence of 
the same events and features for both inverted and non inverted filters. 
The pseudo code also uses a single mask variable to define both filters.

Unless you can show some specific exception?

> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
> ---
>   drivers/perf/arm_spe_pmu.c | 10 +++++++++-
>   1 file changed, 9 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/perf/arm_spe_pmu.c b/drivers/perf/arm_spe_pmu.c
> index 707778c67dab..0b1a088bb7c7 100644
> --- a/drivers/perf/arm_spe_pmu.c
> +++ b/drivers/perf/arm_spe_pmu.c
> @@ -92,6 +92,7 @@ struct arm_spe_pmu {
>   	u64					features;
>   
>   	u64					pmsevfr_res0;
> +	u64					pmsnevfr_res0;
>   	u16					max_record_sz;
>   	u16					align;
>   	struct perf_output_handle __percpu	*handle;
> @@ -818,7 +819,7 @@ static int arm_spe_pmu_event_init(struct perf_event *event)
>   	if (arm_spe_event_to_pmsevfr(event) & spe_pmu->pmsevfr_res0)
>   		return -EOPNOTSUPP;
>   
> -	if (arm_spe_event_to_pmsnevfr(event) & spe_pmu->pmsevfr_res0)
> +	if (arm_spe_event_to_pmsnevfr(event) & spe_pmu->pmsnevfr_res0)
>   		return -EOPNOTSUPP;
>   
>   	if (arm_spe_event_to_pmsdsfr(event) != U64_MAX &&
> @@ -1228,6 +1229,13 @@ static void __arm_spe_pmu_dev_probe(void *info)
>   	write_sysreg_s(U64_MAX, SYS_PMSEVFR_EL1);
>   	spe_pmu->pmsevfr_res0 = ~read_sysreg_s(SYS_PMSEVFR_EL1);
>   
> +	if (spe_pmu->features & SPE_PMU_FEAT_INV_FILT_EVT) {
> +		write_sysreg_s(U64_MAX, SYS_PMSNEVFR_EL1);
> +		spe_pmu->pmsnevfr_res0 = ~read_sysreg_s(SYS_PMSNEVFR_EL1);
> +	} else {
> +		spe_pmu->pmsnevfr_res0 = U64_MAX;
> +	}
> +
>   	dev_info(dev,
>   		 "probed SPEv1.%d for CPUs %*pbl [max_record_sz %u, align %u, features 0x%llx]\n",
>   		 spe_pmu->pmsver - 1, cpumask_pr_args(&spe_pmu->supported_cpus),


