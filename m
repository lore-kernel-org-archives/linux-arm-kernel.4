Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F031606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 07:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kU8FGWJq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h2SGvWdL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vfp4CUcz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3qS5kTKwoHziAu20WKSz6S75KbOtlrG0UuzdBUh2KIM=; b=kU8FGWJq+VTBtj
	bVxgNtib62HWz2lU3vUgTJ+3GTbK2ADSN85YazqskPyq/kSLbJQFncYcWMsaTNa4OItF4i6KK2cqh
	Ws8etPLx9FP81YiC/v1loBu0bBESlGhT9KXnWkXqBRiF4vFVci4m4GoLCJHYwE9KRcAEAuDiJqw1H
	0DaJzFUqCEIKuDb3hDToYk3YLrkxu2nz6Rkq79WN8jHUrP3gX/17a+weqMoemugdQpkVPnXXS+Z4S
	SR4ueqVH5DkLfig8jyFJjvxUS1PtM6WkCTnqT9sPXQrOzHs+l+NwAWhyoqzjBv2dCt4Kn/MBDEBpm
	zWFfoj6UawaquHMT9dpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapHx-00000008NAE-0twI;
	Tue, 08 Dec 2026 07:07:01 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapHr-00000008N9b-38ld
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 07:07:00 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B85rPHM4098326
	for <linux-arm-kernel@lists.infradead.org>; Tue, 8 Dec 2026 07:06:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3qS5kTKwoHziAu20WKSz6S75KbOtlrG0UuzdBUh2KIM=; b=h2SGvWdLc2IgUzxQ
	Ziyv1yAf/RxUZjzxnWBch+cdIsUSmjl0hcZZB9RO2qSdwZBQsqSdRYV0erKen8I8
	hS+ao+Pt1ApPsZeej5DG7MiRuIp2NNLui8fWN73tMd40IM0MrTZXdVoUk5uzcT7k
	3PTtqa3D4/QoHtYV5nwA+vNrAXX6pxWIgGrva+6Vpien/eZaH+3jHfJCBcMoJpga
	orbsS8yuGcRctghcbHL+/Cq5SC41PyN5V8u0xSR6FTxxxbJUUi6+0ERBH9ZHHcg8
	cLR4j+Y8BvUiHbRnT7KOQfXTk2GfVCyVU5sl9b80wIbSXagl4kKfAaIvY9NsHsym
	3V4tRw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fhrvf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 07:06:55 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f022026e60so7418585ad.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 23:06:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796713614; x=1797318414; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3qS5kTKwoHziAu20WKSz6S75KbOtlrG0UuzdBUh2KIM=;
        b=Vfp4CUczmQavn/+E8rTwaofCMPgLgQw3CkHcdrePBUcXXCWJHmm4y20MuhmLVD5E0i
         yQ6ybguyXuH7yndDssFN25IpIeeWDdd0DKd6lJ+IbQoBKNd7pqMNyTgTlxWLsOhs7//Q
         8PAhaVj2Ea9O2731L+bDU7PKAaq2EZbRvRqe4IZudUVv69QpI2yaygGVEAyJXHzZyni9
         dJI3a1uORBknqaQSGvNvN1OaHIzhoh+z/j0GZMLdOTfbtejLXlLO+GE/jKoHOTovsNZW
         +8ubRUZ0bYV6PWDy6bJzcJNmq4WA6C55Qp4tnIVAb9QoPDTQMr9Q24E7ELNQ4OWevbuJ
         htfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713614; x=1797318414;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3qS5kTKwoHziAu20WKSz6S75KbOtlrG0UuzdBUh2KIM=;
        b=B1a/elBAiLLj6Ft/Xz1/Q1eaVFdF9oqB6u1YUu2TMCL4ZmlzJFc0K38NryktSFzNhP
         DTZm71BVji7Sf45o+6h98h5SgP3ObSDIsWFDPRD8kspo+YS4gT8YFEwUt/idFJBWRxp1
         dfwOUcXtPLdERwKKRuTJiIX4Uc2eOElmgdcZbUnr3orA7/LxLm3LOM1hGzlzG0D8+osM
         sDxVk8irF+5HrOGtkggQktpfONctY/B9jqf7qw12D0/Rc2Yo/EjpRnFh2eDynepyPhxL
         Ldf8g9dqis/1/lENkFmBxPRiK6X6ssBvbKADBzyazQvRKhdMIEjzM6ZVFiJvUjehl6dH
         9dTQ==
