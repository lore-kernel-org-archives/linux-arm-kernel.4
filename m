Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D113D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b+uLLnaX;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GZ1fsw0b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cYohTqrS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gzVuOXDzE4Q512Griy1JGbC0PfMEVzqTInBAYRCl1tY=; b=b+uLLnaX4MECW6
	cwEfqgI/yaDmbbcmE6kPdj7IIoH3mGSoBvMhoRmt6RjMetQocZP2ChT5RxkvwLnRzSVxif+lS09L1
	R8ENl2f6t1Z69RzcL5uVtb30D2t9jZ6skns1W1HbcXD4f+MO5WemzjN5yEVaALGOLOf/TSBK52SPp
	Kru9oPUu/56rkfZamG0mgA+ikgVQL4GeaGI2igxjf3cm7d9m41Jc8JyTNgBFyFZ8tPKtP97MKwss/
	B+9dxMMsHA6hhSQYXOxGG79X0pSj4Aa93zKfAV8U5/tsnlt9qjOvZdyUql5F0Q2IAEN3ye2/9dxJq
	+/InqTIcI1ZzcT8Y7qsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYsE-00000007Ulq-0Xaj;
	Mon, 21 Dec 2026 08:36:02 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYs9-00000007Ug4-3Fn1
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 08:36:00 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pjxG1847304
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:35:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gzVuOXDzE4Q512Griy1JGbC0PfMEVzqTInBAYRCl1tY=; b=GZ1fsw0bx8pVFjvZ
	ZImYMTr7aU57XiYVATn96qk8xRQ4nDLklxVKPRCAioA8x/A3/lLwDUBVIjKPq+cX
	6WNKBhuyhE+GtL4jG4wpFuzxr3tw9FUlsWyCJGgi0M3JIRsqnMu+UteVngqTp+ul
	gLRMzdzsrfi0BXX+p3o4DMf3tBFeLPgXj7hEfYMUg//4FnVLlaz2mkYXuXwoTXSw
	gjwZkupjdeP5aD40hcvC6kEt3uzyHvzRUbVxIiQLYFqpQIVCfKhzjhdBrsi56JYm
	/t0Yk5Hop+kVoYrs9u/zKuGZYb6ETo6BbW6CaK6yFOm4h9YdwmW0ayQdHfT1yF0T
	+4QfgQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8cw9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:35:57 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95275a70b81so248663585a.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 00:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842156; x=1798446956; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gzVuOXDzE4Q512Griy1JGbC0PfMEVzqTInBAYRCl1tY=;
        b=cYohTqrS1MOgDKMfh5pyLvEaRlPI/1PTP9WD3LlnmD4GDMPtANi7HTGxO+rTjmrjGM
         R+euDFLrAfwLhRuwZU653cCVQ6ogy9QSBf8hPUQBzLkUN2Tx5fna1K30DU+9Q/UctKzc
         YZPfwlIwA+88ADjvKyFrcRMQ882ZVdWuLKCsQY7yutV+c+MvUbz66cQ4Cdvvnqe5JRTu
         SMrhcyv8amd8Ns/hljkgSFCCex9OY0FtPB0fgvXDb7ZdFu3kZzgI0sIIb5GwboHtU/kn
         pXsE6N3LjJiIhyll2ihXvStlcybYqzQx6hcVSpTXAzmxtm/lj8tVoE6zCwvc2jwjnprF
         rx5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842156; x=1798446956;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gzVuOXDzE4Q512Griy1JGbC0PfMEVzqTInBAYRCl1tY=;
        b=Q014Svh455x9g1Et4qxISW/A2WEPNLNOGXRtK3MDNeHAsOrQbg2V8olbzZ4zJJrjj0
         FW4iOpYoucSpwUuT9We1f1vQi/JfdOrj1+8DxcJJSFy+DwaG1M/7M99Oi1+g6PTC2ACi
         Lmn+skJXOmmNAyK1pOmFjxlsaf9EtHiIsuBrbqZh1BNLzlXKACOvgurEKk2BAhx4oOlI
         GEcihYpuT4oemngmjvblMwyX+1VDx5zWTMT361LgMFlrc21RliAEvBcYgcIXFK6w0VnD
         G73UtQVdEHxHMXMkXy/8/VqzwjFAr1YnApK/SRKR2bSiEn6v2JmE0KIcWLtfBCebxxjx
         icUQ==
