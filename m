Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3131A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lNLbw90+;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EkjI5m6T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aRnzZoRL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2g9Z/rKULBrGuk2QHEMFRPTt3aTNtjnw3//1dKp9f3c=; b=lNLbw90+I8gfMa
	/WpqNmpCgXn2548qszDoxZ2L9O8AyYDEEOTwjgqmQ2PCyzGV2exqrmmCl5j091NYH3/Uw6IAdVh9X
	bjUvkMvgwhyVOQd1qbnesrNBricyTgyxTgtN9DV9kIjEpX8/xkV1UVFv0VvThifqfrjICEYhW7hkP
	BhzzDM1yv0uQJYsjAD1ZSRC/R1pRO3r8yF0bYemEMmCxNbwzB7LxkUCGDN8Iwitplv9pRchXKZlY7
	G1bRAPUV1g8Rnjw2TcP8TtxENrr2DrLDrZxBrD6Mai0v9FruEpo40blAT1XGzd4xy3gQF4yEWGDQG
	ZF1XABuC7JVbcznfk41A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZZX-0000000E9Df-2ry6;
	Thu, 10 Dec 2026 08:32:16 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZZV-0000000E9Cx-0uw2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 08:32:14 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7Et5B3135466
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 08:32:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2g9Z/rKULBrGuk2QHEMFRPTt3aTNtjnw3//1dKp9f3c=; b=EkjI5m6Td1YMBxl/
	Nd9+5vhbN2wv5g1i1oVu2LM2pugnD+VSNKt0EGdynuTd6ZMalEoQT+/SItbEpXSH
	9DE1VOoUrfKkb9V9gASFelfWdAJPk1m03wvjHTsmYoqlmhoWxxUgmzQ+NGpWAX8y
	hKix5Ih0uFdLF7RzPviT4k67WVCCEbZzhpj4pLhR8QxmN19BcqQLO+K057bBka14
	PpciBNnrOAHz58u7ZfTdPV+xk9D2lh9AuQTGG6T4z+iHurmW1rb8Hpujd7yacGS4
	C+4cJNdhKg8ZhYgxQ4/y0nMbv/aWUD/KsKJObEEqZZTz3a8N6QyrUcScJO4uvmj9
	5apXrA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb5237t7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 08:32:12 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so2142090a91.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 00:32:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796891531; x=1797496331; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2g9Z/rKULBrGuk2QHEMFRPTt3aTNtjnw3//1dKp9f3c=;
        b=aRnzZoRLEYHtdpnKwOeFE+RPOG/jdqQyPKYvzXbEwi0zq3vfMCeYvbkQgFHOPKYsCp
         i15YSwnrgo28yK9lPS86FnUGy9u8uwRIGcxWb1U+c1Nfxau8NFIN1b/nfn4CqULw9gDo
         W6hW70zabzZlZy+Pz+xENQtEuumzf21wWwdRuZ7XjYOyNGRosn6ks/gF+NZEYIxkM6RM
         DbFglQlPbYLuUVBzVhEcUo7mQVkcGNIQQxF/g123GUhyq81p+dJh7Cr3ifkMioDC11xF
         DPbyE+mKtscrRPO9x2u8TzD0Sw+GLYF9R6cLmXjO/IXpJumJ6IpkFlkgs89dmRUKIo6+
         hQ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891531; x=1797496331;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2g9Z/rKULBrGuk2QHEMFRPTt3aTNtjnw3//1dKp9f3c=;
        b=EvY1dFr7KA8hcuLjenPZzY+zC7qIr2cAGvFIBnmWN6rnA2vbsvrjxFrnWrzLIvpT6E
         28DEjkJjNqcC6eGCORekdEhFQRKCDJtXe4TzjOCYdSpkYC/t61M06BaRUwzlYYP0YIuI
         Kidl6c107D4LKOemQ5/kJOmriAZsqu7wgjSzyaMJ7CsAu0kl8uXUe1KU0jGFsKMn3m+M
         cBiPcfEBPnJ70YwuguQvqveMbvOapNF1+ywHgSUlYoSTBgp7tqH7CCO++7mtITbHwV/R
         gS7QZTMbadQW5ws3PC5Xce6RbOSWsva07xgX65bKAZ0Wp3M2MYmDEErb6JUA3mrxj5O7
         ygdw==
X-Forwarded-Encrypted: i=1; AL+hErE7Y7v/zy0RTdB2+dwJwLY9LpgL2wtUySkieZLxhEhQ93uhcTWP885jbe6JLUtHbquc1YN0sStxPAElYlj4LpQ/@lists.infradead.org
X-Gm-Message-State: AB4q+uGGqiInfE2iqjoPLO4rOPN9WWhLpiRYoobwnBY4EvUQRrqjhpxb
	XaLMdN5eaoCGsGIEdUcLdop/ZhwIFce80p0C6eEimOIDno1p6q+h4JBejYcPJEqyXg/Jifq9jOI
	Y0D7ad4YNh6mFsGAa5lGnAPJ8Kvpr9omFHQc+HEq/ufYYCpAFWo/nYyUK8wN+2leQBKF7Y874Bi
	fjvQ==