X-Gm-Message-State: AB4q+uGQ5atKkxJBW/+ustkBayMmy5VjAQO+42aBw9EiF0rlbImqTvWN
	Orq00e76fL9QAfRdwHJW9GKxQj+NwwpfMNwS5WRf9wP2yS4RRXDAD8QbudDPOPxBJRa1qytfwbc
	IXYzGnz2MYiRUVRMgHGl11ITtb7BwXKBcQy81BBPEtf10KzhCcXluE8N+d3zBduaEMx89AaXn+e
	oSiw==
X-Gm-Gg: AZFdTZec7cbcnm6oF0HF9LtddYLZCsmct+QaQmwiM8fXg0LEkVNMzeTu8tn3spUt8jO
	KWiqI/5kAFa1VBcCR/kIHgCEGH5Anp1QthDDPB5bOIOruRmE3SqEhMlyGEtbNhICsYpU/hEzu8e
	HcGwO0VqMgKZCdxjtuAluEnJBqlR40Lff0cX7+gN/wa3Phv2zTLZLPgENihMQXarvzottZdaWnc
	WYQtEKygsWYIniGcA4IMvp9KFZjr4PB5VeaNcqF7PgciYmuRUTyGWFNJc0jJDo+519rfe5HU32m
	sE08E9acj+JzrHqKp88mBPR5u1eefg5k+/QqIXpq8saZUN9mTW4FyxhH1HCEPPGMyTCPe9G95Lm
	XpEW0fweqKNqP82QkT7QaNpg4in8DFG3gl5ZOyNv/0WuHac99esZ5nBnDS2jo2b3dL/3cG8loln
	uIZmBf75yVbIFQoM1yOh+ssoU/pKnOpIzCCczn975lncIlaTvDbae9uA4Lcw==
X-Received: by 2002:a17:902:db0e:b0:2e9:95b9:4bcb with SMTP id d9443c01a7336-2f3fe162cc5mr13710675ad.14.1796713614460;
        Mon, 07 Dec 2026 23:06:54 -0800 (PST)
X-Received: by 2002:a17:902:db0e:b0:2e9:95b9:4bcb with SMTP id d9443c01a7336-2f3fe162cc5mr13710455ad.14.1796713613902;
        Mon, 07 Dec 2026 23:06:53 -0800 (PST)
Received: from [10.149.105.41] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da99sm62170015ad.11.2026.12.07.23.06.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:06:53 -0800 (PST)
Message-ID: <060a4cb4-c766-4f79-80de-01135185f80d@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 12:36:48 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] perf/arm_brbe: fix shift-out-of-bounds in
 brbinf_get_cycles()
To: will@kernel.org, mark.rutland@arm.com, anshuman.khandual@arm.com,
        robh@kernel.org
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
        linux-kernel@vger.kernel.org, ganapatrao.kulkarni@oss.qualcomm.com,
        trilok.soni@oss.qualcomm.com, ashok.raj@oss.qualcomm.com,
        jonathan.cameron@oss.qualcomm.com, stable@vger.kernel.org
