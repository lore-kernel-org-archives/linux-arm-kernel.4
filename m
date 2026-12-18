Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1882606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qi/vyPDB;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LVRRnhYC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BuwV6fAu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XvdkgkRlJK8QxzRJVXZClty4MuZUP+WjSeSKR1RWDto=; b=qi/vyPDBrXoHDtcH1e0iO21lXI
	f05QnhfzAkOtS/4WPHfvwsq/KauSKyleMjOPMmW7XLLDeK4e+BhEJQtqxFqKkhsXqvWXxUw5H+60d
	MfPIPn+kf0fD0Vb+RZJd38gv46rFkPEr67Mfh54cuQG0Mq/KdF/10dSwdkMU/7HGzulSZAwwmFrTH
	aVoHegqc9e0fhAxISyTX57ERaNDLvVwyG59hTpdmNgcw5f8VUSGsliiUqutDqFoviuTAevJYkbHgf
	W5uXDnt0Cfn9khBKzpf9YTfqRNd9tdU29FE+HI2RhvONTTIPhkeSS66XqSOynBgULUKsY3ahOWu3B
	d8KoEuHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTFg-00000001abs-31RM;
	Fri, 18 Dec 2026 08:23:44 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTFe-00000001aak-0ItD
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 08:23:44 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7TG3189171
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 08:23:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=XvdkgkRlJK8QxzRJVXZClty4
	MuZUP+WjSeSKR1RWDto=; b=LVRRnhYC8TPFoTB9HW8rfEIulySn+jSmqyIRotpq
	J+d4gWysCrWbMBlWBqIRPPjsbyYqGjyx6CAe0Jh8yY4rOIrCFdcPgiOXCmLJ/S3d
	uS4eTE1QJhiCdM/tIseYnJAMzNeLreYjtVAihQYla2CqFTON60RtSLqg/y4n7WLl
	LcBHP2fuSGqVupmYTAgXZI44MkG9+Hlf42mt5tB/0ClvH91VenuKiZHYz64Bzo7U
	SMRoh4+X8MFu7WkmNC8WpsRA+9pZ5sK3t7LG7OtDuBmA3k9uSGoIGHIHuRhxst58
	0cV601f3OFI/StA93eBldXqs8rukiwooFvcpDKiwjgteIw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm3138uk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 08:23:41 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e82c0d587so304492385a.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 00:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582220; x=1798187020; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XvdkgkRlJK8QxzRJVXZClty4MuZUP+WjSeSKR1RWDto=;
        b=BuwV6fAukJY/4uAD3Jaix8zH/5HCeHlMZB/mQ0kHkmjushzqe3dv+1hmJxQUD12AnY
         j12DzVpI7sKeGxw3Q8xDHScNmlLS4qAAT16eAWpadxf9XZSOWyO83WXK7NUTBBzxB4LM
         2dTdgRRUvHuSTias349sbVXjuTgrqStXhkf154hT275p01YMpZomVVoh9oXDDNCz5Qb5
         H592fUHPf055G3uvJa8NhpvhbmrK2l8T+AYXiBjhw5P2UNfBlRKla6z2tsQ6/pDRi5og
         KVOqszridFsk1Z+ENwwrZu3lGSQAisGgaLgqpkJIK63ZOOhHnvaGMI7WoRRZ5MGwHtB2
         d2vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582220; x=1798187020;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XvdkgkRlJK8QxzRJVXZClty4MuZUP+WjSeSKR1RWDto=;
        b=I4n6UfYiQAVZHSHBbpxUgyJWbDGQN6O1i7J4UBN6p4mNULbMRnMpvLgTMj/h9M6gWT
         UZE3/uWQs0r+OfkbfoawUAKCdXCrnOmXM9xN5ax5e9eUvDAtBR5ROS214AkjOQHOPs49
         1+jIsOFR66KxUihUOMnT/aZAjgYBx7osEw/UgnB/b6U0mvv+QvCMDwGQfd5P1kjNPRXc
         gLeyBPcamGN+gT7FCyBB4vJN/x8I2rN7vT+KxtJlKMNHRfU1KBcqk+8IwJUr0g1xZznO
         cSNLEdTVXlFY1BRBBHExi42qm2u3CeJAgeXQL59Mb4/AHnrENSU+jV+9zG/7XoaLm42o
         69Zg==
