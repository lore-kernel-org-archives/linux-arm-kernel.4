Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92064606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o0olRoDw;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RobAygSb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqNKYC9A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GdItxLZiT+3TZOjdY2TcYKq8cyNObVtdU9Su1yDVgaQ=; b=o0olRoDwewCiZ1
	1W60y+CIBYNUE7mNxJpYm0LO8HVBdLpfLse4IxYN1hZEJxBI+wfEGoiHw5GMYgtcLMe1fUIe2w87S
	WxtjttQquWN3JAxbNpgNtaeDfCdN1cIltDC224ccM9b3YRafhMQ0XPQvzSWVUfyYH7Sf/AKu4BfR5
	Tu9I70zKIe2QvqhJ6aUiO+X/yOJRjtrC/PGvb4FFI5TOm5Ng47oWJP3YtnYlq6VXFxpvxUB2pQ92o
	DoUTTpTYBv3jTfE/dU63CYUsTo4Vu3qAia/einRYIUFYXKwdHtW3Bu0f1RvIS1iV1SQolv2G+npWE
	KvzVXAnqPprSWJNHGJLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA47-0000000Bppq-46Cm;
	Wed, 23 Dec 2026 00:18:47 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA3X-0000000BpLu-3whu
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 00:18:23 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKa8KS3513184
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:18:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GdItxLZiT+3TZOjdY2TcYKq8cyNObVtdU9Su1yDVgaQ=; b=RobAygSb8DzljPGH
	s9FT8FWq0A0jodd2+M+xw/vARTysKXRrwpY3c877SuWdj22CCj6b8eaM9shCGWPF
	SDDh3FDsEFoGunxAglep6CgilUNdJY+59/vOg8yczCE1L2DkMnAIfxcjpKCjgukt
	5sGTiFuEQzHbVd4Ch3lsoeGJfavn7foCkLihXPgLFz6NYtcxopBC4ic5NXHe75gD
	hdkI2hLMns/8WjHT6GLv7iEimJq4rngla0NlORLk4/kNEPbEGRN34MzMehlHzXPt
	wXovhA0Bg8cVk5EJ6L80z+mVpcZhfUGSlcgHZq4beM/LnvxE0BKKGRjrTMlT5CQw
	MnUXKg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr30af1r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:18:11 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37beso318274185a.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 16:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985090; x=1798589890; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GdItxLZiT+3TZOjdY2TcYKq8cyNObVtdU9Su1yDVgaQ=;
        b=gqNKYC9ASBnTUdvLhrqghNqGd1HsPOzWgFuuTOVUbSN7BpAPSrIvzL+7CXHRCYKYq0
         3Y93JNYSPgsp1jSJFRoJ+mjn686pvRX28/dQ7deLRB/KXtK5tO2dGitHxbvnwm+vR2+j
         nL9zQzs87/ACEOMNk2/Jl1GAjPh917Vhzg3ILG25LajBAbM0oOB7Vj/gRUCU3d2I6Prk
         1FiVDCH0nX0YEoqBU4uvnJMjsz2OpWzNyOAAkDsIhoStDlDSf71oyO/3xXqNfOJ3XEui
         pLipZY4sIdGgZj0Z1DCSWVZphhAwVVZ60FhkF4ncF16U87Io5XvtULf0W6+xw3PnO/ei
         AHsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985090; x=1798589890;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GdItxLZiT+3TZOjdY2TcYKq8cyNObVtdU9Su1yDVgaQ=;
        b=FShGsEKXw91rmxmYwgWw07JkLZ8z3YAj3lXwxb3sHh/sSwRTRbDET6iGBqn4VQozff
         BmxACsZ75hJ6XC69/UE3GPwy/vfOcHbsrVq2IkKoaHMXBcDowFrf2H2kOi/k8JZwPC4R
         QP9lMdyoWPRhRbcT9QaKfpqiqziIB1CSzX4V1c+T6YnFwWk+J5XAUk8OYr4oiFIrgPIU
         P/ONjrnVh1grbfSYVA8jeiRTLbDFBEvIvrLIX4wKrb7sjbWaHf+9Me/c+ChJ8u3O/18z
         e0GCkpv6aYRgvBlTZqvrhW8O/wZcBbODNsjDRtxzlUJUyAr/BJogqd40TKby3oCtRVrD
         MmZw==
