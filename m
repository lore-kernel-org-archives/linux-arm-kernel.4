Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14FB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 04:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o+vdJtUe;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLIMqnTd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a/atftZC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NKSag86BKBIn5el5MMYzDVhRhQ8kYzfWqWUtN3GI2G0=; b=o+vdJtUeibGOjQ
	e/1nvBLi3ttPe4QyAjgw0masj2ibbFZHmCdy6VaVBDtbjnknOGA68LpkdQx+LbxmvT6bUqGCk8uxu
	3fcfvAVWZT6AYBKaP6mvHtdyXtsRNkAnCZ19hoGqH1cC+WkQy5QwqarQBxkhxqoLhihNkvipq3fju
	mA5731bGefzHrD+7p7BTIYZo1ys/2s68bVweB/IjDaiT2GftrkGYXjudmmYTMNKG1mg3ohhR/VV+V
	JihspkXneuMcjfwFDKA2dfuryif+wjrJ+2Ph1v0409cJ6zBLEafn1hHCTtBiodtDiOdvEVzw1C0E3
	9Cvfqagt7GxIYvMGCHew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbVZS-0000000Dqdq-2aFW;
	Thu, 10 Dec 2026 04:15:54 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbVZQ-0000000DqdS-2lXR
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 04:15:53 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9M0f9S236111
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:15:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NKSag86BKBIn5el5MMYzDVhRhQ8kYzfWqWUtN3GI2G0=; b=YLIMqnTdQL6P6Xhg
	Ik4qmXAh/+1O68EleSpwhLFl3jkQ5T7ExXK5uQxuVcREFbA1e2HgHFJhtcQ1A28/
	BDXDdMFGp/x6Y20NPn0d3iDsVlnqgVvufb27SOE8b+1HFUquMJ0Fb/sDN+tPpaIB
	JFy57YHa7X7+xp0X2YYj5yYNoMdAy2FZTkVQxfdckK5h2LZvX39Zujgm9JFzuxcQ
	bLA/XP3bq5x/mAH+giR2lQMxWB/8oHV89qKmvPpYKAtdcDJdhVFFX60MbcGgiiHU
	0ZIqAp/HPKFCLFiyRlQ8bCTDXw6ii2gEgmE6BWgCQCd6swx94qCfC56EpzdMx+on
	uWvxiA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqjxxx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:15:51 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so235843a91.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 20:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796876150; x=1797480950; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NKSag86BKBIn5el5MMYzDVhRhQ8kYzfWqWUtN3GI2G0=;
        b=a/atftZCY4y7qwhDXV6IGF+ZxMQnytXTc3N6+vGhBZCCjKNR7VKHZTzuBk5sFoEtVB
         ss4MfY4bnrdGxS57aroy7dMjPJFkS2eyfCypeJD1gx45iewFOO70Y4Fvd8vYtDSkeJaU
         cszRThNAEHzqDgGzdmI2ag+OsE7OWdVf+4zLvlBBFwMgs4wwnAJ8YT/EW0pbNmfYAKsV
         3jC5soU2gFRD19ycGnVeW27QI9rLYoouvqWpnLDw05qoeO3UXwkVQQHzdMe4twagG9G8
         qNzPJZCo7gZhg27lcbkv7lnCx3+oanOxk5pQj1dLWkXFlnwQeYpPeiy9fQoi28BCO9Hm
         onDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796876150; x=1797480950;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NKSag86BKBIn5el5MMYzDVhRhQ8kYzfWqWUtN3GI2G0=;
        b=YAA/35KhEgMUUmCoVQCJL5o+csB2w6Ov1rlHzZDp0LnEBclghQ1y+ZObwAUon2M+9W
         Np78KTgxAy5zZ0VcZ/xPd5RCU16rHTE2vYgoD5waV/R+SK4ruuKL1zQSTJKNLxIRhE2l
         rMFwEyTWR13xWsjh/d4ZYtjmo8ondvnZEqMl4JKRmPTFLXcZbQ6vPUH+LmI33w4ipVb1
         QQ8b/nhj0rFprOlKDP9/HAehGIxlXfmCrDAyfDy4ODpJJKbuDBE2VLL0gLglNnZw4DGv
         I4i640rrX0K4E8gT5LMeQMrYK/h46AGoGaJPW67+txCTICICLMdpPWDhlqIAtU/cDBaL
         h4uA==
X-Forwarded-Encrypted: i=1; AL+hErFQjpZT30Czx+yABbleJUSu9eVEqL9zBsAjLlpTAULvqKp0/HaEklbmaRb0IoSQepr9GY1A+CK3wdvtE7V0z8ad@lists.infradead.org
X-Gm-Message-State: AB4q+uHs4YGEoLmChdTXMPA0EEk68k3FEyy18prx44aTLkpoxshaT7ty
	b16xUwe4AFDKjc1xp8K8JvMCJFPIwC0U36wmVVjxSb65Gj6rCJdxceMVvLuxXgZz3zMOfWmzIF8
	Sn0AChJ8RQZqc/g5Sz0z7oHXqLL82Spj8679/3bfyRoy8GrZzX9Kv8D7XZc7Gb6V7YYYCG+yqhS
	IsMg==
