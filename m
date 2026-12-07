Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A93606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 01:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aktsmreG;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BT24bZNN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BqRYzTFw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OBYaNRTEH/hIDKpieh0YrZlcXi7xwAnkePiwt4kmrEo=; b=aktsmreG3HiW6b
	g+GtYMAWKa3TPzXNhGAbtJzWSaU2MSdu1mS/nOsU5lzpvdDn+jEE00o0F4neuByWNxbFw4Wjfu9TH
	4OZTaD+SnppRGxWw76YhiScUCCQfGfRmNojx97FBLVGV2N8wQ9ZkfOy7NH4jZWs7LOs5NlMk2ZaFn
	9WmuDCGwjWeXQJGAexDJ2RYLeWiVegeO6FRORayEErYdp+Hj2l3pMR8CQI+i/RjdXxG5E3RkhTlBC
	hEZBwUvK1ijKwyu4jMz7U0xTGsTWa0RoPmGxSkhplXTmzb/MxcMiCKeBaCbYFiFw4QGzSottNVKDK
	MU9XenUwasc0DalOSNmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNOE-00000004JTs-2DlV;
	Mon, 07 Dec 2026 01:19:38 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNOC-00000004JTV-1SdE
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 01:19:37 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B707eUf027342
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 01:19:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OBYaNRTEH/hIDKpieh0YrZlcXi7xwAnkePiwt4kmrEo=; b=BT24bZNNBUIT3oyb
	IHxmOqVQbTHjaIGoJYbwSjPIYTG64UgNvqNviDtVwyZidW+LzTVYHW3CmLyjGS1y
	15d/4KmMK3TbpKeF5wqHqZK805zxesKD8RiLyOiShoSt0go//Bt2Ya8Xk5GeNKIT
	OtsLEUXOGQg9OBIP9Kh+TxSzwFhpzBoXSYBCaw5WvymIqLMQ7AdRJSP5Sv8s7YT5
	dOgewXRYclmuO39DdeMNbsZS/L9p94bKQuG1pzdjOtwdxYy0+bqhOEOvHRfAHKHu
	qa8rBWD027TbOx27Ky5HBGHSGfjxkKvxmm/umuCBtBnqRLzZVI5tkm8+kPeZkuTa
	f97U6g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvvy53-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 01:19:35 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so4143789a91.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 17:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796606374; x=1797211174; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OBYaNRTEH/hIDKpieh0YrZlcXi7xwAnkePiwt4kmrEo=;
        b=BqRYzTFwx83nUh7mANiD57P1IxjbepG7cLz4ZE6fVVSiq5RvtekSAFgSHHO7bsNyzk
         VsUeF8hl2Cv6S/qx63B+Lx6E8wIzviYz1XC5sjsQV3OBckVLBwZrXLcgcXp1ba+pBgrc
         pSWPTocn4KPslyS6gBGrK7tURShs8Qo84mreRNseaibDalOBqbK28g/Dd7c/zd03bvQA
         /vaRS7lo6cbjG87cCQ4xnQEji1gPeKKVxz8/KFAf+eLoV8+0ZCAcPGm/8PZ9Mu6xrSQg
         K+HHoI5Gs4zrPSF8fT+P1lkLhY+09yZO/0cjo9Wl81VY3fw9IozdebEayGrmOpoBw/cG
         lgnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796606374; x=1797211174;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OBYaNRTEH/hIDKpieh0YrZlcXi7xwAnkePiwt4kmrEo=;
        b=S2hzM9OvTsrwek70F/Sx6DzUI8/Bugbnzdzlei9L6xR+LWYR121h79Q+WhmjTaX26e
         014q4N9JgzuZtp2IwBGqK1dEdrQmen5Mb5zYJB2w36+8dAUQVl5KDO5ERweTPZI1PHp0
         dMzMIqUTBM7T+pgoD0vqdjDB5960gJShFt8HYHmC2FYuRy7vcdM9tssFhtoChKOsdm/w
         /W7Ls6UzNGFQqK6dItGbsseIWLLoDFCCeyWyUH3VmuXuMpD/zs912ZShGltnOhMb3WSZ
         Wdzd4HL+6j9LPibt7dP3TzXeDjxB+uk7V7puwa9Au7TcJyNvvDz0otlVsKJpmoO1JZEV
         0pyw==
X-Forwarded-Encrypted: i=1; AL+hErF0PpIjNgRKKTqLnmy9zCbb0jdiiY5mm4t5RlM50PlngMGhKIYfSr2gEHxIuqQTUPRCZ1FxAhYwbaSZ7OLJGYcL@lists.infradead.org
X-Gm-Message-State: AB4q+uH+QhD3rfaUwooST5hipZNOi9BjaftC3woAFvv/juAoel1vd5Sa
	f2HzKS189xdNnk3Qk+eGiEUTrtztq1tXJCWlWWhqvDP3SBRosZGSJ+YFwYh/Ar6q/HNrh4L8R4i
	LUgIwDiRqm1jOtM8gxC//dj+/+zRpjs+Cf4ka4yjQfU1SXkDa4puXCv2w6W9g/bkozGxFVtECTJ
	LYbw==
