Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B2B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qqdPRs3+;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ONV/Co90;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YxhZn4c4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VGBwcihm64kGzHa3tLdBiCWf4sPcP2VVZNLqejGFnBI=; b=qqdPRs3+zpdWEb
	3V6YhNN2yts12idcfKyw9YkZYDJU9hFadOmW6M50rseK+FtLA35HtGP+rc0l/ykcekwkuKv33t2L1
	c9KupxJuQl1MDKrYN/XDyj0WHIHBQTVB0VGbQOcIYHdXKXUMGl4csPmqNwfYsYwcJKGq9fQM1XgSR
	nfBTnkPWq7qS80OIaDuqsJc/twy48Ll6iMghMWaxEMgeCmk8JluMDIAkjZ8vhrym6Jud52jsQ+3mt
	2FB/+WcDWiXIFr0e6VNyZ9NWk4yw7gld7KyHZall7CcFu3eBu350wFRthuUS7k54Hr/rVSdjRf2GK
	0NlzQHRJWk25en7aHPcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA4B-0000000Bpsl-04kP;
	Wed, 23 Dec 2026 00:18:51 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA3n-0000000BpaF-0Gzi
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 00:18:33 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaLI91309213
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:18:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VGBwcihm64kGzHa3tLdBiCWf4sPcP2VVZNLqejGFnBI=; b=ONV/Co90iRdatPTl
	TGhG1jCngy9PtFgLbV49itcPfL6YXtkwsFR6IgZ5PI4Cjma5tp0JTOMtE6d1jYvU
	s7ORv2fiD55TaFJcYWyoCgDaJGk1a2aSZN90qjyoS4WY7iycelbb/6nWC55LBKfe
	ulONF6Bp79ktZn04fsgG4o3LdXc0HSLPWZZ9YjYOQXxwDkCO/YbqFcwv9ziSuA9r
	1iysA1l1ptX+o6DWqmtGaCANALLcCIpotB/LNSq6n/T6b335kahHp27ZkypTWoPw
	EHwMeYCRU/4J2tdqiiyjLewK7TI0tNFp4NfeP75825xsXoUd28jEjJIOi3nz5qQo
	mwf6Tw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1tkfm4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:18:26 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9528b562a8eso264865785a.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 16:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985105; x=1798589905; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGBwcihm64kGzHa3tLdBiCWf4sPcP2VVZNLqejGFnBI=;
        b=YxhZn4c4d1E40zRTy6hMmlJerLK9gbwtwo6A4F6aN+RP3S0U1f792srSmC67r+litq
         SfGKK6p9oJauoaLaL2/BTGHli3GVvKMnz7pSE5Wo+bTFsVm1XsWOSyTIjJrFPIhiSQzI
         CBAjea5mwCb8wwsbxo+9481K8yEhgZgSb5Ubg6s4bpCgaE0PsQjVzPOU2PgYKSWmGuOp
         AFbje+vvhGQqPohAQZK+JdrJ0aa62fEB7TemC5i4ljYnAsNo1SPD+rCE9fsjtXpk8c1q
         of/rGF9LZ4uzll3+xNl+lSqQb8t4o/Hw9XAoHSHygiPNWwSdIgz6oBGh/jnA8oVQAR0k
         1gfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985105; x=1798589905;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VGBwcihm64kGzHa3tLdBiCWf4sPcP2VVZNLqejGFnBI=;
        b=klg5QU8fHmly3nIY1BG0cXlSwW5JnI4F3XdcQokKIKQFldsD7Dk7Ov+cXSpIaPXgKQ
         S3f4ZBAj7WEF87yHMC5lL9JBMpq2Fgmma3tNaavgOyuIm2ijkcftWO7vxFLi3BT9gGLM
         OPL+dVZsEyw74EBpvSaIo4uuFyHZLUqhISLZNRIXTY7wBlXmW0Q+Nq/Kuvqjc8db5KRE
         tWU7pICKv4wARrbNFHMKuCIHp74eFyoGA1cVndMub8FbMA+Bqukv+/XcdkqsWP6Lu5Zd
         si38Xc1enyZ+EKyBuj5+k1ceLhwdflvJI38Xj+GgdhngEwcecKRVXDa2y3YYJw/zRIoA
         sulw==
