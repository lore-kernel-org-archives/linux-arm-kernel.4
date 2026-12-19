Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C0D606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Da2EAjc6;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jRjt0+JB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WXTKvBaL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lcGcY8x2QUvtY0GpkEk/v5972Lm7yHF3dtCHWwkXC0s=; b=Da2EAjc6xsDcdX
	NtRZzddvi6jBX85L70Bmm/I1aOpVEHHWKS1Suh3p/wfyAaTV4I3LmlsidDhT6MX2vOKn0HlyLJKBP
	EKs8XUJi82xAuOxyqZxLLWgubGTAjsE+7uOra0VUKIGVQmvaZtV5++cqMatkqgPnmb+JnNEvyGT/Q
	bA53ztQfkwEBaiaOOFp5tfSE4J+b+2npVs8Dos43EMVlTAFkAK87uoqYtqIwHtX3TaXVdRl4/3IpN
	skqDxuKp4tFMmbCeQepL00xvn8cnG6r8oMkDDlDB/7lhPYBjm02670HWqjc5Ej0g+kx+5fN+VYfiC
	E6RgXVWtsPtEZkamC7vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesxI-00000004juI-0OD7;
	Sat, 19 Dec 2026 11:50:28 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeswg-00000004jZO-3eJx
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:49:52 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uI562134606
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lcGcY8x2QUvtY0GpkEk/v5972Lm7yHF3dtCHWwkXC0s=; b=jRjt0+JBrY1+GSWw
	UoTZO6cNl4VOKcorOdGDlop5xsIfIpYEhpiglnEZhgNJIUjMmjErG4kHgJK5p8Ns
	sRsrqyYGIScQtGYhtsssU1/xqC4MJm0NMPopZtOc4RI9x4ydrs3wdxL+NN6+9chv
	pYn2zx3qz1AfvyUAhTR7H19NX+5ZejRucpD0dmuKdw436ZPLlEtPLs7K1B+70tjk
	ot1SkVsnnTDZop+GLoSls/+AfRAGCNSR4SY/qBW1tOHwmjWT2Douwjo3A/aQha54
	bbd9FJjdltQZkMkxtk8MXk7kYAPcVikZLAYiVyAz4tAT30mO/+a6X4XvmIEWigG4
	+oHm3A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9ns7wu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:49 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-948d83322f6so504479185a.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 03:49:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680989; x=1798285789; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lcGcY8x2QUvtY0GpkEk/v5972Lm7yHF3dtCHWwkXC0s=;
        b=WXTKvBaL1FuN7s/7v558LfcZpnBj80XviTtiWKlEoQLluQg6DmVU4vl4tmSRuOVdxO
         e0AJjEjOaF6ADrIf26AVe7jRpNm2dAH4zUc3YxlXp0aXpHf+WVyZnGUfXPZaI66H7qeq
         taTBOweO4W26H+7euSR9JvOWieetA1XR/HGwvXPKd+LxVw7R0sTo6q9pfPRTOrGGDKDG
         p1K276KFRgdSYxsXUI44AhtON8tubzWmS6OojNhJ551ByqA8C7TK2gwR/K11fKjJQChH
         7sp0M+vhZazz86xrItE8wbc5R8SxgtgQM0wZHJqxVbDtj3yGrR0bQfKi2L9k8KRhxbmz
         Ymog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680989; x=1798285789;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lcGcY8x2QUvtY0GpkEk/v5972Lm7yHF3dtCHWwkXC0s=;
        b=wepFHG9893bkPQF8xqo0dnnYpfkwO+pZO2GqqERwqPDVxas4JP+lIH0JoYVX7rqXRY
         KTZDBBHVEzm14gPnU1Brmkc50LFwqcBiJKl/vOZGj0XgbzUoEjFLJH6dWIxRzxH5Qbh9
         hUk8RZGr7R83m6X6sxSkG0QPgcKGcq8laKssFJGz6kkjVqUc3OsT0MbvAYejY0Ub6H+p
         haiuBLNAdqMpSN/lNmgtEeA4d4Ai0D4b5lP/KOkqlXAmRwfX7Hdh7HtdKoQOKj8LrPsv
         KwfIOIfkHiOAiyX9GhOEIy7CTv91Mhuoj47G4HFch+hiAi+DtUE1EQm1vm6hzixW2fl6
         446g==
