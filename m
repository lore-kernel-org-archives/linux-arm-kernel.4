Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA67606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NhNcpvpU;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O0fifZC+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SV7A4h2j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vNcmxbJdReg36IX9PI18HwA8chjzTigqs+7aaWYgSeQ=; b=NhNcpvpUYpXlkF
	qInY7YaIF1KTmciB08XnshZ0rqo4PkAuUPYEyTHf5dwlT8pko283u5dNXzQWfFmOL0e3hj92vySdS
	YkS1S/T23MrYmqUeD+sEXbIHyo35Vd3oT2n8RdI0pgSK7prJ7WP4x7pU00n3AENzzy1DVJZ7Sdlgg
	RvwJaXQfmVmCKf2KWHbAXK2y1DBGKUlXCvKDkzkuwSM5D58TZUBXfp7Fmh55XdeNtENrmrerieqK3
	HX+BRIgtf1hr+AalYhkTMkTc8Ozi5Lweqr6El5Widq5mPTegR1RTaTVCaSWr9hJAX8pCDXva+lak7
	HxcQT+Sajh0TpozwMK2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeswH-00000004jCx-0d3n;
	Sat, 19 Dec 2026 11:49:25 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeswB-00000004j9I-1mNk
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:49:21 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uPaD4065195
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vNcmxbJdReg36IX9PI18HwA8chjzTigqs+7aaWYgSeQ=; b=O0fifZC++krO028T
	js55Ovd03QPl83ZJMsiq7r7e9TJ6cSSyiUmVrWq3xcw+o1/Q8tGJ+dUMWZvXxcpU
	05qxt3cuoNZsj0YojK5kvkk3qZhykpbgQMMjAXjPZwmVIu4fOGojG9Yfo74XumTc
	IEDBSRBG7PQulO6tf8LsVMMYVeFkxJB8Bga1N2ilck4iAu3Cx/YFeDKR/6WcbOzr
	vyQE15nqwa6eKZf5FTZ9rXCoOqq3MjYcOwOeaVBgCZaGyjMM2MqTP2TSNheCtMod
	zsiM86XZ1GTKES9T6Fh6gJcC1GHTz1lTNv+QfDWX6ns3PV1MiT9BG0BWXNIbBEzC
	Ip8wgg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj540t1f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:18 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b03c45677so571191185a.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 03:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680958; x=1798285758; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vNcmxbJdReg36IX9PI18HwA8chjzTigqs+7aaWYgSeQ=;
        b=SV7A4h2j8R+WORm7tBkFQpHHGiOl+ZNNgfQgKp047dxNaR6MtaNq8jHL+iRfDsQkr+
         13VadEtwCYRicXYeJ+qrZmxJpDmaWz6iikAJ5mi/eEoUdqlXME53/+gZLgnua/w0VetA
         378zN4caxSwSoqVtPmnBfVuYG3wF2adD2rRyEwtUlP3OMy02hAEGjTWLqCn8zF+DpZfT
         Yc3D0XXSL768i5VKKQH3yZsd3cDSSBj79mZXtrAgY92/6eFPS0g6kQ8Kx3eLx2MCzTrx
         wUi5tw8M1B0WjAe9EUlF0xV8Llwv/LI3CDxZLJstZdwFNJ75FXviXxySbcxJZ91KrGOr
         L9vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680958; x=1798285758;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vNcmxbJdReg36IX9PI18HwA8chjzTigqs+7aaWYgSeQ=;
        b=t8gXYWzjqhwdzguMS9M9iMd6acEzR7lUlBojFtsId6xaJGepYX/St2d7lhdzpyWP56
         HOU4//SHVq9qKmQuo2j8o2L+n7xPgmuaaC3kmpRab2LBVCTRoT9b/x6e+zNC+RtFVBKw
         1+jVxhPa7S4Z2T6BHm1P7xGOTdIHXmRxtNDMO4dZv2bAglW4eS2j55eGqLeQWA0aKkLL
         l90rz5uqDdKx2+NhqpGXAdsKtG10jVMjBpTbFo3xVm9s7tP4EwSFr0WrCdym9heqmI2o
         3Ofd9tS3J2j8guIyFh08kytzfiFqcN8mnrwzW0KJNnrTKz9/agrPPi38qOV1p/C2GNHT
         p4aA==
