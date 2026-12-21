Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2081606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bfCfsa7g;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lxxX3LOc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PUnKfM2r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pJqDZ46jpsEPuH/sNhCVtK1XU4hLNCkAkpdfXY72WXA=; b=bfCfsa7g4Uzq/n
	BM3ZXFUPymqEe9TRK0OnyMNsKsO1T2xPXnAFHioUpVTxWWccDTEQpqcG26LTlysp9BpIn75rSX2nb
	Or+7Sey7pI3+06zGjLrdGTVJggjDKxoEbRW+vsfs7XgjZKZs6lz3KQn+dMrI5shO7HOO5dFxr8ldH
	nbvbQ/L43/bZyzEJJAFqKUZ6oL/KTwdURCi75IXbtfnfIAuGie4ncnNUhSi6mi+vJSiN9+86plP52
	9th8OxQMc20O1Q4UvxpH1D74Eo3r3rcMSorGkE8g/uuXP/Z9azswnhjnr3AniJLT51MrhprMXQvaz
	1sn1KSXhJptY4GV4pIwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYsN-00000007UrZ-3Feg;
	Mon, 21 Dec 2026 08:36:11 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYsA-00000007Uhm-3c7J
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 08:36:02 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pSJD2743176
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:35:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pJqDZ46jpsEPuH/sNhCVtK1XU4hLNCkAkpdfXY72WXA=; b=lxxX3LOc9J+BGQOp
	f6N3inldGpygB5DST/xyrCLmcCLYNZ0D4ow3BgcV+qyBUvnp1D5f/+2fPjIFWmqy
	iBeYD3ouNaA0ejolLq7+U7binLivwxv7e5QuKfW2FmHKfpMZnr3G0BPjvPdSddGs
	DsZzDIKQvT6WQcL4fm/iLUhI79nRsko7jXT6y4mePPsYgv4fwf6uIpbuw+pI49GL
	vL8yPvYfC67eKGl4zIJ/P42DRkpbMc91hrn98BcLnru/7Qm62gB52brJpqwJ/24f
	d9S64kefZOtPzd73vwJtcM0UEQz1KDtxk0W/AC6D/S/CQXozCJS4TKT0myEyFInP
	bMtaZA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy188dkb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:35:58 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-953c4593a2dso240541085a.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 00:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842157; x=1798446957; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pJqDZ46jpsEPuH/sNhCVtK1XU4hLNCkAkpdfXY72WXA=;
        b=PUnKfM2rCwwVp3AtaRGX26WuFX9a6+CWlZHNbKcH8J7lgrELHQzEQAsB1/wtzrnERM
         T8je/vUfP5E0RpR0PawcVcYogpD79qN+z8d5LGE9edZnCKw5mXhi05KvWQMl5hZ50vso
         03YPMBWEjk/RPfc20TIj/n+5/U+qUTquo77wfT0ftYKQzMjxxEdK22zBIqtsXQNocudN
         /j42/q2utf+bzwGaCQ2ncl/rQwsvkSFyQWtv/if7GaH/xN5Rg6APmFXtYY5WbFGYHp8E
         coh7q9cJWMhjlnDLWBRxHvAOf5HK1y8Jvb08udVahfdCTvccMqz/FzDeHjz2Lp4AWU40
         8ZyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842157; x=1798446957;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pJqDZ46jpsEPuH/sNhCVtK1XU4hLNCkAkpdfXY72WXA=;
        b=o8dnrmwHAo+EJ3rE/+VY/906HIgmJCbYL/TwKmbpEzslHsbSe6tVClZef1AslH1Wpj
         yNy2edjE7+a0WMnkefL1qQkU/Y4tmlXVRZ6uKP7Oooil1ywirMAihkl3Bo90kNlZl3I9
         +WtgiYBporTlybhd7+YXN6C+bBsNEfnqY/226wZ1MPhrmaODwCdDOCZOQFKe2fM6U/IN
         B4Gi4VJvImxGVa8bKCeyAx0Zbv81dmIkew4bdUNwyYPZQsq18ykUl/JKWympV525wzbY
         kXkJBSPbyX8MLDcHNHPJGXkt0xM2rJ8bFDiNa79ePnU35VYFUi0WlDAlGtYkXbgDPVKv
         tUng==
X-Forwarded-Encrypted: i=1; AL+hErEhyrtWk5plco7EKJLet7bzyBV6hB2a6XNJHYFEFjrF2yJ6A5SBVS4QcARU6RWs0O6jdi6anGzEabX/Eiwr6rB6@lists.infradead.org
X-Gm-Message-State: AB4q+uHeaNmwqLz/FqqwFIYUl0OGIrJuhMeZdlfYTaO+hmXmNgCiInVV
	e2Bau/OBx9XGOYUb4f0iOj5Jn3NbkGNdcV633ck2FvphP7fRWdz/8P3dakn4CQtaesQ4ABqhRsp
	bxmW+aK2xILPXM9N9wl2DbyxWiasmATBUrH00tDPoyFTKJoA2yIWntnreVP25oGGdxnvQLA7lI4
	oENQ==
