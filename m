Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAFB3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 13:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZJbvorho;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SfLcFaUh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M1/gNcL1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GaBZXQaeu9e9hide2b2A1V0VtWYI+ek9DrEa2mZt16Q=; b=ZJbvorho8CskqC
	B1NatpUad8E+6mkSkAguQwOn4m1cz4SVvZC3uwP1VMjnTjbE8+M1Yp18dM+QEuy9zksqv/hxwkPOl
	J//v7X9siTObRWs3Nfha2syzm5f9zgSB7IMHnePZrYSO+GHOYyEGcxUbu8Bf0x8ylfxYMqO5dGiF5
	N2fz/RWkT6eZtz7vLIZ7M2eGyGijq6S+qAntMMuKapxUtJPshxJK9iPoipMkkdvhO+wpbaUuel2fh
	rw/6CpFn0T8JDXS2w73OnKmWwwGBlL5M0I0nJQ35zxrvIqnWQdgx+P7fgZQ1VHl/+gMLnGEd2rWzo
	IjERqMxD6sZL1dDzCWNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjvt-0000000517g-4BvM;
	Sun, 13 Dec 2026 13:48:10 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjvr-0000000516y-09yP
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 13:48:08 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaOl33100636
	for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 13:48:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GaBZXQaeu9e9hide2b2A1V0VtWYI+ek9DrEa2mZt16Q=; b=SfLcFaUhOqFmkwhI
	Od8JL33IMP5UAnO6rXxKaGhEIj6fY0mBmS/du/0L8jE+s9+aF1Jmx9U3p1YfShNY
	eMW2lxgwvyB41xobenXYAymX8NMMrPoi0FicaUjIVArMSjZniEkehjPTp3AAW71k
	BOSu7WnL0FavsnXC1b2CAnDjxwzL1lpAEs+4ht0WTmYIi+F7b1CMkVtyOUh8qD52
	JtS25SOZSIQJUedEjlLyQUIN8x68hioieO3ABR/7HolfDViPzcCX2u+5GDhx6QBT
	oo5cWcfjkZg+3Vk3GMtfbzI080uOVbw9S1AcW9JapsvPFJYja/XPv4bwAdvjAqn1
	T6oFIA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjntsc5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 13:48:05 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so1327573a91.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 05:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797169685; x=1797774485; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GaBZXQaeu9e9hide2b2A1V0VtWYI+ek9DrEa2mZt16Q=;
        b=M1/gNcL1lklrjDPWj5Q1gZR27AiVOyH0VY9rsH/q+Buena3xcQeaxcI707cun0abFn
         GTch2O5zKEwATcrLjoHx2CvWP0ADxJ7kk6rqokj+qTuBjwpLxI/xpHGcf9Mey6xutByt
         ObEj7O4UN78pvUYs/4IPfNfBTREyQG+wZR4ekcqQpuN1g7N79DCX2oZ5Tu9O4/tui5N0
         hERDVmz1NKlvtm4pfFLgOBKNOymdbg7Zdhc2yhKaz17kZC/81sFCsm7qwwYk1+WCHlGm
         7ozkBfKbcvXTmuKywFUV+CsRu9wbxwlWewrADEtm398RO90qYI9jplphGvxHuN6ml0DS
         t2QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797169685; x=1797774485;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GaBZXQaeu9e9hide2b2A1V0VtWYI+ek9DrEa2mZt16Q=;
        b=q0khMdE9BdJ2KAeExlmvDDhsJ0pzTp/ET9XyZA1Tat88VKmt9qNQW1yLB2+hZk4Q+9
         tzopEDg5c7/jNTOU6QpCD3ZdvR+9am4ckznMgA1/4iDnQADXZ5c6dhuoUDKkuql/QjxO
         yJJffLxnPJuL39XHLepNLpOgYH0pcd3jcWf5SGABcALR4iaZKKD4WHlRAwk4Vy+Ggc4Z
         p3l/tcAwksANOUBPpFGJOn+qesYR5S+umRODLXXXsexDlLTWRpaY4MIhDvIuVKlp4IeF
         drrs96wMJijCyvZ7OqMzsHhp/RPvDCxDHR+uoiFEBVnZ7LKzA1hrSVtVFWd8zuie2mZF
         +SLQ==
X-Forwarded-Encrypted: i=1; AL+hErGIa6O08BR/CdUqwSBRGsiHxwBerGh3YWEHphgEjlYWxbC7aO/N4757troMkrEDVO7H5WCsjZm4K0PgjjUa5wOT@lists.infradead.org
X-Gm-Message-State: AB4q+uHiYg//lLkxLk1XSe9m/kG4sDEgezSkTep4oiIp8FzfnCdR06Dw
	1EHkDh2IeINbHWTnibaqlpgWoZT473xCFvqo32jJxvvh1oEaoabgfU6+gO+BdSlMgxFyYNJWhLX
	d1K5+jB2OlbrT3cndEGW0q6kx6LDENu2pgyDtizZ9HDgUhoyi2wZBg+sMLtIChnwQM8iSQ/fc+h
	RfDA==