X-Forwarded-Encrypted: i=1; AL+hErFh8PrSVR2lAIH9tv9znqjUNsOYHZ106qmzsRZKfbw/cWA83ftWuBbFeLjjF+7s4xY89Th2x9KsA1/X6VsTffvo@lists.infradead.org
X-Gm-Message-State: AB4q+uGE087xi66DgbQI3FEaBFeLt1pHteOJ2otq+cbewVQ2SKM+dqB2
	4ywAXdwjuQ24MJFaBmsZb4xsKSzW/SzwBl1ayw2FqwEtWZNqNbTwaU/o6jVPqeLkbjXKOw6iQpZ
	DtfJ5Inu8pRjQ7QAoFF93Gf6ownT/Q9UEV3ifmGQfMBgk8FcNho0Xj3FfcZIAWrr2dgXj6xOmBn
	R4whovscWGNA==
X-Gm-Gg: AZFdTZe6eUUbN9urBiA0ke8A4WkAJGSvK9RRZNmCexwDSbgAJUJ/+MGUghPwSM9RxqW
	2LL6kSAREFtmoGtSJe286SH5kzLzZv0YhGt0pAV8OH2OO/M7jF7uyAjWsB4a2+ISX0+0Tydu8eM
	t2PDL2j1dzEFoigO/t20gKSMDzWTvQHkJqyEokGNIdfEUnSYX/5cfSW//+KyhwlIp8M9cmeNdIM
	LazSMALrSufTYyzXb3Zj1eHInMr+MoE8Qf18/dOUYdtLgTkQfWXhNhu5kn13a80dMOPMobPcQRl
	JFDasFaVSQva8O7FXRvVwehpsy18cgFwIf92WQrxdsdthHmu+C/W9MD0j+ClYDjxOzGYPwWhVMw
	8yQE/9Z/J2iBMmaaBKDKpRMIj49LxMuMZatGu9lCYu8LuZFFVq3KJ57dtVSdXMIiFWL0PSTzyjg
	nJj4YP
X-Received: by 2002:a05:620a:4489:b0:953:1885:7644 with SMTP id af79cd13be357-95318857852mr735479785a.19.1797842156203;
        Mon, 21 Dec 2026 00:35:56 -0800 (PST)
X-Received: by 2002:a05:620a:4489:b0:953:1885:7644 with SMTP id af79cd13be357-95318857852mr735476285a.19.1797842155720;
        Mon, 21 Dec 2026 00:35:55 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:257:2932:4849:da9b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ddd0sm158811166b.71.2026.12.21.00.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:35:54 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:35:43 +0100