X-Forwarded-Encrypted: i=1; AL+hErG8xtJzuRhKnoAO6GfNm+B/qdZjJT2JDaCyAGoS0lI5+yTEa6chWxgtUpH21jwv2c/C5Pnh22Z323I8UD5572D7@lists.infradead.org
X-Gm-Message-State: AB4q+uGQ7xsX+++GibWUDo13MFLzWAIHq1+3BhMWoaIMzLO2updo8V0p
	+PysoRcq4+i0iWuJwtiRxipjrvwWNZRSatwU6aitoBWgkhVrDvD31/VBUuk4pPJSSXfZ1VySUqp
	V3qFJyE/xzwy7x3L+p6BekDbuQW1k5kPN7LJhpmg2Ck799OUpA2HQb22mxjwQnfP8k6Ydo2w43A
	fo3g==
X-Gm-Gg: AZFdTZcBR1ZH+P0ZORxdrpWVkDNVthbXzfwUZLMZn1ZrXMpisXYebKW9zVaI0sVSR2v
	RtimEYfq2rLbRIrnAIF1g2isnDVnllga0+TgHZ6z4WRJWE8kBnCc/Dtsf2sQzQ+3r1etmSNoktf
	z5olZBDZr2s4QUPTXXQ3T9fvpMCto8ScsaDH1CvjMTLPmk4jhVsE/AHyE2/ATEBo+GV7o2Pc1Xo
	aPtuKWdCkEiRmNO3tc98V8qc/8SDeeaE4gQ0t+ftVndf7GGKOIgfIelXtLuOSxeYriz71XNXYa/
	fq8BnCr4px14CLPeZFob/wUtYWK2OWosK1zT9VCQkq6j+GCdXJbZTa3o4Q/aAPId49wItN+QPFo
	ZaeySu+uTW8W9nEU/nkV3LH5iv6So3PYB4AtkSCvAd/bOvReU5a/AzYkBh/bLGxp9e3WwveHcDB
	4P/05R0dITfELNNkN8CmPGqKPurXYDdxrvGmR4gabzS5LOTQCQPoQ+lkU2BC7EYKB8xy+HZGoi
X-Received: by 2002:a05:620a:458d:b0:945:d852:1618 with SMTP id af79cd13be357-951ddf9395fmr250129885a.70.1797680957915;
        Sat, 19 Dec 2026 03:49:17 -0800 (PST)
X-Received: by 2002:a05:620a:458d:b0:945:d852:1618 with SMTP id af79cd13be357-951ddf9395fmr250127285a.70.1797680957421;
        Sat, 19 Dec 2026 03:49:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:52 +0200
