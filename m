Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91499606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 03:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xbsHUPiB;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NcRka7Ic;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hcmFwR7k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oZv7HxF3g0RdfQBnRAKbZSaeE8zRIsSWbbUsQ6ysEjI=; b=xbsHUPiBPk/nDE
	UVP/LLuzqn0PWZVSY0hIWu8g8PggdJ2NRWhZbmAdcSceiJzLugXzie8BXK9jdMXvkwtxQPnJ/WvS4
	w/6afnmsiC355Qq1LTMVsXdX1fdkd1hWVcqOOrwyoaccNaWfrSFNBVZtmYC6ylIXO+NkG7gepIlb7
	FOMKkJZSGXhPvzpilZPwAIk4dD1BUc3wtEEAEXucfV0PkQtYsyIRLT5l7C5yUPberC8P1BpMTvxyt
	jsdT0KKMpfd7Yp4jgmU3hKyXyBKGKiOMTi3uQUogn1whO4cOt37+wY5MAAbf2Pr4HXT1407PwJ7Du
	LqLgqY8/+txP9I5kPEqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJ5Y-00000009WJ0-1Lkw;
	Tue, 15 Dec 2026 03:20:28 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJ5V-00000009WIZ-3IkE
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 03:20:27 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GUQ91247143
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 03:20:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oZv7HxF3g0RdfQBnRAKbZSaeE8zRIsSWbbUsQ6ysEjI=; b=NcRka7Icpd8xGs+m
	tKB4DWAZUsK7WkLQ/+bIAquN8prU/d+cJ2OlMK3wnLXPdbaMfvdh7PT9HcbgPE92
	Mer7+jJRHpIHSnqtjXMJFHVLATDnQ6ns15W2wda9Dm9EUuskKTwnrgu9iCALKfIa
	+KQpShsNSKkzLKuy9mbwHkQXoZPK5zA/+FFcX+Z2BzhLw+IdxoXgxsI+iCD5IABp
	s/KJ2dSmiAb4Z+ysXqfT7aEokV+dhZ2ddv3+oravMjkQUuRuj3ixgLHbbCcgKFGT
	8WSpVCQXAGKxhT1nWXqeANY5TwHfBEfMXRTQUqXZkMvMJI1LdBiFrri3KunG1Vyw
	v2k/nA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd9c1ws-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 03:20:25 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8df6e0c8d9bso226095b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 19:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797304824; x=1797909624; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oZv7HxF3g0RdfQBnRAKbZSaeE8zRIsSWbbUsQ6ysEjI=;
        b=hcmFwR7kH3IxTQBJgu+djDh2fyJS0t3DxIp5L1zYssqbFleEe3JYx3xyBOO5qjtzRo
         L3aHviKAZ5SROQvn8cotdsR1ijBy5ccSOFudIIXlMe3t/wgPUCuiMYimpmJ/YM20jsDM
         nhREeDkJpuvskKH/XoPMQ+xM9OgW6gmpyaqV6Wr0wXG6ddYP6qYWo45zKHHhV/hX9lbO
         OcVPL8V7gZ1I8ybK69MM3vdVDdHMF6tnAGUaBIyLBrNQ5yDEInpWXd8lI36k3r7m4HEx
         +NdN/MU6bvPyU8fKe+MiWFGOfFfNKV+BmSzFMPRQGBMf0L8NbIRuQsV67y9kv7TNNheK
         4ItA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797304824; x=1797909624;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oZv7HxF3g0RdfQBnRAKbZSaeE8zRIsSWbbUsQ6ysEjI=;
        b=HuUNLU5xG4KUsBOY1HL2z5ZjIG/gzM4qxklhyotKIrFdpePufz3Ral6fGxp+zXlO6v
         RNWgzSWVe9XJ0h0ODAoxmlOXjY/ATPnTPVVfHkdVekYind1cY9ofPYMQ6LzTW4IaW/ue
         7KnAqewsV6O52miFEQ4yBAcCt9FdYUh6eYSqk6SMafdPa0TjA3Glr9ZO1T5FssGTP1Pe
         mjsdcXsY/l0GyNgtA0IoyfToDA6z5gt9kwEQsZrAV4MXLKsNHeqkF92o85n0v/TDy0o6
         WEqN+FEMNOpbuWQYb5iSkVJ3eumaZTZpaI8DLDZOfbJ/aVB7hMWLpyCuJ7Fv0a5CqDAs
         NKKA==
