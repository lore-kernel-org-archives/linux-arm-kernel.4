Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D08B606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 14:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K55LxGxY;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y4Fk65oT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IQYXLJho
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FO2i6hYLQ3OvWzT6dO7P4Xw2wZBfNgGLU6NYgYe67Tk=; b=K55LxGxYXUP79O
	uQdmcpxzOE5p2m8kzxb9CW0ToXgPVg2sOtzDVPAESgIuneZhmtcK6e8pMVdg0tacV5gPNUOw/grzx
	GzlSKlKh7RROL6HnamfXdCiYIBUfaVAsHGl8WPrNfQFryG6GlEmkznJiCy2gEqjZJ1G3fc04e0LCp
	gckdOauMbvXa0SdLaxHIPpeVW0evjyIoKR/YLDZA4TarKjFctzsVnNMTtfuLB6NAoyTF3X9US38R+
	7JnAIFKCg7+QyyGj8+91wLj0nfePGWERwcMHG6Y+2o6lfuuVSsMm6j0GSCkYN175x8JHeQNJNHXR/
	Oq2BkM3Hduugb5Hs32KA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfZM-000000026HO-43ya;
	Sun, 29 Nov 2026 14:07:57 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfZK-000000026Gd-27xA
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 14:07:56 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALHim3587978
	for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 14:07:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FO2i6hYLQ3OvWzT6dO7P4Xw2wZBfNgGLU6NYgYe67Tk=; b=Y4Fk65oTel8vZYTu
	wLMNkB6B269QXmoIytJglx9NFQWsG055z8eLdWieItXQBycmyPB4ST/80WMPOSGO
	3w/1QY+e7teVumWfGl3PTInRJ8QXtDeId3XdNu/NFGC6XNYDOe8hpDmYxAOmqpqy
	hviYco3PAJlKpvEfyV3v7ye9uqzErtL+ILIH6fTY5jDN9V3sJIHQp/3l37/JJMBF
	EH/dHWScaBH5S6gVh6vVFWHtvNwIIgDsQj/e8PW2nvFcj51JDViZU8rVZuC3gcx2
	vacs0sy6rdZkYhxqNAlTu2SGccM3KndW45cQ4PXqXjXSyuJ3ao1cnn4t1dBjhO/s
	W6rxhg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q6331gc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 14:07:53 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so7156211a91.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 06:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795961273; x=1796566073; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FO2i6hYLQ3OvWzT6dO7P4Xw2wZBfNgGLU6NYgYe67Tk=;
        b=IQYXLJhoGbGtoQ+iklCAlfTA3LSs/DXRZTLoEQpuEczAwQ/Wd+rFH6m+5yq6nuim/8
         JGYVvTKjJDNBlDjHyy6osc6HQPl6p35MyjLG3ARMOuCPOhzXQiTqtWrAHP7wc7dS9tBr
         2o0BtY26GgqrRy0W4badviUq0QwZGGjIydADfIRD7l9ebEDPbV8/9J4UcGfA5KRfEKkq
         a6tU09ghHUM6UBM2vF1c+Z3VtYQweh5Qcjz2YHvXVAOnmVWLkSQT69xDTQHYgfBlBGyR
         8qNRfUt0VA/ViriJMs+6QGTf9qm23vdZHEsANgG6vZtOa4sRy6fcBrX7/BKuQeE88CgX
         KVdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795961273; x=1796566073;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FO2i6hYLQ3OvWzT6dO7P4Xw2wZBfNgGLU6NYgYe67Tk=;
        b=oCpWQVeAD+mVG45bUZnqQ/M7Nrr0FP5dkaSN/bExARF+u8DEB4xizlmJRPQc9lgmgE
         MVB7N8wnCf1Xmwxb7t1AXkdKssOXQY72nvg6DnCxU57yRi/4SUKYwtHPmIhMMHjT7urX
         TU4nXUV+KINcIBkGjewmSL2JsAPGQc9Z20d4/uHBByCkMu1A2DWqtQXfqCBHMx3SZ847
         1+gfoqKluxAaIAdBgxwOdP7Pur01FYZi3kSXfMTUksxNuP8rYbwI5HZb5ne8o22Vh7Rj
         ueNgqNl0nkAGNaDkwDXGkQXVQ3SjE8aBsx47Cu9KD/WJ33IVgdfq/N4GStyWDgj2Lgq8
         iYog==
X-Forwarded-Encrypted: i=1; AL+hErHJSywUVbxFo5JTL7qVSg2RViLvHHCfYeukcmUSHqQ2AbTPkt2Wx6u3UhIh5dGQGAC3I44TMlmBf9kfezACE1ZE@lists.infradead.org
X-Gm-Message-State: APuU4Z/1bnuTKC3i2S0V41Oc0M3V5Ope5Ms0n6RtSdlm4MZwAUJ8f/yl
	cSgHfRpyRMxBd+P9B7Yw2LPv3SYSSWNASz9UODMxwElvzonARZ1W8nKqQkgL7OCxDVBvybRd4y8
	69re0Z7jdZ8JR43hUYYJXHB2o8jPp0uHXT0w9B1UBcZNB/bwyzVbrKLH34eeRoeDoMASt6aNHmK
	YCCSCevqBDBg==