X-Forwarded-Encrypted: i=1; AL+hErG3Y9XUvzIuiNDolNWMkejelePJYj2T8p8vP9UXLAB9FirJa+XJz32Xlk4pyQqHUOEB9yU6IHDI+EhgzmMEVtqS@lists.infradead.org
X-Gm-Message-State: AB4q+uHirqfVXOySgwHP2l2vDQF1/zFiFKGxI/oPYJe8LsApODDrKlOS
	KmAltJTR2VpC3Rwk9ed8aSQILVU09tVPB4b17pqRbiOwCJWifHM6DGrFBTqS1TuEpIhm5F+k3BQ
	HWOXkvxiV7zsBfwlG/PtH1fwYreXvNUFYKkGpmfaeH65+UakMy6H2NZTP0szOwRxoBy17cGl3f8
	Nb/A==
X-Gm-Gg: AZFdTZdnTo6TDDwT69TO8CYG92w53xlkCaNFdTW81hzZyWQO74xKxPW/t0I6VJiljXL
	d8SYUiwm20fqcZnMFv53Cnaj5D8Q0A44Wgj1dmJdlNeyiYYgfNoDo9CBTRk+SO5x0wC3S/OlfDq
	09M0TDvoq2wEPztMTCexnMzN4neYIflcUVrWEI7c1Tnq0bLGiM5gEpSc3AqirIxtNIkruUUB35c
	dqYn/sBa/ZstWWlv8VcNbfbRkMVLkJZT8ccgDa4PMq2MxJLq6kTKrsgZW1oLTgCUP2KbYp+k8ns
	32Qr3gkoFAFYoPSNGoJQ05yMXpDw1XVCR2sf7jckzKrLDGDGxjorvURZu6z0QVnNeoJqP6JHsDZ
	2uE+rz3fpijI6SH9hVn7P/MCOcidQhjxi1K09Kb3ecukfNiE18inV6pe+0Amfg05JD3dHXuJkFc
	qALTENoHKriffAQgFXYm4FKoEl/iAv7+GDnCpA5fCUy2BszkCmuxWIN0DKCwA5oQY5dYiKQdca
X-Received: by 2002:a05:620a:4711:b0:949:7c8c:54dd with SMTP id af79cd13be357-951de86a5c2mr255589685a.59.1797680989154;
        Sat, 19 Dec 2026 03:49:49 -0800 (PST)
X-Received: by 2002:a05:620a:4711:b0:949:7c8c:54dd with SMTP id af79cd13be357-951de86a5c2mr255587385a.59.1797680988704;
        Sat, 19 Dec 2026 03:49:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:49:04 +0200
Subject: [PATCH v2 17/18] clk: qcom: mmcc-msm8974: power cycle the Oxili GX
 GDSC at probe
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-17-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2624;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ophaxfGA3GsA5Ta33tDpWFTpUHAbBt1UnyUdOebCGws=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7Zavv6l20cFW0IF/rra5HI4vPsRUR/wUiBXpuTUtIXRO
 pXvvgV1MhqzMDByMciKKbL4FLRMjdmUHPZhx9R6mEGsTCBTGLg4BWAivA7sv1mq5kVXWR9nl3+/
 55Jx5cu6g+ft5i4+9LSg2VbvxdkDb0K4i4zOygXOkNdyeeC764TQn6tHWj42BZ2I5dBVfrcpi6F
 vndhnAU//jtSUOsnMLJ3G/YzsFh6RLd8fzwqdyVG6mO2UTk7gyXbbzd0qYrM527QYYpZuveE0m+
 Xa7eKizAlaa2dJ3jZNuCh/n5/1xcY8A8kzWTmGwhMWRVZJnktay/L9/Xkm0UtFORwRDyRlRI7mn
 pJfFP7vyTW2Du9LnJFHpwQ6a1+u/fB71Vsnt20b/ZX45Pjs1jpci6ltillmFf11reormRk10Y5P
 5vQcMMrzrjmy4oLwHS2j3xU8yv+bA7jluZZblKpGNC4BAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b266f5d cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=5ZyrzoHgGNSj05hBIYsA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: 5DVenewTf1qNZY2WBKupcK3bBNRN4jfb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX97EaqWkO0cDJ
 WrFQuGgVoouSmpq6z501JZaN5JRvspusjOHkoKSz5zEf/jXFVKOUjNUo9yP6aukSIA/QSPXxOER
 mHjPzZ0pDZUWAg4O1psamLd4vHtaGCYQfmTFhv9ywO+FzSB+7dd0mNYEWSupn7IqA+BYeS75Zf2
 Z8DTSmxcDAE/bE6JbaQt/Y79L9PhIaT8BZobPL+U6wY1MZ9xzXgXVNCdu4zf9rV80WxrzvLi/sc
 6ZtMYFkWZYs/7ZWmXPIF6ULXFinLUlhHLPZ/Rp7/6bFIGxUY06cHau7uLzn+9XvKZGznRnt+Th+
 WHwdsdCYfyyI5wv5M5/uD7/5X/rYu2ys9OnCHICUSYczIa5WCXcwghdXWVAUJIv3E2fLCu06I6u
 LC8Px/EXXihSxoSAPgZp001LOyjnpCtM4/070DQ6mlqkQLacbVd2fveU7gGhbfqtkwqFaBU41Yn
 zfWw5FjK4Q4U6bIOtRw==