X-Forwarded-Encrypted: i=1; AL+hErHWIi1BMp0pmrFjlctROgr7clbE5l7ymZiwh+5ZXSWFCsK8NHZclc4xLAQD19xHE10TFYuXutAJ64q9wUiaoVsB@lists.infradead.org
X-Gm-Message-State: AB4q+uHzcY3GZGz/wf0lBo2mnsiKZKq6bqVlSI1NbMIoivDKUC2eTPTF
	lEZA2TyubizcpXHIwWqJApImVUTI3SrY2YfBfl8HpNjzaHQQtNmk//KxO7d9K7LCzF/Uxxopa9W
	rdYU4kiWiLba60PBtEwVahWMe+MTgT6WoninNNG7b0ZakQ9as/WBbgO1ptk8adGd/QfCcRQ5Y31
	ptCg==
X-Gm-Gg: AZFdTZeewSRcoVxxrt8jyPsNTy9iArY3zu/J0Z53dLONXXf5Q2Zz6gsJQAPNhBxZrc6
	ilUpxME+ko0MIFnUVbVkNp6lbHQpg+y5T9E6ZdZup3EUIOb1thwGclJWnarUUe/VVyyqFBguULp
	AtHxeBgA8snO4PhKbqwDLyeieWigHzz8RTC1dftw+WOxZzU1Wsrg04jdsHjWpggiS9uJ8S4SdD8
	n+llxGLm+O3NH68tqyXq3cnOIWvpyV7gyePvQVqJintugXYzvbr7jt7u76KGbbYVYUs0LoC/rBk
	kNd+7iHSkOlRncmPYMd9g02b49ZKZUNkBBD+OWwSsX7V1GrbRWsf6TrxihmlcHcG5hZH/YkWSnS
	Na7sRCpmxsZRjlZQnELJSjyT0ANVSa9V2VimFSIfjjXUkOLX3N4xALS5omVC5KA5Pj0h3egJ+vg
	SpOEr/kVBLU0BCBBLrcf4N6ro=
X-Received: by 2002:a05:6a00:9086:b0:8e0:6731:e67c with SMTP id d2e1a72fcca58-8e9ebd6b6aemr6680024b3a.53.1797304824395;
        Mon, 14 Dec 2026 19:20:24 -0800 (PST)
X-Received: by 2002:a05:6a00:9086:b0:8e0:6731:e67c with SMTP id d2e1a72fcca58-8e9ebd6b6aemr6679972b3a.53.1797304823823;
        Mon, 14 Dec 2026 19:20:23 -0800 (PST)
Received: from [10.133.33.69] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9176sm323373b3a.33.2026.12.14.19.20.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 19:20:23 -0800 (PST)
Message-ID: <9b5afc39-2646-40ad-a7c6-f2b7d4ab51cc@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:20:13 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 6/7] arm_mpam: Add support for memory controller MSC on
 DT platforms
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan
 <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara
 <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>,
        stable@vger.kernel.org, kernel test robot <lkp@intel.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
 <20261109-mpam-resctrl-dt-knp-support-v5-6-150335a79381@oss.qualcomm.com>
 <sashiko-outbox-204865@kernel.org>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-204865@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b20b1f9 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=Ikd4Dj_1AAAA:8 a=TED3ti3UH-zkKlKHQGEA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: 9UdhSv4I32h-AQox6G28Uo_ZWMLg0zFf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfX1FzHd7PTuSx0
 cqfOQHXcegSgLFG2qc6SgVUlucMNl94rlVzPtG/vdvR/tCHldbqklQQ+jTCLgeNY7UAqh+9v36/
 rFUQbfW1sa3v9PGPWDTuMtvChSsNQwxCJ1NMyRyeF3aAVX1UKanJEdkeZNELDNDIZqtFdCHpz4g
 g1YvaIKLNHQC0cLjOU2rZOBwO0xX7vzuhbS+n22CiZgcnbM0FCYXBc71hwZGRDkQ1p8SOfjzw4F
 GGcS94tKSMIeCJXrbGc6UpdeQnDrKWQaAx9ogJ29dvN+LsVzO2X+mExiJJtGKEgcPyLRFoth7XL
 ikttNwSreZIN4VkstccA/jrqI7Z8I4TcwRCE/1GtbV3uCY+FJGDXo2/ti62Y2t1v2+btV5CP1w9
 0Bw6+T9M1t3eYBeBiWtBZ/U8EN3I1JTD119M5SpyvNWeLPOeTj+qz3yA8DyuQ9jXiCuLMUbf/Ji
 jEUJYoMtMgsZpOlp9kw==