X-Gm-Gg: AZFdTZdv+S9PiYWAiVnryMHVESEwkUmH2Hmxi2mRpQrM738xPp5E3fAhvlT27kIS/uC
	4a1J3aJivi1v6GagEVQ3LEYH/7bXoVosXk1QBHyGURNtndbnglZNKkA+shxQ1y9iC4k2t7josCL
	UZkgTXxyUWaddQMFFZKFiA5Ia1ex1mii5bH2KAB4w27OOH2Xz8uVQI8IVaiDwerx42yP1yyDeQB
	ib9cBX+nh3SXV+MDioKfcpPa2gdmgexoJKHyrS1L31BhtiSiE4xwP1JfAxJswc+aqGyt7kDTXmn
	amxpKV+WZXM2PzZkObLotTLmS1fVCmIvdnKOoidN3SWlJU2jUXGrWCydYIM5fsLZQEF+UdV5usS
	Hz8ED0o0fJNlht9sAh6JCVWDgCC7eIhtFOPFza11P4wiUE/ETmw1PMqDRT0PvhZD5jbSFmWdhps
	vleVequk/NeIor3T7pt3CD8FoIlAv0THnDts9LQXTkjVsuNQ==
X-Received: by 2002:a17:90b:224e:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b41c7d6061mr29332212a91.5.1795961272846;
        Sun, 29 Nov 2026 06:07:52 -0800 (PST)
X-Received: by 2002:a17:90b:224e:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b41c7d6061mr29332182a91.5.1795961272376;
        Sun, 29 Nov 2026 06:07:52 -0800 (PST)
Received: from [10.133.33.211] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb1b66sm49369964a91.1.2026.11.29.06.07.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 06:07:51 -0800 (PST)
Message-ID: <d0333474-4804-437d-a2ed-931c084f5a9a@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 22:07:46 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] cpufreq: s5pv210: Add teardown and unwind probe
 failures
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>, rafael@kernel.org,
        viresh.kumar@linaro.org, krzk@kernel.org, peter.griffin@linaro.org,
        t.figa@samsung.com, kgene.kim@samsung.com
Cc: alim.akhtar@samsung.com, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-samsung-soc@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261127113322.390337-1-202300460064@mail.sdu.edu.cn>
 <20261127113322.390337-2-202300460064@mail.sdu.edu.cn>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261127113322.390337-2-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1NiBTYWx0ZWRfX9AVal5r1egXz
 ikzKOodAgwqnCPmTj+wgtI7hPoIqF6zQq8WKqa63kz68Vew7BsgqThgE9TnlBj5xNMDKv2BqrCd
 juo36U+8/8Be5+S2W8mXTJnGeTcr35s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1NiBTYWx0ZWRfX0FuKSgx60V/f
 bxsF4mm9AGdJqM6hlMGdQtbGv67d5kMur5KR8rO/5drQwNQD8p5/2l15hU6hnn+Ymg3c9+zVJE7
 YBMkzQL+w/dZy+KLuPVqCQhALtBYzm6MsQJTXI0xaiCnoOfQyrPuiCjwzRL6mY5IgND7OIE2Ave
 xDzguk0Lo00wvVLUtFGz/Xpe7QA+NEzLW3CjWKXbOwHxwmwOtuEG8NEElX5Hb7sOEJcBmPkJizc
 KUNhZc2vV/hYc0fQXNkC7X5kBbksfha2V0Fr8joVrRYd1wcBc65pouHOsCeBv8NvHJ8HVm0NdJq
 8t2FNHM9j7IkwdfkXh3gKkFAWayA83Wr3qKsHxg3bN03VBYRHvO7G3AA6X8otyGKMpV/TtfVcRJ
 euxTPcb1RMkPrwy5ua/wupJNkNpjtKqBnXfP165UekaaO6GxsvgV/DxFRVIwgNyemI2QxjRvGsR
 IAityOTeJipFMSrKDbQ==
