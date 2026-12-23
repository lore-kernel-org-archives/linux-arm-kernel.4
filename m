Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25ED606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q30vZTxd;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LuThoKl0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D4HJ8UmB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=02bF/Bof9ci0u7MlcAKS/qlw+z6WlFFVLPo6diE0Tao=; b=Q30vZTxdPbzQGS
	MV9tZ1k6oi/wWqsh9MY2bIzt6dDC7yjBRYTEflk0lf8SoZRSZXoluVLWUqLPDw6vwEoZSCmF85oaZ
	cGjKMsif1JxuzWaVUMJOn/VMop1rGpe/SAI1RzNx0U6qn5Io8pbgQpRwidX47wyjdqjdC7VPZ6qAX
	8kT3XxvZc1YeoWiwM6/kRWNsI1EUifGUZRbEcWJvZTmxTmjchMVnpxE3xnKJVD9eH4Jtqx6CjbKPb
	oWJOrBfXeDeDFZbOpARs/n6iRV78eg9XB6TMPgMW7ecU6Tj6c7sGL17GBWJ8OqtjBbk1v+f1hMG/6
	b0mIsurvGXmzURVQ7E7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA3P-0000000BpAe-2EcK;
	Wed, 23 Dec 2026 00:18:03 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA33-0000000BotN-2Ub3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 00:17:42 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaKpE666336
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:17:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	02bF/Bof9ci0u7MlcAKS/qlw+z6WlFFVLPo6diE0Tao=; b=LuThoKl0mbIrVu0P
	2+rpZPwepdLaCunYhPUGRUjXnetB8zKT77nvoVhM2gOKbS4hz2LuzexZbhaclnIK
	cHYB0Y09EgroshQkZO5K4YmSpI8/k83A/t92wA7i9R9/PMV1smPu1beLeYXr7N5N
	vpck8p2Po67ls6YVmr8huR/QSruB0PqE+05zsnT3954jrFSAmoMMqUXO1iaeT7bS
	o4cUf5ZftZojWmpgXWwBygxfLqgIZzlMQs5O/iFOeGMV87MAZdanDcgtrtZS7U2+
	BQ4610QUwuxYa/C3fmfkBnswnrqQ0VKhxMlI9g3AkhTsq1NDClSD6JWjOigYPJLy
	UJUVNg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww2rc1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:17:40 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e09c4d687so194728185a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 16:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985060; x=1798589860; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=02bF/Bof9ci0u7MlcAKS/qlw+z6WlFFVLPo6diE0Tao=;
        b=D4HJ8UmBIVl/um8mnpJ7qjheWoqRwpXYVUtohSGRyofWc2Bm1DI6cmrDoshx+9b370
         tGoHqvAtVZi6fuP4guFqjKNyP+jr6CzrU0CbUcZEFZDhpi3i7vxnjvkpwp8l6No2ZO7b
         z36ZGkl4P90y9eTMznw1Os1KGmdlb0YkAd2TxdGDUF/0h4j2i35uV7IGwvEa3tAc6Rph
         kPF1NkY2GBkFDzzOmBWdh28h4Jr3V5tYw6yq43lLUVPWmxgskZuX0j07+IGT6nXISsgN
         YKD7PMeEL0GjDbES0lvZBlNhgWCQaImbSPtqWHPm2BqlzSbEv7YNF5LP8Ml2jMnjzQrI
         mBCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985060; x=1798589860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=02bF/Bof9ci0u7MlcAKS/qlw+z6WlFFVLPo6diE0Tao=;
        b=GK8VQs/qAEfXjXfpXcfKDEIGcTETqV006TyMPkB8IPqDkVHV+2FcaZ59UMubg9zJ7J
         Fon0jKethd2v/HbDaOh4Oa8MZxz58d3ChQMapnwwsOPi0/veqHyy7WU1UF84KEFwk4If
         VU1hYWpb1RFud1KdkiAVLBIrnMVAyzjnnNIzPHKdAjfdZ3sO0RT0qxxskz5s8Wdc1yxZ
         OUn3o6O2ZslpYIa7pn5J0R+HEYDOD4Z5TdsE6uhO9VWyBRTdVMNk2dGf9LhldfQt6Jws
         Y8OcZZCxqVgGI1o++tqs9FA0ZvTj5M+o6y42Yk/WcZpdm5vVzzGVcZw4I9D18uCTgToH
         Ni3Q==
