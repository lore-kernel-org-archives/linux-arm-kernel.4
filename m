Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E0EE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i7Rr+IiM;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IXpt7t7p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LjYCAbe7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KSaOfve6jobmeslG8jW1am61LQDiFgM1TsE4twBdIGs=; b=i7Rr+IiMj3LDhy
	/u1df3+YaL6wi0e9FD7m46ySlQx0MAq752hMOqk6wz5cSh1XNc5t/kaB7hia+TE8Vv+e98/AIs9sp
	IdqF4uTqJInD+LWY1FL9FhdNAbt8v7RFAHXaO711K8sRv0Olsll1s9tU51K2w8aJkpzKFurvX+U1z
	XQe8D2Npx15o6sdrMoE+K5k/mrvCKv8Fx26QHQ7PzrIb9u6jRfu1y+dto+XipMYLFetcprzgMb3Z1
	AFz+XpqtQUmCU8QP1q0eQ2ftmndJStfWBPTQEXj+Dgpcy1xlHG4XC4W/lX8vJNngynZksQfE3DUBN
	gNqBkMh4JZCFNEt7Njjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZYc-0000000E90J-1iDr;
	Thu, 10 Dec 2026 08:31:18 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZYZ-0000000E8zT-122T
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 08:31:16 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6W4Zh3135467
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 08:31:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KSaOfve6jobmeslG8jW1am61LQDiFgM1TsE4twBdIGs=; b=IXpt7t7pGWAkphCC
	yPOKk0KsX31rVmmLH6Y1rdH7meFT+mqN4s00GNerSHjRiyaQkeECF9pVr4YSfOKk
	ENCYdNpkOrB0QEVD3MyeaQ/JYjeQkE5+Yd+WjOvfXCX7B/DdW6eFvWZw3bc0n2rx
	EpRvQlWHfyceOKkpQMowb38GWGaeZtzSa8Y3MAe7NupUJIA9CFCdEWpI1CocNRrs
	4S6CSdAnoEF6gWy3nuNXRWtEpd629C9Dv+CeHyzwei3OliatX06bdCCNk4r/8qNH
	Zlood9GhghmGe6bV9OWXj+uz0i7hnzXeZXywLKA8Zy94bYkf8YxsCEtpZm58QaM1
	8+olcA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb5237n9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 08:31:13 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e3cce972adso616429b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 00:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796891473; x=1797496273; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KSaOfve6jobmeslG8jW1am61LQDiFgM1TsE4twBdIGs=;
        b=LjYCAbe7VVgakd9ZxmTe1V1pgx7ZR3d9t3ya1DhR6A9hGxtfNL3tbk3ThPQ//wW7Me
         wmvgp6Avxgt9yjnElYPPaWaeRA5z2nZhkh+/9IHkCSB1TQzVqBfaBUNZdhOnptHUd6rT
         oDCEs9MoAv5dIeARp3zM6lDCpGg5ejbZCGonK4oJqu8lOl5i1G9T3SiYM78kA2stOubN
         GJXpGQgZUmiN0p8KAjVE0bhsS4RC97JYr2IWQr3jSs+nFf1SUD5KxYgDjqllWS2ZoyFE
         VMF3wSXDUK5RB4+ocXohMVcg99ozRcXFubrmiZj4NYlQJtfrsanJJX6Hv4damd2RicQI
         7xuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891473; x=1797496273;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSaOfve6jobmeslG8jW1am61LQDiFgM1TsE4twBdIGs=;
        b=WO4QKQaZ7/Ebx/Utr+Fa7SKRh7GXPQpN4/VEmVNTqtGmM26mLJJ7CuppsUEdKAhfaA
         tuU+KGlML7R1jxrMUM2vVydK2T+8NN9LLjdianmh8sa7s510842M6lY9sQ5x5OuLS9Tj
         wvFyfy6aQYFnVljDCHM1KEcnG7wn/9Kw+qMRmkXquNSVoKHiZf40eknhSGoW6tfqsfr/
         wmrMM7kwAaiYEjV0qPkJ9jHY89kP93euCZ7D3UxFGvVpz6DmProzdjh4OQ0N/nhtzR3K
         9gzPo1jnWZ+qBKbl8zjzcijwAGVk89oKLcGa2L0q5jLGs2IWxmKtJJxrU6QTnQFb49/J
         6YEw==
