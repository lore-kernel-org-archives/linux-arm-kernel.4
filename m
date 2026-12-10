Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0CEB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2mLY1VT8;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bw3wcTC/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=imyDpNJ3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T8SEjlCL/Ujjk2hQCOgUwTQ35tvCEfQdbMLiXkviKy4=; b=2mLY1VT8qGQlTS
	4d0sXESWwb3cdFX/UCqeRQJGc4PHc8UMTvJQCvEqQ/PK7PS32T3zJl5KFVcBzm6dPdOPeWDxtxu0Y
	1iPNaHBT0P9KZbckKdWPd6R7W+mhMK4JlJxByl2lI1Hq8s6XyLq4sm0hCH6E6RQlB04ZpRX9cWKPb
	g3PumojZUV22Lregh3NeAPACqaDhf1XZm5OwDaqfUUFrf2rcVgc2uFKIR1r/dqkHExsp0Y/lv90eB
	oWtUd7G938r1u+n40smFSQkt8Nnda2Q3RqaZIPAn7MqJCUwmLUXU1PLYLyrgsIWU7MtWfxhJtnk5d
	uPhtuMGpsuymHi4cdSiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZY0-0000000E8sZ-16Fv;
	Thu, 10 Dec 2026 08:30:40 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZXx-0000000E8re-2Ggv
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 08:30:38 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA4R1fZ2396612
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 08:30:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T8SEjlCL/Ujjk2hQCOgUwTQ35tvCEfQdbMLiXkviKy4=; b=Bw3wcTC/axdT2zEx
	fNzNntHhV7y5BasMyB56KiGW1tSd2floj5tHZ6AuaiNgpNqCCEASxOrbxQbhe73d
	ChU9Rz2UlyRrrQDzt1dBPA18Sk0enqP21Pw7xgeegw+BfGP85UdFWym+vNfz0RBn
	yF0IBEQ9iJNEkSIhvO5oTdDY4RDffaTTxXz8UTqs4Delq3OwwNLSWoeTb2lvXrga
	119KB2RcvM3C1k/RbCPRNYZIOcp3ouHQMwqnS6HyOB+h2lNV1DHlGpg1ta+0Tf3D
	V5C9Q36B8K0Zz3+/MVA8rMQxYrDhZQurAFpBzVHB7bbogqbaHaDn+w3Wv+D+FPUH
	pnjx0g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n8skp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 08:30:11 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so2739398a91.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 00:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796891411; x=1797496211; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T8SEjlCL/Ujjk2hQCOgUwTQ35tvCEfQdbMLiXkviKy4=;
        b=imyDpNJ3OURB3lG/2DRQ2XTV0O026Eo9vxMzuR7OVRHly6IO8AwevZbn+m/Y3zzmBm
         OeQe58BPfd2awwfM/7ls12kbpfgSeggAlzCwzAxTZySS+ciS35vT5vWwR8z5rJkXNsGD
         K1HRn+sMeVWjDDlUOMQ+y3NNjJdXnNV3xRMPKDDW5JZSZ/uAT7EbLYcc2Hev+2XUtcKw
         nB/liKqpCSOIk+PoqjHjxkkOG/+/626gxBtNP55cAgXlKJddqSyyYUqxTPojbNnGDggJ
         2phhxKUmlMGcGjas4OqIUH7BqddNn0Hg986GIyiIrGs/2UrqkG05vFW+4FbRXWOWe83W
         CKGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891411; x=1797496211;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T8SEjlCL/Ujjk2hQCOgUwTQ35tvCEfQdbMLiXkviKy4=;
        b=VLGYTTjwTvaZRYPZEem8oQjOhLtjugRDGmpw4XQakG0u4jwSsvePqSxrojzFBW8G9o
         bmGjyt/vE99I/LRrIAUM2TwxJ+eF9k01cvS7QR6UfWBytf+RmUHbIkRsFpYH8uOidZCe
         OeFrw3k93vKvU5CJpS70P5v6Sh6SlhCa2bcQE991w4Sf4hVmQrDODMmDRPnVF4T1rtRA
         rWBCDSo/vfehElUV0DHtH8Aa2lEZTlc1rmD9yY7D5x3RG7hjNODUpBKBh/AMiNyG+r9V
         wWe9N6Wk+X7Ew8EFnzOiQrkzrriNlKRQhhNacOf/vgkA/Aedq+XPLcIN9FRnsBzkk2lW
         CHTw==