X-Gm-Gg: AZFdTZfAdr6Ib0FJt6zFTCpox8Fuw6R2zVklG+USdsoLvD/eW4J4UnvOMHqzkEqZ8eK
	6U+9VYyd5ay4Lqg52dor2XSQ7/PFnSRBllXXUI7DIe1C7p/KaNgEESimC0stYWy+3sHVOWQ/ins
	btkFelM9upNpJ/n4EyZibw6D/6LHaHpEP/aa0jNN+Iusuj9/bN/ELRnfKgU2hLjD2Jrh0+bam5R
	7wz9/g46EoBXN+P4gJnDOFXbE4/3cGH1oYFMt1yY4YtBdkItUxBC1Xfhlp1SIE4vaiTi+SbjOba
	KZQuzQn6FI//W0H9jBvn5kksfbqkJoTyiGBigWHcOGEiuTlDhjSIplrNfvz79Zo1jYrgGtfRk/I
	vShekeO8FToLJC//Kc32WSgRpp6VLvD0tQ2eMqcyaJAk6Mq0fpUcmuL3ruqBV8KkwetpNrVFTm5
	pdOvyb/J1sRxj88/ojA9/L2GG7mRmBz5w=
X-Received: by 2002:a17:90b:33c5:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b8ea00fa36mr2527396a91.21.1797169684908;
        Sun, 13 Dec 2026 05:48:04 -0800 (PST)
X-Received: by 2002:a17:90b:33c5:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b8ea00fa36mr2527361a91.21.1797169684283;
        Sun, 13 Dec 2026 05:48:04 -0800 (PST)
Received: from [10.133.33.27] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf508c5dsm12169409a91.15.2026.12.13.05.48.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 05:48:03 -0800 (PST)
Message-ID: <43677024-a156-4aab-a069-0b058302f02f@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 21:47:58 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] cpufreq: apple-soc: release args.np after of_iomap()
To: Junlin Li <junlin_0118@163.com>, Sven Peter <sven@kernel.org>,
        Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261212105501.82997-1-junlin_0118@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261212105501.82997-1-junlin_0118@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1MyBTYWx0ZWRfXxylUsQEiiksq
 E4spbPe9VLKjZTEXdllBeFiVGoZavwzQ1zfQQp1MQwFq7Qwp/f34UqWXRF1WM/dXkl4QgCmr5rS
 k+/s6tQDo2i5McMbdlWFp7ooglLbwe7qkam0BvQkh0SZsHow8AJ8VyC07Rfa6UIYX5jK19Xgaeh
 qlhhd+2JTIMsbNViWBAD3aeF9PfLaZaJ3A5lSTkHibLxN8el8ZN9wVAHRH/aTpEuhpWmKlpqsck
 6llMwu02LEJkxEL5GHOo8AQHJiX3lEBisU5SSVqX0XeD2EiXRSzR3fL1aPKIEELGjTeyHCE5Anx
 hU7COMqwLC6fOvjvyz5hBpy9CKyZLIfqx3mlrXIeo2NMc0/g5Heed+Ex3U7m4MKHRAXcNQwwUZi
 DabwJIXT2ZEUS5sxg4X8bf1Asj8N/4eOsMf7HGt33076gRRXifM585JW5YTfqfVcjl6bUU07Pvc
 zfHMo4wt4MUsjhnzXyQ==
X-Proofpoint-GUID: 5rP3Y9q_ZxIuw78JIf1NAH1_4CEm8bbZ
X-Proofpoint-ORIG-GUID: 5rP3Y9q_ZxIuw78JIf1NAH1_4CEm8bbZ
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1ea215 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=exTuIojHiOOF71P7otcA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1MyBTYWx0ZWRfX+Rdcg7ygbGgU
 zagDPZ2+1sr8N7ojAbWfZomzBP9nTOlHSnGWSyxh0OxktoakRSdusRuKA8hO+cd91KUfX8d1PRX
 0Ox6QIhHXLlrdhjtdtkGJB8iNFnFdBg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_054807_086839_F19EFAC9 
X-CRM114-Status: GOOD (  19.97  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/2026 6:55 PM, Junlin Li wrote:
> apple_soc_cpufreq_find_cluster() drops its reference to args.np via
> of_node_put() right after of_match_node(), then passes the same node
> pointer to of_iomap(args.np, 0).
> 
> Keep the reference until after of_iomap() returns, releasing it on both
> the !match error path and after mapping.
> 
> LLM assistance was used for code review.
> Runtime testing was not performed due to lack of the required hardware.
> 
> Fixes: 6286bbb40576 ("cpufreq: apple-soc: Add new driver to control Apple SoC CPU P-states")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junlin Li <junlin_0118@163.com>

Looks right to me.

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

Just a note:
The node should come from the boot DT and stay in
the live tree, so the early put cannot free it and there is no
user-visible effect today.


> ---
>   drivers/cpufreq/apple-soc-cpufreq.c | 6 ++++--
>   1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/cpufreq/apple-soc-cpufreq.c b/drivers/cpufreq/apple-soc-cpufreq.c
> index 7c50ce74f..63332f8bf 100644
> --- a/drivers/cpufreq/apple-soc-cpufreq.c
> +++ b/drivers/cpufreq/apple-soc-cpufreq.c
> @@ -220,13 +220,15 @@ static int apple_soc_cpufreq_find_cluster(struct cpufreq_policy *policy,
>   		return ret;
>   
>   	match = of_match_node(apple_soc_cpufreq_of_match, args.np);
> -	of_node_put(args.np);
> -	if (!match)
> +	if (!match) {
> +		of_node_put(args.np);
>   		return -ENODEV;
> +	}
>   
>   	*info = match->data;
>   
>   	*reg_base = of_iomap(args.np, 0);
> +	of_node_put(args.np);
>   	if (!*reg_base)
>   		return -ENOMEM;
>   
> 
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa


-- 
Thx and BRs,
Zhongqiu Han