X-Forwarded-Encrypted: i=1; AL+hErG/gDdB4BWa6v8WMgo3qNZO1wyX+RsxCx0xQoJvmGXDhpoAj+kzMu88o5e+4gyEGViSEO+7qjvA61m/xBf2k4FH@lists.infradead.org
X-Gm-Message-State: AB4q+uGiwudtjLgBR9BygnnANm3/ngjbSdXRwGY3RvqziS/PPWFnZemm
	eU8JjgmeEW7wZSI3pCSymFVsWJFUSQ/g6eApUiEtx8wdfoQ1hG6Sm6vNu0ABB+OyfViN6Nt+j43
	QbV91fX83TvfLxklA2cxCBcJALG/A60s5kDE391hPRur+Jzxz46TNBQfCStgArSAvyxY+B0dgBJ
	D20Q==
X-Gm-Gg: AZFdTZeKX4yfRz3c+iZZBsX7CQBYxGlcjy3pRWKcRG5PZ9xc3lCDQdA4Uvf3R4Fg6W1
	b4krpqRShBjgZmHmIARtjJx+Df9065Hx8AGUlL01yWuawp0OfijnL8Lz2NmwpeZTroLSCT0Eptn
	9PZNHa/8sYBHKFsr2TQusun4MVv1vkERvOW3wlINhk5CouSmzzh3TmFSQ6LYqX48GJUvXU1YPTK
	hwtVM4dL3ghDYOPWBeLNmQFt+19Pd7a7i9Fa3P1CCTXPSpODkyfVbsc/Qnio/T3TPLHVyNrHDsh
	OFvAOavDQesJyA3zK3J/vngrmI7jbmD/a6C1Mt6U2MysGRrOkazQylDX06SzyhSX9j2f7TVq8NL
	BJhvKy5P5LQtrBfOw7Yypxdn7rpUNtf7A6oHsn4YkV8YD68iiRH+KQx1J0roDbITUs4Wj2kB1wF
	qLsxY=
X-Received: by 2002:a05:6a00:4b52:b0:8e3:f90a:7b8b with SMTP id d2e1a72fcca58-8e4fb9a4885mr5326763b3a.23.1796891472992;
        Thu, 10 Dec 2026 00:31:12 -0800 (PST)
X-Received: by 2002:a05:6a00:4b52:b0:8e3:f90a:7b8b with SMTP id d2e1a72fcca58-8e4fb9a4885mr5326737b3a.23.1796891472394;
        Thu, 10 Dec 2026 00:31:12 -0800 (PST)
Received: from [10.239.133.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcf01sm3387242b3a.2.2026.12.10.00.31.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:31:12 -0800 (PST)
Message-ID: <89735979-d331-4462-96cd-416acc272553@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:31:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 7/8] qcom-tgu: Add timer/counter functionality for TGU
To: Suzuki K Poulose <suzuki.poulose@arm.com>, andersson@kernel.org,
        alexander.shishkin@linux.intel.com, mike.leach@linaro.org,
        konrad.dybcio@oss.qualcomm.com, james.clark@arm.com,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
        devicetree@vger.kernel.org, gregkh@linuxfoundation.org,
        songchai@qti.qualcomm.com, Jie Gan <jie.gan@oss.qualcomm.com>
References: <20261117073305.3854951-1-songwei.chai@oss.qualcomm.com>
 <20261117073305.3854951-8-songwei.chai@oss.qualcomm.com>
 <f809b55b-52e4-4a45-baaf-92213bf8596e@arm.com>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <f809b55b-52e4-4a45-baaf-92213bf8596e@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: BDYm8cLfw50q1f-pIhRLRQhsluGTtxqE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX224WF3ZDYLhN
 X2rJQc1Xe82LbC8f/IQRFk6Evz0unfqj3wKy1mLqHJdunDBVLJyUdO/czfA68Y0AZrDXjZ7D0br
 OIvlUUaOve2c+QqA0uW3pl00t0tXfsqVqBAdlpkaN1LOQzaeqG4BG0//+wmE53iOON8eC8D/EpA
 4t0Y80QVwtYcNtuMNRFGC34T9t4lrtI+yl0hELVdVzpGF/+KG0QVxky8V1Z+V6QtIx3vkVXTp/h
 yi8wDHltZqAlVtSXifRnGoirdrgaQp+b1D6F/O3hu7bBmyTXhCS2xJuBe/bGmenKa5hn9QhxAMe
 /t8xOrHStSDuBrwJi/wucvBds4+5R5SJs95w6eOu1tZppcv3lnqmmikF26qjSQ3V/OWXoAIQ80r
 jxmxjwttOWEQY/xeod9rhJ1Th7+/csUWRowU6LZFxWau+mPEPcqvjNAR5cgHmP7rQXob1ZhWIXr
 07mLntejOnsPUphZB7g==
X-Proofpoint-ORIG-GUID: BDYm8cLfw50q1f-pIhRLRQhsluGTtxqE
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a6351 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=ylUFzksg2o6YWs4SsDIA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX63rr1N/EVcDp
 5a7iK3hqyj8+dHf9IK4x/CQq/jFSH3RwezvyLKesqN6MbyW1ndldAkfXhmeTHqXF+gyava/1/my
 89+K/oeyH74iG/toML/X5bSB47g6xr4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_003115_769888_60852D4B 