X-Forwarded-Encrypted: i=1; AL+hErHGeSTLKEx+egMdgoXSjHIIPnE1YvRFvoUTFGgerIz6F/EBfDv2FryQFBBKIfCEX2oZ4s5RZjP5Bp+K+EQ4vL+v@lists.infradead.org
X-Gm-Message-State: AB4q+uHSsdf+FzccmNZybqQSdr5yt4oyISuRkAarseX4CfUu4IqxaaS2
	gnaya5kaQ6ExE8kWoEnzIdbqp3zI7tSXkHNhM0ItXdhqogukGMgmT8jlKVgazEjY/lEYf2+Pjm/
	5sKqOjpwsXek4WXQSBGK30t9VPeSh30X9r7sMCAtCCD/b6e92jOKuQPdolbbp2tIYSiSAhBe0bg
	XwlQ==
X-Gm-Gg: AZFdTZdpxrX/EY1RFQ82d83FJs1ESW+iiUgt7+FFA4xaXBy/qW5DZ6UnTZNW4FLJA5K
	JA0l4lZ/uGdCLiXF/UoydO7/vS0a2ef+ivgBl66e7sZ0lPP0lnjPN3erfBrMrE/fE5nGdmJvanV
	w4MA8YIl6sq7A2un+3O+wcUS9mN752E2Y2LuMk1nI/wOLBsnt8uADwI/5lMFgWxVAXm4EXfQxHs
	tKe5pTj7Z/WBh7AEt4XAuH5Z1l096XYZvMy8/pY5S8W49KLdM9gM+dXE6hG29ALLam7grpTGNNN
	o7VVx63E4PP0z1izFsykXM08XwVASRiovaJBeUYgO1Z+oSQ8YVCTpcCCLabnYSHoS8u2uxwlFJ7
	zNoPfuAkXEW8knbTDgFt6/+jTaQXBpxtn8kWZhHhfTrlirqU3/+El51q31+QWNmsqvH71dm1mDE
	FRWCk=
X-Received: by 2002:a17:90b:5886:b0:3b7:e5d3:2f29 with SMTP id 98e67ed59e1d1-3b86f555e56mr5422979a91.58.1796891410768;
        Thu, 10 Dec 2026 00:30:10 -0800 (PST)
X-Received: by 2002:a17:90b:5886:b0:3b7:e5d3:2f29 with SMTP id 98e67ed59e1d1-3b86f555e56mr5422946a91.58.1796891410101;
        Thu, 10 Dec 2026 00:30:10 -0800 (PST)
Received: from [10.239.133.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f9436f2sm1327911a91.4.2026.12.10.00.30.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:30:09 -0800 (PST)
Message-ID: <a03fa0b8-6112-4982-a96b-5a609d334ceb@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:30:04 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 4/8] qcom-tgu: Add signal priority support
To: Suzuki K Poulose <suzuki.poulose@arm.com>, andersson@kernel.org,
        alexander.shishkin@linux.intel.com, mike.leach@linaro.org,
        konrad.dybcio@oss.qualcomm.com, james.clark@arm.com,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
        devicetree@vger.kernel.org, gregkh@linuxfoundation.org,
        songchai@qti.qualcomm.com, Jie Gan <jie.gan@oss.qualcomm.com>