X-Forwarded-Encrypted: i=1; AL+hErEVx35ocdOdPJH793E2tYHmSppruWRzaKxCL+/lcpi2Dqq33qwQxFx0WkzUQ/SKAYWSedOJLVyWeBLEJZNHQn/0@lists.infradead.org
X-Gm-Message-State: AB4q+uHkKjgLOLlPKilVVKApmmAXUfHMwxlStmSR0Ic0j+3OZTDFY3Xk
	gQtDhjp723Iw8LMht5yMMSlD4DlR9i+GubWT7hR2rj1d4zgnsyPh32yQi2dnMAP5jBbBS87EZuy
	hMEqumt1vmvsB/yOHK0eyyV5aGUvB/BZfBUoaoq9KtL42XsL98NqlVwPkZaVwCOBNGbqqg+tmu7
	k8Wg==
X-Gm-Gg: AZFdTZe1r9W+aOYeuIxF5z/wQoE3ZSiT+kvy6/uIOspdfCKwIKJSjzzk2jQZWeqJh6S
	ti3SiEBfY0vhkP+Uh9TgxsDuOwsj/mklqMEe4ZHEPKX+0zzQv2+lKu7ZOLHf9ZFjCwO8Zria8Mx
	Ij/VWkfWQG303hAK2GArF3Q9p61W1ihRVbahFh8sxQ9i+P1QQb6HXTtPv9Mfn0Cs9WXrji5Q7SC
	p7w8q4q1IUKr4+Pu/3s5SMtBWt16saXXqTLKxmFKHxpm1OtOW843MqbhQUxOpaWqyDqZUwe4+uR
	gjeW2rpyMh+Uerk+nv/7ePKvvtih/Xv/BItc1NEvaMx5qDi5f7Zxej/UGEMvR7ooNFMEN/txz6K
	JaUh5EOAEapgbpmsjoTYU7yGA7J+bpKPUSihhsEuhTYpYvPiLuqKtPSmulVOgPW5cO5g2Lb54pw
	ep7i2KELQ5Kd7HLSyY3k/LoHqhAYh/mhkx6Ynr6pPR7lHw/oi/hQJ1myx671cPjBhJFtRaZWwQ
X-Received: by 2002:a05:620a:6786:b0:949:6027:7580 with SMTP id af79cd13be357-9562d656530mr516818685a.83.1797985105412;
        Tue, 22 Dec 2026 16:18:25 -0800 (PST)
X-Received: by 2002:a05:620a:6786:b0:949:6027:7580 with SMTP id af79cd13be357-9562d656530mr516813985a.83.1797985104981;
        Tue, 22 Dec 2026 16:18:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:22 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:12 +0200
Subject: [PATCH v3 18/19] clk: qcom: mmcc-msm8974: power cycle the Oxili GX
 GDSC at probe
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-18-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3281;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GqwDD/KS3JisOJyGf0Y19YuwHEK2IFbdjSXxXpx407g=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7a2MNsL/p8NXQ+83ltNWNEucjt15Unu2YvM9t3cvYbza
 /Mi9i33OhmNWRgYuRhkxRRZfApapsZsSg77sGNqPcwgViaQKQxcnAIwEbkz7P8L+eKYDCX9cvJa
 ZGIeJRjxLVhw7djSUrEeb6uSIw2ODkdWe35pdpUt9rv0VubTuQ/fI0SOr3Q6oj+PbYm0Gpczl4T
 XfykGJ8HXh34ylkvdcZnmyT5XqJ6/ILt/U7Tj8xnnHx6ZUHVUwNXsDXdU1dbFGc3K0RLqz8Iu6f
 Gv7Zr7kKOO3X1/fo6ztGp0SSrPpFkbCuZIHNXcKWm0ef3Jw5FCeaaFmh7ZzzoUa+oeK4XUiFkc2
 PLFpEJ8nu7bDsVj829qajWxbasX1nwuf1f3XFaKXnXVWllH7QMCql8Z9Jhv7VXpZEzTbXgV/u0T
 7zozx1/Jjy/0RF5U3WI02SBViH3T599Widv5UzwaOH4CAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXzEcsJXPttO07
 ZEWN3/Wvax68llay0eNLZucrZrQ3Y2kKuNVNgn8ciHZ1g2mSH2mhJAIr8SYln0NryNMecb4PXpU
 j5TZvOW5/iStmucc2XHy/VCsrZ0x5Pg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX3+4N2zJ/0KA0
 ulhKXNBDi0lf3W8G8jpPz7kQNdCGqwpFTszAtoSq3Dfrh5Sa234PDo7i5rrbhKaxeFMrG+35r1e
 JKYWH8da9qMbMGAM1DcvNGubNwXf6FNacm39/ZRcKwpEaoaiKUc/2Txo9NMT3lDRhoByZtHBYAQ
 nEG9/KAwoPk6b6O5u/6taStLo5S5o8Jk0QoDlWh4VUyjvPXzzFDhGe6Det9BPxRBRM4zFZ6zhmZ
 jYD7RvH1vwLAfF549Ug7FXWik6qjczjMSbHgCJiVrZ/pj1Z4uC0JidDCHX6Iyxr3h/K3c63TEbQ
 3m2CNMBFgDlqsV+TPzf1PhCwHjYa3fgXdmaiXXliWHmimNA1P5ZSicWw7IngCArfEstd/Kj9wIp
 Ibx+uT7VR8OglApkmoFhWtRGxzNk0Rdd/3phwL84UfK7YYcoLLvG6Tkl4so8d4Bz/6autcWP0xR
 0uxov42klhd65BgLMXg==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2b1352 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=5sZhapnqkJNf6wfi_7gA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: cUOR1HC3UpdwKFZ5KmmIwxnxj9FnwetO
