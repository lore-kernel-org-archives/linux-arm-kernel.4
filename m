Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 076F3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JIj+X16N;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a3kmI/Oc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLx8BFsZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XVnwmBcGhPAxF8rZ7lQyDn9UxcVsiC/7YJ4rjBVBGBM=; b=JIj+X16NgTaqoT
	Ysiwh84voGIi8OOUZumcFfUU00+m2PDZ35z3Tu7byOFsvL+OFi/SDjrD3jYWCca+9IkIMmDMCOVrh
	fo7azD2WKRHg4E1TWdV69ZBy2JwuuOes8N6M9UU9mS/NzoorwwgPXqP5q4gi5Gr+jeOosu5UCNfkL
	A8C2FnasIjmhEEFNEjMFvLFLk3goQNZumfrEEuOR0g28366csxi0dUN7ukEDoAPdGVTmCia5Oxgel
	u/m0q33crnJb9gGEPaJxnVXNqqq/UlCalQvW2w3DEfV6Afl6uDYo4wrkjjN4LdUpDiHi1Phjd8TH8
	lWAOgX0aBr8hwBAsPjfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYsO-00000007UsT-17h8;
	Mon, 21 Dec 2026 08:36:12 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYsB-00000007UiD-26ck
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 08:36:02 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pjXQ530555
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:35:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XVnwmBcGhPAxF8rZ7lQyDn9UxcVsiC/7YJ4rjBVBGBM=; b=a3kmI/Ocmsm1wSBS
	bb1pSrBV25J5+7vKOLLditFL8VC/EchUdjtULJMt2qgX3W7mX19dxbKakf3a7MCI
	G9UzQJZDdyP+uVGgjKQf3/owIE2pGykE41jMbMbDxZx6Jt1fjTx1GEX62ykbQ0Iw
	ygooCkddo0Lm/nfuqX6ar+bCG27dp7SrFpGzOZIRuXh25EN+01BHOAt12fTTL9A5
	jCZT89deTkmxI1QuUwgdykkTgTB21jE0RDOLB3Cza6i2zRYW5pkXZr4s8o54EzSs
	vdJdp5R5HIvw6RtOhZ+kJMAy4nY0BXvXRK975OB5TL9AJIHNvsa+QRkENhTeaNDj
	NgMKZg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rgcau-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:35:58 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e09c4d687so669883685a.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 00:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842158; x=1798446958; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XVnwmBcGhPAxF8rZ7lQyDn9UxcVsiC/7YJ4rjBVBGBM=;
        b=fLx8BFsZKW79Ufpi7R8zKThxZqq67h78h0rd7ZzXzZVDF91TAsIoK7Z9TSW3aZJmO1
         fOEgoX6MgRAyqw9fxWIYe5Gv+mO8dY/uZC/gZgA8iUZqj3NLA0aBz4yrGbqc6GgKTj7V
         Zq7P05YXf6HY56bL919C4yaUo74GyIzWwrVN+/5qvBp3Q+a1TvSippw56XCa4NdSWNEA
         WGpD+7CEZP5qO9XXJa02SK3dD+8ndIjkRwgOza3otnt+iQqZORHV4CLjE2WFjpJH+Mie
         uyafiXe06kzF3RpMPbSvY78POqHPCVvuKOEiwt1ii/qizYWEaloCTZq70SYkshNSrc1B
         aU3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842158; x=1798446958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XVnwmBcGhPAxF8rZ7lQyDn9UxcVsiC/7YJ4rjBVBGBM=;
        b=u1M3Ub/mdBJq/elarYvrg94m6f5lgGFgWINKdXirJWE2++ubKQbE6rSinKy9hHlSCR
         SQ5KZfBGE69AHy+IHTpoZ4E150/7XFe/GJpb4Ko+QDAiqkLDKvMVBHypAeCfWgZaBtwx
         Xh/p86P9Q69A8t2zXdNjfNMYqlSDAMm6XIhRVurC1CMEVU6MuPw7DOIZBIWzHA+pUS9F
         sQRF6TnwBglikpY4+AyllaU1g7IjTh8TVFTFNbnR4KCm7ef9xy4bYyZwRpSPjqzSXDsl
         U0sf+ppR2ghfusNLt8xvhuQGiEY3w/KGwJmW3qw7jMabfY9I/dQ88JgfX8xrFOkSC1tF
         w9vQ==
