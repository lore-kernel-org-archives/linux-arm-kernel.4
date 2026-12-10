Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D2FE606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AwqoN3vY;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nWLTRrEo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HqBPcyna
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Y0LI1pBV9wAXU8zvzblQMobiShm064AWionsLYhddhU=; b=AwqoN3vYoWEE66
	L68WLeIP+GrE5SuAucqaXwnVQAWUr6a6u8dDB/PDGzGp9jujWpio7R8iUQN71Dsv1vZVP6qp5KU5p
	cA6zAzWj8ZO/KrpQxZUTAymqTX6reBaRNa7Q6PDNGBI/eLZYFY/cc0Dte2g5wLvSlG5t79pU+7IlU
	8fLjpBBkaWbadxcVZuRMmMqFFzhtoVqn69SsW9MRt/catq66Ih83cyj6r/So6u/ahTuPJezYkJKYI
	ohHNR7XBa368AP9mRZ4+Rh9Lb83ghA1+ZF+6YUOUj+Xp+Vy31VTXzaZNAVUe1v+lJHcf2adUYQ+2O
	rfh6+AeO3PvoY0N3uhaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZVM-0000000E8Na-2NtS;
	Thu, 10 Dec 2026 08:27:56 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZVK-0000000E8MX-31L7
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 08:27:55 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7OCwi3749417
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 08:27:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y0LI1pBV9wAXU8zvzblQMobiShm064AWionsLYhddhU=; b=nWLTRrEoCSCnESoj
	+oxhXs44jt0O0O42SRJNe86ZeOKlkG6QcE8HCx8f6VPndFf5MIJ19wS5NMNi8VTw
	tmUoNCoZ+4sc5K+LHOs7QpnLb66hrD/QG72ZHDsTe41fEgAuNCTKmKj+kr4FCoDn
	o7UoESBuUm3umVHGhP2pfVB9hbDppqi5M3+gua3fbhFWfxp3KWEo6izWSdhC5M/2
	GVMCYci1tfn88y6RimIPCGLeJgYO+Jk7tMnUhiNVu8t4JIxPDwIZhgkdgn08Jv9U
	SJosF5GslcU+kEWU8gfmEdZ3D4X4k8xPrexs4Po9UgtPnkSzEqHxtp30vcQhcr6+
	WAs+xg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnpg7tj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 08:27:53 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so666314a91.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 00:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796891272; x=1797496072; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0LI1pBV9wAXU8zvzblQMobiShm064AWionsLYhddhU=;
        b=HqBPcynaNdubm1lI2bvpQtV5EHuKKp3Z0r3aG1yN+WQWEmw0MnQ6SSjHkr7VAbbqJ8
         DMDAtzV49ekUhkqc1J0YXhPnJ1BVtn17uZvGImkhCBlLXPPIzZgBkQeO/iGKWgpyt3Uj
         Q4bA89sHS+1UYBpGioR1+o7jTK77Sol50+WPk/DWkYQTuQWWhZPHt0sCMNxanMYypKeD
         7nQlfB1FvUpZLxDLlUspuzEieQCvhXmaqZksYDoLaRJOamYhBC7bJvU0HKmx5qwMqkXK
         5fCKthHAs5t3/8wqYutnHMDqzlaP2FYYPqyLIZU71grY8m78EzQvfSXPVs6y7IaxTiYJ
         HKaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891272; x=1797496072;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0LI1pBV9wAXU8zvzblQMobiShm064AWionsLYhddhU=;
        b=YtIdS2yCdz2+vuZAV9J/iaQeRxtFxO2Ft6ySdSGAHrybinLqv8eAB9TzJGH4Q5K2rF
         PabQR2pnzeIkdvC+PHVU8N37mHIBx2fgd2PlBNQZunAURSlbDv2cfVq0Ii9YJc52z3rw
         JgtaA7CxJBtSqcisBeJHe38+5eZBBqNK+NuCZZJZbSXqWwMp+Y8ibOXw6qsPHWkdp2Xc
         nBDaB1LY9A2kcTqEjshgIjHkgMRTwLwicruMomLoCrj5/lW8p7xacN0uicv9CrXDlniE
         eN9GWC75TLHJWPUSCMKecoflDeFVta5gt2WNc8GFjHulVcTtAbqDnN/yfdjwhbAynq1O
         +9kQ==
X-Forwarded-Encrypted: i=1; AL+hErEZgscJOjOp8oFc63PfiJgn8AJ5J3wJocxXRdwLT+sypGvDpmMh2NRMADpWyw9FJzGBkCn4iF5uCty8128KOIZY@lists.infradead.org
X-Gm-Message-State: AB4q+uFsfTzNUa7einjcSLgfKK8MyQkCgQAIwU4DCa+x3LFNAYGpHBve
	q3FT3Dvj/3aCmghiaiMzSAX/TnrRSvQRsHAVvKNmXCu+8LXdDiTHZ53hsD0WuuJDpiGhLLLUxxw
	azXztWKROKGFzfHg1NO1TrPZbZdC3mHr6UysUvROw5cdk+/nIEgcSH9RTXiAAtkcu/ZkHIP1twM
	gE6A==