Subject: [PATCH 1/4] clk: samsung: exynos7: Do not define number of clocks
 in bindings
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-clk-samsung-nr-clks-v1-1-daab0fa130a0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5715;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=GC+6E/cwR4TMsq4xMVc5+vX13r5eh13gHXFx1jrWblw=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKOTlD6pN50kVf0YFb/+8sExyjPMdXutxouh+c
 dnP6+3tujSJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayjk5QAKCRDBN2bmhouD
 1+nhD/9fGUIwXjiQcm3oxnWSLq/UVLgZi+F2oAWZU63xYvcIxwefIZNgiAvxSrWKs7KaTsaiKSV
 MrduFMJTrEXDt7bSHBsfuNpbvZti9Zzbl0E1KWk+RbiKtzJDfrxRUmuAcWPo/SGXRL61uqVvWV1
 LZtT+dafVuRRMxojZcbqhcg6tvttX2ZvpIdApRQEsRimiPfj5NkYPEJxbXhzFLqj2jYlCgxCSbX
 9iKIDoabahwu2KhDqLmNltxc9+eEPWfwhcf1QqjAJIwjnTgSwqlKYWrQq6WEh7f2P7ZYGvwfK0D
 en8Od0m/CQnoEABN56dIUKCO1qjyYTRk/rfEE5yWF4KTh3Wm/5WH21OtjbVlfWvWsL+Oe//Tbwv
 r6N7+sAwtads4Zgtj14UbMIkijmJgCqFNIqfZkJkHRiSbnlbf0kYBx+nAB2u/cXUA/bj7ba1o00
 hiOdZ7CJLtooCgRKSOO/ock4D17WmFgy5xvVRQJmjwex3ApcQZcBwiGeBUPBI50dVXMQYuLInp6
 eMKa/h1uPJPaZAa9s+Ew5tt1qd8TXhRDO3HhW0WKoSjYP7LWD5qxvdBaWugJa2RUFaOMEnxNINv
 6RpY2K9lvDj/67FkFSsaGgGKbO2jvtnZsk2dr6JTgd/lwIRBjug3HotWorjbM1dFFX25WjqPvvv
 Nx8AJQ91Q00kv7w==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfX0JLXeeYPPSYF
 K+zWTlQn6WH81LaJPcwM8d0bgFPDvxuridu4ouH/SE9yF5oMTp8lCX+XPgfHvenp5oJK9O2fLr1
 wjxnpmcBhh5trjO99u/KwbpTfdbFUzU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfXz5Rvas1hF8gK
 pHDj1hHfxsGlQGs8zpAKpktqvWn6kW1+n3lwBdzysDnnz384NykHH65wxuq/TTgKF5VEOtOU7ZC
 Jpd8bu++YNcioLYizHpmS1BA4qfb0EuBz6sJFf2nhtPT17NpqHEnba2YzXUpQ1Q8UFaqsL3BE/A
 kv8Amv9t1OZN27rvYaZGt2JcqYty2PSPV0d5DtEXQItsDZLpXC7QsRaHIA6RgqKgVn6/LVCvXzw
 jChrsjIsH2Jrfrnz2aH8Kwnsq3PqTXBe7qh7aLq9o3vtJUuMq1t0x1SB+yIeBb+YkHdXyh7medk
 kfYaeaiWIWOvHTZgwFcKvEtsQL7QYKYEZFSecPyG+H9ImdmOvh3LDHTVyps1LuVGAmLshxrMbt4
 rk4YDFQU5EYUocHcHDC2L2WczNIz+9gmqMgcVs1PUDOUXhJ06fiUCCwu6bMKtdETTFCcL/vg7W+
 aOEIxYRXeoArPJRPQvA==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28e4ed cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=j1yX0cFe86g4VHQfEvsA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: kPo_MXR21nZZfp8a5-MT3bZccnfN53WO
X-Proofpoint-GUID: kPo_MXR21nZZfp8a5-MT3bZccnfN53WO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210023
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_003557_849168_06AAFDC1 
X-CRM114-Status: GOOD (  15.46  )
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

Number of clocks supported by Linux drivers might vary - sometimes we
add new clocks, not exposed previously.  Therefore these numbers of
clocks should not be in the bindings, as that prevents changing them.

Define number of clocks per each clock controller inside the driver
directly.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/clk/samsung/clk-exynos7.c | 35 ++++++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index fe0fa5bdbd4b..99e309574979 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -31,6 +31,19 @@
 #define ENABLE_ACLK_TOPC1	0x0804
 #define ENABLE_SCLK_TOPC1	0x0A04
 
+/* NOTE: Must be equal to the last clock ID increased by one */
+#define CLKS_NR_TOPC			(ACLK_PERIS_66 + 1)
+#define CLKS_NR_TOP0			(CLK_ACLK_PERIC1_66 + 1)
+#define CLKS_NR_TOP1			(DOUT_SCLK_PHY_FSYS1_26M + 1)
+#define CLKS_NR_CCORE			(PCLK_RTC + 1)
+#define CLKS_NR_PERIC0			(PCLK_ADCIF + 1)
+#define CLKS_NR_PERIC1			(SCLK_SPDIF + 1)
+#define CLKS_NR_PERIS			(SCLK_TMU + 1)
+#define CLKS_NR_FSYS0			(ACLK_PDMA1 + 1)
+#define CLKS_NR_FSYS1			(MOUT_FSYS1_PHYCLK_SEL1 + 1)
+#define CLKS_NR_MSCL			(PCLK_PMU_MSCL + 1)
+#define CLKS_NR_AUD			(ACLK_ADMA + 1)
+
 static const struct samsung_fixed_factor_clock topc_fixed_factor_clks[] __initconst = {
 	FFACTOR(0, "ffac_topc_bus0_pll_div2", "mout_topc_bus0_pll", 1, 2, 0),
 	FFACTOR(0, "ffac_topc_bus0_pll_div4",
@@ -193,7 +206,7 @@ static const struct samsung_cmu_info topc_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(topc_gate_clks),
 	.fixed_factor_clks	= topc_fixed_factor_clks,
 	.nr_fixed_factor_clks	= ARRAY_SIZE(topc_fixed_factor_clks),
-	.nr_clk_ids		= TOPC_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_TOPC,
 	.clk_regs		= topc_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(topc_clk_regs),
 };
@@ -385,7 +398,7 @@ static const struct samsung_cmu_info top0_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(top0_gate_clks),
 	.fixed_factor_clks	= top0_fixed_factor_clks,
 	.nr_fixed_factor_clks	= ARRAY_SIZE(top0_fixed_factor_clks),
-	.nr_clk_ids		= TOP0_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_TOP0,
 	.clk_regs		= top0_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(top0_clk_regs),
 };
