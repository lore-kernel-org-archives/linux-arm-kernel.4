Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48796606A331
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 14:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ElG9j5rZ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NCIHwS4S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MFyd7PpF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8iiMBihP2gU8msPHomMi0yxEpkeYsix0eLqVthj6DSg=; b=ElG9j5rZX+xXQ0
	lAxa7PN6uzgggeKuEpAZreUU1DGBMcCeqoYXQmc1Ruut8tHZbD6mZf349wG5jOfomOdXlSAGRbHQ0
	+cPiU4u1NwQEILDrLb7ovkU6LKBWAkGLywNq5XZlyy6NeyCwoqExvINSMzWUCnVH/JYA9IE+p36qh
	hcPD71R5Wats6Bo3KiICG2xgHKG/Ie5jBcARpvyAVy00D5Ju4HJBclzhtSujACiYOENoTC/cH7ucc
	O7WFehG/Zh5A8vayVPeuXT3qn1JolV1EuiUO8KgsTd1eUeT3owUqzlEcY2sB2iGBAXZqNqyRMKDr4
	Wfk6fi2D2pBPRDLIHkhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYjQ-00000002kvf-2GpQ;
	Fri, 18 Dec 2026 14:14:48 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYjO-00000002kvI-0ui6
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 14:14:47 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBgAgG1084964
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 14:14:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8iiMBihP2gU8msPHomMi0yxEpkeYsix0eLqVthj6DSg=; b=NCIHwS4Scd1US/8U
	VjDuAUqK9bG82ZdZcjY/uTSNMqu0WcwUnFKr8qwWwH9HxvH5GpVO9W6xYK+7bpUr
	GehPpl/RYF/k6e7/12rhOBNSjY0MobBnqhFxDpJfUvfFT7dyFaMK+V7NSZLFCKy4
	/FsOvUWiZr6HVA6883dughnKUjlBuZmNcfamJE8NljMzLBz4AnhBahV/Z3/uoFbf
	As8SHj0CGbXdPwctjitivU/aX0Jp+HB7GgEpehyHTW5vi311nmVibCaXSdJIipBG
	sKTgy3Fxlz7AK1vYou+hyxih0Br4oQZo3uhXcmvnszKe00qNXpikrlRvBfqKjzwV
	yfGBCw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hc3mx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 14:14:45 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so138287e0c.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 06:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603284; x=1798208084; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8iiMBihP2gU8msPHomMi0yxEpkeYsix0eLqVthj6DSg=;
        b=MFyd7PpFmykhNfP4pZ0xftLWB5DTP1wYIw7BZP3Vv+/+X+9Yl/Fy1U/Kdv9Y3izz3d
         j4v39S71XIG8dIe34UarDTirJ0dwx7as4X1ZgHasJF3gvov80zss1K2mIPfBRpSyGrVG
         /eI58E1Wp237RMz2mAG8SnreoQFbYxRQi0e7K2mqRLMZZq+hPO6Lxe3Qe+yNYnpDwlc3
         yX/5AvLTYkiR3tKZWv9j3FsnmlnDZd2nlgyNwLQezN1wHtUqESD8DIDiHEFHhYLPdqWj
         2bfGzO9QFGNQyB5PNzNeAJr0YbMh0Z0A5O3rn3bJLyOOf5AjJzZZGkD2ZPtYeywt3CYs
         tPlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603284; x=1798208084;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8iiMBihP2gU8msPHomMi0yxEpkeYsix0eLqVthj6DSg=;
        b=a1KxsPQItj24AJMOPUFNmjz3ijm8u7NOvJW1P/mX3GgnayIcd0dUE1cE9IGCF4TvMe
         GPCcqXMlXaurzU1QkvvJvqjejTNWzU/5K1AGcPU/5u5sQwNtNoKvkWYGOGNYflRGXOrX
         saB+FOuM4eRyke2tUMLPMB8VuW3vdZoVX7/q8kahAfQf0HULdWwLKZrgodh8ZDuXlGg6
         F1xp6xJOopFUKCO7xhUhipnnjRVEDftfE77+dVwmtTpMA7HjuCMIxDHeVXmTM0P46pD7
         1ZF1fx1vh2khDsQvLIkd5WzzX/FBueK2qObY41EWV6rsS4yW2J5eolF6gOdZgJ0T7KcJ
         XOIw==
X-Forwarded-Encrypted: i=1; AL+hErHeJIdKyhGB+YcwgQ1rl+bPzTV3uGRGgi8AIun/+7Ab7Dh1WK6Y/e+466Zhf4fxR3ZAVURn9OmdgJu3kZlULeuL@lists.infradead.org
X-Gm-Message-State: AB4q+uEu5RDUEQ7p4EDnb+n0JcgODLuGY+jr3APEKBtMZDxeIqGg0SEx
	0xitdzCJhM4ekOA4D97vf8+/Y4J5fcE62uCVV8ze69M6nANU21U/PSs2qLqANAZ22ud1MDlBulR
	I9rLSuPrPRmLIepGj2ZHAFH4IxGDc9zW6TvcGcFtCfRqsZ15ZY0j3RpPmEG0xsNxXxPQGuZak+3
	VkZA==
