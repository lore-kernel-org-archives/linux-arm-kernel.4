Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A25F606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eIxzZb+b;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AEB0xslb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0q+2zGF3ZaDNNdS/5R2ywECjPvw4WCLjHyOA39Rbq88=; b=eIxzZb+bWWEki/
	tnd8fzwxMb4wPJktot0BMnPecgJjZsk/PuW2Vf8n3ulytKulf3BWRwiq0wfdUg8AUxXXo9fbNJzQz
	M1bKF9sA1Dk50iDJ5YOvzVEkXHVGeKpCkTeS0YppPvI2YyFKcXfLrCswJw3NKX4ewhUQnSzlx4T9a
	/HiscmCjCwoHsHJ5XujJKSYxNfhzCGjHr/zsGmCRZmIL0ZFytTFL2FX6eGNy4vrV8kl5uJ45sekCs
	bHife9/cBuEO5ySPbVdcxemCpxnzXnHEIVqQBqINDNqNzFYieSCfTPIOz0ToFdw6Zxwam59LT8tzS
	2nxEceLYaJZfjjW44q3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2j3-00000004xYF-0esP;
	Mon, 30 Nov 2026 14:51:29 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2iv-00000004xVq-1gja
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 14:51:25 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-49412eb1474so7072639f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 06:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796050279; x=1796655079; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0q+2zGF3ZaDNNdS/5R2ywECjPvw4WCLjHyOA39Rbq88=;
        b=AEB0xslbM1AkMzZDPPPPFC9hMeDa21HzZ+GH3kbGohzdT+sybr3uAt7VL/nvo7V6ON
         mHwFzLOWA+apjTXINLefQjwEpm8hbKCf7CB+wU5WIjh68fygUvnrmli346u14FJc3TtI
         eUa9bJiwZQ84m8vWgux1yFpSjd5itAWFmJDdjHRkX91ldaz00lHMTTUw2H35O4gDqg4K
         sIrTRO+8kkOu5lHjnzxvPvAdH2euvoYkEFU0I3+1fRCxI/PXCZZs9+t3s+bQgYz+ybJr
         2MoL3vPN34kI4f+UcUMvBXhz20qZ9mPfj5MGxY4IzZOxeFX+NGgUknRlQBAgbVYpk2w+
         G/xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050279; x=1796655079;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0q+2zGF3ZaDNNdS/5R2ywECjPvw4WCLjHyOA39Rbq88=;
        b=CDPPs8luTbdBfGTCoF4VJVXJOny8sdwQMj6k5xzTMXOErL3ALUfR/NM1VLtiVFEwpQ
         m7j+TZtC+684m1nsHwbYUjvwbjL4buXhl3VDE8y74WeJcajzCvMeSCNLU+se1JYobdoo
         6kAQZ70FQ4IXbV59if11Cpvf1pYU5sNfL0rWDO5VSey/a8C34QzgF5JA/9+TAX7HsC9G
         c/rxNF8NJt5QQCVny0BeU5WVe/5Zr/ghUalq9MVEiPo3GuJ0MCRcCbSgVTkaxt/0V/ta
         qSm4++W9zN8QCDeJMU/Tt1Ar0UhN028sOD7V6CozvluUe65umqW+wq2mevHauwou4Ap1
         eWpA==
X-Forwarded-Encrypted: i=1; AL+hErFO/FApsdQt0BxZk6ejN2y3svzjUdoRGYHoeI/HsjnFENshuxlqVNXHW4V3+3YK6tgTu3COrGdaBV18G3S2EYVG@lists.infradead.org
X-Gm-Message-State: APuU4Z8W1/lvCQ7kSdufIvhQK35ZsJG3gcDY22deT6r1Z7K39FoEkmd3
	ijRQhdvmEoWCiTKIO9OC/p5vsV6Qb/urdixQwZoN4qdluvtKNgNiavCIYQknQv9hoeo=
X-Gm-Gg: AZFdTZehoxcFneRO7M6KO2xbwBrlF3KYLsnwiEE1aF9kNIKWikanu8oqjq48pmKTxet
	/nWe6XBdmAwBL36uhs+xkwDVbspBJTSLlxT5ezw2I1vTYwXuaRSEyKR0E63pztsaxgryU54hJ0Z
	J1oI6Za7C30rOKHrnRKrM2akxzCJ3fCh436vLngEISJGPWIdSmDnwhcKvbiT21NBlZABb2XKi/f
	0EQVp1cPS8zzcdUCSL4jWVIl7XSau7ueU4DWy0yWdpNjRb2iGfQhWLYhsRQ2rkVofTxyrjbfbGO
	XN1NUWOlH50bs4c6r2btKB/tGUargbrSUOFZdburMVi9hBVy6C52uNtceVjzM4War7UZksnIWXB
	uSICqs10RQjiVKw7lNjUTEXXvphVqPqMoK5vKEi02Upz/y08DVgGGWJ5IHtClQrRh8GBi1ArssP
	5yFi1SZW9nECOC2b3a5A9Verq0D5mDr/MdEhyEytvU7EztOSKWhW4L1IBjzvu7rOlXdft8LtU2j
	S8mqtCP4J6mJMYeLFEwBaMGK+CCm4/NJn3MqKbzHhalC19VZkcQeSqGxEY4aVRnfLtYs2K/kk/S
	VV/Abuzq2+CFMCiftW2fk1KIkpmCvjX78g==