X-Proofpoint-ORIG-GUID: 5DVenewTf1qNZY2WBKupcK3bBNRN4jfb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX5rDjHCUCmIUY
 3dXw+E7WTnV+JWnX1wJxIzCkAM4qNrR9V2s2GRbgskxZFAepko5LS7EIphOpjYi2vULsrYrxjWK
 C8xubZw8kkhZSDeCgNfk5a8Vy95F+Os=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_034951_123760_AEFE4312 
X-CRM114-Status: GOOD (  18.43  )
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

On msm8974 the GPU never initialises: the first hw_init already times
out waiting for the ringbuffer to drain ("rptr/wptr = F8/12") and fails
with -EINVAL, while RBBM_HW_VERSION reads back fine. All later attempts
fail the same way.

The bootloaders power the Oxili GX GDSC on and leave it on, with OXILICX
off. The core does not run from that state; it needs GX to have been
collapsed once. Downstream gets this as a side effect: KGSL drops both
rails at the end of its one-time init, before the first real start.
Upstream used to get it from genpd powering off unused domains at late
init, but since that was deferred to ->sync_state(), genpd keeps GX on,
and by then the GPU and its IOMMU already hold OXILICX, and thus GX, on.

Collapse OXILICX and GX at probe, before the GDSCs are registered, so
that the first GPU power-up starts from a power-collapsed GX. MSM8226
has no GX GDSC and is left alone.

Fixes: 13a4b7fb6260 ("pmdomain: core: Leave powered-on genpds on until late_initcall_sync")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/mmcc-msm8974.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/clk/qcom/mmcc-msm8974.c b/drivers/clk/qcom/mmcc-msm8974.c
index f2e802cf6afc..c6aa7da577d7 100644
--- a/drivers/clk/qcom/mmcc-msm8974.c
+++ b/drivers/clk/qcom/mmcc-msm8974.c
@@ -2747,6 +2747,22 @@ static void msm8226_clock_override(void)
 	cpp_clk_src.freq_tbl = ftbl_camss_vfe_cpp_clk_msm8226;
 }
 
+#define GDSC_PWR_ON		BIT(31)
+#define GDSC_SW_COLLAPSE	BIT(0)
+
+static void mmcc_msm8974_collapse_gdsc(struct device *dev, struct regmap *regmap,
+				       struct gdsc *sc)
+{
+	u32 val;
+	int ret;
+
+	regmap_update_bits(regmap, sc->gdscr, GDSC_SW_COLLAPSE, GDSC_SW_COLLAPSE);
+	ret = regmap_read_poll_timeout(regmap, sc->gdscr, val,
+				       !(val & GDSC_PWR_ON), 1, 2000);
+	if (ret)
+		dev_warn(dev, "%s GDSC failed to power off\n", sc->pd.name);
+}
+
 static int mmcc_msm8974_probe(struct platform_device *pdev)
 {
 	struct regmap *regmap;
@@ -2763,6 +2779,10 @@ static int mmcc_msm8974_probe(struct platform_device *pdev)
 	if (desc == &mmcc_msm8974_desc) {
 		clk_pll_configure_sr_hpm_lp(&mmpll1, regmap, &mmpll1_config, true);
 		clk_pll_configure_sr_hpm_lp(&mmpll3, regmap, &mmpll3_config, false);
+
+		/* The bootloaders leave Oxili GX on; the GPU needs it cycled once */
+		mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxilicx_gdsc);
+		mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxili_gdsc);
 	} else {
 		msm8226_clock_override();
 	}

-- 
2.47.3


