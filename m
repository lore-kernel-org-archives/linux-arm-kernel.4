Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209A7606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 07:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gtt/dkMK;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fhgRmi8A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DEdXUtOX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T+8qx2tvuXOi9sxDCVe2TlT59Ev4iZ1kmAwSeSrxG9A=; b=Gtt/dkMKP5uPPL
	YqSTercezT3p46V6T3dKgF24jxhSHlv5es7uyxFqp7uFs/g1+AzaAX65bc1865N8/tLGORT+en70V
	+AOWH+IaudJwV1AIRaAQMqjY9bnyurWasO8BMAKYKojFUzGVk0umAt1+tfhj8DsIQNjcXILm1Uq+a
	K6Qwpk8stKFPtn7GaixdfniMwSItCdFyqWlaD3yinZ+2mZbTNflXGTrLaHj9SdV1u9nut+sQmVKqe
	pGtuA1KdqLuX3IQq50f1HBSZvDao3ffw2sv2nQwmpydhvikV7z/m6HI4Bnp5RbE2V6FtN3vkhNhkB
	XvRqnL3UsjRpnDhGL3EA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNUJ-0000000GtcN-1b35;
	Fri, 04 Dec 2026 07:13:47 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNTO-0000000GtPF-3Idk
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 07:13:43 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GPLU053478
	for <linux-arm-kernel@lists.infradead.org>; Fri, 4 Dec 2026 07:12:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T+8qx2tvuXOi9sxDCVe2TlT59Ev4iZ1kmAwSeSrxG9A=; b=fhgRmi8AoEUSs5vi
	ypoEyRkBDcQA19qzXSznZ3LHOXSp918DiukdUKUQ0uaWNBki1pPUJjX1HfYygasi
	8qe/muXndnuMEerOzX1V0MR4mHnxKTb5LT/zUuANDN+BwYILDbM/Dux6aXTUoA9j
	LQIAL5hj7tQ1PHeDL69y9rCl3iftxyZtUTbJIUdo+JS526H1TGXsdiwvmBh5TGNH
	mUrSueBoKwEZvWVi//enwFCayr+OSkxLXFh/5hbIHLQOapz+53sijZTH7sWU15C/
	HGQ9ew2gDUHXH+wIJxQiRnuqrfDUTHRyX34Ncy6f6JMtuFhreo/p8FXdQ+iQ7VA3
	e2/UDA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7prbmf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 07:12:49 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a073778890so502817b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 23:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796368367; x=1796973167; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+8qx2tvuXOi9sxDCVe2TlT59Ev4iZ1kmAwSeSrxG9A=;
        b=DEdXUtOXp7Y0N8IGDxIZZCJWNpYZXRUW93YeQ1i/T5onnm2US76UImzpclKNF3tTfp
         9o8IXs5RBK/vyYJtpoOXZtmXIBpB65BCNm0Aoew5pU8mCQ2Gbso/bXl7w9JU1OGCNCxx
         vFVEKop7geocNxnQspj9E6eU/pwf4edPYrFBAfAxaGc41qSS1pXd2xCMmsdkKBf8SNXF
         7q+xVTHeppW7YEBZ7UOCd7Ok0cr3Hnbi+GViMaW1oV3TKGM2v+wlKdYJSrqrBMsXwvIO
         5lQYU5Oy+8M8pdZkG/c2ZdQwjnCWrH1snV+8n4HN00PC9q1+bwkmGhEgQgpGIiw3tTRD
         vsqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796368367; x=1796973167;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T+8qx2tvuXOi9sxDCVe2TlT59Ev4iZ1kmAwSeSrxG9A=;
        b=HU3UuSbnbh3ABqXmeI+BqZpiJe5vuuaYcSi7S8+lYe4Nj0DsoNGyrJHvEBkDIIaOA9
         R/NqchCxG/tRMX4JaCnvUsQgJnPmPQiX+sypa4sjpaa1y/aVp5MLRip/S+meWI/7sXaX
         Qa0mfqRwkswGPmTxOki+LG2zzJ17+NWE3K6XhWkGtRNGgIhcio8erp+GF1qGdIv2agTX
         /s2M+OAySwtQ91AZjzTDfbSV8bX5OXrRMuiELzFpaxbnPf6+XW1htBE4gEOyVTmUB7Pg
         diCbC18w3JDkbH6qqO2+P+UHn4XBzeYM7eoQL+ZaIE1f/SDYgPiEWLpuwLdjR6wQaPc8
         KcqQ==
X-Forwarded-Encrypted: i=1; AL+hErHV55MIeIWD1JLBJe0Q96P57CAoFGvqyp5z9ZVzjrYJN36QgYkomYiGb3eeuMGrn4QS9VxK4qSPzrw876nQ/KUB@lists.infradead.org
X-Gm-Message-State: APuU4Z9JfaID7WxM5tQxzv5faPj+nB3wmf7ZiXIGN8Tipfodql6TV9st
	3zBjT2GyE1pdsyPLxdz25LqpWTi3n8hYBaaagcb/ibRbIVo7XXXxkQTs+2nWA9UaV0t6uQPdEN8
	5CzZpHdSk2pzBrGo+faucptnz5ISx47TLlN4ERMiMzyhHxORmj5wAH28uaHkseno8gAHvOBNOh+
	rrEQ==