X-Gm-Gg: AZFdTZfaGDFoCiJw6NEqZfTeKqKaYCYdz1Cbi7XKvSHzxhtlsXEMMAz44RKaWQhsgN/
	2lh9yRiH8mLAPUpgpB9ouWIjDLn3MjPsH8lv8Xzhst6Xy+p9X2W9IWG2crZLSHuInMI7Q2k6bLf
	tVWXXI5y6OPHmEtysaMGZjtWkPW1mikKl/3sgeq6gDCGCW/ULpZVZorjoBEuHIRMXgj7eZCpG5m
	miDWk29y57zoE1h+BUPTHl+PAcPp7ufqbINMNAzeq4Pwt/Q7TwMFkGQ6la294vPoroDjfQHk822
	WHu8JSXRXU8ktYw991EXjXXuCV0MK8I2D56derlR+D4GkRiRJTtupgmzogRHkHVK3ppiPDx7txg
	HynZNR2u6tBjPz30PSrU38H3fjld2Yhwo4hQwDfFwJ2dQ+1tVk6KEvWIoRn8EDGMeTQYnJ2+3Do
	Dfa0w+
X-Received: by 2002:a05:620a:601b:b0:94a:b576:ee1e with SMTP id af79cd13be357-9520c214c0cmr1006037185a.67.1797842157405;
        Mon, 21 Dec 2026 00:35:57 -0800 (PST)
X-Received: by 2002:a05:620a:601b:b0:94a:b576:ee1e with SMTP id af79cd13be357-9520c214c0cmr1006033285a.67.1797842156716;
        Mon, 21 Dec 2026 00:35:56 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:257:2932:4849:da9b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3368sm157373766b.38.2026.12.21.00.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:35:54 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:35:44 +0100
Subject: [PATCH 2/4] clk: samsung: exynos7870: Do not define number of
 clocks in bindings
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-clk-samsung-nr-clks-v1-2-daab0fa130a0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3576;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ikUY9Jh5KDlOaDR0vW6Nm6F6YUypukuZ6J2S0ddEJY4=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKOTmBf1sBfbCZYxdAdrxDZoiEYQyEW78DiNY7
 NGGPEQ+be2JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayjk5gAKCRDBN2bmhouD
 17E8D/99UzQSofv5qREE/9GmzESvyDGXldPanbDiij1FCshWaMCRGmbq58jYq36/hRKAIiUcAn+
 ErgSBhJH2m4bJaFQfTK6alSWDwZRwjyT0JHNGrsPUAXice+fQSbYyDGBcdENATFGMlNgComWeJO
 R0mwqGI1M/9R/6ZryamezeOJWPaQsgDBd7qTHfkRRBiIBHMmZ8uoIhXN8b3Wa/udgsa9C1Q8X/N
 M3aKRS8aWBN6gK2QGgURCgsGKjMYR4f/OHtUhyQvLUaLNXTGMCQ93Km+JcjX1o+hqgadxVT/dCB
 LyjfXeTaCQvy9mbIeA10qAhP2CYMq4f0c17kppQ88FwbFid8F7AQ+Fzr4Mzgr+fjwoTraYUrGF3
 csCxI4loXc747kX+n05VIx6lsOuG1WUO2Bwjw3tLcI/FQXa0Q/hHSjtDALy/mKETZnAwPoahSYM
 DE/zFS15oyqI7PJgYKxzq7o/N6tEheGC5XcMv5X/CEDPPpZ9YcQlfjAKpnXCVJ5rxRPC5olslWU
 azNJfNxM7/XXPdikElY+/mvlN9fevcYoTwHozimTcUy6WHYuB8sUgWVaT0rG6yugjJ+uayqCTU4
 pO3mkG70E5rhN8wHUW5lO3yychVl3sQVPgQftZlymRgzVAILjW7i5uxdBAzRZM/opAMhBmK3EzC
 eMSDQ8ejwJ7S+QQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-GUID: ui9LrDuMAFP-vVZqEnJtt4nrThGShqmz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX9bNeLWYjaYvv
 wcheC9tvUdaddX54TMFRDllYmcLRXqvmzecv2auEs7XB/cn4HKcrGP7WrAp4sg1eHnJ5JpvJync
 uxkD6v8takwQY5q5xFZBzjszNfJY/hk=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b28e4ee cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=_JpO2rBICvOlndRWXC0A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: ui9LrDuMAFP-vVZqEnJtt4nrThGShqmz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX9G3G/NEmu0Hv
 aYMNmmSeMAhu7/Q7COixL42mF4GMwu98Ux4Vgxx/Vtgkjc5paw1+veEkiYCzC7+bhPa4vC/wl0d
 2E5pGoW5oUYRHq3SfARiDR6i5CDPaN/MR8lPx2jul8NJZTlvOq3eqyovILQV7sAUpeaATygV5ed
 IqrNptPPG8rXPdHJa8mNW6rb7YZLOBwnTu2jCy2lSjsVd8EkH0l7og6iaTsV0qLD7YU/8fSDVg7
 y+JvcD8F3Aso4rg09GPY7Yo9MwkICzBsRqCfd2NX0hNu1OBal2yqT+g7balLQt1dd8kT9u1vyUg
 uIdkzWnS4KNvBUUBQZ/KzouY/+yDufXWV6Lsm6WUHMSZRO4sHG1VBU516RAb38paqeEgoz+2id2
 igMT6xE2iZvR5Cfwkng9OQR9YgOuuwA0ISDtv3mexxo2gten/B3Sa3hcD3PshA0IZwW+213NpWA
 cvYsn4UeoJdlacIqFyQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_003558_924568_1BE41413 