X-Gm-Gg: AZFdTZcPVRVRTwa8COa6+ia6s4Pk8MDVcwSB8Ir2i3XbXvhH4J7qdaqz3zmM56Bgd0R
	6OkzxjWswtXrI2z4kzQ5mUZKxrQEDc2cPZ1fRk/+sl6mSbzXa0ZWw3IVcyDbxOOsNBIm0lDbT6h
	BAAK5zpx/hKqCubzZ3U2jreUU0LVH2/HrmUD7bqSRSBhkSh2dWjlPk1B/CtSihNbkeo/mq+Ckil
	+DdEyIZaTC2DkG8jK3oU1LVWUx9etAXEatOyzX57P1L/+16d/0amJhAvrHNz6mfKj7PIEY/NNQ/
	pmkGW26gIRvgAN0fjZjXZlf/pFpkIYyyTnEVTcJfROX91wwrFf76R5fGz/c/2C2jPBxkxUPctoQ
	wKTsp9fr1ildvnxgnxrukNdATy8EaayOwWB4Fmg/gp1DgkxVHfubPOy6qRM4iU8rwhU1AvJNUYp
	OxkWw=
X-Received: by 2002:a17:90a:4ca2:b0:3b8:adcd:d078 with SMTP id 98e67ed59e1d1-3b8adcddc8emr35804a91.8.1796891272015;
        Thu, 10 Dec 2026 00:27:52 -0800 (PST)
X-Received: by 2002:a17:90a:4ca2:b0:3b8:adcd:d078 with SMTP id 98e67ed59e1d1-3b8adcddc8emr35778a91.8.1796891271520;
        Thu, 10 Dec 2026 00:27:51 -0800 (PST)
Received: from [10.239.133.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b826sm2888227a91.13.2026.12.10.00.27.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:27:50 -0800 (PST)
Message-ID: <f0dce641-b990-4cbb-8ee9-b848fcdd09be@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:27:44 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 3/8] qcom-tgu: Add TGU driver
To: Suzuki K Poulose <suzuki.poulose@arm.com>, andersson@kernel.org,
        alexander.shishkin@linux.intel.com, mike.leach@linaro.org,
        konrad.dybcio@oss.qualcomm.com, james.clark@arm.com,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
        devicetree@vger.kernel.org, gregkh@linuxfoundation.org,
        songchai@qti.qualcomm.com, Jie Gan <jie.gan@oss.qualcomm.com>
References: <20261117073305.3854951-1-songwei.chai@oss.qualcomm.com>
 <20261117073305.3854951-4-songwei.chai@oss.qualcomm.com>
 <3dd2526d-9970-41ad-bcf4-594566c7837b@arm.com>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <3dd2526d-9970-41ad-bcf4-594566c7837b@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX9zVP/TuPgWpu
 nOoPPlSZkNNa6DoXZMcDr30yHy3WrsXms386pzkdp3ANdICEAFh2O07S6MYdXmCNyvxTwqfa0eD
 vAbqWi0RFPUfYvNS8xVLBkXvSheTOFf+1XGTsZIFbMpH81GUXBBod9erqLC6ZzRLCdK5cmDyNQG
 QlQHrdcxj/z/TTJYPD6Mx+K4YlFanIDXVpORpbkAX0fkHSy0AY5L/cZs9CzEb2A4RhEdAucnVWG
 8RmQwDHVFuminlUpn/XyGeWgIu0AuPnppq4PNHPGTm0et99kZnmtqjNWoOIQVXZXrKkOKU6Ffod
 oMKhuxH+64+5JS591p+FtMws/ca7ZEax8pNVikCoBlRzoz0Z7TzfU9mrdrPvf4afWbst8HD9U/0
 9MBrFShAwwhh/f7YYnxpv+GDsPgrgTQY7JkgdpJ9NMhyjiWCsOmDUyeONf5y8qMEcGlDx3xugIV
 N9Cm/qE6YxGmTYWg2gQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX6lzTzh5jfJXC
 jWpPHGm6X4JQKT6VfRIr7kcH4MsErd09N7GjzPNOIB4R3JV74mEjRHZteGNEfm8Sez7oj99fCP3
 d9vYOVi9wWvGa2A6/loMnsDLpo5XDxc=
X-Proofpoint-ORIG-GUID: cZtRTJ-U_-hOfIBTgb9I6Ol4819AlHC5
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1a6289 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=ZDCVP6VgcaMs57-pd70A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: cZtRTJ-U_-hOfIBTgb9I6Ol4819AlHC5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_002754_893751_A10D9D03 
X-CRM114-Status: GOOD (  15.70  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/9/2026 6:55 PM, Suzuki K Poulose wrote:
> On 17/11/2026 07:33, Songwei Chai wrote:
>> Add driver to support device TGU (Trigger Generation Unit).
>> TGU is a Data Engine which can be utilized to sense a plurality of
>> signals and create a trigger into the CTI or generate interrupts to
>> processors. Add probe/enable/disable functions for tgu.
>>
>> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
>> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
>> ---
>
> ...
>
>> +
>> +static const struct amba_id tgu_ids[] = {
>> +    {
>> +        .id = 0x000f0e00,
>> +        .mask = 0x000fffff,
>> +    },
>
> AI review complains about this :
>
> " [P1] TGU can bind to TPDM devices — 
> drivers/hwtracing/qcom/tgu.c:821, introduced by 0463370b7707.
>      TPDM’s ID 0x001f0e00, masked with 0x000fffff, matches TGU’s 
> 0x000f0e00. If TGU registers first, it can claim TPDM and expose the 
> wrong register programming interface. AMBA does not use the DT 
> compatible to disambiguate. Preserve bits 23:20 in the mask."
>
> Please could you fix this ?
Fixed with ".mask = 0x00ffffff"
>
> Suzuki