X-Gm-Gg: AZFdTZetEbMIPfJbuNwOrPfanlSzITCDj+kkTML8Q4mJPdlwLfhZjFcvYjb/3scFsLX
	GgHK9LSbSCAw2fMV5V0fAorC53eAPIP+5pqmrhPX/15wx3FG5H3qPPo1Cd4lugb9wv/0fdQj59Z
	eF2Hu+CmU7Gj/8Wogpgs+yJkl5+jC528jc0G2oohsPZjU4mNqsg+S9q/96N1hEvABHTIuivGTxh
	1yCWUO1iRug84VtLMqgxwFzgwhKqIhYqkLFMUiUlaTT6vubn9I3H+XUD/mB3NdBGVgt/hM2InGc
	nUz2N9Z5up++wkoQFVPI6z/4ohfhX/bKBtrw5DW7T99BNYo4k16FSTEzFcIUWRdNY5l9w0txzTR
	sVVCBlukxkWiF3+hhBfdULWEbDduGTlWroauX91ODfcnPfkU24pElUH2+vB2lel4kgDx/QHjGMx
	9+FxMWQQ==
X-Received: by 2002:a05:6123:551:10b0:5f1:be08:f35c with SMTP id 71dfb90a1353d-5f1bfab4521mr3116310e0c.1.1797603284404;
        Fri, 18 Dec 2026 06:14:44 -0800 (PST)
X-Received: by 2002:a05:6123:551:10b0:5f1:be08:f35c with SMTP id 71dfb90a1353d-5f1bfab4521mr3116290e0c.1.1797603283922;
        Fri, 18 Dec 2026 06:14:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56be0a56b4sm62748866b.31.2026.12.18.06.14.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:14:43 -0800 (PST)
Message-ID: <a0848da5-56cd-43fc-b1c8-76a31b2472ec@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:14:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] arm64: dts: qcom: eliza: Add CoreSight debug nodes
To: Jie Gan <jie.gan@oss.qualcomm.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261209-add-coresight-nodes-for-eliza-v3-0-27c6c426b49f@oss.qualcomm.com>
 <20261209-add-coresight-nodes-for-eliza-v3-2-27c6c426b49f@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-add-coresight-nodes-for-eliza-v3-2-27c6c426b49f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX1oWu4KkmpzQb
 LrO+0YS9AShbfkmeMz/2L3ikUqEI6yxpPLjweSfpCTzIKOrMP8I9T8su15GDqoD5GZa3eLiXjcF
 2pncxIrDAiGOMuoDATHPZZgoG+33JWvTnZ2AAiKRvSWm0/IQ3vgnmNuSjOGheN/QgNDaEsLTEoD
 KjJm8F0fm2XGO4JqGZza9d3ac+bft/sCTphjNafYQM1zk5bHe1U5TWecE+XD+s+Z8URfT9Pxkb5
 TTwdIVLGIQ3eqqpGKi5zWqXFzOhXBjYi9fOod9WhWbjncbsYkrGWPLV0wfypiZ6GjgIGbgk/n4g
 DMtDRB8toUoe0u5nwp85NVXgcaxWIhafyj3mj2IlZVtTmaSiRcbBWrN464QQl7CLfqdnqUmO6jd
 5jDdfum67trSyCHH/BlOxL0O6DkIQU3fiu9k7HwEnkwfJ29nl/LmnnOiC78Rb/m1oLte41GhvLA
 FP8ua7rsDeXdzS30uyA==
X-Proofpoint-ORIG-GUID: 1OFz0V0H_Hjfu9svP6IIbFvnTBIcbZLS
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b253fd5 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=wkgjK99CwNVckLCYi8oA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX1kH10kcFV1kJ
 Ij4DyPYD82NeSm6e+hgl6uz3nqSRxjmitHFEsUNDabCy4tgR+k4CgDKruILXJ+a0U32NxR164if
 wzyx8yKYiG+KSfT7DQxdzt0+MX8gZvI=
X-Proofpoint-GUID: 1OFz0V0H_Hjfu9svP6IIbFvnTBIcbZLS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180056
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_061446_400619_9E7E6CC2 
X-CRM114-Status: UNSURE (   8.89  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 2:44 AM, Jie Gan wrote:
> Add DT nodes for the CoreSight debug and trace subsystem on the
> Qualcomm Eliza SoC.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