X-CRM114-Status: GOOD (  15.72  )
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNWANTED_LANGUAGE_BODY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Number of clocks supported by Linux drivers might vary - sometimes we
add new clocks, not exposed previously.  Therefore these numbers of
clocks should not be in the bindings, as that prevents changing them.

Define number of clocks per each clock controller inside the driver
directly.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/clk/samsung/clk-exynos7870.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos7870.c b/drivers/clk/samsung/clk-exynos7870.c
index fd39ec77804a..e9e979bca557 100644
--- a/drivers/clk/samsung/clk-exynos7870.c
+++ b/drivers/clk/samsung/clk-exynos7870.c
@@ -150,6 +150,15 @@
 #define CLK_CON_GAT_MIF_CMU_ISP_SENSOR1			0x08c8
 #define CLK_CON_GAT_MIF_CMU_ISP_SENSOR2			0x08cc
 
+/* NOTE: Must be equal to the last clock ID increased by one */
+#define CLKS_NR_MIF			(CLK_MOUT_MIF_CMU_PERI_UART2 + 1)
+#define CLKS_NR_DISPAUD			(CLK_MOUT_DISPAUD_MI2S + 1)
+#define CLKS_NR_FSYS			(CLK_GOUT_FSYS_USB20DRD_HSDRD_REF_CLK + 1)
+#define CLKS_NR_G3D			(CLK_MOUT_G3D_SWITCH_USER + 1)
+#define CLKS_NR_ISP			(CLK_MOUT_ISP_VRA_USER + 1)
+#define CLKS_NR_MFCMSCL			(CLK_MOUT_MFCMSCL_MSCL_USER + 1)
+#define CLKS_NR_PERI			(CLK_GOUT_PERI_WDT_CPUCL1_PCLK + 1)
+
 static const unsigned long mif_clk_regs[] __initconst = {
 	PLL_LOCKTIME_MIF_MEM_PLL,
 	PLL_LOCKTIME_MIF_MEDIA_PLL,
@@ -731,7 +740,7 @@ static const struct samsung_cmu_info mif_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(mif_gate_clks),
 	.clk_regs		= mif_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(mif_clk_regs),
-	.nr_clk_ids		= MIF_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_MIF,
 };
 
 /*
@@ -1009,7 +1018,7 @@ static const struct samsung_cmu_info dispaud_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(dispaud_gate_clks),
 	.clk_regs		= dispaud_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(dispaud_clk_regs),
-	.nr_clk_ids		= DISPAUD_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_DISPAUD,
 };
 
 /*
@@ -1130,7 +1139,7 @@ static const struct samsung_cmu_info fsys_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(fsys_gate_clks),
 	.clk_regs		= fsys_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(fsys_clk_regs),
-	.nr_clk_ids		= FSYS_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_FSYS,
 };
 
 /*
@@ -1246,7 +1255,7 @@ static const struct samsung_cmu_info g3d_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(g3d_gate_clks),
 	.clk_regs		= g3d_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(g3d_clk_regs),
-	.nr_clk_ids		= G3D_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_G3D,
 };
 
 /*
@@ -1433,7 +1442,7 @@ static const struct samsung_cmu_info isp_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(isp_gate_clks),
 	.clk_regs		= isp_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(isp_clk_regs),
-	.nr_clk_ids		= ISP_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_ISP,
 };
 
 /*
@@ -1522,7 +1531,7 @@ static const struct samsung_cmu_info mfcmscl_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(mfcmscl_gate_clks),
 	.clk_regs		= mfcmscl_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(mfcmscl_clk_regs),
-	.nr_clk_ids		= MFCMSCL_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_MFCMSCL,
 };
 
 /*
@@ -1772,7 +1781,7 @@ static const struct samsung_cmu_info peri_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(peri_gate_clks),
 	.clk_regs		= peri_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(peri_clk_regs),
-	.nr_clk_ids		= PERI_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_PERI,
 };
 
 static int __init exynos7870_cmu_probe(struct platform_device *pdev)

-- 
2.53.0


