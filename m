Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B96E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VQfiHCg4;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Be5rt1Ct;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXRhTb8H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=; b=VQfiHCg4D/onygIKNWZefM7t6a
	Ua0u51vovHKJzzAHCAELup9TBwjmoy5sDusNGdyRwiutl4/1eSKyjyj8hyl1t1hB0JzyU2jNGW/pM
	77+BKxv8lGwIia3h+PH3drwi5040slXlRyN4xTgsuXly+ObLLWXuI/zADpci7hAUqMvVw/oe1SKkO
	QKW5k9pDCjKmy3fv3veLj79tt3t/jF7KCnMzFplWV+BJqPImhGAwDNHFpUhAJLhlLP9aNbHM3Eipv
	ba/2S/PAch5f8FoJFe9iX6VEOb7F64HX8nfq1Z4cRpgTu4y5+wYHr8lvi2UT0ueG8Q9m+tBx7nxSb
	P5SVaX3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRl2-0000000AVhc-0ss9;
	Tue, 15 Dec 2026 12:35:52 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRkz-0000000AVgh-3KlC
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:35:50 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFCJdHJ2476044
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 12:35:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=69l6DqigmS05FxVgit+kjl4k
	Ze9qfeDJMhQ1Uj1GAKM=; b=Be5rt1CtA0GllWlsko9JePV8HkTrEJFutFRxb4Iv
	UUwxKC8K4eAtYL/9TkL7UzZUcngBdVQiodAg91AtnULqbVm6xRgJvX3+PTQGtNh8
	yg5xL5IoSF/9Mf5ZP5YbovRh00OZFhk4t1ql3Km2ISoxITLEl7Kka7jsfimtuI03
	teG+qcDMCeRrgiaTWrgSTLpcNthdIl260YLiAjjMVrOOFanzke8jfyVblwREo0S2
	kS6W5JkRTO7zZs7xrL63ZRHGdxD4xZ0Y93S+DmEVTMh8Qe1YKBdLUNlTdyQMRnof
	rSALzUr7118wUjsdLOHt/C7M33LVBDqK85EMk7l0AW/vlQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41xnv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 12:35:49 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9907539aff7so391317241.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 04:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338148; x=1797942948; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=;
        b=XXRhTb8HjDb2HHI+GACpIpxgz8zOL1KuOSXACv67wdRgLZStbOYMt7zgudp8zANx08
         CgOjH6XBUUFXWXoQpn0+JYb02r3BcGeg07Fp82Wrr+2e9U56g4hLay0xSdEV3rCD+df7
         D7/X+X1ZeHBdyCt1IEgPJYCFQFwEge6dgNDEoHOYqLt0SLQOQ1pGY2ysV2MhMucam1tE
         JdNb7Q3VRcMwt1SxLd9LRNV39Bo1lFPazdDCTXz1eRvw4skzJCMDInq2wXUtxWfyL3iD
         D66E97Hfy1NZ3RTuoMZuOiidKeOW05Q3TLIPxyobcR4x3zMHPnvKgxzdMqS9+oUe8KW1
         CbZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338148; x=1797942948;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=;
        b=1s3A/6leMmOTjc1WJUvDywXKIBwEzpkE2WmVvrJGncNr2sFucrBEpWy68WwCtiEAlU
         k9cidf3QDaT23GeIZ+eFLONVRKZZj9blb7sVGY0/hPE6zeD6iHywi8843mnjbAmdpiRt
         9RBaVw43UBpwqWmfiJAP2BDGYU8f9QhL/78DwjQUbQe4V2Ru8w0kzxzF+i9FT1UCkt7b
         vwOazvuBdIhR2BVf4JVW1OLbMgyAXyQOVLt3It4/gF8tk2r29gNNwK2TiiVeUu+zuMlH
         ER0ff4FDpFOB+/1vNSpx/DM68rHkQVtNFRRr7xhBz9e1hsdSwTNSn+XLtyLeXhyail9b
         TnKA==
X-Forwarded-Encrypted: i=1; AL+hErG9Bpoq6cwjMKlk+Ck10BhuEGS4wF0j+CciTwQhPgmJerzxu8ErtpXjEbMwV0DcExfrXr0L2jar2Nj+wXvodB18@lists.infradead.org
X-Gm-Message-State: AB4q+uG+l8Mh1Ur/d79GlUiSDFtoUscda0/cS1J79VUds7bt+fjjGa83
	gyl/bB1N1fj7S1a76DyMMZ44g6W75ZorCzl9PSCckpkQ/WAj9HCfXWOI3d2RuMEVgw5yoWlVlHT
	CXfNeHByR503Vcty5rAWyaiqT4czI7eGy0GGrHS+EQLkRbir3wyTt7dRr5CN02b7dnQCXBCoi6R
	AUWxpK+G90Jg==
