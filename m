Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D60606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mITDkKDG;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpXgNiZI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Io20j0lL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HCz0GP0Rk8fWFDheB8m1Ng/4wnV1AepDnQd5YszUQPE=; b=mITDkKDGaIo8qR1iyqt6FWU+lZ
	xtVw2ngCvx4ZRhsbJE/OOlmBnWDeZXCnlJt13/yG183z5B0BQLEZYveTDplORZEVdRsv+2kYYwUyv
	gVLOzAM2jmHrKbYelJjytmb5lTTEAZ0nWAl0TYxem0wZbkl/+REoJhOGVbpB63T33y0Vkt42sr9tg
	ugTn+I0kpAHonhFvx4gbd/4vfF/ZBt70soDiY0yRSpbmSOV176XUfUTcBAqREr420l6i23Hyu0MNs
	oNOKhvHkBj96euKXCmEhiKZ7/Aa7t4qOBBr7OX8yeS66nii9KH7A6UgJ+nmHvHsfmQfwtCCGdgEUX
	F8mLx5TA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTLy-00000001c2Z-1XMR;
	Fri, 18 Dec 2026 08:30:14 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTLv-00000001c1o-3SW0
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 08:30:12 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QE4q3126378
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 08:30:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=HCz0GP0Rk8fWFDheB8m1Ng/4
	wnV1AepDnQd5YszUQPE=; b=bpXgNiZIjeTY5LzuEMdrRxvZc/XkKengX6hZLbWC
	BmRWGTYnE06ui3ezLIoESYkm2M4dmIRcK7kaqCFI2pF5vIoYCrYPWDixhqaRiSt3
	DDUU3RoKTTeMabGSN+W0CdqL7+a2F+8U5ixBWSPyoJH9IU2EsNrfzeqR3R/oUGmg
	v4Nl7HYetzDQltc/OfdXSVAvH07CwUaD1hydSoLTnZVH5OjXFlVoCikTQsT/0Ub5
	7LD/VNuUp0i6IclAkSB8S5V3qhcRl6AvfqU9yQ/H96DxpaPO0M7jK8FP2YUZCMQ4
	3O5DeJDPTQO6RB2DUX69SMFIL1JtVTk62PoIgkpI9clYpQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8g0v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 08:30:11 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so366042385a.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 00:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582610; x=1798187410; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HCz0GP0Rk8fWFDheB8m1Ng/4wnV1AepDnQd5YszUQPE=;
        b=Io20j0lL3hPyymoV7nf8X5WC7KhX8aXZ2t2JvnX2mhfT6jS1dkYhxDgqh5avfWq/WN
         TRb3ycVIXSYJvlDVCokVOgXvLRQ0RTPMz6D2GqJokomo5OEyJLL3AJQ2utgCo0sF/E5z
         wCdMmmaN1VLRuJLv4+1syAIWb/jhTnp2Rav/o5yuQek66E+7RpC9FpMFv3CTmcHJ63E6
         GBYdKHvK8jdyWNK9cjxg69vKtW05A/eCy14rX1rtf94BcZcBhEGC4eXtodqHJ/rQCqDA
         0ypTp5mEo7qPvfQePqwM+HcbhgwFXu+U5AEuFkfo5OWlJDbbupTK2M2VlgjmXPeUuk/F
         m0Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582610; x=1798187410;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HCz0GP0Rk8fWFDheB8m1Ng/4wnV1AepDnQd5YszUQPE=;
        b=HgnHNpqVKelZW8VKUI0UqLUfvNvwaYsy90kk9gW6E++ZuINmUojO1tkbAGoiseHCRt
         2moSHA2PjYTBkQIdItUsE0Il5V4rNq3+1rHcgVeWNgn9jVWjr6GocBq/xTPQiiEhb3qG
         fjLZWNDzbA6RTSEKgA0YLHoUyL2UuHZq1HTtAlVZvlNBGL0x3c6I5vIe9eNejwuc18/C
         JqN4SuxM73AuKtXcafOf3QBphIsLO5MWDhF3VpLQ1AcOB0+kTdN5Ho6Twz76ogA5XWeL
         XX4jFKQGyWvSi41MWxnPQ6ODY4JBE8RQciMQl5JeB9J4FAqVBHo6y6WcfNzkem/6F2gg
         255w==