X-Gm-Gg: AZFdTZcM5isG/H17yoUMomE/kJRbKO6YI557eZjPYvaOOmDWBHK76p+v3MZx+CkBT3i
	Ij6xr0h1RRsSeClFjuQL5/E/LjHswIRRg8nngXNjkKXYWZUuMCGdZqNwMpIwbV7zIwq0Sv69hzc
	8dDe3eHFKv4RSFay0aIb6RgraSL+1sGv6PGWM2ROmsfKIaEOxKkxejMgfyU+XEQNfoJ9+Us275a
	zH4RsLvq1AcxoaUntYJxD7Nh0ydStIu4yv0h1awEyCUkz5UfQpTWxeehwMFpy601a9Mq5YClj90
	mmZ9TU7y7QTQ/LD+H8Yk9uJ4Yz6sp5XphoFmgBHFVo91AYu3+Ix6fTQnU0UPt/vfuDzw3eKgv5c
	BtsVDK4Q8FNdL/UOSGasE5AhRT1kASCje3hXtU38D4idPBnLQsOIOVFbwZYmh+zmujhUX
X-Received: by 2002:a17:90b:4c88:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b5e0649952mr8341053a91.15.1796606374153;
        Sun, 06 Dec 2026 17:19:34 -0800 (PST)
X-Received: by 2002:a17:90b:4c88:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b5e0649952mr8341022a91.15.1796606373675;
        Sun, 06 Dec 2026 17:19:33 -0800 (PST)
Received: from [10.64.68.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b616502ab2sm5453671a91.0.2026.12.06.17.19.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 17:19:33 -0800 (PST)
Message-ID: <c2a5a290-7981-4052-9e00-ff2db324ff0e@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:19:24 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: (subset) [PATCH 0/4] Fix the TraceNoC probe issue on QCOM
 platform
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Rob Herring <robh@kernel.org>, Leo Yan <leo.yan@arm.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org
References: <20261118-fix-tracenoc-probe-v1-0-0298dc5f05ac@oss.qualcomm.com>
 <179642739288.1649732.4961249508707856828.b4-ty@b4>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <179642739288.1649732.4961249508707856828.b4-ty@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: IFIriSXEYRjSQz9FZEASMw7Rl24n3vV6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwMSBTYWx0ZWRfX2hWcOkHo6HID
 iu6slQtyXPzmlGmSgDOf8sa9akxhdvNHBFAMXfjSKmwQzXrlSQweHzwwt0Rcuo5dXou9MQFKeSv
 Xs5JGexRxXcswWKrjPO4yPCCyrlp0prL2HFO/Ekj83h+Xpo22+xnDGJgXek/4xCBhdCWExXVz0c
 KG8ieGsOMssRdWr0fqiwMcWHb0WaBQr67K9/qu7/N3oiKmQDOeg2JwmHzDsfN/2OojiSo03uMNz
 wzx68ocP69aMThSzG0YPLsZRiVpeTYHGuA96VH8Jn8gMZXds3cIQzR/O5Bhv8ZmPDlO/L3SY6qB
 c/cozOOjEE5krAjp4ieJB9WXiKSQQ1uWoVkTxuYy/BTOO0iASb6ew94LI70KDXRB6PqO4v+vzZj
 BvhceYFTDK2Pf+Cvavm+8Cs3PbvbYo9aINt/jAQBWbqPDQc3gUnv5MWMYWN41gKOHz3vPrXwI+d
 3cLLtYG5oVYkKLzbBAQ==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b1609a7 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=eD4vI5nDAl9c2b1NvE0A:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: IFIriSXEYRjSQz9FZEASMw7Rl24n3vV6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwMSBTYWx0ZWRfX3c2ylP2xf+sM
 H8jDibnHReb4jwG324dqE+Kfhn3Txy0NOD4/1zVQ5Syl3CWsAN7ai1B1Dcuor2qgKmK074npZM3
 QmZbRCRUfE7YMGUf+PGEP5PbwodHOHE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_171936_536431_5F77CE45 
X-CRM114-Status: GOOD (  14.56  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/5/2026 7:36 AM, Bjorn Andersson wrote:
> 
> On Wed, 18 Nov 2026 15:01:42 +0800, Jie Gan wrote:
>> The traceNoC (Trace Network-On-Chip) node on kaanapali, sm8750 and glymur
>> is described with the "qcom,coresight-tnoc", "arm,primecell" compatible,
>> so the device is created on the AMBA bus. To bind an AMBA device, the bus
>> reads the peripheral and component ID registers (PID/CID) at the top of
>> the device's register block and matches them against the primecell ID.
>> On these platforms the Component ID returned by the hardware is
>> 0x00000000 instead of a valid AMBA Component ID, so the AMBA probe fails
>> and the traceNoC is left stuck in deferred probe indefinitely, leaving
>> its trace path unavailable.
>>
>> [...]
> 
> Applied, thanks!
> 
> [1/4] dt-bindings: arm: coresight-tnoc: Allow arm,primecell-periphid
>        commit: 2709244c36f37b8ef01c592afb2736b6060e93ae

Hi Bjorn,

Gentle reminder.

The rest of patches also need go through QCOM tree.

Thanks,
Jie

> 
> Best regards,