X-Forwarded-Encrypted: i=1; AL+hErEQyoCxiLj9arKO38oqkyF8u8zISoJ6CY7L9RNXICY5dR0r6qkNZ+7GjdxClgA1gB8nZiQNCRgSxA07QX/MkNqg@lists.infradead.org
X-Gm-Message-State: AB4q+uFiZXunyo6Bpzv8Pxj8jVwLYIXrYLf0RjWOlJPLFX6rjXMYh3BJ
	N2jP1rJ0n5pZSbJ574x44q6aV9qqX8R8XNw/Vnn8E4me8UUMDJsbIYc8bH0Zv/kLhG9dp5yetm3
	BfZDTmWK9GLGoTP2sgVmkN9UISD3PEspSqMCMpaCFqRo86vlvMYt2iGI32kNVc6DjG5Rihw+PPy
	muyA==
X-Gm-Gg: AZFdTZf+H3DWIoMKzP5BZIHueFcMaIIzqr5Jb0Kf1P/Zm6076l231FDg0A4nvar7eJx
	MLu5E+Akde1d9SfMVYDUVdYOumX2WTahOfHq5aGhT579VHn2UgZ0p5qTnkNPG8NCLViOruS4piH
	GtH3vDusIJQELmG28ELDQY93ba+FtjKQuFU+6nQU9DXm/do7Rlldc8XF2O/zv78ciEeEN7vZxCs
	o3+4cdY4l8rcssPyka4i3ffLA4maW+zPJeNX5FuWItLr7zbCOyv2otAffGG4n15yceXuHMFf1cb
	6cRnHAU3w5aiitnP1T9+bSrTjB9x/OxgZmXI0X7H5mi+qfsfgUgl33hpN7XDmMvmPWSuQHD8XAV
	644cdVhlljMnaX0QfMLmZ6gBCR6T0wYZpvnnurYfzVBntHZuuKWhdL1App+sNOBr7g/klk79EbR
	8=
X-Received: by 2002:a05:620a:4448:b0:94c:998a:1214 with SMTP id af79cd13be357-94f13364708mr839432985a.75.1797582220367;
        Fri, 18 Dec 2026 00:23:40 -0800 (PST)
X-Received: by 2002:a05:620a:4448:b0:94c:998a:1214 with SMTP id af79cd13be357-94f13364708mr839425085a.75.1797582219706;
        Fri, 18 Dec 2026 00:23:39 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec982a2dcbsm7436836f8f.57.2026.12.18.00.23.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:23:38 -0800 (PST)
Date: Fri, 18 Dec 2026 10:23:36 +0200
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
Subject: Re: [PATCH v2 4/5] arm64: dts: qcom: sc8180x: Add the SLPI
Message-ID: <bix4mmkbhwdfbxugu3ijaimijmgokm5lka7edplkeqfyh4xpiv@jogi7uwx5b77>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX51VOTZd2fXay
 CFfVo0r98ainmB0ZlT20D7eoSZsQoeA9TriWbXF2LjpAKOTRcmwwQNvEZNhgmm5GTkkwqBUWr6C
 LLyx603mKCjmFW0ZOePc4QDm3Ch0c1w=
X-Proofpoint-GUID: 4iyGTlptp75wjoFOXiFjpe19GVGFwsPT
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b24ed8d cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=2EMTYWiyvM6wCbhyeOsA:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX/TnrW2MMsERk
 TIAo02LTT9dFOHFQ6YHt4kHB+r9F2C2fSZdZ98iXqy90rc5NBtT5R5txewJWMBA08rbHPUHezVS
 ad9LNqhW5+R+QIGiFpZgfauxzXpTUc56BERUkKjj3Kqe5p0eUckvGwQIbitqoL1S41cDXdZ17Zo
 Qt1brKMqQMVistsARXx8fmu5WTnsNjzAIrNzDYGAuHMejsGOvA2dFEHRzPkKAEA1TDtBRUCKAw7
 reqfhI83QeZsg2tdz263zoyaUis+m5ceIbNZHS4IVvJkCdc2y5jRGjHt9D3l6THWrTs54iz6clp
 l8VOpj8cMa4mLtSpYV4/creM6QvhYoB4s0K0x9MUgy4HK+TpWMjjyd0ARr9e7vueuPJ1A8I2Lwe
 ZtZZJh1I+nJc7OvB9fGaHaRLJkjboU/pJHuSc8SwRKtu6DuN9LhLpRUEu/9vASeL8+LqBVyG03a
 7HuQW2+3YgNd+9EJVJQ==
X-Proofpoint-ORIG-GUID: 4iyGTlptp75wjoFOXiFjpe19GVGFwsPT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_002343_000425_C5DF407E 
X-CRM114-Status: GOOD (  11.31  )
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

On 26-12-17 21:45:32, Dmitry Baryshkov wrote:
> The SC8180X DT describes the ADSP, CDSP and modem, but not the SLPI,
> which runs the sensors stack. Add its remoteproc node together with the
> SMP2P, GLINK and fastrpc compute banks on streams 0x5a1-0x5a3.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

