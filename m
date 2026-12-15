Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE93606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hd4OZ2lC;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+BaP+Qu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gO0hMXFx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=; b=Hd4OZ2lCLphXqDGAcGpyEDTJhn
	/HcNU/U2S1UMKAL97Lgn2GbenfHkd6LouygQwHeun4DtWsE7ii2i6xh/QduV4JeyheUdB0CBNaGRX
	Gmc7JQF28zNDWjarmHssPXFhdynRrJkagVqvsoc0ifQH08c8gEMHFK12gzqLMYK63q7SjypnCzu7j
	aCR/Oj4qLte4RHe/ImgH438tNHKeO6WVwXHsjV8CI1PwawOqX+4rj5dkfdk5Ih5vBMfoWdl8SWhjW
	EMrG3QG9zO8fB6fRsWjb2HiS4ayUe5MzUu66Ot0zNpp4b47VQwgz2wpFKowxuxJQJOo6BA/9OFhDU
	9vcK9vuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRk2-0000000AVRU-1pX6;
	Tue, 15 Dec 2026 12:34:50 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRjz-0000000AVQT-3azA
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:34:49 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFCJ4hb4164179
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 12:34:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=T1L42+60CxLy2+dXjz5TriTK
	MXs7H2WRi2rd2Dz69Hs=; b=Y+BaP+Qu0U9wOQEA3FCB06+hrx2TEMDpE0EZ0L3n
	AJylomz/bisp7RMJl47sQBoUUVNaOOJRviiwysdFWQiShoYORTW2RGeXIyKQTYmt
	WSDJn221ZufMnTa70vjXk4Stu2DZ+TsMJp18x6F0dZo83nU1BebYgNlXoy/VflV1
	W/ikzNFFbmROtGxVJEH7Nr1sLYfPgjvmfRNn3wq12T9bZTkTwFHzpKP81FVkevK2
	p+ex6mfoyKvRdWA6Zmu1MDGrJimRQh4VAk8Rm6FvUw/05E6t6fzTZfcJr4Gm22ud
	nM4HJDMXRKcqgYjzu/JO4KWkxj9rKObtwDiSdPEIBlxvcA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52ah0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 12:34:46 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55f803d850aso11468741cf.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 04:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338086; x=1797942886; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=;
        b=gO0hMXFxEUpvw3mlb3mdhTr6x3aNbB6/9ALowuwXLdlN/jXi7YbVGzvXjxCHvSr2sv
         VTHv4Z+sHnW7DczQBDha0JPjfplYWOzJg2dCz+JbtKaWlwlp6KE9xXyszHDGoKtOgjh/
         WhfKfxGF+AVKP5g5KT7YLEo23ejxfcfj9A7Mw3soCoRTaLlW6lrnAXeVeVO/SFnbcMLE
         nUEaj4mVgEkm1Y53opIeax6Hco7sWQiT+H8QTeLvrQL57hpZX0pSNKOCNPs8ZtCjf0+K
         Ynm+ScPJx8l9VKt/7rM0zb6Wd6W0S4wb+TW2DCTnsyo9Cd4UpwoxxdEHIMvV9RXSi8fL
         3MnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338086; x=1797942886;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=;
        b=0vimHk8Emq8WGWl2cbG3KMDlbGKh1aG560GEhmxdybGS62kmY+8ZAOPLqiuZEZPVnC
         wrWKkrUBM+JxVY2xDj8aAprzQC8rj85efy1HpUNHYMjtHP1K0NyT4l2MiebEY4DjmcYR
         s7ii1stABpdW5uNv80dt2gjBylp8xEjIiC8NuyVCHsj3j6snjePSDRXeNUHf1oLj1IUF
         B6IhCGeRR0hxSLfbLeauidHm+6VUbduLzm16E+4VgXm2eRTiNjHGbR27xuBBwFjGpr67
         9ZN15eTAO4NBvWvG6v3846mpX3/1lMDtHaMu5MgotMwwJZoLTH5Y4LOG7udBS3LCqrrv
         Oqlw==
X-Forwarded-Encrypted: i=1; AL+hErGqUZfRywIqlZYqfG176qSUnbglRNIor+vmzu0WtPL9cJ13efF5mTNkafuRNK68FUnVh8TDqbJ9toZvjdAay3Tm@lists.infradead.org
X-Gm-Message-State: AB4q+uE5xKmod9XntrRBeRRgVVvrq0yrRqPNRT/d5n863SuKbDcY+SyX
	JoHnZa92+mCYEqyhvu3cTFjN3eBRpsuDyIKn1DMwu5jKhmdjkkmLU4NnTDXP999KVumJ0urC3ol
	/t6NIztiRSoEKFtomCVPSkucRpYzW1pMPDKzcCXd3yZPy+c5NcuUF+AmJewPGB/itJrI9CS+zyE
	aZHg==
