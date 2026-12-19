Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E35F4606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ndkZ1M3L;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yw3TZTE6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TV7E730J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qcgMPFW+ibDq3+xOl1BRYv9IeQPwmRl8NAJE2c/63yQ=; b=ndkZ1M3LFQweyw
	1RILvGvYchFXZ8I7Kv9fcluNg4lmvtWPJl/AMwC/Gvg9SCOaOUqr+osmIYnanURjxBPjcBJ1oQChs
	BHgDt1D0JlDHB2RPerzbIoP9N4v0J9qkN0LxJSyhTQn4Y3EczvJYVysPyqRvL7KPCSXtxBIo8SaCh
	bZjsLgZUh/hJLdoY1IwJzctoewT+JDaSW7KWCntiYYpW0qB6r/d46Y8bMJ70R6T5EKK3YF8RqVWcD
	w4FS7UeH68A3+lyjaqVIeGxGL/ULt3fOvDbNWhgO7xnQwzV35aSP8duyHqjQRupgS5glaVHAangkk
	kkqHUpcuLQS+cYbGCauQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesxE-00000004jpt-3uBI;
	Sat, 19 Dec 2026 11:50:25 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeswT-00000004jPk-0FSM
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:49:42 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uXd5775663
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qcgMPFW+ibDq3+xOl1BRYv9IeQPwmRl8NAJE2c/63yQ=; b=Yw3TZTE6ITLBDlb0
	iRpBws3I2cux2OnJXbuUdjCq+gnycnGcc485FzfrRvCOG8kyExFj3Ezpj8feXJd1
	+TSukYYDEa1MBVlqm2yaIGPRYguQ87uVi6q4KthueNA+yryEcYSLO9lRg1M1Zk4D
	BBY6zLzbmqlyXX0GZ3eGcM21sBIGDOBr49i+C/Cx9JShK/rOdHgElHWdUolxxJre
	RIoYLX6UxdbQrGbRGoocgG8T+phg7Agp5javIg3LzRem2roV6424Bg1kod2zwZvX
	pwniPJ7Px/dcoVyP7i9+57H7nzhZe2QcqxTBdyFQp3NkI8DrqNZJrrinLYF9irpt
	B48C4g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes6th-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:36 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9493e89d4f9so483963385a.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 03:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680975; x=1798285775; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qcgMPFW+ibDq3+xOl1BRYv9IeQPwmRl8NAJE2c/63yQ=;
        b=TV7E730JLwyB0Gi6645gX+hrfT3LqXOZsYyTDMC/V/eR/TSQtgcQ2KftCOQ0Yb7Jj+
         ifUpmn3oDM3bEpRREAvuz+6lK7om659eyIzH5nNHwlG6cZGoE4Hgd7pLED2f/o7bK6SN
         JZDYtx+Vqd3yL3MnyhNrwue1szDRv4+qHTfNXZLlUtXKO07AIVzADrIbMb7us2BjeOxx
         W9qDax9xyIkNXw083i/SzEmJzRJJ9ED704ZzKckCWdjGDykSIX5wLFQPuQylexBTSUdx
         9fovCxy/Rt34t9yRdmmdE0lsC1HWfuCUZ3WQ+L+NV7SUSnxLcSJCMYmQ9Q/jKvut+n6l
         6rig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680975; x=1798285775;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qcgMPFW+ibDq3+xOl1BRYv9IeQPwmRl8NAJE2c/63yQ=;
        b=uu/GeDgGQ6GjCWVf7kC1jnwVVQZUJaq0hR+wnG/8uvZmS8g2sBe6xjQr72MZ1MJxqL
         piz51QFE5Kec7SQQNiln2P4c0NWjL7ltCo174ap3R0pVHz8ZX/5LNMNm+oR6C0as7Sjb
         ovzNFEPW0P5pjfDR8zp0beyFTxbMrTjbL0wR3DjlLzPNfvbveIrf8V45eMhe9TQ+NRVs
         werVPc+dsMcEypDrub0m5HK/PYt8UaTHFHQlq/gefe1evqE10qonfxQ1fGvJnTSqcR+N
         958OjrGVEs3VcD3U8ETQ6dyDgrdUkQ/NDH4NMn/WDuk8N0OMGudYeUxLILbdPs6oSfwg
         iX4g==
X-Forwarded-Encrypted: i=1; AL+hErHSe6CXE/IVrpBNTtGlt4x5vuSD7vDm5ZacOABcUrV2gW4291nOL6+rojz0cShOPMHEhZxGhzSqITLjxSnr3ac3@lists.infradead.org
X-Gm-Message-State: AB4q+uF6bOfRAM0Rbm18gJPIWyFz8qXHkk6hUVkUsy4Xi62CehzwQBQE
	iD2i56VlvZEQ4lieiw4i/M3w9MJ3mVFHG34c/khhrqat1Sh81zkiU9ZlU6+KjB6yNpZPTqItDBp
	oW9mZVu3Bbg7ke0xqZ5CIqjmogN/VScsDCUkDbVV7WhpnuxMd3Xaq7kCejrrS0A3vFCyZ63+Y/r
	Ow6g==