X-Forwarded-Encrypted: i=1; AL+hErEw1/NdzC+npLvQz1WStihYAlQpaHHv33S3gsWCNcHQXyr9fzySCiGXZgcGXKbRjSU26EwBD6kn2144echs+d5j@lists.infradead.org
X-Gm-Message-State: AB4q+uFLYkUzjASXx9C7dcxhhLDWnjpd6ZPBOMcRPAvCULoRDfDBmglR
	+Jbhi7lFb4pxArLrE0oRXXbimopjwxzwo/opuG/J9vypw3r7yDX8UGqRrfV0bTc0uuuCqtU4ZRi
	WwdnYqersIdNLN9sJy2HgulpPupgdi2fH1LPXadyi5JFfz1on+HrKGGoQ7wxYPYyzL9rhgj0wqS
	l5Fw==
X-Gm-Gg: AZFdTZeP56e3q6alEPXu4IwTgGDOUXEom5QOskXUcDsNo0SijgdWTV3T4y63GumUyvr
	89Tn4KmBS8s8/KfsIT/eELXeMBTwKS0UhvQdRZ2CHCwrJ3/ad21AyykvqPz946Wg4DfEFxYhUvu
	UWjEeZNbaFFn4F3gA8bub8EFvfmn13vpTFSJIY9Uj6WTwqswZEd2/W8Bv8xPeOr1kLpJHHUYr9U
	9E7iNOnFNL6RiGZxMNM7G9z4tLno/Cv05v4R1ZZYOW1R6jUBx71PyvYx2nEnIbCDKR5Hhwm2Um5
	wBiDJAj8AndYXg0sZG7OswrxS629ZTyAvhbGxGgjfuVttvE69rdLXVHxS1+Yj7XtVabbe4ACiJe
	APTunvP1PV5Vkfdc7r35FD8AIzD9BQ87k7+UUPtGXfEXbaHnRvcfecpEiz/nM7Cdt4+hPnUgQP8
	chAE6Z
X-Received: by 2002:a05:620a:44c9:b0:949:44d2:3275 with SMTP id af79cd13be357-951dc6338d6mr1192226385a.21.1797842157811;
        Mon, 21 Dec 2026 00:35:57 -0800 (PST)
X-Received: by 2002:a05:620a:44c9:b0:949:44d2:3275 with SMTP id af79cd13be357-951dc6338d6mr1192220885a.21.1797842157149;
        Mon, 21 Dec 2026 00:35:57 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:257:2932:4849:da9b])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm745363a12.16.2026.12.21.00.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:35:54 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:35:46 +0100