X-Forwarded-Encrypted: i=1; AL+hErGpBNOLO3isHTx0VognTLXDarErom8KzDRWquGxcrY7VXHdIcvOxV8q7kvEs4p+ozugYdkcKJWjHWqRE71Hxb+N@lists.infradead.org
X-Gm-Message-State: AB4q+uEU67O2XJwOwk7qRtpPjBs0biUQrvmn5+JzfBJkT7aEQoIlgnzN
	44oAUvAqZVIP7nn6UXoemISR1yWyAxtGAbU4pMBFXInsCjtBN1Fj5FWRtfcl4asVFfYbHxYCBB5
	SKihIKQg4adShAdx08/CRYLnxjwGSb7F4bxYyffAQO8JtE6hBN1elCVyTh9f4dA1v+G6r20MgUO
	S4hw==
X-Gm-Gg: AZFdTZdLLs7+5bvX+UQxfj9+077pAABcJGv2ik7TIdIHEslJ9bxkC0ZLRXry9q6Ifgi
	QUrSRlZwJdi1mEc6n7D2Ee55PucRMDK+DJKCacYjfUJllo6Ss87F1ckIVp9S8+XMz1vbU6a8ZKl
	rC5Z3VIQhTbMIBpvfDsR7gOfKe4Gi4F62t0jm7fQCcyVA2YkDkBZrlxpiuLsNLy3ZUKmMnqy6Ku
	cmB9E7dYBU/1IQNdVfopNA+sUNMBiXo+sD+zInwgB/cgBPKy07fxbX8LEdD5+2d9gBDYpFAKYX8
	X6lFNKHq62rSZtkAR08aeI17lYg3wGg2kVCWh251so/LP2bvx6lPXhHMABeuA+wh73hvNVOhlf2
	IAYYuuUk2iYs+lpB97o2Wp/gjKFLilqZfnoqwCmBs+V6i+3JP+SR8aavEl6bHoEY+/gjK/D5zHd
	6xc3KFtadj4fNEbnNQcqwRUcRxmoLe13jtL7L7TnW/ufOMZolF/8Pd6Pkoq+VTITEZiZ4DDBQw
X-Received: by 2002:a05:620a:40cf:b0:949:7502:697 with SMTP id af79cd13be357-9562d1827f7mr716921485a.63.1797985090517;
        Tue, 22 Dec 2026 16:18:10 -0800 (PST)
X-Received: by 2002:a05:620a:40cf:b0:949:7502:697 with SMTP id af79cd13be357-9562d1827f7mr716918085a.63.1797985090064;
        Tue, 22 Dec 2026 16:18:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:07 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:08 +0200
Subject: [PATCH v3 14/19] iommu/qcom: allow faulting transactions to
 terminate
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-14-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2254;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZjgsZMLFfAJ4pgfwF44SfuM1k/7Apfvf1OCPCljgMPg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMEdMLQsKBDLYVdImz3kDphHinJD9OdFEWAC
 ca7GVMx5KiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTBAAKCRCLPIo+Aiko
 1ZSgB/94zVNJB/iIoSKWQh1rAsGPg8YEofJnERmIxD6d/anKs+hsQh+LYU4OstQielBN3MLwG3b
 /Jhq10GiwUl5wnZ6h9KLXeUkNBYFHT7TvnHZZ6jLPaoCKJEZLB7FikUlDxMLc/984KpCdDJQbwv
 prQ/wqv3DJHYHVrebp08oSbMxJotPgItFraQCJ8bJHxNwhBMRVYu3brwYoEhoksfYfnertJSLrF
 Z+1K9/HKrQHRP2WaGJML3UFcwQWPiVh4QUkiee7pdMm3ax2oAeYfv6mLQB2zmbi5UhFFKn5iPJq
 GFjprr4l+5LOjjvTax11/S2hupaI759z9I881dtoYv4CSnE6
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: ah_kWETWi5knWK-myvZNfzYC-qrMcMj4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX1BrF2xxkvIz4
 GHXDcZCyNZmTgmbcmXEr938ULB9XJemCA7Z+Hc62+/DsJ6wRu4MDLi7RECnZ89RjuTi3zdH/m3c
 Fj9lM03+Khhe9WL1moGI4MSdG2ixVII=