Subject: [PATCH v2 05/18] iommu/qcom: don't touch suspended context banks
 from the shared IRQ
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-5-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2142;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5VWqUzKKsoPa7CmoPdVNt4rZITetu+uqHvViGSYc47Y=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8pfKy+ZONz08YMiMURg12x9iElbeDoQc5/l
 djDmaHl2kCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKQAKCRCLPIo+Aiko
 1WiTB/4/aezRdPtBYaZQMB0c0Ap2LhEj3Ym4ab1EwHTEF1MfLdqqnuAU8Bwd59i8tgHyuanwF7n
 gz3TCOD4Zq8LLSxzpcawOGY2RbPHPGF2W566ZvTGiAi9p0qsBgldSFY1l3lbMS3I2r0J67KIHrY
 bsZK91CNf1XARjWJ+hMxFEUa5PT/Ms0jQy0sX7RtnPRpFagDudlIKnjI8YYtSMMxlOcQEKWIVFP
 G6PeCn58Eys7UBStzsbGOlSPMUcdW2RL2VSj+JqdjxkbKarZNN3z0lsvvQX9HgVGvTT95rRSNqT
 LPrebWSbrs4NszNXXqJzr5V0rtGovpjr7iqjbKN/YKY/tdk4
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX0Y5LS8rjTu2E
 GgwLyc9MRrWmbp3gzjX5Mc8N2ZVTECTqfKeoXevmQpUVIKkBGb/Xp24yL/cLz5VZBo8UGhso6Yt
 yzfGCApa2auzSPH3BoYjKhNyq1JvNosJ3USu10qfmr7nOkgRq/qZXCuCb5xvQf/W7ktkwZzMqBK
 KWAroLs9HrQeRp5ZsBTiKP7NO6GhXCzp+6GNtISbw9qLOXCy6upKZqnwP6Ca8X6kGfLBWKfNwjy
 EJBWa02I3exJbEQly7isT5tpuCUiCmS25sczD3USmN/80hSzUBoeks2cFTQ9VZmPj6j5yePuO0D
 bWFMT+2BXGdMf4Abm8I78gC/yHM/6BGI2tUnnG9OZ2+2T0cTkvV1oKULPuXVeqYfr9CyjEae7Bx
 laSp1EJs+2dGkb8MPGVsSWd/rOvTDTt9xPiePyEreCh9NMs7m+/GRKSbF50WQjrOAn59tYP+vgr
 a58VY7zTa53Sis3Om9g==
X-Proofpoint-ORIG-GUID: BsXWKB0_YBDpjr7maciQFBFVT0Mqaj8H
X-Proofpoint-GUID: BsXWKB0_YBDpjr7maciQFBFVT0Mqaj8H
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b266f3e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Y49DhxChu-t1-W4O9gYA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX1ToCAxvbZuwA
 lh2YscpPB/gFu9EHKwytZW/YspYogW8JC1DDMHVH+/Gyrgf8uii7ljjLTPi2cgVhY5KepIIs0jC
 d8+BAEma4vy3MbCGvht7pdTxH7XsJKo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_034919_494912_807FC31F 
X-CRM114-Status: GOOD (  18.75  )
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

The context fault interrupt is requested with IRQF_SHARED, so the
handler can run because of another device on the same line while the
IOMMU is runtime suspended. It then reads the FSR with the clocks off
and possibly the power domain collapsed, which on Qualcomm platforms
ends in a bus error rather than a harmless read. Nothing orders the
handler against runtime suspend either, so a running handler can also
have the clocks pulled from under it.

Only access the registers while holding a runtime PM reference taken
with pm_runtime_get_if_active(). A suspended IOMMU can't have raised the
interrupt, and holding the reference keeps it from suspending until the
handler is done.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index a54765620d23..8a2f803dc075 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -191,13 +191,18 @@ static const struct iommu_flush_ops qcom_flush_ops = {
 static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 {
 	struct qcom_iommu_ctx *ctx = dev;
+	struct device *iommu_dev = ctx->dev->parent;
+	irqreturn_t ret = IRQ_NONE;
 	u32 fsr, fsynr;
 	u64 iova;
 
+	if (pm_runtime_get_if_active(iommu_dev) <= 0)
+		return IRQ_NONE;
+
 	fsr = iommu_readl(ctx, ARM_SMMU_CB_FSR);
 
 	if (!(fsr & ARM_SMMU_CB_FSR_FAULT))
-		return IRQ_NONE;
+		goto out_put;
 
 	fsynr = iommu_readl(ctx, ARM_SMMU_CB_FSYNR0);
 	iova = iommu_readq(ctx, ARM_SMMU_CB_FAR);
@@ -213,7 +218,12 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	iommu_writel(ctx, ARM_SMMU_CB_FSR, fsr);
 	iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
 
-	return IRQ_HANDLED;
+	ret = IRQ_HANDLED;
+
+out_put:
+	pm_runtime_put(iommu_dev);
+
+	return ret;
 }
 
 static int qcom_iommu_init_domain(struct iommu_domain *domain,

-- 
2.47.3


