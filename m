Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62062606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 15:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xy4vfT9K;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zwq+iPPO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UmsUd+Qd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7JAS+t/zgpRyYi6wu29uT+lACpZ2gFrQqu3REXgajIU=; b=xy4vfT9KOoYKZN
	AvxSALhSirD+MRnHtQ03vFkJ8WBq0+cDZIQ1XPEv2WxMsJyyPVF9GnAruL9FNozCubaXAnPOT+Ul3
	EM8qstiPN3SUFvJ+rVkTu4FuFEe2Z/s2HUguXSx1Vn+ek83cvuhywIP1fQe73r09+zSCypdAR54E/
	l0FaHfGgYke/e9Hh/RiFbVoOQL+5AfzCrXdjgg2eBIvkm483RNnMTG+4GtyZB6sz6OGOuTVWIC6+E
	OWQ3VCR748/wgr72BLsBoKAflpBUahzdjnhD/HhSPefc/VsHhuWNZsimf6W4PwBVUGRKupMIrPKbk
	Ob5Wfux/ge9E0H/m4WCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1dX-0000000AvUv-0WvV;
	Tue, 22 Dec 2026 15:18:47 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1dH-0000000AvPG-0607
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 15:18:32 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELSbV1303998
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 15:18:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7JAS+t/zgpRyYi6wu29uT+lACpZ2gFrQqu3REXgajIU=; b=Zwq+iPPOt5EPK717
	8AIo/iFch6RFH0Ne3HFiKXm/+pWnna8oVC+UE+Qtk72S45iSIgJd71jL51G2+LKP
	Zhn/e4AcTM5rUKhfRAsBCI49U23U1Cw0FQ3iHRDANOhw9mCr333fBsRrI/J+0nrg
	AJjFmUZ8Q+rNszHf+CG/4Jcnwffi+OPpCsPvgz9ENF9eEMOyAGclOhjq5FXnyNsV
	QD5iWQsju1VHjEvjhLdkM7KMQYe3c5/xy4qKSPH4KFnOFKznjmsuQvsdhQ6Wut8q
	T+pihVeVSwiLoyEplJ+54v1tNqZIrLaN60xxE9gClWEYnArDJ0a31DUCUyGPApSQ
	RXYWbQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5ta5p0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 15:18:29 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95370f75e01so120308485a.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 07:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952709; x=1798557509; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7JAS+t/zgpRyYi6wu29uT+lACpZ2gFrQqu3REXgajIU=;
        b=UmsUd+QdFkb3TJAsiBxrOgQP2P9c19ld4smT8rt/hBrVFwuWc3cxjXs7/j6CSOYF8a
         CZFHBpPjV41QFslNrpv5QlGbutzJ9m6NWpbj+skYoYeS3C3MBBDISL1WqxC9laqOQGjD
         OU92B/OjZUedPyRlhi1GIsNLVziAvklSnATysN18FeHiKfMK7XxBKM7PLTmW7xeLZM5k
         aAOvxzysQuUHDeJbI58s9xgtkkj24bmjopyG1Yi7b+WjvppmBy90Lp3VPvlEz+YTIlXW
         qjCEB+5bV3tIOHm2fwgsIimyCmpfCvWK8o/96sWN0Gd0rGjTDdin0TGMH4jbbsySZCHY
         9dxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952709; x=1798557509;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7JAS+t/zgpRyYi6wu29uT+lACpZ2gFrQqu3REXgajIU=;
        b=J2jz0F4uHJYzAk12J2IqUgKi7rdLQLeTGFuNSFfy6C7EhfRYixlB+kqAS8vE0y1Jj9
         2mMlupKL6EmaRXfFpsAUi7GqnliENWIoDBVN2B+oui//J2OrPNCJ4ahtc0KBmXmuwh3d
         svqrQM9NBNVHDcmoa/0DJ1Vrc5v7VllGo+t2CYSmu1tUlFoC95V+LF2FjJXFnPLWEKY1
         Xsp2NzczqD8/3/0aydq+iIzVDIcXtPkvmK4NBwczFAdKJt6PVMTeusR+t5dqed3gqhnf
         rT08J64BHwI0FEc6C+FlbMoi8JbcbESApj0+sgp21fQxyYDFtdMCLF/0vTMHz4mhtvBJ
         543Q==
X-Forwarded-Encrypted: i=1; AL+hErEubeaotdwETZffhKqYEiVCBsZPO3V00pyLG2GVxV2i+0oTxki+xV99uUJGqmzMIrvCw5zc6IBhiPEV8EbvKO/b@lists.infradead.org
X-Gm-Message-State: AB4q+uEDJIy1HJu6+t+4dCS/a+maxbcohn8johuaYGSymzjspSWGmYzt
	qZMSTFPpNpmgAqqXxhAxnIQPMmT1e3IgxtO1xdqjQ4nuLuBS3h8EwdErgfTptVgof/uNdQhVhwZ
	+bGyArwlnK8dTMrR3twabudpLaXOa0G4c3qnBpXGChnI62023bHsQCUBIhzMDGNnJr6WMIF7Qg0
	s0vA==