X-Gm-Gg: AZFdTZc2WHgNrFvR9I0g4GzFzqDkGD1Z0o59j7GtaHVFCPwyBN+qb/gXLUn7t0sgezM
	qr4BxRuxCyJH8EeRt1supMzQZkKIjbkf6IkKfamqE+Jrs4j9He2ImX+/eRxQubWPSBYevkw/vTE
	kb60dxtrSIOLr0EBzLHV02Ds90Cwm1EVv0AGmfQFv54tIiiRUjdlTphzD+810rVQY66s3eDSH0x
	HkS2yYlWd3zze92itMC0xejd9Sc7p7VdYyZ/8LmTr2xHI8sGrkbpTZNAYq2PsJrs6kdESsb6ioS
	6rzL4uZf68h/whXo38nWTx9TbqGT1I8hoLk0KuH8bCVP2/0z4HEikqPMScStpUKDIikWbv0CRA5
	6MqDqgNTpDE42znJRd7kRqcgiTdhU+E/956LYfUmqkSuLiBBMLAj3Ro5PetFeeF7WzauWsO/Z4d
	WE4HptwQJxoy4Y6QXGOzBJzGNaqiS/4pRc4QTtjsy+DLzXYfEZx5A94aOLh+c=
X-Received: by 2002:a17:90a:d10:b0:3b5:c67f:1aaf with SMTP id 98e67ed59e1d1-3b877307c5amr2739344a91.13.1796876150439;
        Wed, 09 Dec 2026 20:15:50 -0800 (PST)
X-Received: by 2002:a17:90a:d10:b0:3b5:c67f:1aaf with SMTP id 98e67ed59e1d1-3b877307c5amr2739322a91.13.1796876149946;
        Wed, 09 Dec 2026 20:15:49 -0800 (PST)
Received: from [10.149.35.245] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a0543f16sm1288014a91.9.2026.12.09.20.15.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 20:15:49 -0800 (PST)
Message-ID: <49ec4719-4f6a-46b2-b773-76a6cfa5a5a4@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 09:45:44 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] perf/arm_brbe: fix shift-out-of-bounds in
 brbinf_get_cycles()
To: Leo Yan <leo.yan@arm.com>
Cc: will@kernel.org, mark.rutland@arm.com, anshuman.khandual@arm.com,
        robh@kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
        ganapatrao.kulkarni@oss.qualcomm.com, trilok.soni@oss.qualcomm.com,
        ashok.raj@oss.qualcomm.com, jonathan.cameron@oss.qualcomm.com,
        stable@vger.kernel.org
References: <20261129200217.3193798-1-sawan.n@oss.qualcomm.com>
 <20261209100326.GA8500@e132581.arm.com>
Content-Language: en-US
From: Sawan H N <sawan.n@oss.qualcomm.com>
In-Reply-To: <20261209100326.GA8500@e132581.arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b1a2777 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=7CQSdrXTAAAA:8 a=Q8kNWXnoHPTqEvdzy20A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: 6zVsy58TKWn-djLTarY91X09Hj4MOgGr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxNiBTYWx0ZWRfX/vgKHRvGdqvy
 +ooGRiKggRXzwLlTWRE2uMjRU9jaDGA0Iud+p3rjhSBkKdRi+6TLAS1d+parwSCxXqptsIF0keq
 8yxlp/TDa5s8xo1C0PDeJ4fFANo9ez4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxNiBTYWx0ZWRfX9Ow9kgko9y3M
 SKm+DE5jv5cNHze7u0w2DmxZxKYsKzRhFQASJy8ixTUqTEmq0eVbR+D32npl60oYzx460yLMaof
 rVwVGgXrFJgKCWdbf2xifukqu7NHmcQMr/DPeSaVyyoUEjRqPrd3aSqKnM9cxB3DA2ygDy4zY1s
 b96HHhxG4JFJysaIHOmHNE7amGtgsXwH5MOFSDhGxvRlus9GgJaPlyIdLQ8t8JlcwzXFdDzF2oy
 kLgjmoszmFigmg09a9lnw5mzfOXXd7yUqx+jFrlyBfrg9d2Ni8Ni7qOOqye3kV2coXZtadIhBCI
 QD7wXOqO0ZWehb7cXJovpyDfeNQXV74CWD5N969+BnxvzDO+ECCkXzGpIKFstVwMD2NxwHANG33
 c7y7AWZMeDjNl9IVpjaMVD6DN5YlOQ3YEQVWY+qZqByHM3VS2sdF+0wVYK0njKsFaJhB5Lg9l6Y
 oLaqg74KeSqTDJRTjLA==
X-Proofpoint-ORIG-GUID: 6zVsy58TKWn-djLTarY91X09Hj4MOgGr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100016
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_201552_706209_17F5D695 
X-CRM114-Status: GOOD (  13.70  )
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


On 09-12-2026 15:33, Leo Yan wrote:
> On Mon, Nov 30, 2026 at 01:32:17AM +0530, Sawan H N wrote:
>
>> @@ -187,9 +187,13 @@ static u16 brbinf_get_cycles(u64 brbinf)
>>   	if (!exp)
>>   		return mant;
>>   
>> +	/* (mant | 0x100) << (exp - 1) exceeds U16_MAX from exp == 9 */
>> +	if (exp >= 9)
>> +		return U16_MAX;
>> +
> I'd use exp > 8 here because 8 is the largest exponent for which
> the decoded count fits in u16.
>
>      /*
>       * Bit layout: [ 1 : M (8 bits) : (exp - 1) zero bits ].
>       * It takes exp + 8 bits, so exp > 8 exceeds U16_MAX.
>       */
>      if (exp > 8)
>          return U16_MAX;
>
> Otherwise, LGTM:
>
> Reviewed-by: Leo Yan <leo.yan@arm.com>
  It seems more appropriate to use exp > 8 here. I'll make the changes 
accordingly.

Thanks for the review.

Regards,
Sawan H N

