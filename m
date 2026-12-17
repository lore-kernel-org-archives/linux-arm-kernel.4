Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3996606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 13:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cH8IJb0/;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlM0ZhLK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PQ87l6EQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0jB6RKl58m1Sz3CFMGyW6ZbL8AF0aLk+4MpELWG1JVE=; b=cH8IJb0/za37Lc
	+ZvqiMEcCf1G84c1l/gsvl8UzRgkkSudufzeRArKnkWgPmML2kxGW0dBF+XYYW5ZRcrBdy+fxFCke
	aU/W7i1RVwjsnQAXsPOjAvbzB2T9WnvwbhfUgD8rPKANn3z4w5NKJ/jnwxL0n5TI/ShsqmnoIWzcn
	qFwbxUm8eHpzwMPzbCEUv9Dv3nsa/X30SVISw/ALutFbpvfXTc5s5b9Z6m4IfWvyawuKh+v7uNFki
	Ml5KGt/w3setSZdL4rUphOZykzedVBotIm13fKn/+YZcthD0rZp7ijwoLVUg8ZYnipBAGxIAlVuZr
	OvyddBS+A4QqW2xi62IQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB5v-0000000Gp2p-1ouP;
	Thu, 17 Dec 2026 13:00:27 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB5s-0000000Gp1z-18cR
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 13:00:25 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQQfg3289233
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 13:00:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0jB6RKl58m1Sz3CFMGyW6ZbL8AF0aLk+4MpELWG1JVE=; b=ZlM0ZhLKSBWCHLsS
	P/LNhby9RD5VM3aby6PhSSFIxHg2PwOXx9EJx3CQhXo5wgGF3wvbkLgmYgZF5xsV
	hCh8jzBv2xGuDsBKbSEMCz97JmkocQRCJPIKqUtMBDGTNUA13vsXpz9VL/8cTx8C
	oPfMoCO8GP/DCBcU3rjJKlyzbbrVnnvZyrJy+ZoG9QjEUSpnyc3avKvknyAeUs9Q
	dadQmJY+5Oa5WwtSWcSN6JNY6pKdBUymdYIVnVie+AFt4rPw8HlX+s4LfE8Dsxr4
	ra/HbhDH6Z07wTGisRP/DwVKrtC9nnv4zulwZlH4aOS5CEjdfJi5ATgx3Sc7SNYG
	xO9FhA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yh8vd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 13:00:23 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55f5dd405cbso1976161cf.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 05:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512422; x=1798117222; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jB6RKl58m1Sz3CFMGyW6ZbL8AF0aLk+4MpELWG1JVE=;
        b=PQ87l6EQs3OWtYzxPeWjRBLT+bzDi75VvgxwDjzMcLHC9yJ/Vy3+O6IVbBrKpKV9Cl
         iTLF1vJeCs3y9Nd4R2yycxkZYCyrt36hbK23DtHsyqQK1A5xMUh8p4ViCn9IOAEgflo+
         xa77sTbXjEsun2pJwkobpvNXtOdFu8wrbULmSekQzxpHwL67m3VlWtal7KCr9QhCLc5j
         697zGmggz93K5KLvN4ecrcZgg5fEm1kahljRG20HJJlcgOh8nhmnwjq391scU+0STf8t
         MGWpuhHKjn73IMAMmA/CTW6sLauKz/U2K/hMeTUilS1fTlykmp591whsY0ucBGaQImzS
         EVsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512422; x=1798117222;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0jB6RKl58m1Sz3CFMGyW6ZbL8AF0aLk+4MpELWG1JVE=;
        b=ZzHDcQkEnrB4aMfEnJd0UNE8iSXse0QTtykkdPgMKiIj5mvIUIgymZR+Q2ivMU4Urz
         VtRaVwYCgnVUIAUP5ECIXHTFm2YtEZYZh1fVSbWGzxR/5dYaLm5J0jZsBIFTIN3CSffu
         o03u2ysKnodjwb7BDU5/8Clggf1xf/RFodQLYbwHdgOTJhg4dukq1b+prqLDEdwPIkiO
         /GkuPyBIXztqgXrl2No14Ed3m/+ANQd+i8jssSkFM0/uV7R3E4/7fN7EQhekoB6k/OGV
         RfrBt4gfV2xhJsSKGq1UmG8mRA+QMFP54XPJQyT4XNn+NhY8om3BrFyQ6JJivTRUb2f6
         wbLw==
