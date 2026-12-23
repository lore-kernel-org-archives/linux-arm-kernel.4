Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AEFA606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QZRgS1ox;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A8yT5vXy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XU7RpvKA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QFHM5dwc3RfYhm0uUjZmIpxVBu1hWxfDiD/cfFhCYGU=; b=QZRgS1oxz59agh
	XKWxMg+upnimItkNWV6/k3QOzY9sjIdXaRC+gsBl7xH7QBGW4uQp7VCa5bt5bWoOiMWPkRLPU31WW
	kV1dYExK8x0nmj7jKhxAO1k7DD+KM0V69+ac6VN8ev5EYChskzXy6woycht6MnrQVOKQB5DiKCzc4
	4Zgv+BlvpDx1axo6wIV1PWqGpqpaWpmBRmysEt48qlZF1SWb0KYXpHoJgbQKdKRctK1e5WsKApXm+
	/KTpHBQOuV2Y/zSjXvMrJxScpN4VVlUZjeW5vEp0uFXILAqcRRZ4pmwYaT5XNXzWmiswF5dn2l0to
	iUtRSwJVk5ILrm08oTtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA3P-0000000BpBZ-429z;
	Wed, 23 Dec 2026 00:18:03 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA3F-0000000Bp1Z-0XyS
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 00:17:54 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKa5fU665894
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:17:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QFHM5dwc3RfYhm0uUjZmIpxVBu1hWxfDiD/cfFhCYGU=; b=A8yT5vXy9muXmVKg
	ypOaHB+3yFiutTI3UPaUV5YVAaElubKH4w8EA/Qvrzlq6H8yXebMzhfVb/Q1zUig
	Mo5E9RRom5m+lJRvzteAW9aJxXhiZSfhA4/9+iusUHWxINcw6AG1x0xBN/62wlk5
	wq/bWToYxj3A5FkkzBRsvBM2UzFCgnKhpPVDA2ruceppTafSZ548WGr3x1O4w3uH
	sZDn97PpsRWejg4xUMWcPARmfS7mOkK0Ca6d2atf3Kqz1FYZ9wTH9RxFkGfrz4sy
	rbQwhJmHCatWlp0otCHGLSah/bZnCZWuXphGqT8iPqp8HWOLohjcdfgUrN7t4Aoz
	MjH2qg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww2rdw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:17:52 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9541f7a9888so194700085a.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 16:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985071; x=1798589871; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QFHM5dwc3RfYhm0uUjZmIpxVBu1hWxfDiD/cfFhCYGU=;
        b=XU7RpvKASzVe0yNhlkSim1JDPT18L3AAKRKE3MPXrGcl0GkkSrESoSTRXQCkhGxbhk
         X5CFtXoEfDkgzr/R/I1CU/Fl2uF20SL87i+BNv7ruL1ukBt3e5YL6PMM2ME8l3M58xRn
         FoX+EoZeHHqXgoNozTT+waGsDh2hEPZeZwrFrmQA/ltvHljyqi2OehwIXWa+EJVdfq6n
         9/myds7w6Z4rmgygu342V5RmMuBMx7FLjBK4Zc5CacEhch9qpryxPx1GhxEF+2zLPWdL
         4Eo4DDp1lU0NWdLfeaMQ64hNxGGc0djjJ5reMf8vGHvSYmrlv8QEY85apmzNIJ5RW7Z0
         ZnFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985071; x=1798589871;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QFHM5dwc3RfYhm0uUjZmIpxVBu1hWxfDiD/cfFhCYGU=;
        b=TDGPVwpVub52j2bccqYRPbnQXe1ek0+DwrgE6lSBbQ6e/LLapzdtulcVhEaPfsDDM9
         Q8EbLBV7Xh+8NJaiy8+BKNZ0CqXTjL1wzVzC1znqFLUkgqwyJFdl2i3i92NTV4gbX8g8
         UxHQBAOfwCiLh3O1WBynVAdkYILr9XCzTrf8zl0q+KQ8fQb9tXUFBOo/Y3OUen56/ya3
         i4b1IDpiSYO2DuOrg6zjDRNmhXIWBsPR6e4CzzPwqSjFvfqKxk+SRy4XmT2k96L/GqOT
         co7yrl83dyeqCwzdEwFmE4KkIUx1MYBjwwSm3Z2l/idMWqWy1x6kFDjLLa7mYj3PegkU
         uhIQ==
X-Forwarded-Encrypted: i=1; AL+hErHtE9XCpo4Zgr2+6lgl6Fsxg3s2kYkx0B4TAluF11YIQ/gwcFvabwUBZn5LrOJpRLi16I40vkKP/Yb5hPrsbg38@lists.infradead.org
X-Gm-Message-State: AB4q+uFin7Ffd8rOD/kdBJCSo5Tpb0+67kG20noTJitDr7wvBf9FWc1Y
	eudV0LOyEPrUDeyi40CFc7UeEbiUJ0Buj32xmhXivw3uXEvETxT3CIXgkSNTSbDcFVz2qNeHrQ2
	LAqEq0qD31bWkWZ3B/luB459tctaS7zlbnz1qPaBvyYdw7/qk6Xz2I6L4RGBNzgqsM5xzT+Gel/
	Sh7g==