X-Gm-Gg: AZFdTZetBK8NLzrTMiq+BSYa1MaqU0nrBcY3yVSio/6MU3yqj4NHGt1+VF79HoFH7pR
	N4Y96FjRGTvy5Mk4bCyiz5O0P1lZNAHX5hrSBtoZbsLdNBaLwPnOs773VBncUYqEA/YBgcDoj9A
	pADuREO9o9PkhoDsJhxQixUaxu+y0gNi0jM1fj+CYCzQ4W6j2FsvSshj6fV6zmMsGdMOqFE8uCg
	hQHh+NKkIqvetjdglJmZOXdEeSkcOaXjndicjepqUELtuPFHYOwwuZpvdqpSPth4LRXrNaJWBqI
	Y7Ow+6eZIIVK3pf2ZCX/l2P+K5x8YSCW0ZBd8VDGO2aI7njsuLHg84XMkueEr82FIYSdJAz7FEc
	dMhJadDoUm1kO/B0ytVCXzFlBiPcJa/z2S5AMf3MM0qWXKjpYSQx7OeTn/niNvRG2ZF8sANSUlg
	==
X-Received: by 2002:a05:622a:a582:b0:537:5488:de83 with SMTP id d75a77b69052e-5602fe02d23mr37627391cf.54.1797338086053;
        Tue, 15 Dec 2026 04:34:46 -0800 (PST)
X-Received: by 2002:a05:622a:a582:b0:537:5488:de83 with SMTP id d75a77b69052e-5602fe02d23mr37626581cf.54.1797338085400;
        Tue, 15 Dec 2026 04:34:45 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm72987875e9.3.2026.12.15.04.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:34:44 -0800 (PST)
Date: Tue, 15 Dec 2026 14:34:42 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-crypto@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v5 09/10] arm64: dts: qcom: Add initial Halliday dtsi
Message-ID: <wo4scdztuqmsdrfuiwjkosyxo7jz3pzzg3bkpbt2nqf7f3gemb@kvf7mstd2gkc>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com>
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2133e6 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LhRocqwud-vUSYytIowA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX1WhgP6rJ/0dj
 4hRxPTHfvtJ8NiTC1whswfs17FoKF+dQOS21sMR3GcI9g+UkMK7951dBGgxtJTl0ZbkoQQ1hrfG
 pGQR5YPJOBwoxxKiSLARCIgr6fP+HVxsStoQmLq64KDEiFuW+bVOm0mxOPyHh9ed5vDYoFG0Yvh
 X2ZutDrsElx4PVlpU+P5v/afgLoxbMx63tJ1ZICtj32DjdSQCWc2wK5VnJHxVdc4U+D+B3LnrhW
 oN4z3M+aY+Pa/cQPhppftCinmtmHBYP9QNt4MS03IKwmg9HQnUyum9khF15T8LuTYwAEpMhs+7m
 OGHlJxZjHcTEgolmvjiWze3C35LmD385TOou2XiVPLmr26pvNx0oIXSxn05XG+M8+843v+i0R1U
 XJVVqVB9L86GXgUUCLpOKbfuicW/0LT4QcPnwi1nqYZ4G4XFnx1QvgujIe6CK+49qy23amkkICg
 DxOWpsttwO+t5iyVLEg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX3Vt6cyjv2VKv
 6JaU5hnJnVm0vTnBiBEw0Z+wmcHSEXeaOjE6zcEIY3jbTZWgYbyCi8gofvwNl+9YO072c6Xi7kk
 H2EOBw4Qqz7lX4D76MfbZDxd+EX5Kfo=
X-Proofpoint-ORIG-GUID: 63uesMeNorCy22oO5liwIinEJIDDCMtt
X-Proofpoint-GUID: 63uesMeNorCy22oO5liwIinEJIDDCMtt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_043448_040437_31755F58 
X-CRM114-Status: GOOD (  13.71  )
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-10 14:20:49, Stanislav Aleksandrov wrote:
> Add the device tree for the Qualcomm Halliday SoC
> (SXR2250P / Snapdragon XR2+ Gen 2).
> 
> It describes the CPUs with their idle states, cpufreq and OPP tables,
> the GIC and the PDC, the timers, SCM, SMEM, RPMh with its clocks, power
> domains and interconnects, TLMM, GCC, SPMI, the apps SMMU, USB, UFS
> with ICE, TSENS with the thermal zones and the PMU.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