X-Proofpoint-ORIG-GUID: cUOR1HC3UpdwKFZ5KmmIwxnxj9FnwetO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_161827_387762_37710FD3 
X-CRM114-Status: GOOD (  20.95  )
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
that the first GPU power-up starts from a power-collapsed GX. Clear the
hardware control and software override bits on the way, as gdsc_init()
does, and leave GX on if OXILICX fails to collapse, as genpd refuses to
add a powered-on subdomain to a powered-off parent. MSM8226 has no GX
GDSC and is left alone.

The firmware also leaves memory and periphery retention forced on in the
GX core clock (0x4028 reads 0x80006ff0), so the memories keep their
contents over this collapse. That does not matter here, the GPU
initialises after it, and gdsc_init() clears the retention bits right
after, as GX is then off.

Fixes: 0e789b491ba0 ("pmdomain: core: Leave powered-on genpds on until sync_state")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/mmcc-msm8974.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/clk/qcom/mmcc-msm8974.c b/drivers/clk/qcom/mmcc-msm8974.c
index f2e802cf6afc..8dc2d5ab7564 100644
--- a/drivers/clk/qcom/mmcc-msm8974.c
+++ b/drivers/clk/qcom/mmcc-msm8974.c
@@ -2747,6 +2747,28 @@ static void msm8226_clock_override(void)
 	cpp_clk_src.freq_tbl = ftbl_camss_vfe_cpp_clk_msm8226;
 }
 
+#define GDSC_PWR_ON		BIT(31)
+#define GDSC_SW_OVERRIDE	BIT(2)
+#define GDSC_HW_CONTROL		BIT(1)
+#define GDSC_SW_COLLAPSE	BIT(0)
+
+static int mmcc_msm8974_collapse_gdsc(struct device *dev, struct regmap *regmap,
+				      struct gdsc *sc)
+{
+	u32 val;
+	int ret;
+
+	regmap_update_bits(regmap, sc->gdscr,
+			   GDSC_SW_OVERRIDE | GDSC_HW_CONTROL | GDSC_SW_COLLAPSE,
+			   GDSC_SW_COLLAPSE);
+	ret = regmap_read_poll_timeout(regmap, sc->gdscr, val,
+				       !(val & GDSC_PWR_ON), 1, 2000);
+	if (ret)
+		dev_warn(dev, "%s GDSC failed to power off\n", sc->pd.name);
+
+	return ret;
+}
+
 static int mmcc_msm8974_probe(struct platform_device *pdev)
 {
 	struct regmap *regmap;
@@ -2763,6 +2785,10 @@ static int mmcc_msm8974_probe(struct platform_device *pdev)
 	if (desc == &mmcc_msm8974_desc) {
 		clk_pll_configure_sr_hpm_lp(&mmpll1, regmap, &mmpll1_config, true);
 		clk_pll_configure_sr_hpm_lp(&mmpll3, regmap, &mmpll3_config, false);
+
+		/* The bootloaders leave Oxili GX on; the GPU needs it cycled once */
+		if (!mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxilicx_gdsc))
+			mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxili_gdsc);
 	} else {
 		msm8226_clock_override();
 	}

-- 
2.47.3