X-Proofpoint-ORIG-GUID: 9UdhSv4I32h-AQox6G28Uo_ZWMLg0zFf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfX6ulXFETR8i5y
 2FGEmcGGRK11uM3boDsduj5qID2sG2DLt1iPUWa7h72yJwrEvS1YKdKdAOivanmiz3cFF64W1Wd
 HHaSpzy8tWHq3cuEW2CuYm2CfgKPJy0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150012
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_192025_884795_7A624906 
X-CRM114-Status: GOOD (  35.17  )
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/9/2026 7:20 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] arm_mpam: invalid compatible memory parent check in
>    update_msc_accessibility()
> - [High] arm_mpam: vMSC collision in mpam_vmsc_find() for DT memory MSCs
> - [Medium] arm_mpam: mpam_dt_parse_resource() ignores memory phandle
>    target node
> - [Low] arm_mpam: undocumented arm,mpam-memory parsing in
>    mpam_dt_parse_resource()
> --
> 

The v6 drops the undocumented arm,mpam-memory phandle path, so the 
ignored target is no longer an issue. Memory-controller MSCs are 
supported only as direct children of the DT root, as shown in the 
binding example.

The vMSC collision will not be fixed in this series.

Thanks,
Yin

> commit 76edb90c680c1ae30161829584d4c65a841ea202
> Author: Shanker Donthineni <sdonthineni@nvidia.com>
> 
> arm_mpam: Add support for memory controller MSC on DT platforms
> 
> This commit adds Device Tree discovery support for memory-controller MSCs,
> deriving the component ID from the NUMA node and marking MSCs under a memory
> parent node as accessible from all CPUs.
> 
>> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
>> index 78caa8ae13490..e0ac6ef83d6e7 100644
>> --- a/drivers/resctrl/mpam_devices.c
>> +++ b/drivers/resctrl/mpam_devices.c
>> @@ -365,10 +365,12 @@ static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
>>   				  u8 ris_idx)
>>   {
>>   	int err = 0;
>> -	u32 level = 0;
>> -	u32 cache_id;
>> +	u32 class_id = 0;
>> +	u32 component_id = 0;
>>   	struct device *dev = &msc->pdev->dev;
>> +	enum mpam_class_types type = MPAM_CLASS_UNKNOWN;
>>   	struct device_node *cache __free(device_node) = NULL;
>> +	struct device_node *memory __free(device_node) = NULL;
>>   	struct device_node *parent __free(device_node) = of_get_parent(np);
>>   
>>   	if (of_device_is_compatible(np, "arm,mpam-cache")) {
>> @@ -377,27 +379,47 @@ static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
>>   			dev_err_once(dev, "Failed to read phandle\n");
>>   			return -EINVAL;
>>   		}
>> +		type = MPAM_CLASS_CACHE;
>> +
>>   	} else if (of_device_is_compatible(parent, "cache")) {
>>   		cache = of_node_get(parent);
>> +		type = MPAM_CLASS_CACHE;
>> +	} else if (of_device_is_compatible(np, "arm,mpam-memory")) {
>> +		memory = of_parse_phandle(np, "arm,mpam-device", 0);
>> +		if (!memory) {
>> +			dev_err_once(dev, "Failed to read phandle\n");
>> +			return -EINVAL;
>> +		}
>> +		type = MPAM_CLASS_MEMORY;
> 
> [Severity: Low]
> Is this arm,mpam-memory branch dead code?
> Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml only documents the
> arm,mpam-msc and arm,mpam-memory-controller-msc compatible strings and does
> not define arm,mpam-memory or the arm,mpam-device phandle property, and there
> are no in-tree Device Tree users of memory-controller MSCs in this series.
> 
>> +	} else if (of_device_is_compatible(np, "arm,mpam-memory-controller-msc")) {
>> +		type = MPAM_CLASS_MEMORY;
>>   	} else {
>> -		/* For now, only caches are supported */
>> -		cache = NULL;
>> -		return err;
>> -	}
>> -
>> -	err = of_property_read_u32(cache, "cache-level", &level);
>> -	if (err) {
>> -		dev_err_once(dev, "Failed to read cache-level\n");
>> +		/*
>> +		 * For now, only caches and memory controllers are
>> +		 * supported.
>> +		 */
>>   		return err;
>>   	}
>>   
>> -	cache_id = cache_of_calculate_id(cache);
>> -	if (cache_id == ~0U) {
>> -		dev_err_once(dev, "Failed to calculate cache-id\n");
>> -		return -ENOENT;
>> +	/* Determine the class and component ids, based on type. */
>> +	if (type == MPAM_CLASS_CACHE) {
>> +		err = of_property_read_u32(cache, "cache-level", &class_id);
>> +		if (err) {
>> +			dev_err_once(dev, "Failed to read cache-level\n");
>> +			return err;
>> +		}
>> +		component_id = cache_of_calculate_id(cache);
>> +		if (component_id == ~0U) {
>> +			dev_err_once(dev, "Failed to calculate cache-id\n");
>> +			return -ENOENT;
>> +		}
>> +	} else if (type == MPAM_CLASS_MEMORY) {
>> +		err = of_node_to_nid(np);
>> +		component_id = (err == NUMA_NO_NODE) ? 0 : err;
>> +		class_id = MPAM_CLASS_ID_DEFAULT;
>>   	}
> 
> [Severity: Medium]
> When np is compatible with "arm,mpam-memory", does calling of_node_to_nid(np)
> ignore the target memory node resolved from the "arm,mpam-device" phandle?
> 
> The phandle target is stored in memory, but memory is never read afterwards.
> Because numa-node-id is on the referenced memory node rather than on np,
> of_node_to_nid(np) assigns the wrong component_id (falling back to 0 or to the
> parent MSC's node ID when multiple RIS child nodes point at different NUMA
> memory nodes).  Passing memory ? memory : np to of_node_to_nid() would query
> the referenced node when present.
> 
>>   
>> -	return mpam_ris_create(msc, ris_idx, MPAM_CLASS_CACHE, level, cache_id);
>> +	return mpam_ris_create(msc, ris_idx, type, class_id, component_id);
>>   }
> 
> [Severity: High]
> When a Device Tree platform has more than one memory-controller MSC on the
> same NUMA node (or when NUMA is disabled), will mpam_ris_create() attach every
> MSC's RIS to the first MSC's vMSC?
> 
> For all Device Tree platform devices, pdev->id is PLATFORM_DEVID_NONE (-1), so
> do_mpam_msc_drv_probe() sets msc->id = -1 on every MSC.  Because all
> MPAM_CLASS_MEMORY resources on the same node get class_id =
> MPAM_CLASS_ID_DEFAULT and the same component_id, they share one
> mpam_component, where mpam_vmsc_find() matches by msc->id:
> 
> drivers/resctrl/mpam_devices.c:mpam_vmsc_find() {
> 	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
> 		if (vmsc->msc->id == msc->id)
> 			return vmsc;
> 	}
> }
> 
> Since vmsc->msc->id == msc->id evaluates (-1 == -1), every subsequent memory
> MSC on that node reuses the first MSC's vMSC.  During mpam_msc_hw_probe(),
> mpam_ris_hw_probe() then resolves msc = ris->vmsc->msc to the first MSC while
> holding the second MSC's probe_lock and part_sel_lock, triggering lockdep
> assertions and performing unserialized MMIO accesses on the first MSC while
> leaving the remaining memory MSCs unprobed and unconfigured.  Matching
> vmsc->msc == msc in mpam_vmsc_find() (or assigning each DT MSC a unique ID)
> would keep each MSC in its own vMSC.
> 
>> @@ -2574,6 +2596,8 @@ static void update_msc_accessibility(struct mpam_msc *msc)
>>   	} else {
>>   		if (of_device_is_compatible(parent, "cache"))
>>   			get_cpumask_from_cache(parent, &msc->accessibility);
>> +		else if (of_device_is_compatible(parent, "memory"))
>> +			cpumask_copy(&msc->accessibility, cpu_possible_mask);
>>   		else
>>   			dev_err_once(dev, "Cannot determine accessibility of MSC.\n");
>>   	}
> 
> [Severity: High]
> Can update_msc_accessibility() ever succeed for a non-root memory-controller
> MSC with of_device_is_compatible(parent, "memory")?
> 
> Standard Device Tree memory nodes use device_type = "memory" rather than
> compatible = "memory", and MMIO memory-controller MSC nodes live under bus
> nodes (such as simple-bus) or memory-controller nodes rather than of_root.
> For those nodes, parent != of_root and of_device_is_compatible(parent,
> "memory") is false, leaving msc->accessibility empty and causing
> do_mpam_msc_drv_probe() to fail with -EINVAL.
> 
> Conversely, if an MSC node were placed under a parent with compatible =
> "memory", neither of_platform_default_populate() nor
> mpam_dt_create_foundling_msc() (which only iterates over compatible = "cache"
> nodes) would create a platform_device for it, even though mpam_dt_count_msc()
> counts it in fw_num_msc, preventing MPAM from ever enabling.  In addition,
> mpam_dt_parse_resource() only checks of_device_is_compatible(parent, "cache")
> and does not handle a memory parent.
> 

-- 
Thx and BRs,
Yin