X-Gm-Gg: AZFdTZe5W8bav1DLTRXAHbl8btmU0q4QMb8YfW1VjejtflerWSkgbfR+6a7OULOCXe3
	IOV+mL54EmkLmL9rY4QcR07XXlJTyU1Rp9con5KYTM99jj/DECAX7GqjCCJTl173jHZkh5SFtuF
	ZjXz5Ip3klAgCRYhQYl1RMf0ki5sQAdvIfl1pzE9MB2xWit/ZGS79lIZRNXp78Vn7xSHoDYqqkU
	1AM1KQKAhSQ0fmMTpAJhzb4d8LzdW5du7IP6LDhTI8WNl+2Q08YVeltVBCOzSHRQ8yNgyQio+0I
	9yHixohXnLU+AQwI/CEuvr4Ij8o6/gZHTmeiYFuPar/5in0A+lAxColfhK1l+OropJXnsaiBVoL
	yKVSBdg7uu41Bn1p5t7K9+D2pJ584UGcuvfSrwnexElQjMkdt23pr1ZzSxLwvJXwQAFZZsohZOg
	==
X-Received: by 2002:a05:6102:580e:b0:7cb:bc5e:7d9f with SMTP id ada2fe7eead31-7db8e184f43mr5104050137.11.1797338148188;
        Tue, 15 Dec 2026 04:35:48 -0800 (PST)
X-Received: by 2002:a05:6102:580e:b0:7cb:bc5e:7d9f with SMTP id ada2fe7eead31-7db8e184f43mr5104019137.11.1797338147577;
        Tue, 15 Dec 2026 04:35:47 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f66ccb7sm4189165f8f.58.2026.12.15.04.35.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:35:46 -0800 (PST)
Date: Tue, 15 Dec 2026 14:35:44 +0200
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 08/10] soc: qcom: socinfo: Add SXR2250P SoC ID
Message-ID: <msearr3ly5nobukljigwyhpfkl4umx5fwkusj3gcfd47l3skx4@kr24gczyivrc>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-8-43cdd5b695dd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-halliday-dts-v5-8-43cdd5b695dd@gmail.com>
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b213425 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LhRocqwud-vUSYytIowA:9 a=CjuIK1q_8ugA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: IazgxoO55z5rCstYCKntcGxAVU-jESHq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MCBTYWx0ZWRfX2OrYHTT6sq7l
 WY7Oev8fvRib/wdtUhGARmJhF6nqD8RfnqEX80s2IT22s3MlCH5V2RE34pCj0/ZAD46fXFNg1Iw
 MSLMzojTVjdb6bZFTeGD8dLmSy5pgJcO4aUZZR6YAy5E4ICbaeATjz3mHmjtYNWm7SFFCxQ4uRQ
 Qvbgox0FnZC4I3CjZGytkOYlziDGEGccAsTsDaM7MuMSC4k26gEO7IKsD275koUeUEN9hYopje0
 unOSK8pwTwGWrcbFyx8OhwL5SOpRwRlS3HH94NMA9iiezvSIIHbhgWbNnQBLMCyeX4OOQ07mwhO
 ohSOyfQL1FDLzkt+BBb2oF0IfU1qGhPLLhoZmLTO7wc2ZgsURptxz16lghhCQsBFv+e+eEDS5AM
 4YJT3T31h0apsH+ckMuYGFfcsv66pOCME6b13yO1cT1XF0bExIo7+Eal954c8wpQ/DKX+qwVQzO
 FbKHvpcIvZtA5Smj4cQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MCBTYWx0ZWRfX6AZB5N+pe939
 MqJ5dwhFuaI4zCgSHa6Mv7xI/sLf63AI5ETsMLtf066/O+NzVA0d44fB/gfcRna3VPoxrw4OoWh
 buOcN/RxqOZIoegbOVYzYldScqdqHYU=
X-Proofpoint-GUID: IazgxoO55z5rCstYCKntcGxAVU-jESHq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_043549_834281_8BD33A26 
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-10 14:20:48, Stanislav Aleksandrov wrote:
> Add the SoC ID for the Qualcomm SXR2250P (Snapdragon XR2+ Gen 2).
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