X-Gm-Gg: AZFdTZdMHwNSEZ07aKct1VOo+d54BK8hUXJiv5trmu7is0ds6AT/go1i5A6P48eCpWQ
	6Zl18DFxeip7naNT7LxnGv8+Y74ysuKPrVcElzY+oqjwOJcJBr/roLDRP6QgKGyoiUHLrEFDAzl
	W9m1R1sucP71dAq17NPxZmNsR3tzu7b76YcAD0sSohuVGVTDXkHSweoreIQeF7GrMoNm1mj6fbi
	o/+1Jt3VzejH4AzuHjPGuLRQUe6IbHVtOU1hcisYMdYI+/0yqI7trr0pFME6YVh1Ou4ZbqDJ4W/
	NERpd/wBA2ykxV8Si3V76fIO68H33WG+fMfDWH3x/jknnPnm+Gg+LNe7s2ELPd8yw7Ayp3jLpoD
	Kla7OnBJUNBjT7fm5TpGuqwfUNX9IyVAo4BaM+ilKV789mLUtTpasSydOuTKdeObGBoSWFvT5vU
	Emd0tML5iaP3q2akUnSkveFfjUv1SM3QMr+OrksszUktI=
X-Received: by 2002:a05:6a00:13a4:b0:899:53a9:1ddb with SMTP id d2e1a72fcca58-8de2da1060bmr1165634b3a.34.1796368367229;
        Thu, 03 Dec 2026 23:12:47 -0800 (PST)
X-Received: by 2002:a05:6a00:13a4:b0:899:53a9:1ddb with SMTP id d2e1a72fcca58-8de2da1060bmr1165614b3a.34.1796368366735;
        Thu, 03 Dec 2026 23:12:46 -0800 (PST)
Received: from [10.133.33.37] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13397305sm911240b3a.44.2026.12.03.23.12.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 23:12:46 -0800 (PST)
Message-ID: <7558cfe3-a64a-4dd5-a88a-ae2794832b69@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 15:12:41 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] cpufreq: s5pv210: Release clock references on policy exit
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>, viresh.kumar@linaro.org,
        rafael@kernel.org
Cc: krzk@kernel.org, peter.griffin@linaro.org, alim.akhtar@samsung.com,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-samsung-soc@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261203130650.836555-1-202300460064@mail.sdu.edu.cn>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261203130650.836555-1-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyOCBTYWx0ZWRfXzFc11fRWE5hc
 z93nSBzPzuLdYOjqgKkV0Tk7Gdsh1d3IA/DF3Se+VCdUhaPyVD3NvmqvxgjVn5wNafai76OsMis
 tp6Tloz5cmeTuks9lui65u6SGxhxsi5x2XwOrUg8fecu7aIo1dDxoXz2qCLCexk0dh1s5bcKWdH
 aL+GYM4m82V5hOObjPibNXAckeTpTHDSULRaImXBUz+KVdTqriwPdpUW0O1mRzJ9bc1DFuY0bpD
 i997Zc+JzCrLXAHlOLz0RBlV5ep6rtvBuiK3lX9c+GV2mLs4p/2lwstDQdfPPev9wAMYQ0XmwaX
 wGnGI/izSTOvCoaK2SNbaFZueHHV926KCFyFenNAsppIO7ah0n4lRQgZLRzZG9fwQ4aZfUhondT
 6n4acirIRbIktZ9LNuXutpKuTnmRquGXTa5ROB3u6cDa473Qzh/6MEcD/PB0cWlEdjGK9sOhRy0
 dbq2pqwNBPY+SwKOX7g==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b1267f1 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Nts9fmlweFFsmVlUg9MA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyOCBTYWx0ZWRfX1pNNxr/5OyqM
 cOpwzJUZyBzlE/+LL0/dJ3AT2W09K5vqCVy86yRkXfvSrNIuwHcSixqK37VnHdL7D7vbH4VEU/i
 WMUXMTed2R7uYWI3NraP/ix6/V67UGM=
X-Proofpoint-ORIG-GUID: oxh31k61HTN6cWX7-XVeJtZqeVTGR-Sw
X-Proofpoint-GUID: oxh31k61HTN6cWX7-XVeJtZqeVTGR-Sw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040028
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_231320_614992_29FC5D55 
X-CRM114-Status: GOOD (  22.75  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/2026 9:06 PM, Tian Xuechen wrote:
> s5pv210_cpu_init() acquires references to armclk, sclk_dmc0 and
> hclk_msys, and releases them if initialization fails. If initialization
> succeeds but cpufreq_add_dev_interface() then fails, the core tears down

Small nit: cpufreq_add_dev_interface() is only one of the failure
points. If ->init() succeeds but a later step in cpufreq_policy_online()
fails, the core calls ->exit() to undo it.

> the policy. The driver has no .exit callback, so the clock references
> are left behind.
> 
> Add a policy exit callback to release the three clock references in
> reverse order when the core tears down the initialized policy.
> 
> Fixes: 83efc7432f88 ("ARM: S5PV210: Add support CPUFREQ")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>


> ---
> This standalone patch keeps the policy clock cleanup discussed in the
> earlier S5PV210/SPEAr series:
> https://lore.kernel.org/r/20261130082751.2183908-1-202300460064@mail.sdu.edu.cn
> 
> A coding assistant helped extract the clock cleanup from the earlier
> patch and draft the commit message.
> 
> Cross-compiled the S5PV210 cpufreq object with s5pv210_defconfig,
> Clang 21.1.8 and W=1.
> 
>   drivers/cpufreq/s5pv210-cpufreq.c | 8 ++++++++
>   1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/cpufreq/s5pv210-cpufreq.c b/drivers/cpufreq/s5pv210-cpufreq.c
> index 29b1c5d..9d00c36 100644
> --- a/drivers/cpufreq/s5pv210-cpufreq.c
> +++ b/drivers/cpufreq/s5pv210-cpufreq.c
> @@ -553,6 +553,13 @@ out_dmc0:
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
> 
> base-commit: ad6e0770a9243e916ade0207931108e5a2d7f487


-- 
Thx and BRs,
Zhongqiu Han