X-Forwarded-Encrypted: i=1; AL+hErGotcxUQvxpGjDEw3G8R+Ha7rFHmLfR0cZ4dsjSa18o3W/4L2yP7v/UClCF/id3p1o9wWuWT8YzxhMl7FrgsmjL@lists.infradead.org
X-Gm-Message-State: AB4q+uHaVhcy3sQ15kfHpqCbfXHl42wxfpzQc6t27pZOvJHX+cIJdpUX
	ww3XG2rmLwiAL9bcb6qlxJvBij4aT9Czl7mhwg16OLfn+toFiQ7MeD8WSCwf0AIPm7lT46u+WSP
	b8R9ShMXEQGXir0P6Xi+PwZ9ZDKkLQ2ICL5HbfGGWRO/9cb450fIbNkHeJldcl20hDcACOTFWKP
	LiXoPajolIZg==
X-Gm-Gg: AZFdTZeqICF38VYXZUSwZV7nNcc2ioQR77/0B1wcLaeJajZ9JXCMNrIemiOLIw6pKhy
	mka19jcDOtzjFKM8xaQkCwEs0iQdWm2zK9ryGXdzsOTwGiLWb9tqWv6iobpr82vHLwY25pywbJg
	SHxhIPT+UD2rs+RmHqUccSotHmF9El2JE4j0BOs4XecSSmWbpkMQty5dEI5QmTK0qNjgt7dFSq6
	5ApCtTOFUEix89WWUXuE9Gv8191G2ohhU3361XN4zJXqNVdZhTrI7YEbmN0qOsBDYVXiO03TNat
	Uo7ypqDENvHy5urZIVaMsSHoIAz068Yw+dt0OJqXIFOJuAkNtv9plBVWbBzFAGGuexGebAv73Bo
	pCpk1prclyGGZl29eZHprLMW+tPCiZgwybKDm8yXG4M+0oFhWuO5aPHO367597jMWMYuRc4m8Lv
	DZR4YDLlyGPMI6cu1CbjtMRUSh+cmxdprakWioYCdAwTfxve3pPAvDDtOe/s5s5B6blSGo+Pw9
X-Received: by 2002:a05:620a:172a:b0:94c:b888:fdb7 with SMTP id af79cd13be357-9562e5cf490mr733431585a.61.1797985059864;
        Tue, 22 Dec 2026 16:17:39 -0800 (PST)
X-Received: by 2002:a05:620a:172a:b0:94c:b888:fdb7 with SMTP id af79cd13be357-9562e5cf490mr733425885a.61.1797985059340;
        Tue, 22 Dec 2026 16:17:39 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:16:59 +0200
Subject: [PATCH v3 05/19] iommu/qcom: don't touch suspended context banks
 from the shared IRQ
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-5-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3768;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uVg/8gzmtSOygKBOqyc6ccgd7vDDd/NHizb34RN+tzg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxL/4ny/eOJXfc07/7s/RG+9RXzJIpWB9JTi6
 CroKCH/y22JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysS/wAKCRCLPIo+Aiko
 1WARCACaK+oSXfaULoZxKxSLXgXV0YDzfUZhCvqGAkLzNHgm/BKDADmXvnOKBtnwly6LAWK1/CJ
 FRMX7J0cCEZuPbKJKEE5M9FLFI5cNaUP5KvHdfGjVbz6cn4BhK2kzM5yZvhI4l88+d5gVvLVSUk
 aSLDBADXXO9gLZM8py5xQDmWbzNN+cc1vt6hqumiuyBvXBgCN9uGoB2EpfMDq1LJCBaUGxxhukt
 xat66x5aIKyz0AM2cM5Bd12VhHlPgninNul4c8/vIOafduNAooKv6jl3Xw5AbHKDYBEd+G9iEIj
 ofBhi3WxdZIYUCbl310KesETjnja7StpjqpeG9bE7oPSb0cY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b1324 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=MoXYhBvdWetROAcPBqQA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: sxy2A2TYMwMsKsJITTlVGECpXSFRxUaJ
