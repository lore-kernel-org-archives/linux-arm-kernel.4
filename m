Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AEE606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JmCLB6ga;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EGqmShMl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQqQJokY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9I9sWMH1Px3GeYIT2K1YQMxAl2wAJe5JNIoXRkRWQ7c=; b=JmCLB6ga3ldTrP
	fF+ZdqvWYxkNzxgC+f+jouWgS7g+wqeS0FTAjJSR0moqPRnZ97kdAxLluNeriFvJ1y+GX1ZD3/qva
	h/8S/Ot7a1IvguUJjh8z60tMO7wwJqojJZxBULDJTc6S+nNKK+TSc8Y5+6EJHgkM2n/DiTHagMvUH
	1CzW1H4naQAxlbOKmtik1k6/vyjCCtZzhYsO922ejup4hQb3m5fY3zGYyVTaE2PABtmkuCYmCxITG
	PZtLGF4z+8fXleMdOhVnaFk70LDRoSIOzBquJ7RgIjcYDYeGmOQS+DdfjQur74CK1l3e1/gbd5Nj2
	JSr6Yq7auv1Dsvy3LtiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesxC-00000004jn0-1Zgh;
	Sat, 19 Dec 2026 11:50:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeswG-00000004jBO-1Vzl
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:49:25 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6udKO2075663
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9I9sWMH1Px3GeYIT2K1YQMxAl2wAJe5JNIoXRkRWQ7c=; b=EGqmShMlh7XIcAJC
	qHxPlmF6NedP//KKH4o5DsT0Usn02Pf8VUqRsUdGMpDEHbBG0CRGMaK4/b3YWIRA
	bzxpbmRTgwdFvSUAc5swZN1UiF2p4Fwu2Q0xPr0kYXEK+32nE896EFqWIBdR7D6r
	+N7A+dyM9M31EbMcdBgeCZWhiPAoZXcpPlIxWKWLUTISQTdinCkUgSkNrYnotZiG
	FXPngAW4ChNatewmgkaZTq8qPZqxJYPl14XPcWtgBY9TE7RoRhOP83MehQX1EqJ7
	moGa6Tp9QEXYS5RBJvRdzqWXAKeoGTlNewSZV2uhQaan+Q7ltaq2a4IrfrWTL9at
	Fy+slA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k0p6u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:23 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93cb7f9bb86so587754885a.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 03:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680963; x=1798285763; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9I9sWMH1Px3GeYIT2K1YQMxAl2wAJe5JNIoXRkRWQ7c=;
        b=HQqQJokY5weEN51bIxy9qzYA8K/D/Cg7CuKdsuqUCaX/JCkjB7o5T8XEChZNYDXPBl
         btodty++reKiS3yk8xiaIn4sJt4e7pSUDLAstubC15CYMT74b5RcHazem17ER2jhLCXo
         /Y4e5oVdalhvYcsV1ASKBk5JbhOEjQXQKxkq+2Obtc+wFQk3xfxfLqoSzvtagRZxysiu
         skkm2NQISK3TXdScJXA7HzHBymNlwkEYXiSTdoYArVyHaXGWH+CNr+1NQbN0287CyDbk
         vZiDkLk0dL2fh40GQO69bGGDIf7vJrVvuVkf6OpFsfHTsZjy0JXwEHAk0deJaP1WLhKf
         Ru5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680963; x=1798285763;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9I9sWMH1Px3GeYIT2K1YQMxAl2wAJe5JNIoXRkRWQ7c=;
        b=F+r8keOFf58hU1z2p8XE4dGbJAxVxik9CJMMMKyO51A4QznaHtsbOjmRSwkGUa7pgA
         Pz2Q0M3VHirj95wyltsDxB65iwXLQd+nsD2dmAs9nG9hunedHk6K55y605IXpov0qS9z
         fV+gYoBXW/MQCzMISHPDjVIV6GeREA6t0pNUcQUY14cXNFik9evtzsDred0z2YVfFrEe
         uTe04zICV1HgoHYVDimYPrjXtF78FBW/q+Kb2kFHULkt42H2UszNIJ9qE1Z4XUBcvMGP
         dPFc3/fgv+a5jEbInS0wGi2jxm8ythFIAXqcWamyBSVXKnCM2YccCq3/d+3F9nyDhdJS
         UlIg==
X-Forwarded-Encrypted: i=1; AL+hErE5WQZ5ETcb0jYn06wm1iwyyZBrJw/bfxDPuqys2l0lVe06FoTfr6IibIi5wsT/rSQcNF/BLtpDtucYK3j5fHoK@lists.infradead.org
X-Gm-Message-State: AB4q+uFIzZvyg1ZnfaCYG/SMiiFp9sXMK8mt1OH6g5hX8NGqHNrXqT9y
	zypksTNhtkAmlO5fc2f0he8+PCnelRnfpNaXKdxYyL6KGIquGr/Frift83RZtFVjVlJDMs/X8LI
	M9ncMcdBUaScBfk/x9fha1SrJQ7FpiDxQvpHBJqzggK+5P9CyUlfdGECI2VoeUWnMjfxvX3Y8Lw
	o0qQ==