X-Forwarded-Encrypted: i=1; AL+hErH41lAkXjUDrgvTghNBhC8ooJBYopsUDgwsOKpWAQrKnzsCHH9YGjUVe1M8peqyyPwjjEq/987NMsBk14fjsjsR@lists.infradead.org
X-Gm-Message-State: AB4q+uEsw42eAdVtT8jC9Wy+rTGpvfWxJ2109PsL6PI51uvARiEr9R2g
	1NmM+wTpwUlL8HVcgWM/2qMErey2qml4j6lRah4a1D05uxru6bSnF2O65EaS2FRqji5X1XlC3Ah
	LxtTQz3oD9HtaQlgSYEqN4P0EhDCFZXWmkkQ2dvfyRFlEkK1wcNgABcK/zd0i+sfI2vUwmnjDHk
	i5OQ==
X-Gm-Gg: AZFdTZeayUUhefMj/z/hHbq85nZXCEWgBivhHmVrtg9gQ796DHMjv5UCRcxQhIL68rd
	mcbbJx8hgWcngABioxjKjP4imWoTUMMlkyk8gEKAGhfBcn97hiNIc2XrBXDnFsGNa7Ur5QNzr+A
	lF4py3ZZqD+mRFA2PJ+q7VBuJE7juT2+RGcmcYTn6nosd5/vv73AAbJ4UilFG0KOlmMcXDKIMFp
	iIDjBsTPbfkbVXhIavqHUO4mfAtLD4ptGuM/OeHp1B7TXesCemh3YgDwHmoesLTVX5kU+JHbArB
	59T5WKYZHDEwM6cvjHj3SURRu7eqKufXWM4bxSIhsxIvy3NmAHk/fT/VtQeSR1mzZEI6ZXSgy1t
	nAUgGVawI1sniKdIbkt1uQKOp6HsdkctCA0Z45zmgtgN1P2/fsgMhBDctzjMGrF++ngtS+DE+FC
	mmYFFI6A==
X-Received: by 2002:a05:622a:8353:b0:560:4026:fa88 with SMTP id d75a77b69052e-5605086dab0mr27456911cf.2.1797512421720;
        Thu, 17 Dec 2026 05:00:21 -0800 (PST)
X-Received: by 2002:a05:622a:8353:b0:560:4026:fa88 with SMTP id d75a77b69052e-5605086dab0mr27454021cf.2.1797512419799;
        Thu, 17 Dec 2026 05:00:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f0030bsm167536466b.82.2026.12.17.05.00.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:00:19 -0800 (PST)
Message-ID: <099684a6-d121-4814-bf8d-1b6a5ee832ea@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:00:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: defconfig: enable the CoreSight ETM4x driver
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261217-defconfig-etm4x-v1-1-f4b32cf52fd2@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-defconfig-etm4x-v1-1-f4b32cf52fd2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23dce7 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=MGFXocrLrzF6y3C1hHgA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfXwjKkg0hIuDI9
 2tQAEF1HjHdMtmLiTYmIC82Tv/XFXTdp6ms9MiHDUDUGDAmZ0IV7Tw/MaZwH8Xe1Bi20PHldAVu
 P65/3hCKaks8H7atVAD5Nb+vNNsAfww=
X-Proofpoint-ORIG-GUID: xgEqHBMTWoW4GyJ7axQOe1-S_KCKWvLl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX2cnaYH9+DWBS
 TEuayekbTBFQ2aQTxpYGuQIVRIwOggAN+8DYQ6CohnOzgkifAcDky8wMe9Xo2bO3GLsJxUqizdq
 S6/ZMqJgjlDKFkepTw/QWZloY+NvRUaFjfORjEJIfHg6MXiG/eVJK/iSA7Jme3eM342aiFcc5CB
 /0OYl0CK38foSKSMqp+BXoT8VzjSVAf8S+zDasiXytGi3q0OyvuQalirT4uXxlzEglFOlWGuT3p
 tpFE3higxrKaZ6TExEv0tDwmoaLw9WSoiAgC71H0dX+D++Ai8LND+gjzbhh5Wvp4ruYAhKwDHKo
 +gcVPsCgD+prHMThZRWtdThcK/mL6RwS/23d+5qR3zlkQUpCmdxW+RAlUy4jR4AAIh8dHe8zdnd
 2u3aK3zLHodfJnWd+APIc4fljFKHbCRuJpG89OY3LOctfYB/sOwGmWamiIbgtlBJ6IPBM3Vd+W3
 H5a/TCXbs+sUBI4YBAQ==
X-Proofpoint-GUID: xgEqHBMTWoW4GyJ7axQOe1-S_KCKWvLl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_050024_319467_C80FBE2B 
X-CRM114-Status: GOOD (  11.86  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 1:44 PM, Dmitry Baryshkov wrote:
> The ETE of the CPUs on Qualcomm SM8450 and SM8650 is described in their
> device trees, but defconfig doesn't build its driver, while it builds
> the rest of CoreSight.
> 
> Enable it as a module, like the other CoreSight drivers.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

