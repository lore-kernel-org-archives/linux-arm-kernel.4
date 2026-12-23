Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52528606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WO6hmSoW;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RVV8aKxm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XqJCW5o0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+tu3vfV8pAIp3dC0Nn9E1QjrepyTZsOqQ38Y1baLDxA=; b=WO6hmSoWS5S2u0
	FlE5kLY8Cn0Zxpo3UzkD9Iwr8SqpF575NS6OMzQRmzY213bBFvquvQxUj4ky4ry6Sbp1i60g/HzTR
	thc0MI6qtEZYjvtfetj8Yq7THnH3Fb/ZfchafMfOxCpBYwfuI0MYTE3MHoeGBCmv6Xt8j1ov7aMmK
	x7Dh+zAowYnY+VDuwAnxDd+gw2Gx5R8P73OTabR5Fs0WBE0PcXvc73nUqGlIFpK63SwvEQEyLrA4T
	+74fWEJED3gZeXDw0ARgXYTHOU14SQ0C5in1mnedJ7tpxaU7yiBNLOxrzQnc9BwHVO7rO7eqBN9Xf
	EzAld1gIwBat+FXiU5MA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA32-0000000BosY-1DTs;
	Wed, 23 Dec 2026 00:17:40 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA2z-0000000Boq8-39oF
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 00:17:39 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKawme134675
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:17:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+tu3vfV8pAIp3dC0Nn9E1QjrepyTZsOqQ38Y1baLDxA=; b=RVV8aKxmxVj0t7vj
	0hHipuy4OheKxaK6adG3lFT5IV00tHxvh/9+D5FNxWDH8i/oVgLM6mNmVOq4WKOj
	7Vc3aultEzmEgKBzpn77gmeGq5McEt2e8MLYt+Q/qvs8clrYQGEzVBOwNGFWdbcy
	Co3VElfiAVmdzcqZDxHftelAcRDVWpnaS6uHWnwMjK3gAtTWUAghJPQTQarDmS1T
	f0Y3DT8KIKyJt+NLRawjV7iIBd4u2mUHdRqkkeHX/QO1svjrCf/IlGJmUDNeuYmq
	l4A7EALV/waXLlQZWDfluCmdXQrGgPMgJZbc9btBRitFVkrVFVL4Z6quY2dnMWd3
	GKWk9A==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb1qu2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:17:36 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9531089004bso239433685a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 16:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985056; x=1798589856; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+tu3vfV8pAIp3dC0Nn9E1QjrepyTZsOqQ38Y1baLDxA=;
        b=XqJCW5o0TYICUXGpgqXPlqGSzJYqCn5T91M1PfF4vIl6lfNffSOnPdRiG+FwiNkdGf
         T/nb3l4MwSY5KUA9iB3Pdc5bUvqYR9Ohzyi6SXa0MZtuHOmsNhAuukRXvptK/4l2k7G2
         EC9AUulfxDXlmFigxYDc+Fh/m0biwFLv0C/CKxgCIJiAPHOVsabHkpBTu9yoDD/3bkdA
         hDsN5FOxu4xf/6zhzW07gHW0nIQvqzLnbngO+Ytowu5233Z+GB/h69WX0Cfdk3qEtwd5
         dOYnpm3D4OJUhN0PhlNrw7p3tAAiTdMMmvH3prETtxdn6GZN1IpzYVKjO9OJjrOqIXoX
         bWqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985056; x=1798589856;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+tu3vfV8pAIp3dC0Nn9E1QjrepyTZsOqQ38Y1baLDxA=;
        b=x5Dq82u66xOhStY6DucMKHXV2dDFLBFed08kBjfBZFfIi8upkDW7eHp1OvZQniFluV
         uhbMHfocy5bfLiA1cWWSMZ7mH7oSw36b66+mTDz/GKruAyMRHUvT6uIPG9cDFxnT/2kc
         T0hl03wcOAo0Lt8x+BdNu3Xmewa4x7JE7EDlzdEBxP1305uDpUp8SQ0uZ0yGWrQ73Nwb
         hsG4eHoLzz3uyqXWSKvzyfBvBbSX6URsr6AsY4bQ6m+wVojpghtNKfjoO/qGxgXbSEU6
         5uHpHWIsFnOzC15utc+50D3Sai5JaxGfOiK8PPAdy8NH4Ed9S+MImZzk5NcNsmUsXXqZ
         s0hQ==