Subject: [PATCH 4/4] dt-bindings: clock: exynos850: Remove unused
 DPU_NR_CLK
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-clk-samsung-nr-clks-v1-4-daab0fa130a0@oss.qualcomm.com>
References: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
In-Reply-To: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
        Sam Protsenko <joe.skb7@gmail.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=887;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=WiWnU75zeJ5lmewKqhKXhBK7WCT0LQ7OLStFh/WLLTY=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKOTosld0xuA0myYwiIA6ih9N4fZ0IURWH5d/J
 VwkVnrMjyaJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayjk6AAKCRDBN2bmhouD
 14U+EACSYyvRdivSP6YpLigG+7Z3zfzCQx7wVWlK7StFiJOr4kJc5x3NAq/SkdcwxXqNR6xpqQ8
 FdzunSCl1+C2Xdzwu27zVz2Gvo+7+j76IwP9EARtcRESSPkQH8NrtSm5boJ1tSuDd+rbin4+s1h
 LaZnjcMZ7AYPmmuFXtSjlswaYlBo68LINBqTU85UM3i64fIbDg7KwlbVYsnu8Z7v7qlqj3ec8Cw
 ceBGgoUa7zgbwF/ZjkzwPPdQv5AeH3eOyV1dYC0dEo5jwhp/4iUg1lpL9VMQEGY7l92BAuJiHnR
 1sgiy29QPHdQr2vAFjiO0VrQnThnERnwixQXjtWAR2iZgZJtx93pxm9sfBTNyC7qIUaMJZl7LMp
 OD6f2A/Dsv6hJoqphFe0AeIUq7rEFR6Kr7QKHjpv2A8hIoxtLXx1sKP1uAquJdN5dH1sAg6urpD
 w4aBr9JR7sOxxJhhkIIT6lMxAy+vfdf+ulq2OcgIBdzRb2K6dv1W3eN/ofaF2EfxqB4TQZF4hVZ
 jE1jnnCOjw82uXmwIF/wRlgzA+QU3L2sD6d5zpqu2+8wcTyQxIOA74DOAaSbn2h58Mh9sT7kIfq
 z3BGfQtY1wA2ulsq8xMQd2zAelhMxxwslOU8nklOeJHr6e9nSuJccru2l4kWcKjzvJZz3Hp2ItC
 8pOE+hh3BUrHhIA==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfXyBeyVoBt2lcf
 YcoCrD9xVN4sh5+YeQekGmDMF94WcOfNtdm7EHSwpjKMwrmNQWc/erui6AtmUexorKLN/5qzJ5m
 wMFLh0J/RFC9gvFKWoAYoYb9qwUHYVc8H8KkJLVjzwgWaqRYhPGkGxA+thT1Z8eKcCAp5WPYxyn
 rQ/CJISCZu2aMMBWqH6a0VDFq2WSE3iV8luuKKA2uqGkikDcPmregF0z3zRk9/SdSW8PrQI4eoZ
 vovAKev2DTKMtIfGUrhGrU9O7K8Wv+wy+5OUMNRDXiYU8DmPa6E30RlBBEAqjMg0ZN5PZBAOl68
 NyBZTF2LqgR7o0wlz7eZ8eoNH+bfn7UexI4tUz2NQ4GKMo6c4hscufXF0zvzve/KkzOILsh0yXh
 hkcFsv70PkC5Ecwk4hbOIPZNk7GNQlsWl0DSoA4ntmDFNCRuHr5qmWi7uawSRQffhtKIef1puQz
 CKFM5i2ChiUwZr8U91g==
X-Proofpoint-GUID: uJ3_n6yiqWHImaeACJXahtAMwj-Hbzeq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX55CxwxLX3HQZ
 4zdkD5kcV3nYLPHNthYpqMyinEFDOHf7ckIT0f9E3JMDB/ip4wnBUDLphmiKVGePDQ+LDB0i9nR
 embgXCCNGie6QJduEax+6Vvp06c8jW8=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28e4ee cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=lkzR6bQTH2s1-7fzx6QA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: uJ3_n6yiqWHImaeACJXahtAMwj-Hbzeq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_003559_980227_F52A04EF 
X-CRM114-Status: GOOD (  14.75  )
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Number of clocks of Exynos850 clock controller was moved from the
bindings to driver code in commit 56d62cd46dee ("clk: samsung:
exynos850: do not define number of clocks in bindings"), but one define
DPU_NR_CLK was left alone.  It is not used anywhere and not needed at
all.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 include/dt-bindings/clock/exynos850.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/include/dt-bindings/clock/exynos850.h b/include/dt-bindings/clock/exynos850.h
index 95285589615a..22b054e7307d 100644
--- a/include/dt-bindings/clock/exynos850.h
+++ b/include/dt-bindings/clock/exynos850.h
@@ -390,6 +390,5 @@
 #define CLK_GOUT_DPU_PPMU_PCLK		8
 #define CLK_GOUT_DPU_SMMU_CLK		9
 #define CLK_GOUT_DPU_SYSREG_PCLK	10
-#define DPU_NR_CLK			11
 
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS_850_H */

-- 
2.53.0