X-Gm-Gg: AZFdTZcUKkfqOmzwWPnZ65L36yGfo5Vnj77j2Ww7A+6ExDtAiewMjH4QUdaLdFqN9t+
	ovqwvC/Cy06oN4bvHunuts2JbNFZRPGzIw+d4NVRi+HgQIJDCV4y6UAr29mOE0J2gSpNArIUClQ
	JMJsdy+FFSMH0SAzSkxFYWCLQgrSoZPmvfagtHPUb4Al2GR1N75K2CUC6Db3XlB0lv01k6YZEhG
	C2JavIg+t31a6xMX+JGosjCQatSdJ0q/Vxr4Adh5I/oZN2JzFja1GGHNsZoUXfiQ630NTnTjtHF
	2DWeIe8ik9jJiD+uu3nYHQG+izM52yDMHjOa210GOoU292zNncu6efnI+dFEijnyHfHvwJ/Nntc
	TzhfeoS1HyGDvupodxijcm/PCooAMVnLkciwboXdLQfnQGeVQR+fqXrN3RFMdHjfeagZvXp5wB2
	EWYkU=
X-Received: by 2002:a17:90b:224f:b0:3b5:67cd:80a7 with SMTP id 98e67ed59e1d1-3b86f35a65bmr5389731a91.17.1796891531226;
        Thu, 10 Dec 2026 00:32:11 -0800 (PST)
X-Received: by 2002:a17:90b:224f:b0:3b5:67cd:80a7 with SMTP id 98e67ed59e1d1-3b86f35a65bmr5389691a91.17.1796891530652;
        Thu, 10 Dec 2026 00:32:10 -0800 (PST)
Received: from [10.239.133.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fba11sm3409303b3a.3.2026.12.10.00.32.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:32:10 -0800 (PST)
Message-ID: <6bbad323-7701-4712-a4fb-0ff8f5273378@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:32:05 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 8/8] qcom-tgu: Add reset node to initialize
To: Suzuki K Poulose <suzuki.poulose@arm.com>, andersson@kernel.org,
        alexander.shishkin@linux.intel.com, mike.leach@linaro.org,
        konrad.dybcio@oss.qualcomm.com, james.clark@arm.com,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
        devicetree@vger.kernel.org, gregkh@linuxfoundation.org,
        songchai@qti.qualcomm.com, Jie Gan <jie.gan@oss.qualcomm.com>
References: <20261117073305.3854951-1-songwei.chai@oss.qualcomm.com>
 <20261117073305.3854951-9-songwei.chai@oss.qualcomm.com>
 <22588319-72eb-4cfe-8034-4d6bf17d9969@arm.com>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <22588319-72eb-4cfe-8034-4d6bf17d9969@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: c9-nG7_Denz44bLIn2zWWIES567pkIW8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX/K7L28x8kdDZ
 6qpz1lwDc9xmUcnfmSy/k/9p9j+znu1keC7uN+ZfsrpYOb9LMjvB4emmk4/OGABptDubkrebqh4
 oo2f9XcnYRC5w5Vpja4tD9pAP9gR4GJ0TQpnjB1Cgj4JIevM9BiklmAmgnDw9vztZiNqJRkZwgt
 Fw6uP9yoPf+AIM1T/jf0BYGRDiSQMzP5zDdw6qlPSriwl7/YUz3CURcxPIZxLT1zsv4UCvcQkHA
 7eGu1EKd/O3EOnsBynV3LTL0yhjVHBNhM5t1BnC4u32Uk9kxNwRb6EIo9YgDUtLc48b0QLTamAv
 0sUfI16DaMRpUo06EE6nTOaYV+JI6JKdc9KZ0Hfhy45u7d13rbPjJgQB36f8cYvjVSL83bJkVJm
 +wTiuvlS26gDS1m9oArXiOpsM9KtnzaqVvoU2QkfwEafpjyVE9KlCLoOvSaWbxMHeHuuH8N/e0W
 S9e0tBBQzwxmjLSPZwg==
X-Proofpoint-ORIG-GUID: c9-nG7_Denz44bLIn2zWWIES567pkIW8
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a638c cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=aO9wjV38XZb3NMbED0oA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX5OtG8Mmgridq
 a2nBtoYU182dOeCdUk+aZIYAPWXqT1CZGU+zBappGdWYOxSnmNLH1AVCoAJL4I/dj6X6MnXSfYB
 1mGu7McQt6lVCNzXRmAO1rvAZ/d0pmE=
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
X-CRM114-CacheID: sfid-20261210_003213_396211_321AAF4B 
X-CRM114-Status: GOOD (  13.41  )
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


On 12/9/2026 6:53 PM, Suzuki K Poulose wrote:
> On 17/11/2026 07:33, Songwei Chai wrote:
>> Add reset node to initialize the value of
>> priority/condition_decode/condition_select/timer/counter nodes.
>>
>> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
>> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
>> ---
>>   .../ABI/testing/sysfs-bus-amba-devices-tgu    |  7 ++
>>   drivers/hwtracing/qcom/tgu.c                  | 85 +++++++++++++++++++
>>   2 files changed, 92 insertions(+)
>>
>> diff --git a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu 
>> b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> index 71187071cbc8..b3a2fb9cba6e 100644
>> --- a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> +++ b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> @@ -51,3 +51,10 @@ KernelVersion:    7.5
>>   Contact:    Jinlong Mao <jinlong.mao@oss.qualcomm.com>, Songwei 
>> Chai <songwei.chai@oss.qualcomm.com>
>>   Description:
>>           (RW) Set/Get the counter value with specific step for TGU.
>> +
>> +What:        /sys/bus/amba/devices/<tgu-name>/reset_tgu
>
> Minor nit: "reset" is good enough ? The user knows they are dealing 
> with a TGU.

Agreed, updated to "reset".


>
>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>