X-CRM114-Status: GOOD (  26.46  )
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


On 12/9/2026 6:20 PM, Suzuki K Poulose wrote:
> On 17/11/2026 07:33, Songwei Chai wrote:
>> Add counter and timer node for each step which could be
>> programed if they are to be utilized in trigger event/sequence.
>>
>> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
>> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
>> ---
>>   .../ABI/testing/sysfs-bus-amba-devices-tgu    |  14 ++
>>   drivers/hwtracing/qcom/tgu.c                  | 120 +++++++++++++++++-
>>   drivers/hwtracing/qcom/tgu.h                  |  39 ++++++
>>   3 files changed, 172 insertions(+), 1 deletion(-)
>>
>> diff --git a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu 
>> b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> index c30b58166a0f..71187071cbc8 100644
>> --- a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> +++ b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> @@ -37,3 +37,17 @@ Description:
>>           (RW) Set/Get the default next action for a specific step of 
>> the
>>           TGU. This is the last register of the condition select region
>>           and is applied when none of the numbered select registers 
>> match.
>> +
>> +What: /sys/bus/amba/devices/<tgu-name>/step[0:7]_timer/reg[0:1]
>> +Date:        November 2026
>> +KernelVersion:    7.5
>> +Contact:    Jinlong Mao <jinlong.mao@oss.qualcomm.com>, Songwei Chai 
>> <songwei.chai@oss.qualcomm.com>
>> +Description:
>> +        (RW) Set/Get the timer value with specific step for TGU.
>> +
>> +What: /sys/bus/amba/devices/<tgu-name>/step[0:7]_counter/reg[0:1]
>> +Date:        November 2026
>> +KernelVersion:    7.5
>> +Contact:    Jinlong Mao <jinlong.mao@oss.qualcomm.com>, Songwei Chai 
>> <songwei.chai@oss.qualcomm.com>
>> +Description:
>> +        (RW) Set/Get the counter value with specific step for TGU.
>> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
>> index dc4e60380565..5045c0f344d0 100644
>> --- a/drivers/hwtracing/qcom/tgu.c
>> +++ b/drivers/hwtracing/qcom/tgu.c
>> @@ -63,6 +63,10 @@ static int calculate_array_location(struct 
>> tgu_drvdata *drvdata,
>>               reg_index = drvdata->num_condition_select - 1;
>>           return step_index * (drvdata->num_condition_select) +
>>               reg_index;
>> +    case TGU_COUNTER:
>> +        return step_index * (drvdata->num_counter) + reg_index;
>> +    case TGU_TIMER:
>> +        return step_index * (drvdata->num_timer) + reg_index;
>>       default:
>>           break;
>>       }
>> @@ -105,6 +109,12 @@ static ssize_t tgu_dataset_show(struct device *dev,
>>       case TGU_CONDITION_SELECT:
>>           return sysfs_emit(buf, "0x%x\n",
>>                   drvdata->condition_select[index]);
>> +    case TGU_TIMER:
>> +        return sysfs_emit(buf, "0x%x\n",
>> +                drvdata->timer[index]);
>> +    case TGU_COUNTER:
>> +        return sysfs_emit(buf, "0x%x\n",
>> +                drvdata->counter[index]);
>>       default:
>>           break;
>>       }
>> @@ -150,6 +160,14 @@ static ssize_t tgu_dataset_store(struct device 
>> *dev,
>>           tgu_drvdata->condition_select[index] = val;
>>           ret = size;
>>           break;
>> +    case TGU_TIMER:
>> +        tgu_drvdata->timer[index] = val;
>> +        ret = size;
>> +        break;
>> +    case TGU_COUNTER:
>> +        tgu_drvdata->counter[index] = val;
>> +        ret = size;
>> +        break;
>>       default:
>>           ret = -EINVAL;
>>           break;
>> @@ -199,6 +217,18 @@ static umode_t tgu_node_visible(struct kobject 
>> *kobject,
>>           if (tgu_attr->reg_num < drvdata->num_condition_select - 1)
>>               return attr->mode;
>>           break;
>> +    case TGU_COUNTER:
>> +        if (!drvdata->num_counter)
>> +            return SYSFS_GROUP_INVISIBLE;
>> +        if (tgu_attr->reg_num < drvdata->num_counter)
>> +            return attr->mode;
>> +        break;
>> +    case TGU_TIMER:
>> +        if (!drvdata->num_timer)
>> +            return SYSFS_GROUP_INVISIBLE;
>> +        if (tgu_attr->reg_num < drvdata->num_timer)
>> +            return attr->mode;
>> +        break;
>>       default:
>>           break;
>>       }
>> @@ -249,6 +279,30 @@ static ssize_t tgu_write_all_hw_regs(struct 
>> tgu_drvdata *drvdata)
>>                   drvdata->base + CONDITION_SELECT_OFFSET(i, j));
>>           }
>>       }
>> +
>> +    for (i = 0; i < drvdata->num_step; i++) {
>> +        for (j = 0; j < drvdata->num_timer; j++) {
>> +            index = calculate_array_location(drvdata, i, TGU_TIMER, j);
>
> minor nit: Since you are respinning, it would be good to use meaningful
> loop variables, for all loops. e.g.
>
>     for (step = 0; step < drvdata->num_step; step++)
>         for (timer = 0; ...)
>
> And similarly for the "prio" rity. It may be even fine to use:
>
> s, t, p, rather than i, j, k which is confusing when you see how they 
> are used in the functions.

Fixed, and made consistent across the previous patches.

>
>
>
>> +
>> +            if (index == -EINVAL)
>> +                goto exit;
>> +
>> +            writel(drvdata->timer[index],
>> +                drvdata->base + TIMER_OFFSET(i, j));
>> +        }
>> +    }
>> +
>> +    for (i = 0; i < drvdata->num_step; i++) {
>> +        for (j = 0; j < drvdata->num_counter; j++) {
>> +            index = calculate_array_location(drvdata, i, 
>> TGU_COUNTER, j);
>> +
>> +            if (index == -EINVAL)
>> +                goto exit;
>> +
>> +            writel(drvdata->counter[index],
>> +                drvdata->base + COUNTER_OFFSET(i, j));
>> +        }
>> +    }
>>       /* Enable TGU to program the triggers */
>>       writel(1, drvdata->base + TGU_CONTROL);
>>   exit:
>> @@ -260,7 +314,8 @@ static void tgu_set_dev_caps(struct tgu_drvdata 
>> *drvdata)
>>   {
>>       int num_sense_input, num_prio_regs, num_step;
>>       int num_condition_decode, num_condition_select;
>> -    u32 devid;
>> +    int num_timers = 0, num_counters = 0;
>> +    u32 devid, devid2;
>>         devid = readl(drvdata->base + CORESIGHT_DEVID);
>>   @@ -308,6 +363,21 @@ static void tgu_set_dev_caps(struct 
>> tgu_drvdata *drvdata)
>>           num_condition_select = TGU_MAX_CONDITION_SELECT;
>>       }
>>       drvdata->num_condition_select = num_condition_select;
>> +
>> +    devid2 = readl(drvdata->base + CORESIGHT_DEVID2);
>> +
>> +    if (TGU_DEVID2_TIMER0(devid2))
>> +        num_timers++;
>> +    if (TGU_DEVID2_TIMER1(devid2))
>> +        num_timers++;
>> +
>> +    if (TGU_DEVID2_COUNTER0(devid2))
>> +        num_counters++;
>> +    if (TGU_DEVID2_COUNTER1(devid2))
>> +        num_counters++;
>> +
>> +    drvdata->num_timer = num_timers;
>> +    drvdata->num_counter = num_counters;
>>   }
>>     static int tgu_enable(struct tgu_drvdata *drvdata)
>> @@ -487,6 +557,38 @@ static const struct attribute_group 
>> tgu_common_grp = {
>>           .name = "step" #step "_condition_select" \
>>       })
>>   +#define STEP_TIMER(step_index, reg_num) \
>> +    tgu_dataset_rw(reg##reg_num, step_index, TGU_TIMER, reg_num)
>> +
>> +#define STEP_TIMER_LIST(step_index) \
>> +    {STEP_TIMER(step_index, 0), \
>> +     STEP_TIMER(step_index, 1), \
>> +     NULL                       \
>> +    }
>> +
>> +#define TIMER_ATTRIBUTE_GROUP_INIT(step)\
>> +    (&(const struct attribute_group){\
>> +        .attrs = (struct attribute*[])STEP_TIMER_LIST(step),\
>> +        .is_visible = tgu_node_visible,\
>> +        .name = "step" #step "_timer" \
>> +    })
>> +
>> +#define STEP_COUNTER(step_index, reg_num) \
>> +    tgu_dataset_rw(reg##reg_num, step_index, TGU_COUNTER, reg_num)
>> +
>> +#define STEP_COUNTER_LIST(step_index) \
>> +    {STEP_COUNTER(step_index, 0), \
>> +     STEP_COUNTER(step_index, 1), \
>> +     NULL                         \
>> +    }
>
> Same as the previous ones.
>
> With the above addressed:
>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
>
> Suzuki