X-Proofpoint-ORIG-GUID: sxy2A2TYMwMsKsJITTlVGECpXSFRxUaJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX/cBdibkRjTYT
 0RYJNlZyZWxA1zrFOoidmmSD8SMBYiIz2SzOUzXd/9jv13mIBo5xDc9a/sEBAybse/XIEr4WlcH
 voCcPR5zWlO6QWsjlM/Tt+F35cvbrCw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX+6DkoKfHNkdm
 uDjm7lGcTQoKkFmduugkLCNK2eJGgnVrlQJ/cWtZyYrp7UKeFONu0p/Hmb24AtCxfc/GIA+OEii
 cEeSBP0qmGOCsWfuRWjzYHxQ31Ue8AnJjWUAqhjsO5PJUJ/xHNBfiTeleTTOY6ml7q9bA7mRCZl
 eHXAKCMHhG4DJ+PT/2XoiNkvLylb/oHqGnbV76jfikFCMBZ0/CEaHHzZ9YeWMM7xLLE7uBeBAW2
 Ex6oNjLzV4VAew3Sh+OI4rsnx0FqAmcq68WEAElTfyvyLO16Gc4OFkKojlR2qpe13KhnJvwBdxY
 jczilmJ3MBlSG1CbUPXyoEWsyYOg9A7q02+GiFZtsxjySigYdrewFj68gvQrnp85tjyjbBlCXhR
 76R90CqEU8AJZK5MA2CiV1lTcT+hNbAPs0PZjOZZQRG2TMuLnw0+m3hw/9i1EuxZv8+JkM+JIiz
 ZCKQyM+Rrj+DnRWX3iQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_161741_771314_C1359144 
X-CRM114-Status: GOOD (  23.33  )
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

Track whether the IOMMU is powered under a spinlock which the handler
holds while it accesses the registers, set once runtime resume has
enabled the clocks and cleared before runtime suspend disables them.

Runtime suspend does not handle a fault that is still pending when it
clears the flag: that would mean reading the FSR of every context bank
with interrupts disabled, and on MSM8974 that read on the Venus IOMMU
sometimes never completes, wedging the CPU at boot. A fault left pending
there is cleared when the context bank is next programmed.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 31 +++++++++++++++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 32dfbb04b002..2277ab8263fa 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -51,6 +51,9 @@ struct qcom_iommu_dev {
 	struct clk_bulk_data clks[CLK_NUM];
 	void __iomem		*local_base;
 	u32			 sec_id;
+	/* protects powered against the shared fault IRQ */
+	spinlock_t		 pm_lock;
+	bool			 powered;
 	u8			 max_asid;
 	struct qcom_iommu_ctx	*ctxs[];   /* indexed by asid */
 };
@@ -189,9 +192,8 @@ static const struct iommu_flush_ops qcom_flush_ops = {
 	.tlb_add_page	= qcom_iommu_tlb_add_page,
 };
 
-static irqreturn_t qcom_iommu_fault(int irq, void *dev)
+static irqreturn_t qcom_iommu_handle_fault(struct qcom_iommu_ctx *ctx)
 {
-	struct qcom_iommu_ctx *ctx = dev;
 	struct iommu_domain *domain;
 	u32 fsr, fsynr;
 	u64 iova;
@@ -218,6 +220,20 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return IRQ_HANDLED;
 }
 
+static irqreturn_t qcom_iommu_fault(int irq, void *dev)
+{
+	struct qcom_iommu_ctx *ctx = dev;
+	struct qcom_iommu_dev *qcom_iommu = dev_get_drvdata(ctx->dev->parent);
+	irqreturn_t ret = IRQ_NONE;
+
+	spin_lock(&qcom_iommu->pm_lock);
+	if (qcom_iommu->powered)
+		ret = qcom_iommu_handle_fault(ctx);
+	spin_unlock(&qcom_iommu->pm_lock);
+
+	return ret;
+}
+
 static int qcom_iommu_init_domain(struct iommu_domain *domain,
 				  struct qcom_iommu_dev *qcom_iommu,
 				  struct device *dev)
@@ -827,6 +843,7 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 	if (!qcom_iommu)
 		return -ENOMEM;
 	qcom_iommu->max_asid = max_asid;
+	spin_lock_init(&qcom_iommu->pm_lock);
 	qcom_iommu->dev = dev;
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -939,6 +956,12 @@ static int __maybe_unused qcom_iommu_resume(struct device *dev)
 			clk_bulk_disable_unprepare(CLK_NUM, qcom_iommu->clks);
 	}
 
+	if (!ret) {
+		spin_lock_irq(&qcom_iommu->pm_lock);
+		qcom_iommu->powered = true;
+		spin_unlock_irq(&qcom_iommu->pm_lock);
+	}
+
 	return ret;
 }
 
@@ -946,6 +969,10 @@ static int __maybe_unused qcom_iommu_suspend(struct device *dev)
 {
 	struct qcom_iommu_dev *qcom_iommu = dev_get_drvdata(dev);
 
+	spin_lock_irq(&qcom_iommu->pm_lock);
+	qcom_iommu->powered = false;
+	spin_unlock_irq(&qcom_iommu->pm_lock);
+
 	clk_bulk_disable_unprepare(CLK_NUM, qcom_iommu->clks);
 
 	return 0;

-- 
2.47.3