X-Gm-Gg: AZFdTZfoWRG4ecRYyLMfU0mGA779bvB9oailSx9UwE1ANTyNy014fb2TB6hojkqNrFF
	5R7/StJR6yfrLB2Y7htEaDStGupIdOaEzewGUqla6g2fgR2OEpJ6mCQq2OchdcLl61XtRELEIcB
	VEJ1geNl3lELEQEzVI2f8TCJFBxHxaFE00bx4Ppv53IDO7hX2+9PW4fVx0b6Nh2bsYJPTJanWpg
	jD6zcENCwW0VACX4/YAlMLPQ6WMpqelYlo5YIpjb2xANDBeSumf1vZkvp1bwDHXaa3HJSdQj7yb
	hjNd0AP5pdBDZwjmmcD8qsIFBPgV0TUhXET3XqBBbWQ4B6H76Q9mk1MymwMvBlxF4gr/UZFxdr/
	Ioy6Z/O0Gk/R8KrRSzNSQvMqJfNRfDcGXTwiiJ+8+dLslTeCQrUxMYUvxMDTacyx0Qu6KUF1RGu
	20DdH3RxTiQ89b9aaDaMSflOmBhBcQN6MaWAN2PeqZx4IQHgm588lc4C3eIuRkj2l4My/9fLJv
X-Received: by 2002:a05:620a:28c7:b0:94c:9c7b:914 with SMTP id af79cd13be357-951dd4c0f95mr255751785a.13.1797680975559;
        Sat, 19 Dec 2026 03:49:35 -0800 (PST)
X-Received: by 2002:a05:620a:28c7:b0:94c:9c7b:914 with SMTP id af79cd13be357-951dd4c0f95mr255749885a.13.1797680975132;
        Sat, 19 Dec 2026 03:49:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:49:00 +0200
Subject: [PATCH v2 13/18] iommu/qcom: allow faulting transactions to
 terminate
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-13-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2237;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=WfwAxu6+2TT5RP+7H/cA1YgGzY+nZqjWrzSNAXXRL/E=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8tTyNwNCV/Ra7v0VkptZhU2gz3GHNH3/J3V
 tO0HcuUsbOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvLQAKCRCLPIo+Aiko
 1YZRCACkGbFzxxxrzxEWSIR/ZVruSgn+7ySE/l2fccfsdVKxpXdZ4KBCpf4heYD3/lx4vOGDYjZ
 vJocoLn9dfe9Mayx3qybo0eohpo9e8PRYxJKnU6Skh5rHTpHaRsE7QTsOkmOPfcXO3pi8eCbAd1
 J6PnyT/IyV+Qott2Zwl6MhFocXNRNmF1EwA5A3WYs7YynfwXf+QxgoXDtJFCJOvx2efCl3IN3L6
 dJLR47i7qOMaSclxXPpK3uK51o70suecpRq2i2btpzdYDF3dHVswySZSO/wgFxylGMsJMRzhx6g
 mDkJdcy3VITFrDabl9gTBJ+RcGak88dUL4ernEbjxpJNt6+2
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: joEcLZXn1klWaGQeOZuS0AiBZ5JZpVjc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX3X9tRSWBSBDU
 rw8EK98P8CwrTPlCA1J9rj/T0RyGxpOK/c1n+4wzav2eXLUF/0+ODotrPinJI0BLQw5Iahqd4/E
 W0uGezQ8QpKa6VS76DdINWC/u31+JWx80iPzKkeELmpVQksefpXlB36V62i8/Xp58/tDWP5+HVf
 9ck0PbNz0G2P3mM81JsD/keLLs1uW60B5c64faWqvqXXFGPiYSOhS+cchYzGk1tTOpcH5gbWkvH
 KYWRaACiWds0g4iUkwjNxTZnigTTGSQDorDJDwpMXloe6a4DDJn+ZiZQPaVpudtEmt99SSNsO5X
 JG7KTYlt7P7GzQoSjV+0e9SDBXElOqTeSbM2xtHJPFmqGTyAbwIKFfFJw2QFAMovTWXzLigf9PC
 Q33/w2Aa5iqaogNl+XW/cCrqprxGmbzvagob7ujKm4e8kYO2ta2onLkMK5b73P1i9IuFrC707o7
 EVyo4WDrVtn9lKoKcIQ==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b266f50 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=HrhGixQSWnQlPW_KxSEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: joEcLZXn1klWaGQeOZuS0AiBZ5JZpVjc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX9oXB4yREkzLh
 jZzTm6zuLPUVnzUmCECZPoRHQDt8UWfs7G+rFe+jTM1ow+QNZFgHELOSRNd/u6X5RxM1FgDW2sN
 7oApmbnqKHvGcN3pzEQz3J1aJhmQItI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_034937_189347_AE5C299D 
X-CRM114-Status: GOOD (  17.36  )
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
index 2b0c53d73d8b..5000899053d3 100644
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
@@ -250,7 +252,8 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	}
 
 	iommu_writel(ctx, ARM_SMMU_CB_FSR, fsr);
-	iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
+	if (fsr & ARM_SMMU_CB_FSR_SS)
+		iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
 
 	ret = IRQ_HANDLED;
 
@@ -412,6 +415,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (qcom_iommu->cfg && qcom_iommu->cfg->no_afe)
 			reg &= ~ARM_SMMU_SCTLR_AFE;
 
+		if (qcom_iommu->cfg && qcom_iommu->cfg->no_stall)
+			reg &= ~ARM_SMMU_SCTLR_CFCFG;
+
 		ctx->sctlr = reg;
 
 		qcom_iommu_program_ctx(qcom_iommu, ctx);

-- 
2.47.3