X-Received: by 2002:a05:6000:1848:b0:4c8:802e:4300 with SMTP id ffacd0b85a97d-4c8802e4669mr2248847f8f.33.1796050279505;
        Mon, 30 Nov 2026 06:51:19 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f281sm62144669f8f.22.2026.11.30.06.51.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 06:51:18 -0800 (PST)
Message-ID: <3dffa952-9430-4947-b2b9-9a826f1cc938@linaro.org>
Date: Mon, 30 Nov 2026 14:51:17 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] perf: arm_spe: Validate the data source filter
 per-bit
To: Ping Li <leeonion.muyu@gmail.com>, Leo Yan <leo.yan@arm.com>
Cc: robh@kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 will@kernel.org, mark.rutland@arm.com
References: <20261130061331.90095-1-leeonion.muyu@gmail.com>
 <20261130061331.90095-3-leeonion.muyu@gmail.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261130061331.90095-3-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_065123_717380_26706381 
X-CRM114-Status: GOOD (  34.37  )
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
> The data source filter (config4) is only checked for the presence of
> the FDS feature and never validated per-bit, so a config asking to
> filter on data sources the hardware does not support is accepted.
> 
> PMSDSFR_EL1 is an inclusion mask which the driver exposes inverted:
> a set config4 bit requests that a data source is excluded, a cleared
> bit requests that it is included. Unsupported filter bits are RAZ/WI
> (Arm ARM DDI 0487 M.b, D24.7.10), so they are stuck at 0: exclusion
> requests are always honoured, but requests to include an unsupported
> data source are silently dropped while the filter is active.

I'm not sure changing this this really fixes anything though? Now you're 
going to start rejecting events based on peoples existing filters, and 
if a filter bit isn't implemented, surely that must be because that data 
source value is never used on that CPU, so nobody would see any 
unexpected behavior anyway?

If a CPU emitted a data source whose filter bit was RAZ/WI, enabling
data source filtering would always discard that source, with no way
to include it. There can't be real hardware with that limitation can 
there? I'm certain that the RAZ/WI part of the ARM exists because of 
data source that the CPU never emits, not because filtering them is 
unsupported.

Say a user was doing something simple like excluding data source 3, 
they'd do filter == (1 << 3), which now gets rejected after inverting it 
because all the other bits are set, some of which are "unsupported".

Publishing the supported data filter mask as a cap _might_ be useful, 
although nobody has ever asked for it. But this change looks like it's 
just "technically more correct" but not actually useful.

> 
> Probe the supported filter bits of PMSDSFR_EL1 when FDS is
> implemented and reject configs which ask to include an unsupported
> data source. Group the check with the FDS presence check so that
> config4 is only validated when the filter is in use. Keep a full
> mask when the feature is not implemented so that the field cannot
> be misread as 'all bits supported'.
> 
> Fixes: e6a27290d800 ("perf: arm_spe: Add support for filtering on data source")
> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
> ---
>   drivers/perf/arm_spe_pmu.c | 24 +++++++++++++++++++++---
>   1 file changed, 21 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/perf/arm_spe_pmu.c b/drivers/perf/arm_spe_pmu.c
> index 0b1a088bb7c7..a0d0caf75145 100644
> --- a/drivers/perf/arm_spe_pmu.c
> +++ b/drivers/perf/arm_spe_pmu.c
> @@ -93,6 +93,7 @@ struct arm_spe_pmu {
>   
>   	u64					pmsevfr_res0;
>   	u64					pmsnevfr_res0;
> +	u64					pmsdsfr_res0;
>   	u16					max_record_sz;
>   	u16					align;
>   	struct perf_output_handle __percpu	*handle;
> @@ -822,9 +823,19 @@ static int arm_spe_pmu_event_init(struct perf_event *event)
>   	if (arm_spe_event_to_pmsnevfr(event) & spe_pmu->pmsnevfr_res0)
>   		return -EOPNOTSUPP;
>   
> -	if (arm_spe_event_to_pmsdsfr(event) != U64_MAX &&
> -	    !(spe_pmu->features & SPE_PMU_FEAT_FDS))
> -		return -EOPNOTSUPP;
> +	/*
> +	 * The data source filter is exposed inverted, so validate the
> +	 * value written to PMSDSFR_EL1 (~config4) rather than config4
> +	 * itself.
> +	 */
> +	reg = arm_spe_event_to_pmsdsfr(event);
> +	if (reg != U64_MAX) {
> +		if (!(spe_pmu->features & SPE_PMU_FEAT_FDS))
> +			return -EOPNOTSUPP;
> +
> +		if (reg & spe_pmu->pmsdsfr_res0)
> +			return -EOPNOTSUPP;
> +	}
>   
>   	if (attr->exclude_idle)
>   		return -EOPNOTSUPP;
> @@ -1236,6 +1247,13 @@ static void __arm_spe_pmu_dev_probe(void *info)
>   		spe_pmu->pmsnevfr_res0 = U64_MAX;
>   	}
>   
> +	if (spe_pmu->features & SPE_PMU_FEAT_FDS) {
> +		write_sysreg_s(U64_MAX, SYS_PMSDSFR_EL1);
> +		spe_pmu->pmsdsfr_res0 = ~read_sysreg_s(SYS_PMSDSFR_EL1);
> +	} else {
> +		spe_pmu->pmsdsfr_res0 = U64_MAX;
> +	}
> +
>   	dev_info(dev,
>   		 "probed SPEv1.%d for CPUs %*pbl [max_record_sz %u, align %u, features 0x%llx]\n",
>   		 spe_pmu->pmsver - 1, cpumask_pr_args(&spe_pmu->supported_cpus),


