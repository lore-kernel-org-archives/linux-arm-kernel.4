Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B43606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bzYYHShu;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TtOZvKos;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XWGFgRgP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8/EJgOQN4r8lWtq37gIiKfE3opBMO7JhjVVICpgb5BM=; b=bzYYHShu4tvubCF43pQ8ns0Cvj
	1H8SXax6lY5/RMdq+1IcpcuUNyoOmRJzGfNUhsoSn2LA+XZMxvRNKFwg7Q8MBeeTUoxlhN8p7KSdM
	Izg0qNibPuEwkj22MWyk+GLl0y0lxkltkDMGbm78tAxjzso8LrFySLZwgXxE3N4yJJr8XUnUNjc5B
	oVlX31ZJrx+2FnWV/BLpKtnCm6GEan91Sdq39GTse7stluZ0jNGPwEsC3JNUUsD1c4Uiw7Bb2rn6s
	tpEDRkbMD3UxdWgZL++sVJXDFrvCAsKq+N6qF+hPSqpY3R2X/Sd/5213nnfvYLFUHgnW+8tN6Zs2R
	sPRnYM4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJtw-0000000CUjj-0Cc0;
	Wed, 09 Dec 2026 15:48:16 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJtp-0000000CUiN-3Mbu
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:48:14 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASU1L3665891
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 15:48:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8/EJgOQN4r8lWtq37gIiKfE3
	opBMO7JhjVVICpgb5BM=; b=TtOZvKosYxjNlHHf0594Jk1QeCu4TdGFOXuW3jld
	IqkBK1D/JEIlHABtazp5F+r2Vm/3v1I5oCemcFAULPr3mat1A0SvM3jYHKTo7Hej
	vo7uJPiY/vOzogmx8jVqG2ms86YTpbzWmbM4DT2hQ/I2stylYKpt6xWcpOsMvqmh
	8sGJmBqGpVfHIvoqLixDVtQz/AaYrsg0kwHSJkg6DWPCWlDW8TRqvTOY6JteISZw
	ImXIFEKq0wB/KnrYyvyYZBpaZz0ex/mjj0MZvPgcB8RV0TgETT3UzSev30QP9ZND
	qoQsXI9dwaIvWljrjmBzOhz1DU4nmhRmUmqFEltBxOyhYg==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9abgme-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 15:48:08 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e13604fb3so694129241.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796831288; x=1797436088; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8/EJgOQN4r8lWtq37gIiKfE3opBMO7JhjVVICpgb5BM=;
        b=XWGFgRgPOFakg2VKXTPqpZjxu2c2EVhQl5iSvYKw+K4yAdSGyy+WZestVO1C5SXluo
         zkXtXBAmrXlBpY0sSp7qx88EPt9CBgEh2L2F37jc/8JlFDTtTdq4Qnan9ANBusb2QXbg
         ZYPA9X7/57Ac/kltoegzypogBpJb8U1XkBJOCZfo1ZdKqI9aB3x0+a20/Kvza6qUcQyX
         ikzRSFPyuSXAhQNZ5i8Pg0s4OvQPaRgv7NrRnvqzOnDDBfIxBShhylN/a0O2dOv35o0y
         0DDmq2z/mvnlfKk1/MeyrI4sbb8OzjUglhZ1QZsK1R7e3qJxWkDyJni/2TNp9mW5F61G
         EE+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831288; x=1797436088;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8/EJgOQN4r8lWtq37gIiKfE3opBMO7JhjVVICpgb5BM=;
        b=ehiUVtzjN8jLndmrq5D7iC/wEpQELyNzHfe88IwehLUaDXsDVxj51R3eNM6gI1jQUG
         OLLAnnEZdYrgmEfGjFk0Yxm7BuCMi/iQq26cPhEccDM2bD8r5RzWI/9+BdxXNaqLBMVD
         2m3TB1K2d3ZKngeb/nck2QJB/KNcrK3pP8bxvwE1vHzXF95zkMNOKt/8AWIzgE5CW+ag
         G5pHH6Yzv9zMComEY8vp3z3F9K3rZehlXgVguR5VyNcigTUfUuk7O48e9U8zdaSt5HC7
         blMPfHJCgZZ5G9dGVr8RAca/uVQJRcFXxV+22jRPrUPV6ajIztEvaHGe7TNo2FKWABHG
         Qnmg==
X-Forwarded-Encrypted: i=1; AL+hErGOfjtj83fS87Drtt5tW8P6NhypW9zcisYtOVIdqG1B604UNKEsxK5tToAcM80aGwXyH+C1kGpwPy65GWV6s7Md@lists.infradead.org
X-Gm-Message-State: AB4q+uE/vmmWO0tybyNt+GxV3FSSibTNs+zWSYnoQ+YitobY0fToQ1yU
	2mW74r4ECX6wLpPkGuaoqHqohHLx1szJvFmaGh/9x4WsTKKMrt4Rvd1Qj/plCcj2QeaCEmuq+W7
	gVo/pPlvq6nvlinpsfRZ5rMhNRsR1w/vf1Rp7XkS9zh3ijWKJNPtc5JMnwEXKS9tolNQDf+vX2c
	48tA==