@@ -567,7 +580,7 @@ static const struct samsung_cmu_info top1_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(top1_gate_clks),
 	.fixed_factor_clks	= top1_fixed_factor_clks,
 	.nr_fixed_factor_clks	= ARRAY_SIZE(top1_fixed_factor_clks),
-	.nr_clk_ids		= TOP1_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_TOP1,
 	.clk_regs		= top1_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(top1_clk_regs),
 };
@@ -612,7 +625,7 @@ static const struct samsung_cmu_info ccore_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(ccore_mux_clks),
 	.gate_clks		= ccore_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(ccore_gate_clks),
-	.nr_clk_ids		= CCORE_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_CCORE,
 	.clk_regs		= ccore_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(ccore_clk_regs),
 };
@@ -679,7 +692,7 @@ static const struct samsung_cmu_info peric0_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(peric0_mux_clks),
 	.gate_clks		= peric0_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(peric0_gate_clks),
-	.nr_clk_ids		= PERIC0_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_PERIC0,
 	.clk_regs		= peric0_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(peric0_clk_regs),
 };
@@ -803,7 +816,7 @@ static const struct samsung_cmu_info peric1_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(peric1_mux_clks),
 	.gate_clks		= peric1_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(peric1_gate_clks),
-	.nr_clk_ids		= PERIC1_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_PERIC1,
 	.clk_regs		= peric1_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(peric1_clk_regs),
 };
@@ -858,7 +871,7 @@ static const struct samsung_cmu_info peris_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(peris_mux_clks),
 	.gate_clks		= peris_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(peris_gate_clks),
-	.nr_clk_ids		= PERIS_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_PERIS,
 	.clk_regs		= peris_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(peris_clk_regs),
 };
@@ -968,7 +981,7 @@ static const struct samsung_cmu_info fsys0_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(fsys0_mux_clks),
 	.gate_clks		= fsys0_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(fsys0_gate_clks),
-	.nr_clk_ids		= FSYS0_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_FSYS0,
 	.clk_regs		= fsys0_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(fsys0_clk_regs),
 };
@@ -1099,7 +1112,7 @@ static const struct samsung_cmu_info fsys1_cmu_info __initconst = {
 	.nr_div_clks		= ARRAY_SIZE(fsys1_div_clks),
 	.gate_clks		= fsys1_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(fsys1_gate_clks),
-	.nr_clk_ids		= FSYS1_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_FSYS1,
 	.clk_regs		= fsys1_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(fsys1_clk_regs),
 };
@@ -1212,7 +1225,7 @@ static const struct samsung_cmu_info mscl_cmu_info __initconst = {
 	.nr_div_clks		= ARRAY_SIZE(mscl_div_clks),
 	.gate_clks		= mscl_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(mscl_gate_clks),
-	.nr_clk_ids		= MSCL_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_MSCL,
 	.clk_regs		= mscl_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(mscl_clk_regs),
 };
@@ -1301,7 +1314,7 @@ static const struct samsung_cmu_info aud_cmu_info __initconst = {
 	.nr_div_clks		= ARRAY_SIZE(aud_div_clks),
 	.gate_clks		= aud_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(aud_gate_clks),
-	.nr_clk_ids		= AUD_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_AUD,
 	.clk_regs		= aud_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(aud_clk_regs),
 };

-- 
2.53.0


