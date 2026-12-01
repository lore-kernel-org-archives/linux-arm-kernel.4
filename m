Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB526606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 16:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RSjgUsoj;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hBBeuzHx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IDBOxs2E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=; b=RSjgUsojIG29Mm
	aFnER8rdnjo18XlcA3FMXDO5jy4TDpv+vuCeWjenvyU3mp2nUafma87ObncxFWDeh/qs3AgSKN0y/
	A54/41Hvvl4VQHYpUgCeMhgNxeLG7buqvBYYw6MVrf3H2tXBE2RrjbMTia5tanwk7jyuUtoLIXBLD
	0+Cxi1nozjhni2PS+gV8PlXcfsp8X6iXgi8T+75yfAl0r3XsoWA4aZS8jdH3qjrD7c5F3uGi397O1
	JglQxZ4wSngCoo47pUReP8aFfsC0D81SfGnG74gWygtOStwS+rhlUfApqgmDxZX9AkKZ1biAfq29E
	QeKs3Q3hYIePWVQAyCOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQwZ-00000008lPL-3Up2;
	Tue, 01 Dec 2026 16:43:03 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQwX-00000008lOM-2jSb
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 16:43:02 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6wql1451534
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 16:43:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=; b=hBBeuzHxrMh8lA+I
	0M3NXHWXiye7/zkdWl7r7Id9XwD458sRmH0VlWj367v+1on0XRPxHOH8sw3mTiw3
	3wTBo89wFw+EFT2GjmLjDhDRll4/wnpGPUL5vuyV9woIesONoINVR2X2GBbdgx56
	y2rTo+4AN4GVCK8CcADbNxC6e7Gu6WcpfPPznqSbFksLrbrpblIlo2B0OnrQE+u5
	52lS3eO6GtCRV+iL8up3sKcQBi8cTgdA4JWpxjHdAZ/3snUIammKDHZ80jhE4jha
	pmB2fEhdDrSEpBXIlkYoqP2LYQtvCjk+Ca7xH7orQwAzePSsSp8zuAN3b7BuOsmq
	riNZpg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts32rx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 16:43:01 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so487649e0c.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 08:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796143380; x=1796748180; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
        b=IDBOxs2EJTFdOzgI1IBWB7Kd9R8XPzr03S5I0xPL++eyUzOHpvUPwsrAmUerHl6YO6
         LKVWnUckItB2dD/OjkADB/Y6MUFXVXJyAWSjkHiRClfavCTa7tpmxnhH0cC6FHSqKeVG
         uA0kGx3SnG7AvKACfF/2SVo6ZRqGgLjByvzFG+k24GGHABjJsfiADnB8/bzB9UiBiKKF
         3qUi/6Gdyde7sFN+y+C8dw//dYMg4/mmiUj/eOl514UDIrAVbmqHjgwlsx9T+IXftODa
         IE0HkHwKM91yeqR7a5sxfSZ0vdfJft3BqFTjpTIMlBkDG7DRsSaak17JTq1+LwWE+a49
         dWtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143380; x=1796748180;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
        b=mlquhcswc5iz1i3Ujze9eifAKxVgPnTFPuVf4Kg3GNwN5N0Vj4Yj/wG5XutkYekzqC
         fO6LpqGuAjORrbB2FiX+b2b1lO0Ag+NHuqDVEZI/TB0k0hHhlXV02Ocs/Xz78CkQTf0H
         Ohem1syCM1q2nmrKcRz4WKdfqww/sS2hM0zEFi2YiDsLg4kcKCicmK95LCJ/lG/3cxZP
         UEM5tQ/dKnzTm6Wnn6Jw9jNS1XE9h2loSF5whg3kIAJzm/Hua2VVSF0rO9ra/VVbCXQW
         0bZ7u4zyNU4c1eVnye5UZ3/Gsv6vvaDHfMTymxJbfMKYFA2iazyuGb+B002DM3WToOB0
         t1qg==