X-Proofpoint-GUID: ah_kWETWi5knWK-myvZNfzYC-qrMcMj4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXyNIFgxKeQA7L
 mjcXcGfQa42Jm3bTSTaQMkBvcO03W1wcV2dwYkHNFkibXDBHzYEZ5ZtaTIcfS/x8s422Xeu5V+d
 rmDveWcxECFuGmIGkSIB04KKvwCWMSM8prnztTjBu7lpO2Nub+IOrX/R3GEYz+oPnmsaD2MBkyx
 b98coWsCtjHj1ohXeCR06WsCp97g+gAemELL128gHgRgr21Vv+EanW/hnCfiNfv1TbopU/9wwr5
 Kz/AhpjMDpDTGLB3EHHnwF5mNU5rkYiQSU/vQEtcmLWhbfrbXzwi3j7EFZnwKdpuATrnoazpmlB
 SISuNOFnCUjc6+ovY9tLsNvXTEoKM36JgkXj7rIZKwuwcipZN145n9/Frr+ldQzoLG9acSFnV1P
 ql1GvqPdmRm+mXTxC2iQX9w23gECKvVnwZF9qkfpX9XW7OmTtJCU8LsjmwolwPqSBEZZriZmZcT
 mW1eCMVok85vSDtFHZA==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2b1343 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=HrhGixQSWnQlPW_KxSEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_161814_671874_7381E3B1 
X-CRM114-Status: GOOD (  17.26  )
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

Context banks are programmed with SCTLR.CFCFG, which selects the stall
model: rather than terminating, a faulting transaction is held pending a
write to CB_RESUME. Held transactions stop the micro-MMU draining, and
anything that waits for the front-end to quiesce - the halt handshake, and
TLBSYNC - waits on exactly that.

Not every instance wants the stall model, and some cannot tolerate it.
Add a per-instance no_stall flag that clears CFCFG so faults terminate
instead. CFRE and CFIE are untouched, so faults are still reported
through the existing interrupt handler; only the stall goes away.
Writing CB_RESUME without a stalled transaction is not allowed, so make
the handler write it only if FSR.SS reports one.

No instance sets the flag yet.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index af4159ff0d99..011d9ce408aa 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -61,6 +61,8 @@ struct qcom_iommu_cfg {
 	bool				 ctx_restore;
 	/* the micro-MMU must be halted while its registers are programmed */
 	bool				 halt;
+	/* faulting transactions must terminate rather than stall */
+	bool				 no_stall;
 };
 
 struct qcom_iommu_dev {
@@ -252,7 +254,8 @@ static irqreturn_t qcom_iommu_handle_fault(struct qcom_iommu_ctx *ctx)
 	}
 
 	iommu_writel(ctx, ARM_SMMU_CB_FSR, fsr);
-	iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
+	if (fsr & ARM_SMMU_CB_FSR_SS)
+		iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
 
 	return IRQ_HANDLED;
 }
@@ -447,6 +450,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (qcom_iommu->cfg && qcom_iommu->cfg->no_afe)
 			reg &= ~ARM_SMMU_SCTLR_AFE;
 
+		if (qcom_iommu->cfg && qcom_iommu->cfg->no_stall)
+			reg &= ~ARM_SMMU_SCTLR_CFCFG;
+
 		ctx->sctlr = reg;
 
 		qcom_iommu_program_ctx(qcom_iommu, ctx);

-- 
2.47.3


