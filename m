Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98FD0606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 12:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IiAJO6JU;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ukbv0AOb;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g//y/OOi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Pc0kGlYZn0/lQojLwunClhrOsGvncM4Pd+e0JP4Mv2M=; b=IiAJO6JUNHijcf
	tHB7iZnJi8XxyOO8kwVWmwutpwZFquktm+HZIJg1HAWYgVbBIfga0wNIoCQ2/AXBVs8gWkZF46TzU
	Qbti1MiFRfVSCLt2jcU0oK3j0qIiSxFYnkmixqLbLOLzLwdC49ZEkGVWVhK82Z2AsBVMch/XC161q
	805orRPdcyegiyZ5jEcGd2erXNDlSzRtAOPMb+keUDHifJvufRtb9jO6BOrP3WSN5bWoG/xmMQBfx
	5/8m5sxBrk2+NmdBsqy4nRapLcabNKUKmdCrZ4SDQYqCwtEs27od49xI9ZNip7Bb8gNs0jDSSs3NL
	rqwJYMQyjaje+iO3ktTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeswG-00000004jBa-1d2n;
	Sat, 19 Dec 2026 11:49:24 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesw7-00000004j7Y-0zgP
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:49:17 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u9xT4062565
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pc0kGlYZn0/lQojLwunClhrOsGvncM4Pd+e0JP4Mv2M=; b=Ukbv0AOb1evVbPAo
	Xw9HFpkgXknnwb7c/C25OYso834QZ5BOfpeTVVwnxkmbqePgOl5PmT0eFSPHOjgc
	4i/a11IvFukgYZelKEsMhA5U4oeaz9XuChhZYc0fLEiKp3ybTJPZgZJejjLzHp48
	LoLMsY1p5aYKFf2HYfAjo6u1UMNH4CeucCW2zcyXP8wPrtJ/irzgHNr7/yvIalKd
	5Z9SJarPkMt7KDemv5oxmAnAQ3uTy3AG84y2FDxKnEngKlib8pAFgL9APBjfgRRU
	nTkg9Tji/4/AFEn8pCP7lWVD8/26ZQz0HvnV8nHQt8t6WAqzKIfcylnHVu6cKZPP
	GpUgcg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj540t16-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:14 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844cb60so275864985a.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 03:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680954; x=1798285754; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pc0kGlYZn0/lQojLwunClhrOsGvncM4Pd+e0JP4Mv2M=;
        b=g//y/OOiCnGSOBa6gagEaHtdS3CiLI1ekroVW/DvDEi+An8/Qv/Y6D+xM0qRb0fJyf
         mKiEPOKu5VrVh4ZAEDvB+47KO11VldPhYmZnmZC7tkR03nSkEnGi5z3dse0Rh4LsGuuL
         bATwIBGW7HucXAxWIxjVc7sH/KnhcJj4gZq8kYRBQC4rAJ1YQnDDZ0ch1TNRNPjs/6TA
         V/ZzXAFnwX8RaHqN/LGxhCWX2E/5/cAtJHI4HdXK30lz9eFw0yNnZ0CmBh3+bN9uybou
         Lafne2cHUY66TImaQLYCdQX449Lxv+lUftb1d5DVBqq/lCEB2JnW48uRgsTjza8+Jk/0
         hc0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680954; x=1798285754;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pc0kGlYZn0/lQojLwunClhrOsGvncM4Pd+e0JP4Mv2M=;
        b=y7sMV4DBPzOs9XCNWDf+Mi9iUuyvb0L2G/p7MU5mvTQO+W0l0+jMlGUhzPX/4ZDr+Q
         ginMttKBkD61ZlcRA+XAVoS1WbOVgnH++tDKW2+ig1iZl+ivlbGtGNXlnFn/IuWTU8Ux
         1IWVTXuh44BwgRyXaqmAcAgk8MMgLOGZcEegDnqiLZX7cgEDHZ4vI9qvUx1jcx2Fqren
         dzo4MfzVOiJY/fz2evcwTdDAMC8jctBVZdrZUejbWXNVO2TuNmRcTdoahlksfYC6tgg5
         S1QdfJ/2s4Pm/uLORgnHg0Bf6on1v6a7D3jMn3UOZghRoEBt+RZiY12IQCmzubRir1i+
         hhRA==
X-Forwarded-Encrypted: i=1; AL+hErFcI/USGKERJehFk7DDr9l6t+xhMyUPT73Qm+hem4l5w3F/KUF2l1/OcJ+Dgf0F9o2AGEgF55o0oujFtzJk89eV@lists.infradead.org
X-Gm-Message-State: AB4q+uEfxpO3kJ1Qey10V0TcEV9+RPa4vqyGH+9c41FjFo4XQF6XZ3aU
	oGTikB9XGzFuYVSCauqqoS+PDSybzMzjxYyL5jQDk/UfEqbGq92t6G4DgbslE1VCz/My4b5n62U
	l9zq2iBNFemB9R65SQmN6h0xqG7zCnuVphpMRqrWQlGzf5bmqVUonpNZaa02v7R3EBFZFzCGpE/
	Yetg==