X-Forwarded-Encrypted: i=1; AL+hErGMLmsxg/A5sEp5TcxAN3xxlqwkV2+3ebkw1WfysKOWgs18DOQUimBRW0+AoaOfVE4/vxWBTXB/UDt9NsTpzks0@lists.infradead.org
X-Gm-Message-State: AB4q+uFRIVRfjlzwOaTQKqQuKxqLhYuvAHnbRjYWSkQw4c3HlZmRQgpr
	syFJRFsfVtmQrieZB0jTAFnOEhungOCVYPm3/g73tZ772w1txSxYt1e6ZlSFfhKx2fz5fC9fmJK
	dHAapkkRu3iXDiQRfcsXkZqME9WiSjRbpzIG401HjpH19Dodb1EJaBNFarzfLJA9LKeK1Xf6H60
	FOWg==
X-Gm-Gg: AZFdTZcyaVRbS0c5huxXvIitip90z2Ux0JClvhgsYIJf4xooHV/P5qKFwCIlW8wliUj
	k/WffrYoxTNYXl1VNO/OnETLnvLczBa4fuovA/CUsXnk+/em/txUuB4SN23Waz/E8SNdSR+EelC
	KPshotRQIMI4GyVsHAl5byTCF/nccaW3hSCrGfAsaNI/saKwtEpGwo5Nj0UW49yigsvVBTI5Yis
	BxLqoyHJ0C9PqHeBLlj6Wm52R8ngHhSuUP2fVNd+iErnaJXkX/8U4YPF1hpxvDfTeq6qKo0Nsvy
	NKPjbM+dJCTn3O9FamrS0e8AkZjxKojjhcllm4alGTuVU+ddMR4FPgmI5QoENcceO8PjxhXeAbz
	5cTu1ESLwQsa0hTWfUdN7546VWsR6IKTT0R5rLbBxiDqduj4D5hAWsRRtNkMyUL1m7v9haVt0WB
	0=
X-Received: by 2002:a05:620a:2410:20b0:93e:84e5:3c66 with SMTP id af79cd13be357-94f126c8195mr603345585a.40.1797582609973;
        Fri, 18 Dec 2026 00:30:09 -0800 (PST)
X-Received: by 2002:a05:620a:2410:20b0:93e:84e5:3c66 with SMTP id af79cd13be357-94f126c8195mr603337485a.40.1797582609022;
        Fri, 18 Dec 2026 00:30:09 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36fcfd3sm36136515e9.1.2026.12.18.00.30.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:30:08 -0800 (PST)
Date: Fri, 18 Dec 2026 10:30:06 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 5/5] arm64: dts: qcom: sc8180x-primus: Enable the SLPI
Message-ID: <yrhmujsd4hoevrhqng2bbjscni3ya3j45euwf34j6kikebr2gs@4wlbjoqt3c7o>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX28jrLAiWRO6X
 jOu29mcDFOGn6WytRFQytj59OLU/A0fEmwfCq4bhdzlvDL5tWEwCFDJXzut6HGYrFJuCVQrm8Kc
 wTwx4kgAVuH50PRPgiNRiO/hj/cz5p3hY5VCNe6i9Tmm/VfloBg4720xJxAImUS4Yk3HzMaCBy6
 6mysIBeIvnco4ELmK+O6MtErjZOelV1Es4nbDUUh2KtLLreq1U+kAoptBO6x3INOB0Qjy6dO/68
 iQUyRPWNXh7N4z6xL3x89qqs8Ra4eNpDXoh6W4TzWg5Unp0qKW9jJhQ1CinMv8WPse609v6jaj/
 6I7Fiz1dapXsq4ilDk/7qRueFOP0ooGrcIrkYAKAIOKgHb7NU2cLyhPO64ql5gjqmYv7B9NdQ6T
 8p82okDDlvSf9DUHd5Kp4WYcWdx089+7EoP/JpwN8Qi/+jGXkzj/Y8uT43VTf7wQ5IhbXQhflrd
 8fkr4MUydTjWTH5A7Zw==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b24ef13 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=DXypsMW7Ghs1V92OtA4A:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: wO0a3qptmx_C47j_5KBZTnarbgQUeVsR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXzyBoxVnZ3t4+
 YZV2OZNycZlzUi/SFqFoQptSYImTWmXNeMXHKE9WmTn1DARL5aRom63QQwTB8NWyRGEUKkhC3GU
 fFYcFfxNSOMlafq7V24cXhu19bQwTqY=
X-Proofpoint-GUID: wO0a3qptmx_C47j_5KBZTnarbgQUeVsR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_003011_883648_702DE040 
X-CRM114-Status: GOOD (  13.08  )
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-17 21:45:33, Dmitry Baryshkov wrote:
> Enable the SLPI on Primus. It needs a memory carveout, but the firmware
> is relocatable and the Windows packages only ask for a 20 MiB region
> with 1 MiB alignment, so place it in the free space after the GPU
> region.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