X-Gm-Gg: AZFdTZckcspIjtU34XwVL8h+syrcKYXz5zDgjSQGYqWc4goSD1ApfN6ihdocCQ1+T1e
	uRDtH3LF7U1r/r07aDhyEIcllHRPTh+wcSmnwhc75m9D+IkrTnGB3UK3wCCoZn0CPr2iBrzxeAy
	m4Kpih1XAchc6DJgfyf0m9Vg4DeysXS4zeGT75vBWq+rle6li4XMAusd6LTE3G6b1IzzcD41nVr
	NyIf3Xy2ANE0lvo9y6AAJG4GhIahPqiZHuY42nGlZ1VFbKU74MU8ydesMDmFrbsnTA6FkCeQSaA
	aCD+p0sHe1ZheNM4a+E3nf5UAusg3ZuXFiddw11X1kNia4fLcCmrZ3GhONE8QH1FVTeWzhDPylr
	Hwzmo5KBG+iZn7k2L9TmW960YsLsIq7lbMd95+pMuKvt8uXOCT7jvhbNWbaj+eSiyiDUq
X-Received: by 2002:a05:6102:6cf:b0:7cc:2946:7f80 with SMTP id ada2fe7eead31-7db490b04cbmr1399440137.35.1796831288098;
        Wed, 09 Dec 2026 07:48:08 -0800 (PST)
X-Received: by 2002:a05:6102:6cf:b0:7cc:2946:7f80 with SMTP id ada2fe7eead31-7db490b04cbmr1399417137.35.1796831287616;
        Wed, 09 Dec 2026 07:48:07 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:2e9d:5648:516b:2d75])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm7561573f8f.54.2026.12.09.07.48.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:48:06 -0800 (PST)
Date: Wed, 9 Dec 2026 16:48:04 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, rui.zhang@intel.com,
        lukasz.luba@arm.com, anarsoul@gmail.com, tiny.windzz@gmail.com,
        wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] thermal: sun8i: select REGMAP_MMIO
Message-ID: <axl4NH-M_n61ORYm@mai.linaro.org>
References: <20261130132741.84221-1-hppiscas@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130132741.84221-1-hppiscas@163.com>
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b197838 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=Byx-y9mGAAAA:8
 a=Yhi1oHZ5zbdxLsb3pL0A:9 a=CjuIK1q_8ugA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: xHHTBY-cUvDxtpg9wULOZkUstB0_0AYC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX8xCOIcyeRIUT
 no5ZhxXSj4C0CnQBHz/jVC0al3+No27HD1Llp5SBeMWlI39bXfzwX5gJmxMrFqbWDj5Y+p/5tib
 YgknjYmYZg+frNrFzsGqIKCVxXKHG6MdCE/gqVEhFlIcv8XSWITffsrGkmAoaGLJKiVyxCo0sEF
 SQYrETJS1vU89qHL95hl68VyDH2FOvC6E/+dNl8QH0jsC/zudrTnXOH9RCfT/Zj1Diyz/SkFkVA
 lljfQ7X9kQrmzJAiiVPH9xjtZuukCrg31A0389xa/w5xb1YPXNIRBNKFxS29C4EYdxVtAjHah6e
 QBe9mVnphBzsep6TRsHJ9Cr6I/iTZ3B9ZwOaTWym6K6UREv+fyPR2MIA1meED2vuhBMJmZ5eFR0
 wwg3tW86ggzAVkyks6EQJEQ+60CN9w4GbpOZoHn0GZ/85qH4i/AxZZkhEWZCFGfFhlKp6GkekpK
 wl+so0lSfoW1WMxtIPA==
X-Proofpoint-GUID: xHHTBY-cUvDxtpg9wULOZkUstB0_0AYC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX9JBCxLzdpeDy
 BI3gCX0WuKl0e/YA641eXNOW4bQ7zKLsye08KlKToZkIWBmSD0xYZiLx7no/blqzXrTQpgApJW8
 0PwxIAkz9BsYfzdQY9C28CrmkIz2BDY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_074809_956179_40882914 
X-CRM114-Status: GOOD (  15.21  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 09:27:41PM +0800, Pengpeng Hou wrote:
> sun8i_thermal.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but SUN8I_THERMAL does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: dccc5c3b6f30 ("thermal/drivers/sun8i: Add thermal driver for H6/H5/H3/A64/A83T/R40")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---

Applied, thanks