X-Gm-Gg: AZFdTZdsDY9JvrbGPFzEhiA6klgCWHFOgC0ppGgNe3TQQO2EEzhY7f+fImDKkSJEgY/
	mpMCEUdSap9mPkdDKUBlErlQv1nGDXerkM/IUKOFQJIxmSuR5kwWmE/jGgkmcUCIM7VGtSKb1Df
	3VjQB7VPYiNPJ1b+VBeS01u/y9pKXjtugKfxq7LfRBUwG4ng7lCHcTqfNPfBoy2KHony0gFFkKQ
	LS0BU8IDYdKOtYwDq6Z3bj/Nb8ZwPhBs9gIx/cXOfnF83RiwteUYgIA92kDqU/FhwIjIBAhzDSs
	ZiQw2wbQ83qzss2F4o8oSjTuxDYZY1j6qhF2a8U1FCdzN2hHsWXlpz5f49GakfVbio7LLJCQ5Ei
	tV5WSYvsxfuDKs55XBePFn8Poq0OibgU4KUQjze6ejg4fiKCCTF6OVK/zq7ilkcNpzv5vt+iwi9
	4WVWUwkQ==
X-Received: by 2002:a05:620a:2941:b0:94c:1c17:d6a8 with SMTP id af79cd13be357-9562d937fd5mr401622385a.37.1797952708906;
        Tue, 22 Dec 2026 07:18:28 -0800 (PST)
X-Received: by 2002:a05:620a:2941:b0:94c:1c17:d6a8 with SMTP id af79cd13be357-9562d937fd5mr401613285a.37.1797952708252;
        Tue, 22 Dec 2026 07:18:28 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:69a0:6ab2:3809:175f])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm1788472a12.16.2026.12.22.07.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:18:25 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:18:13 +0100
Subject: [PATCH v2 1/5] clk: samsung: exynos7: Do not define number of
 clocks in bindings
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-clk-samsung-nr-clks-v2-1-331151a43e79@oss.qualcomm.com>
References: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
In-Reply-To: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5767;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=adRepIEwGWpD45ZMLxJ6m2hT9UfKxbqdVWLRMnDKe94=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKpS8s25n/GQH9CDOM569wUMurAXQC6QJcCoZQ
 yaDZAX99j2JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayqUvAAKCRDBN2bmhouD
 19QpEACFAs9GbwhyPMKuY3u6b+QYD1eZL/wLPWSEVwBoNqdGUAyDSw6X+2UJQqVabK/YDsdtbRq
 wVoXogOt3Em0xnpfzO+ym2BIgXbYdW1enQUJDdxHfp+P7fk2XZ2ETn3oxubdgs77vqD42E4Hbpd
 g3pZ7+PM39RK/pcRxoXR6QcTdY0TeGKcepO2Zr8UHHRj+/QguYWp/OTokyO125GYZ0q4DUkTf7x
 U7rkvHj5/VkDWWWJzjdlgiCtvZA/L8MKu++9EAJCo3NLoFHjYdsIzniNbuXHDHlUupJrmJJ1evk
 dauF/y3YBDKvkiiW6Uo/O093I6LbwKqQR77Fw+8/DUgo9I5i6spVYUirMMFpDE1IRGKPji6CBmN
 owcYNQxqhcMD+qE0kf8Uf43DSM3SEmPB3D+lFF0fo/S+NZ+C48GAZYj/NLdtfBW82PfrUBjB3TZ
 UKJgtVXN9JYppz8hgssIyXgshW4JkWTkMmnn+Uv1lz7FwutmRRwzzmeDQJxUJTbxGRLuiE2prSz
 /nI2lOhIlrY4yAUksdTMjPgdOJhQdT8OuL5Z6rbhtnmuY7B1phBj5omZm0LsxDafn72P2il0ZvU
 EBopcnNjh9FvV/tGHJU8BR7AFmZNlm7ZdG24WP72bXRGkOyFu553rBvBWfCVnClWbhbBhxAht04
 PIT1V0YrH+shyEQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a94c5 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=hD80L64hAAAA:8
 a=EUspDBNiAAAA:8 a=j1yX0cFe86g4VHQfEvsA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: yZReHdwn3YiZguTLotEdfaTgIw0Ui85_
X-Proofpoint-ORIG-GUID: yZReHdwn3YiZguTLotEdfaTgIw0Ui85_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfXwSQVbo7SoThL
 kwuL0GaUojdgiTF8C/QpvjgW3zE+SXaE9HcmInSFC8PT7EILbdMrzokHyh/NOqYZT9nEBOo6Xcn
 O7cEQuiTlf0cnaVFuGao+6IKHh9hmJg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfXx0++uEmdCYvs
 6R7MBGVyZJ6+gB5kSaf8+HloawGQtq9DFjNFsfMe/ghNGIHEx/9jJtLhnYWCdT3K6tiUlUQ9ap1
 HLPo8ev7D2+Xyj9cThh7Qtbvlqz6p1U1ffeXCTP18YbqB0Nl44yV4TP/ok6kf0w8vRfyK3VK20e
 14/yD89NeON1n/HURRoiTxUu4XV6f0YW9mtfPCUOS1h5guRWYwhUKH4SKleWJ6lOby1JBRAdkK7
 stAzPqxpaY9L4b2YsZQjF8qIuJAp7nzC0MkOzGvcUxHAXC4AdGqCp37SadNL4dh5GWeqAdpN0FU
 XgvqdcghHJQRv2d3J48cwvPiO1RHJBdP2je9RUhwpZNJxnlU1oFr53UBnPh6/rWHtsqZ5BdxQpm
 Qa5pkBoox2Sew/j/Dnp4hi0ZfY9lGyUETRq/Wnv6xxQGhEy2FH2QfFt8yn0bvVfo+4itGk9CyfJ
 HqhWLtGXxkPwNpHJ+KQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_071831_177973_F8294B71 
X-CRM114-Status: GOOD (  16.99  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Reviewed-by: Alim Akhtar <alim.akhtar@samsung.com>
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