X-Gm-Gg: AZFdTZcRb5GrVV/FTBgzqlxLViFMB1zUQ3LYhL5Jr0esf89nqCvEcFBBdujR+QJbGf1
	n26ie9+93QTh6BraaBtYTJ/4dPIWgIyqnTSklWHB/rWrkynjsDvsEdBitTp4WoeXMjWl5uebZ5X
	+L3AqJxrjaImqqH4MJDXwzwEaUK6kw5OWn+7iye49cavlslvknJMzQaKr95RfWVKqr/CeSPWH6O
	df3GysHjKvcAnSnFYs1TvVA8iukZXlmlQSVkR1XLxlDgYdtUCGQFF7zRvrIqfZ/9ypLfweS8gfg
	ETtLtyERlDf7w071biYPRoO0cwmmfk8uN7fU/loMZtyc6GnbR3kadOfZDTlqU8eFoTPHIJjBfr1
	HHxejSTa4IuywZ0a/uZCSWZQWd7dhwk4KOz7LSb8XAc/RZPmNOU/pB2H/eZAiS8ADHCGO53J42F
	+3hnuRdo40jjZo5icbjIP4xNOyqyf/j6TvTOmpIk4PgQabiNb5U0LRjDYJvW9XNxqTPeO+jo7V
X-Received: by 2002:a05:620a:688c:b0:94a:cd97:52d5 with SMTP id af79cd13be357-9515c439b6emr452768185a.21.1797680953770;
        Sat, 19 Dec 2026 03:49:13 -0800 (PST)
X-Received: by 2002:a05:620a:688c:b0:94a:cd97:52d5 with SMTP id af79cd13be357-9515c439b6emr452764185a.21.1797680953268;
        Sat, 19 Dec 2026 03:49:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:12 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:50 +0200
Subject: [PATCH v2 03/18] iommu/qcom: disable the programmed context banks
 if domain init fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-3-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1761;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=x2+ca7aiWuYf7YCm/fbRb+Nl0eS3axxs6sXvmgy2qJc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8o3d+EgMSlJsXHFH2CY4woqeiBpczSz+0Lx
 7AJY5ELaRqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKAAKCRCLPIo+Aiko
 1bJRB/9/XGdvEINyZOx3MXZ9QhJalpFgS4rXO59SrBpPSuB5i50r3Po4FY+aWTVcpn/kXLmiJc2
 OwU8HmCSm1vOcInEhtVvUzpCur+6DNddi6KciQUMXxLs71qjR0KspvtIJsJDzJ679Sp03lcOj/x
 DacfOgxyBto3PgG+ivpfQe/WHAUTHeoDB+KT+IisArlzoc7dYh9HaF1VLAcAMSh/EpCsPxkbu3p
 BV7P7BQHgmQp/Fo7AmEr7BD53d/yIChAyzVHZEqSalIROZ9IzAwN+29nAt+jEfgqZbZ3itA2f4p
 g7oPwrpgMMqr6vmZlEzd9FDH17jm2X4ll10gNVMS7yrMfacK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXxF0UZhbW+jAj
 FGlSw3O1a3am6pl5XIUSmE5SpL2kHN9StCknag6dZSMoMaUbir8l4dPYtdCMJYMbi4WyOn56uyk
 ZwAcx7VvGVVsqU3fUkvhtGFWgMGsF620KRDuEU85d5ipNL63XvPzOQxCF0N8SIzXM0/LGZjVBN+
 CM1xYRFF+fa+pVD4XSGn4rP7f4mFhjiTsZyDZgiNOK067scUcKfLAinMnpVzayeNOKYRA8rUXUc
 YPSxZAUaIDKKgzQ1TMyfdgWKqUlSW74XQ3Avv2duAbKm+3yDY5ioNRF30ySSCt4CBLfXePfyyW3
 LpuDLldDtllHaq/HvVp79HmdGYluKCRHZ1AL7EI3MwekEWfvt027OINGXCxmkf3WUwHpWCQ5tG2
 4A2Qq1qFL73a5imjx/N0oAAsgZQ9q6Yu5tsZ7kkDTqZ0OHrIauojmlEeFe6oRHGXNaHUSFT3vaX
 Xu9W79/MnKkjdXHCY+g==
X-Proofpoint-ORIG-GUID: umt-EeuZuvt9_E_CNJy_dlQl_nSuCU7S
X-Proofpoint-GUID: umt-EeuZuvt9_E_CNJy_dlQl_nSuCU7S
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b266f3a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=X2gUxwXE-2zO49gu0tgA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX+NbpbBQHbs9W
 L21FYoQuGdIWrqLm75K3fOOa0qWmGF+jOLf+hXz7/N83glua9p2rwV049V3Cg9g32xS8j+GWCRQ
 3CRTXaXb5/0NvQBbhMpzVCzBYCtzhOc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_034915_901947_DD68E4D8 
X-CRM114-Status: GOOD (  16.60  )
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

If qcom_scm_restore_sec_cfg() fails for one of the context banks of a
device, qcom_iommu_init_domain() frees the page tables, but the context
banks programmed by the earlier loop iterations are left enabled,
translating through the freed tables, with ctx->domain pointing at a
domain which the core is about to free. A fault on such a context bank
then passes the stale domain to report_iommu_fault().

Disable the already programmed context banks and clear their domain
pointer on the error path.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 7ecbf659c626..8e602732d9f1 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -258,7 +258,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 			ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
 			if (ret) {
 				dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
-				goto out_clear_iommu;
+				goto out_disable_ctx;
 			}
 			ctx->secure_init = true;
 		}
@@ -314,6 +314,14 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	mutex_unlock(&qcom_domain->init_mutex);
 
 	return 0;
+out_disable_ctx:
+	while (i--) {
+		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
+
+		if (!ctx->secured_ctx)
+			iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+		ctx->domain = NULL;
+	}
 out_clear_iommu:
 	free_io_pgtable_ops(pgtbl_ops);
 	qcom_domain->iommu = NULL;

-- 
2.47.3