X-Gm-Gg: AZFdTZdulDUv2Onv3f5qz3OBhmRI3a7LRTD4YOnM/upb7OH+H1S/EFuxh8d9YIvzW3S
	CGoBksefNf81pFXKHJMVgDj157qeOa8wgKP1Ss3MkHbB7A5J/br3crTjym0JfHkE/C2c2Q5XS/Q
	RSzQOJ7Trm+xM0OXt4Aq6xWtHqj9Aval6VWz/9iUow+CKZfSJRJ98UAT08rw98N9fgdgm5tH9oO
	oY8tGKXGH/lyl/0IGb6reRfGD+/nuaK31DhsTZRVQF8FeiuP5rPcMkp4Y/T6e3GDXUSJ34EIhQb
	u/bNxWhtkO9CCckYUmwrhbd0g/eSV5ewX63x5YIqSv7N6NhQHqeWMd+qKLiLF1mDDhmo9DHig4r
	5JTq9Qu8xvcbcmTfRneb4c77uHGg/b11XeXeHHwniLBDKvHt2E2mAhHWj2mLaTFm6kRnYg0IvrB
	Y28lSD4LBFQPaa1SuTAuvdTeV9I1HUtLcleUs7Lb4j9Pyr26BAS5u+IUm+oLuOtuwUOKxS9e/s
X-Received: by 2002:a05:620a:44ca:b0:955:4181:f2d1 with SMTP id af79cd13be357-9562e0f65b2mr642285285a.51.1797985071355;
        Tue, 22 Dec 2026 16:17:51 -0800 (PST)
X-Received: by 2002:a05:620a:44ca:b0:955:4181:f2d1 with SMTP id af79cd13be357-9562e0f65b2mr642278985a.51.1797985070794;
        Tue, 22 Dec 2026 16:17:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:02 +0200
Subject: [PATCH v3 08/19] iommu/qcom: extract context bank programming into
 a helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-8-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4311;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=MtwGIErnaMcN2DjHLxs79noRCoyd3Ilg4u642lqYiM4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMAufQ4LOz7rDhATJ5pFlaR5oVy8cHzCQHoo
 4Z00pi5hEaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTAAAKCRCLPIo+Aiko
 1anMB/42O8HHSraLRoGMAW9jpxGbac45MYRYmvO+VaMd4JlzlXCZhts4+T7OCYtqK1f4xp/n2Yf
 q1dx4iFl8jjl4O0rQxoiHhtMbSjLjACGyOyFbOChlhhLYek+Ho+EDLu2WRCM+Nipz7pDS/MDXD+
 jpT3bjpVDLOx0+NQXLrxAFoWi11SAlM/zsqDvYwfEuCavpoO1Ew1s5CmxiHk6SVBzQSe60t0i8K
 xrcm9dOXMUjhODukyu9KVAjMudKYCWlprMlmhzhWSdK0Bs3hu9X3EwxgiYdSzd8MdLXaEtlgiVh
 /8PnbuDC7RC0C3WNh05/ZcufJu50JEOlI9VHmElrFS2MnONH
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b1330 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=MSEd98K6oq7_lMZkQTgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: 2mbgvgX3yVaVAaEGNca630M3NeCVs8E8
X-Proofpoint-ORIG-GUID: 2mbgvgX3yVaVAaEGNca630M3NeCVs8E8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX1HnWj1gyXcvn
 fAEG87/MkG4KyrvNG4y+bVkGOZkJfZAOK27z2+mDnLrmWB06zkSGj+rYFH1XeUbya4NBiP/Oo2r
 dyGyRM9yxsirJsvHiW3Dl2xqYosupHM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXyDMsB09HyMch
 bzViWW7Ar3LCWbjviW7UfvCBh7B3gSBKR1uVKaDiZU5CbjBitrIBny24x1f/eNkLBya8Wn64m9u
 A1PCz77XYHGc7/KpB6yBHnRsMYmldwHIdXm1fP5Lo5OOZHb2yJVea1QDO89dYpH1JSDkeduwG9g
 woWE2Yn3wMLAOTFGcG4FkQ+bZAKGu3ZePsh1fub/9la1iNZdEuxivSDlFVoXfjNRFciC1lvslmB
 gAWEWGpEEL9p4MMnGHsnEBjbg7vXdPVW7bppzzS3MdjuiHBUycwpoD5j3/4pPOax++75vWOsoqs
 2cDI2Xek6txU3GOqNCG31mNQC2NQ588GhJiSkxd+d/MgdV7Auol+jrualk061gRoGz9p/HV0f4T
 /Dk534SFTq4GXzT3m2wbSuGiwVZLSKsRjPq8OJ45swj7gbGwiK1epQgMXWihjxGCeThNNM0Qa0k
 g05XKV7sn0ixblWUUsA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_161753_317895_1521C3A9 
X-CRM114-Status: GOOD (  18.54  )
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