References: <20261117073305.3854951-1-songwei.chai@oss.qualcomm.com>
 <20261117073305.3854951-5-songwei.chai@oss.qualcomm.com>
 <d299db24-c140-45e8-b712-700be8ef2324@arm.com>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <d299db24-c140-45e8-b712-700be8ef2324@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX5K72W5nr/5w7
 9vimVTUUSecvmvSTcrD74f02TaC08Y1TXi2EU/Z+JTfxYtqoRvTHYw6OLSM/VTkgABgUInKH3QF
 DGtrgz+ZkJiDvs/E0C4KB9U2vJfm4Uwq+goANM2+Llmy7LVMqvdCkGwDHbZKpQEK0fRFUNoluTi
 WmGqTt2RfhfXdo6/ZbwAou4FX7fR9pSZ6KmCWkpcwzjPpmnkjxakRlEwVmQN+9rmKbQkCpaiCQ+
 fvHbRheRJR0gCr/pcrtl7ny+9Ye/WmhF9+fTaU6rSHuqGAWvwRjc/TetGjTsnQG/UQsORixzapZ
 U5AOfTEEbogbpLcI9MbpkU2COs0vkSwQCx9eCoYZXNLggdEZD+NOaHowDdrvDiE6Jk8+Hl2ZGRn
 PdXderNxLm2lwW6eVHKBT858YTbjhpgNLfL+d5MFhpOLJMxMs5GITfZ24T2RVRDJfTM/NUaAp6P
 1Bp2QNbAjmR51weFRRQ==
X-Proofpoint-ORIG-GUID: kw01t2rKBiWDTqbxMvCPKHLgi2Mx2qLY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX63DtJ0BUZO/H
 mzQEwCE6HKX1x4NDOckTkrbEx0QnMsF/ewQW9LbGUwdNdFkKugCoN0ifFn5WC1QT6wB3Oh0JXoF
 zVfPDMzLqut421qQp4pxbPcxFP1+DnQ=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1a6313 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=g0MoZ9GjrM9kK2AaFwwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: kw01t2rKBiWDTqbxMvCPKHLgi2Mx2qLY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_003037_599414_D987AEAA 
X-CRM114-Status: GOOD (  16.35  )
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


On 12/9/2026 3:20 AM, Suzuki K Poulose wrote:
> On 17/11/2026 07:33, Songwei Chai wrote:
>> Like circuit of a Logic analyzer, in TGU, the requirement could be
>> configured in each step and the trigger will be created once the
>> requirements are met. Add priority functionality here to sort the
>> signals into different priorities. The signal which is wanted could
>> be configured in each step's priority node, the larger number means
>> the higher priority and the signal with higher priority will be sensed
>> more preferentially.
>>
>> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
>> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
>> ---
>>   .../ABI/testing/sysfs-bus-amba-devices-tgu    |   7 +
>>   drivers/hwtracing/qcom/tgu.c                  | 211 ++++++++++++++++++
>>   drivers/hwtracing/qcom/tgu.h                  |  79 +++++++
>>   3 files changed, 297 insertions(+)
>>
>> diff --git a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu 
>> b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> index 798a0e51e27a..3be0b912c937 100644
>> --- a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> +++ b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> @@ -7,3 +7,10 @@ Description:
>>           Accepts only one of the 2 values -  0 or 1.
>>           0 : disable TGU.
>>           1 : enable TGU.
>
> ...
>
>>   +#define tgu_dataset_rw(name, step_index, priority, 
>> reg_num)              \
>> +    (&((struct tgu_attribute[]){ {                                   \
>> +        __ATTR(name, 0644, tgu_dataset_show, tgu_dataset_store), \
>> + step_index,                                              \
>> + priority,                                                \
>> + reg_num,                                                 \
>> +    } })[0].attr.attr)
>> +
>> +#define STEP_PRIORITY(step_index, reg_num, priority)              \
>> +    tgu_dataset_rw(reg##reg_num, step_index, priority, reg_num)
>> +
>> +#define STEP_PRIORITY_LIST(step_index, priority) \
> > +    {STEP_PRIORITY(step_index, 0, priority), \
>
> nit:
>
>     (struct attribute*[]) {                \
>      STEP_PRIORITY(step_index, 0, priority),     \
>
>> +     STEP_PRIORITY(step_index, 1, priority),  \
>> +     STEP_PRIORITY(step_index, 2, priority),     \
>
> ...
>
>> +     NULL                   \
>> +    }
>> +
>> +#define PRIORITY_ATTRIBUTE_GROUP_INIT(step, priority)\
>> +    (&(const struct attribute_group){\
>> +        .attrs = (struct attribute*[])STEP_PRIORITY_LIST(step, 
>> priority),\
>
> and:
>         .attrs = STEP_PRIORITY_LIST(step, priority),    \
Fixed, and made consistent across the other patches.
>
>
> With those addressed
>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>