References: <20261129200217.3193798-1-sawan.n@oss.qualcomm.com>
Content-Language: en-US
From: Sawan H N <sawan.n@oss.qualcomm.com>
In-Reply-To: <20261129200217.3193798-1-sawan.n@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: XBDU7paTU-W34H1H8DeMgFiakZmHKOPL
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17ac8f cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=v8M19bUfHcMb3K1ErM4A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX1OOZFZPi9gkt
 BmdfjLCywSEkNG5Bus4N6d96o1sygN2/7SrBMoWO09a6Jkd6WzV6Q8WvP01qrfVm0fFyX3G1K5d
 3adRgFq6aZpbn6+SwOfCaOcpAYw98/Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX5BvF23wWi6mM
 jQV0NGaMLLwwVSARYh0LV+fvc/Da0+t5XAxfStpMpHFVZ7U4jOSzBLMu+Fjij0epQRrEfSGN/5U
 10QUgSV3wcFrWlEXNT4cS8O28pdcD1yRhVuZdzJezORKHdE29Slnk5t4KroXLMwqcdLv38rwUET
 cOVxvztJGqukPX8MLecMSkT47zhXaUJW6+IPjLyk78Coqt9PaQb3M4uRz9oPdohACIT4HPRGvKp
 J+hI3mmwMSTVu+t45lxaB0SgGjnYmiPGwqgCTvUbMaNKAkuC36Cej6VKFE31nHImIc5YV+GqgTw
 uQ0bgvGpPbWsUOwlSXCvdu/nhSiPCxm2VzS+fHt14WpbHKk+mRtKKe3wszqc/4rjVh6qMBRVZDc
 fDlt/mXtihN0uTO8X++x1CM4U8pbfR6wd2QaPmEFjrCFE5ZwhSSAgP5e2K2qZaJbmBukiY593xk
 RqPPdgmUIbVaBUVrZKQ==
X-Proofpoint-ORIG-GUID: XBDU7paTU-W34H1H8DeMgFiakZmHKOPL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080025
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_230659_042418_5B31D1DC 
X-CRM114-Status: GOOD (  22.82  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Will , Mark

On 30-11-2026 01:32, Sawan H N wrote:
> brbinf_get_cycles() computes (mant | 0x100) << (exp - 1) in a u32, but
> CC_EXP is a 6-bit field, so the shift can reach 62. Shifting by 32 or
> more is undefined: UBSAN reports it during "perf record -j any", and
> in practice the shift count wraps, so exp == 33 yields a tiny cycle
> count instead of a saturated one.
>
>      UBSAN: shift-out-of-bounds in drivers/perf/arm_brbe.c:200:26
>      shift exponent 62 is too large for 32-bit type 'unsigned int'
>
> Since (mant | 0x100) is 9 bits, the result exceeds U16_MAX once
> exp >= 9. Return U16_MAX for that case before shifting, which bounds
> the shift to 7 on the remaining path. The min() clamp is then
> redundant and is dropped. Decoding for exp < 9 is unchanged.
>
> Fixes: 58074a0fce66 ("perf: arm_pmuv3: Add support for the Branch Record Buffer Extension (BRBE)")
> Cc: stable@vger.kernel.org # 6.17+
> Signed-off-by: Sawan H N <sawan.n@oss.qualcomm.com>
> Reviewed-by: Ashok Raj <ashok.raj@oss.qualcomm.com>
> ---
>   drivers/perf/arm_brbe.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/perf/arm_brbe.c b/drivers/perf/arm_brbe.c
> index 073d14584741..ee096d8eb2e5 100644
> --- a/drivers/perf/arm_brbe.c
> +++ b/drivers/perf/arm_brbe.c
> @@ -187,9 +187,13 @@ static u16 brbinf_get_cycles(u64 brbinf)
>   	if (!exp)
>   		return mant;
>   
> +	/* (mant | 0x100) << (exp - 1) exceeds U16_MAX from exp == 9 */
> +	if (exp >= 9)
> +		return U16_MAX;
> +
>   	cycles = (mant | 0x100) << (exp - 1);
>   
> -	return min(cycles, U16_MAX);
> +	return cycles;
>   }
>   
>   static int brbinf_get_type(u64 brbinf)

Any comments on this patch ?

This patch is reviewed by sashiko [1]

[1] [PATCH] perf/arm_brbe: fix shift-out-of-bounds in 
brbinf_get_cycles() - Sawan H N 
<https://lore.kernel.org/linux-perf-users/20261129200217.3193798-1-sawan.n@oss.qualcomm.com/>

Thanks,

Sawan H N