X-Gm-Message-State: APuU4Z94LokLypoaWWd8M4BufLpSI/kiT82HCtXKyGAPo0Vfj7ShONh+
	QACvPHgOM5PjXX+M/PrFENnZFOTJfMMfVFJ3yDr77EkD39vlm+DZtRCoWzW9vAxS7geGIgQYoZO
	vG0hR1gtEgoBpnaUXQvbsukoES3yo7iYcRwnuw1Pic69fUHtJdQ+kGEOc/UyHcFmx3083JiaZVq
	5hLA==
X-Gm-Gg: AZFdTZerLgELM9PK4RXAeqLyXQA0Ia42aZoFZQ2I05QOD1GHt/xXNAYSVjgyH3Os8La
	cGo7u6bh25r4EtLK2klO1n+6t/ZGpm5E+K4a+DgPulajlRiN3NXyhtFNn82eh/tcATGs7GMLPrL
	3bhEfmF1vayRaNgP6MGM1t6GXsApHL+hBwBIoQsba+0Xm95JIU3ca6jQtf+twIIohQSakYISFyG
	XCp+zG00f5sIy4KYaHgoGfPinX5AnEwGX5kUZ6r2I2EUuPPbXzMlKjVlZ5Af9OQQOKeGNO+Nzaw
	ziy1CLOtlAlb3/mudcKOUi6HXg8gdg/Kv9LhBVItZHWFN7GCLpFxvKY7Rbg/K7DWTh6cN7+KpuP
	IbihaF0X7GTVzURlN5WT7xBE7Nc0Ub6pd+u4+BuH6WC7vKw6uEREYU3jmgkYFMDf1XC7YDA==
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr24495146e0c.0.1796143380050;
        Tue, 01 Dec 2026 08:43:00 -0800 (PST)
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr24495109e0c.0.1796143379558;
        Tue, 01 Dec 2026 08:42:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1257436466b.62.2026.12.01.08.42.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:42:58 -0800 (PST)
Message-ID: <b640aa76-98e7-4040-9605-c63d4268ea14@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 17:42:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 21/21] arm64: dts: qcom: eliza: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
 <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NiBTYWx0ZWRfXzH/lA8xvKbje
 bOe6+2oqUhlE/Szkkwe1Iu2xz5ZM6n6l1etuoKL+WqO5lAOeub3paEQLFr1+b+rzrme3x0Aj5H8
 pA87ddy41CAPSXg+6RIhc0oMKb4ShuvWK+w3TjImwylbvI/ISE3ot68o8tlPD/WlSanEV6zdFZv
 eKjQqdKfde0CZW+U7DDGY1yropogj6yATZdEg20D9UGLeNTsSM7JWQFW30x77DG6bs7dCYqFDzF
 kVSX6DQJbvgYKxEWkiySp5wflqVTxHYBEhK23S/oMMBDkAsbygWkWxyTJ0LVzynfus7DCCzp/Xk
 HKsjdAlKtxtj0f2+LO60M1vZZ8cyP2O4e4Y4ZlxURAnFHV9LtWY0pXQXLfX7GiMIcelmT3X9/HR
 qctQ8dgyI0uc8cSzpWJnfNCFKd0mITzGy9qL7a3Yl6OIX+5IuNai5rScghV/7a5k6sFZnKIzd1c
 CRzfnKu+v3ipPZS+h1Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NiBTYWx0ZWRfX46YNnw+yqygN
 JiT275cupda9VLp/UAO2BjHlZHzx5MqqKcl+/x2XBwK/wBcqtgj1gYwtLk9HLLPspRS0pooMKos
 85ZXGpb76RBbC7I/DhBgrsQm1/i3UL4=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ef915 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=jAy75CqWmSRsgNc4pWAA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: PwpWWkvQkkx8wP99We2I3UXks6cZWl0P
X-Proofpoint-GUID: PwpWWkvQkkx8wP99We2I3UXks6cZWl0P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010066
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_084301_839860_FA376616 
X-CRM114-Status: GOOD (  11.35  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 4:31 PM, Bibek Kumar Patro wrote:
> On Eliza the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