X-Proofpoint-ORIG-GUID: fF4W-1QARxtfhWiMovlXLPutPAzRtCku
X-Authority-Analysis: v=2.4 cv=WtO+otfv c=1 sm=1 tr=0 ts=6b0c31b9 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=SfQPy7HAtBPqrh3d2YIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: fF4W-1QARxtfhWiMovlXLPutPAzRtCku
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290056
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_060754_579556_5868B4B3 
X-CRM114-Status: GOOD (  29.16  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/2026 7:33 PM, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> Platform unbind leaves the cpufreq driver and reboot notifier registered
> and retains the clocks, regulators and register mappings. A failed
> registration also bypasses probe cleanup.
> 
> Register the reboot notifier after the cpufreq driver and unwind both in
> reverse order. Drop the policy clocks on policy exit and release the
> register mappings and regulators on failure and removal.
> 
> This issue was found by our static analysis tool under development.

The probe error path part of this patch is already fixed by commit
5850b6ad8f16 ("cpufreq: s5pv210: Fix resource leaks on probe error
paths") in tree (git://git.kernel.org/pub/scm/linux/kernel/git/vireshk
pm.git cpufreq/arm/linux-next). Could you please rebase onto that branch
and keep only the remaining changes in v2?

> 
> Fixes: 6d4ed0f46af6 ("cpufreq: s5pv210: Make the driver multiplatform aware")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>   drivers/cpufreq/s5pv210-cpufreq.c | 52 ++++++++++++++++++++++++-------
>   1 file changed, 40 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/cpufreq/s5pv210-cpufreq.c b/drivers/cpufreq/s5pv210-cpufreq.c
> index e64e84e1ee79..b01b77564ff8 100644
> --- a/drivers/cpufreq/s5pv210-cpufreq.c
> +++ b/drivers/cpufreq/s5pv210-cpufreq.c
> @@ -553,6 +553,13 @@ static int s5pv210_cpu_init(struct cpufreq_policy *policy)
>   	return ret;
>   }
>   
> +static void s5pv210_cpu_exit(struct cpufreq_policy *policy)
> +{
> +	clk_put(dmc1_clk);
> +	clk_put(dmc0_clk);
> +	clk_put(policy->clk);
> +}
> +
>   static int s5pv210_cpufreq_reboot_notifier_event(struct notifier_block *this,
>   						 unsigned long event, void *ptr)
>   {
> @@ -579,6 +586,7 @@ static struct cpufreq_driver s5pv210_driver = {
>   	.target_index	= s5pv210_target,
>   	.get		= cpufreq_generic_get,
>   	.init		= s5pv210_cpu_init,
> +	.exit		= s5pv210_cpu_exit,
>   	.name		= "s5pv210",
>   	.suspend	= cpufreq_generic_suspend,
>   	.resume		= cpufreq_generic_suspend, /* We need to set SLEEP FREQ again */
> @@ -588,6 +596,17 @@ static struct notifier_block s5pv210_cpufreq_reboot_notifier = {
>   	.notifier_call = s5pv210_cpufreq_reboot_notifier_event,
>   };
>   
> +static void s5pv210_unmap_registers(void)
> +{
> +	unsigned int id;
> +
> +	for (id = 0; id < ARRAY_SIZE(dmc_base); ++id) {
> +		iounmap(dmc_base[id]);
> +		dmc_base[id] = NULL;
> +	}
> +	iounmap(clk_base);
> +}
> +
>   static int s5pv210_cpufreq_probe(struct platform_device *pdev)
>   {
>   	struct device *dev = &pdev->dev;
> @@ -633,8 +652,8 @@ static int s5pv210_cpufreq_probe(struct platform_device *pdev)
>   		id = of_alias_get_id(dmc, "dmc");
>   		if (id < 0 || id >= ARRAY_SIZE(dmc_base)) {
>   			dev_err(dev, "failed to get alias of dmc node '%pOFn'\n", dmc);
> -			result = id;
> -			goto err_clk_base;
> +			result = id < 0 ? id : -EINVAL;
> +			goto err_dmc;
>   		}
>   
>   		dmc_base[id] = of_iomap(dmc, 0);
> @@ -653,19 +672,18 @@ static int s5pv210_cpufreq_probe(struct platform_device *pdev)
>   		}
>   	}
>   
> -	register_reboot_notifier(&s5pv210_cpufreq_reboot_notifier);
> +	result = cpufreq_register_driver(&s5pv210_driver);
> +	if (result)
> +		goto err_dmc;
>   
> -	return cpufreq_register_driver(&s5pv210_driver);
> +	result = register_reboot_notifier(&s5pv210_cpufreq_reboot_notifier);
> +	if (!result)
> +		return 0;
>   
> -err_dmc:
> -	for (id = 0; id < ARRAY_SIZE(dmc_base); ++id)
> -		if (dmc_base[id]) {
> -			iounmap(dmc_base[id]);
> -			dmc_base[id] = NULL;
> -		}
> +	cpufreq_unregister_driver(&s5pv210_driver);
>   
> -err_clk_base:
> -	iounmap(clk_base);
> +err_dmc:
> +	s5pv210_unmap_registers();
>   
>   err_clock:
>   	regulator_put(int_regulator);
> @@ -676,10 +694,20 @@ static int s5pv210_cpufreq_probe(struct platform_device *pdev)
>   	return result;
>   }
>   
> +static void s5pv210_cpufreq_remove(struct platform_device *pdev)
> +{
> +	unregister_reboot_notifier(&s5pv210_cpufreq_reboot_notifier);
> +	cpufreq_unregister_driver(&s5pv210_driver);
> +	s5pv210_unmap_registers();
> +	regulator_put(int_regulator);
> +	regulator_put(arm_regulator);
> +}
> +
>   static struct platform_driver s5pv210_cpufreq_platdrv = {
>   	.driver = {
>   		.name	= "s5pv210-cpufreq",
>   	},
>   	.probe = s5pv210_cpufreq_probe,
> +	.remove = s5pv210_cpufreq_remove,
>   };
>   builtin_platform_driver(s5pv210_cpufreq_platdrv);
> 


-- 
Thx and BRs,
Zhongqiu Han