qcom_iommu_init_domain() programs the context bank registers inline,
with values computed on the spot, so no record of the programmed state
is kept. The MSM8974 QSMMU instances about to be supported sit in MMSS
GDSCs and lose the context bank state whenever the power domain
collapses, which requires the driver to reprogram the banks at runtime
resume.

Stash the computed register values in struct qcom_iommu_ctx and move
the programming sequence into a new qcom_iommu_program_ctx() helper
that can later be replayed from the resume path. No functional change.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 66 ++++++++++++++++++++-------------
 1 file changed, 40 insertions(+), 26 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 841d09838c97..571e92f5de83 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -66,6 +66,11 @@ struct qcom_iommu_ctx {
 	u8			 asid;      /* asid and ctx bank # are 1:1 */
 	int			 irq;
 	struct iommu_domain	*domain;
+	/* programmed context bank state */
+	u64			 ttbr0;
+	u32			 tcr[2];
+	u32			 mair[2];
+	u32			 sctlr;
 };
 
 struct qcom_iommu_domain {
@@ -234,6 +239,32 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return ret;
 }
 
+static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
+				   struct qcom_iommu_ctx *ctx)
+{
+	/* Disable context bank before programming */
+	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+
+	/* Clear context bank fault address fault status registers */
+	iommu_writel(ctx, ARM_SMMU_CB_FAR, 0);
+	iommu_writel(ctx, ARM_SMMU_CB_FSR, ARM_SMMU_CB_FSR_FAULT);
+
+	/* TTBRs */
+	iommu_writeq(ctx, ARM_SMMU_CB_TTBR0, ctx->ttbr0);
+	iommu_writeq(ctx, ARM_SMMU_CB_TTBR1, 0);
+
+	/* TCR */
+	iommu_writel(ctx, ARM_SMMU_CB_TCR2, ctx->tcr[1]);
+	iommu_writel(ctx, ARM_SMMU_CB_TCR, ctx->tcr[0]);
+
+	/* MAIRs (stage-1 only) */
+	iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR0, ctx->mair[0]);
+	iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR1, ctx->mair[1]);
+
+	/* SCTLR */
+	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, ctx->sctlr);
+}
+
 static int qcom_iommu_init_domain(struct iommu_domain *domain,
 				  struct qcom_iommu_dev *qcom_iommu,
 				  struct device *dev)
@@ -293,32 +324,13 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 			continue;
 		}
 
-		/* Disable context bank before programming */
-		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+		ctx->ttbr0 = pgtbl_cfg.arm_lpae_s1_cfg.ttbr |
+			     FIELD_PREP(ARM_SMMU_TTBRn_ASID, ctx->asid);
+		ctx->tcr[0] = arm_smmu_lpae_tcr(&pgtbl_cfg) | ARM_SMMU_TCR_EAE;
+		ctx->tcr[1] = arm_smmu_lpae_tcr2(&pgtbl_cfg);
+		ctx->mair[0] = pgtbl_cfg.arm_lpae_s1_cfg.mair;
+		ctx->mair[1] = pgtbl_cfg.arm_lpae_s1_cfg.mair >> 32;
 
-		/* Clear context bank fault address fault status registers */
-		iommu_writel(ctx, ARM_SMMU_CB_FAR, 0);
-		iommu_writel(ctx, ARM_SMMU_CB_FSR, ARM_SMMU_CB_FSR_FAULT);
-
-		/* TTBRs */
-		iommu_writeq(ctx, ARM_SMMU_CB_TTBR0,
-				pgtbl_cfg.arm_lpae_s1_cfg.ttbr |
-				FIELD_PREP(ARM_SMMU_TTBRn_ASID, ctx->asid));
-		iommu_writeq(ctx, ARM_SMMU_CB_TTBR1, 0);
-
-		/* TCR */
-		iommu_writel(ctx, ARM_SMMU_CB_TCR2,
-				arm_smmu_lpae_tcr2(&pgtbl_cfg));
-		iommu_writel(ctx, ARM_SMMU_CB_TCR,
-			     arm_smmu_lpae_tcr(&pgtbl_cfg) | ARM_SMMU_TCR_EAE);
-
-		/* MAIRs (stage-1 only) */
-		iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR0,
-				pgtbl_cfg.arm_lpae_s1_cfg.mair);
-		iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR1,
-				pgtbl_cfg.arm_lpae_s1_cfg.mair >> 32);
-
-		/* SCTLR */
 		reg = ARM_SMMU_SCTLR_CFIE | ARM_SMMU_SCTLR_CFRE |
 		      ARM_SMMU_SCTLR_AFE | ARM_SMMU_SCTLR_TRE |
 		      ARM_SMMU_SCTLR_M | ARM_SMMU_SCTLR_S1_ASIDPNE |
@@ -327,7 +339,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN))
 			reg |= ARM_SMMU_SCTLR_E;
 
-		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, reg);
+		ctx->sctlr = reg;
+
+		qcom_iommu_program_ctx(qcom_iommu, ctx);
 
 		WRITE_ONCE(ctx->domain, domain);
 	}

-- 
2.47.3