X-Gm-Gg: AZFdTZcchBz3l2TBH6aOyFnxJFA4N6BfPun4cj84AG10vzr4kI37qhtYtNYQIsblFCr
	ZIOeSx2CYPgfQXvDFHdnGhYxcUve3foBYimzsh1CtHTbisATkEogY/ZTLY2HWvF5xhn2OooyKeU
	TGkil3/p1kFJ6/sJqOqaUtqBXMIsBKS0FL6dqBj+EuAD+P+NzWb4wDwdQD7YkIU2DcnY1y/EefX
	+AVm3RvD7VB3aqvWlVojMTJ5BP2bRm8DGARFvLafb1+l6VJ0m137kVYL1MH0g6YnZUNHSUDb99t
	VGOKaRFAyQuFFH3bqVy2GXFx+8xgYHg+h05hAsY/aQGDeXZLUIJlm0Nj2ivpxss7ENsuRd2H74g
	RvNij9MqWx5Ej1vyZKQ5PY0Vq9YmJzR8F5ZvTy7N4Yp3SJjsvIRr4TOcFanalF/P4wb51ISaU6E
	1ROiNid5aYjTS5IGVS4uyUTJnfgLA8FuEWQ8JJoLUjh1dW9IIRdRCuMSBNwRj/zj8V9p/oM1K+
X-Received: by 2002:a05:620a:4444:b0:94c:a194:bf1 with SMTP id af79cd13be357-9520abe4dcfmr182714085a.23.1797680962547;
        Sat, 19 Dec 2026 03:49:22 -0800 (PST)
X-Received: by 2002:a05:620a:4444:b0:94c:a194:bf1 with SMTP id af79cd13be357-9520abe4dcfmr182708285a.23.1797680961902;
        Sat, 19 Dec 2026 03:49:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:54 +0200
Subject: [PATCH v2 07/18] iommu/qcom: extract context bank programming into
 a helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-7-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4309;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZGElO7PEYO8bMWOXBzhPCzXjZ2LHGJmZNOVM8SA75Ms=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8qH+91zIO9DZUpoTkfIJsoix4knZtzaAplk
 t8bRE7v+wyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKgAKCRCLPIo+Aiko
 1XXOCACWaXA46ekl/k3u2mp76TGXY4v5wiNjcySL1yi43tjHsDDhoDJ//rk17kdixLX1MawQjTC
 mmdrioBfIIWtqt/biEBcdoU85mqID/SOgkH4paWFor5I/T59wDagE5w5GdCzzpVPa+GTi5xe9p8
 U6lAQio/QxafHE3F6jCogLAmfhCEGps61irj0dx+Q3myZ06SxjlcfsAxFvtJKLwmrPOtUo5FNjZ
 2CP/Jmx75KpJMd2acQl6dvP/dC2tZjDbsBad84vkOuoIrPrpN8cf0Sd6uZSgAU06iEb8V8zc+vZ
 nyW2dBrJMToo2UVrLK6rVNlB42hCTbN3VIJK7bJMUrMERxJ6
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX/ug/trqholOJ
 j6ma3eGVqsmHZoPBj0dVjx5vDMOtBAKBHLiGR9Cov1hDcjK7Vd4n7GFsDbRCx/V7fKQzeUNY0Kq
 C63yHApFYsAW1RSkFOrqnzV2sEfzpmc=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b266f43 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=GTiPovFEgKA3HYAQ8hUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: b-a47U2lXhguXqK1Gp1U3Uj55oiB0exM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX7HZQvDeUsuHq
 5yOD9TKqMyJ1m/rvvCDUoz6fl1/t0SNpIP1UzfpnyxSsgB/6XsA/u98DmEuspxJ9jH6f7yA58mx
 YDt6uZVfOHPdF/GEQg434I+JLPu/fafXwVllzZc7gzF72jhx7fy+B9DJCcHIjWqKlfH/iG9yj8c
 KrA5PLzVS51/8zQl87CiCz2NUEwKSem+ScsosnQdUsI66W+hqppTboQ/wthGKLR4kFQJ1VzKIAJ
 rfiGF8Mtr6RroQ1/h+8lTgXOoK46LyDflq2bNiY7iVC8poPoN2dwek8ZtK+3pM3gbXM/+sad/Ks
 yOB05nGh/Re4L0UTw+O6THiRCNzduG9b8VYzFa+yi8BMqQr1lMLgqF5wfcvln260L10OiN4aTZW
 QyEGcDMkVaZAry/NDDO17sQvmpdN+AC2/PNM544+pMFRx2irG3btw4p8mqVOd4V/VtNWcWsor/K
 2fC82CCc9G4T4VA4cKA==
X-Proofpoint-GUID: b-a47U2lXhguXqK1Gp1U3Uj55oiB0exM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_034924_417502_2815F006 
X-CRM114-Status: GOOD (  17.91  )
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
index 745750856ae8..2baca66ffc20 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -62,6 +62,11 @@ struct qcom_iommu_ctx {
 	bool			 secured_ctx;
 	u8			 asid;      /* asid and ctx bank # are 1:1 */
 	struct iommu_domain	*domain;
+	/* programmed context bank state */
+	u64			 ttbr0;
+	u32			 tcr[2];
+	u32			 mair[2];
+	u32			 sctlr;
 };
 
 struct qcom_iommu_domain {
@@ -226,6 +231,32 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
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
@@ -280,32 +311,13 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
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
@@ -314,7 +326,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN))
 			reg |= ARM_SMMU_SCTLR_E;
 
-		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, reg);
+		ctx->sctlr = reg;
+
+		qcom_iommu_program_ctx(qcom_iommu, ctx);
 
 		ctx->domain = domain;
 	}

-- 
2.47.3