X-Forwarded-Encrypted: i=1; AL+hErHkAMZtYqTOw7vqkBBBbf652k7yjMz0sni4tgEPu5IJDS9YJms9n/0cta21qv4g5LrcgSW2ZRyDxxvHIN4+Q11/@lists.infradead.org
X-Gm-Message-State: AB4q+uHB+TfFI+2VbecAyQXqayS3e26mjkEPeV9T473il07FDLp2fOIQ
	WOXANhvNGLaqEB3kwgOZlKxLdzpJADvCaWDPmFX6N/4UB+gXhxzTIbhOAx5qxdFW02NIP4ou7sQ
	/c6Rj6+jra5eUzxip2E6CMMnGjhASmhcCcEd1SbaJ8BqoxH5JL7oksBTDm1WgsLxHuO++5tiACA
	p8SQ==
X-Gm-Gg: AZFdTZd4TKATB4tZCKtec+Fpaf5aJI1V/r/Xgms1Yt9L62dqvKsLcaKSaYwaJojBwNI
	C3b0UcyIWeopcvL6BFbC7QZImOgMp8DyPEKnT/RLVtWhauEeaWMRMETBtY0gt+ITYGRnplh0Mlz
	bksWQZXH108eJeWqv5zQmmr2M6aB/ObCTvlNYNX0S5lsjtPTjOrsjMYG8s3pPP2Qe0jSm08aAsz
	UMFGgBEPIvPIwQgLDqy/MYAMv6cdHfSLavNUTNOoqicIg1JLY/lesgfVW9x3AGMbV+TE3K1vkwP
	wEYSNmiG7xn8WqNWWhCqaWbRTKmAlfnm66AVSktVtvS9yhJRiALjy3qqJYdhegLXmo67nCT2Keh
	d7kSKwZOwDI1VXEov6Cm7Pgbg/2CfKXdE58Vj3W5ND6qA+7VDlC0E1jrSF7vcya0E/6Wx0x+eyQ
	qHCX9crJpwf1oZfWDiV3G9YOJ7cyO+A3yqHTMO5UCrkoUhWSygqJ3SwlHrhYX2GoPryQj8Rd2j
X-Received: by 2002:a05:620a:541b:10b0:954:3482:d5ca with SMTP id af79cd13be357-955a1c82e6cmr737019285a.21.1797985055814;
        Tue, 22 Dec 2026 16:17:35 -0800 (PST)
X-Received: by 2002:a05:620a:541b:10b0:954:3482:d5ca with SMTP id af79cd13be357-955a1c82e6cmr737015985a.21.1797985055342;
        Tue, 22 Dec 2026 16:17:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:16:58 +0200
Subject: [PATCH v3 04/19] iommu/qcom: don't report faults on context banks
 without a domain
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-4-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3172;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Diec0FN16Zz06FBQAS4twfdqfyZScZvxh8xHgDYweRA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxL+I/IKrLnA4Hr5JXUnLv6OxlGeSKVf1xGFd
 KmXO17XexyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysS/gAKCRCLPIo+Aiko
 1XY6CACMXUm0dGhLwl5tr7LHcEWirrYZNLfzzDquR78Ml2/6WyltqWh1qcw59f0PffCDexKg3HV
 2eqW0r62ByUU5fNhFbmzWTLtS+nll5MAERd9h2dJf/MSZX69zfxYC7BfzydbeIZotRT79dtZaml
 7dBLBxI6QxCA9sHUxaaMenOu3M/0wTxZqPf6pRs+6FGGDUFrwq6yJQQMo0g4y2nznDHCPttb8V6
 ztqeOqz7RFuZyDPsznUF2x+4IHIdgpc7H0++j47vSC/R8faHqbWVnLUwBk8HVXQ5E3GohsVdY5N
 WQGlny5vevQdsxW2CVox4dry0hQi2bW/d59huAtNIGkxDP5O
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: UV1VS-5XuQLmLo9ywbQiNUdmEz7bkrkW
X-Proofpoint-ORIG-GUID: UV1VS-5XuQLmLo9ywbQiNUdmEz7bkrkW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX2ZjYf88l4zs6
 QfyC5UrHhM1Ri3GhjowQFF3TLh51aJ0OYswhLTyLscTNt3Yyp1KPDCPmsv9G2L8w1jr3c3F1VJf
 k0Q91Qj8ogdardAonzz3fIDKM344gEM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX5N0cc+8skB0x
 oihS0NPEJVFnLs3upWflr5Tz3GMO1SdkQfz75AVQo/D2AojLK9HMB+MNUrbsn99YS6y8jqeAaxU
 kBZQ/C8SjhIRKg5zKToLmYQ/nFT64Mn544Id8FofWcrQjaHBQaH9kJpWVPPKlxy//1tVUE/hdEX
 +ai22Sp6uX2Cauda9n8RFRIwIrGwCe+56hqtpcjlzoSULiOc8CH/C5g/CrvM06g0f1cSS18gOxg
 U/xeRrfR8kuYkwdlew3iWP0MaXBi0iGTMc0mllicKiMwIUapptV3H71RCY7mN+Vd2PN+iqZ0v9R
 Aw+KMoM0Ix40P1MJPebu+P+x+9yXR938S4OoI/kK5qhH99Lkd37posaO/Rb6OQYHzFWCF/oL0ss
 QwyGb+Se9cxGYqv2+asjSOYtRQI0lBKej/9CW9qx6zQx9SB6g0sHx3UX4WpgR7TBL14tgXzQr8F
 ypD2UmKju9NdlXCVXYg==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b1320 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=bieYQG2z9jeEDpsVe9MA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_161737_935521_4CCA00F3 
X-CRM114-Status: GOOD (  21.75  )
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

A context bank can raise a fault before any domain has been attached to
it, for example if the bootloader left it enabled. The fault handler
passes ctx->domain to report_iommu_fault() unconditionally, which then
dereferences the NULL domain. Detaching the domain races with the
handler in the same way: nothing stops the handler from loading the
pointer before the detach clears it and using it after the core has
freed the domain.

Read the domain pointer once in the handler and only report the fault
if a domain is attached, log it otherwise. When detaching, wait for a
running handler to finish after clearing the pointer.

Fixes: 049541e178d5 ("iommu: qcom: wire up fault handler")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 8e2fb0fd22ff..32dfbb04b002 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -61,6 +61,7 @@ struct qcom_iommu_ctx {
 	bool			 secure_init;
 	bool			 secured_ctx;
 	u8			 asid;      /* asid and ctx bank # are 1:1 */
+	int			 irq;
 	struct iommu_domain	*domain;
 };
 
@@ -191,6 +192,7 @@ static const struct iommu_flush_ops qcom_flush_ops = {
 static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 {
 	struct qcom_iommu_ctx *ctx = dev;
+	struct iommu_domain *domain;
 	u32 fsr, fsynr;
 	u64 iova;
 
@@ -202,7 +204,8 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	fsynr = iommu_readl(ctx, ARM_SMMU_CB_FSYNR0);
 	iova = iommu_readq(ctx, ARM_SMMU_CB_FAR);
 
-	if (report_iommu_fault(ctx->domain, ctx->dev, iova, 0)) {
+	domain = READ_ONCE(ctx->domain);
+	if (!domain || report_iommu_fault(domain, ctx->dev, iova, 0)) {
 		dev_err_ratelimited(ctx->dev,
 				    "Unhandled context fault: fsr=0x%x, "
 				    "iova=0x%016llx, fsynr=0x%x, cb=%d\n",
@@ -270,7 +273,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 
 		/* Secured QSMMU-500/QSMMU-v2 contexts cannot be programmed */
 		if (ctx->secured_ctx) {
-			ctx->domain = domain;
+			WRITE_ONCE(ctx->domain, domain);
 			continue;
 		}
 
@@ -310,7 +313,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 
 		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, reg);
 
-		ctx->domain = domain;
+		WRITE_ONCE(ctx->domain, domain);
 	}
 
 	/* Publish page table ops for map/unmap */
@@ -418,7 +421,8 @@ static int qcom_iommu_identity_attach(struct iommu_domain *identity_domain,
 		/* Disable the context bank: */
 		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
 
-		ctx->domain = NULL;
+		WRITE_ONCE(ctx->domain, NULL);
+		synchronize_irq(ctx->irq);
 	}
 	pm_runtime_put_sync(qcom_iommu->dev);
 	return 0;
@@ -727,6 +731,7 @@ static int qcom_iommu_ctx_probe(struct platform_device *pdev)
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;
+	ctx->irq = irq;
 
 	if (of_device_is_compatible(dev->of_node, "qcom,msm-iommu-v2-sec"))
 		ctx->secured_ctx = true;

-- 
2.47.3


