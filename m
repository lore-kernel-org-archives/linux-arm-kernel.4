Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8FF606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=utfsb0Gy;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RcMozB0M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GCngoHqX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YuYRmN3A9mOcg3TFAFu19ZgStpLP0ANKhFL6iPZ+3Cw=; b=utfsb0GyQ1xOVd
	pzSaxpl5gsiWWnQzlhk2ZdBGHOTvhaK9fysb61YXIM7gE4858F6MnJOTFwhJ/IAWrOsMn+CSqySG8
	AvDJLzpFnGY2znca9QIJwIsZwPaF5QIw3HLe61smveKbziVt16LFzGPyWD6h9QOBnLbEYcJWoPEdm
	eQ45YdJkh2mVrnOQ37M2RDoXGIoggcrX8+YQBhHylvNnlcRdgZbCseIpRNzs8jFtWeTjAm+n/fPhh
	QqAeXiwUrrJFFNQH9T7F0OI+yTNI0TUdsb25u1OoE6SdOrT/YWbdbdawc74cHIZefrwEIUNM2ZfLj
	DExJKNHSIVLy7nHVD3GA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesxE-00000004jox-0YUx;
	Sat, 19 Dec 2026 11:50:24 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeswO-00000004jLz-3GAQ
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:49:34 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uBjJ772527
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YuYRmN3A9mOcg3TFAFu19ZgStpLP0ANKhFL6iPZ+3Cw=; b=RcMozB0MaN3THL1K
	pC3UZniVj21v+ZPrQG/dQrmPbxh3RcySQD+3sSZ/3X71WOuQKoNIIDBT5VATXiqp
	5qVajh0LA//57hKJM2wWbRX5BMHe3iCL6YlQe43h5Eu39ZIgg2BGPhcKShqNIIC4
	fA/eroAr0eStjEAVA4AD16yG1WxjAJOavP/nK3M0fM/CG6pG1lGPjn4vioX07AFA
	ZZsQtucskbc7RlwlsqGJp8hzOhRIPzaA6SuOXvM5UT4Zo4x8kQNkJJwLH9yuq7I/
	9hxdmxPQbkkDbCa0cHzNRoyrlO+rjH9yiUMHQCqo6I6Hz+6YfoJUxKMfXw7v2Lls
	HvumHA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes6t2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:32 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495c71055bso636493085a.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 03:49:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680971; x=1798285771; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YuYRmN3A9mOcg3TFAFu19ZgStpLP0ANKhFL6iPZ+3Cw=;
        b=GCngoHqXqcxVcw3xA+F3Akk7zxmibJLuchpKtDT5dZ0PR2HdXmekd5vfb0xnnZSiKM
         yDqyyYV3nrVS3UBJ+gvY04zww+QCn5vSWNHy9tRTvfZ0x7PKgqVwODsSVDhmcsaSkZrs
         W+TRNpsi92SbGgNUtQCL3SEH6p4m8Hcyrj5csjfquktjAnseYiTIZMj7VBZq6GhywI7G
         RN/5P8kKzVcqihq2mI1gb69QDaIrO0cX9+sY91G+WsIvZ9Ir4WoVuLlyDM+GDcWMmBt4
         3hNU40BSJYNbQ0JlyCMZstAmuSSzRr4nRZTZTAIPK8aCAJAoepP202hKrkGviauNydsM
         h3Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680971; x=1798285771;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YuYRmN3A9mOcg3TFAFu19ZgStpLP0ANKhFL6iPZ+3Cw=;
        b=xiW/KNdIDcaLWGeSmKXQF5Thbv6ZNk7KeKGw19Nbhq+yU9XI6Yt56h+uUSgAFDHFZB
         dlCfV3gW7NWL9MmSvnhoZBSOQ9/OInLQruaYKxASxuIaXhzRzLzEVuF5a9e1VEWJZ22W
         Ud0UYvktdhPjTKGknDHZRcrUzpU2Z+gj69SxhhMRcadlGJNg9A/6MEaJZVhViA8cioCX
         hx3WkfgKZhQO7vRHQPO6tCyNUZplBVXy4CUEu+CHgo/0O1RWye1CTjhEpUA1/XP1qDzi
         JO8cJby9d707G0BevNJMd/ZiiTnsD+/DdVzJmUsCyIpKvdNn46LRCNqAK1CwTHF95dEr
         q1nQ==
X-Forwarded-Encrypted: i=1; AL+hErH38u0TvxTH5FlIyOJ8/V0VUs55FxK7ioETs3Q3eW7o3lgy9PsK6ZH8+XJMmJ27BjZr5n3dP637sBygd9kJQ0bE@lists.infradead.org
X-Gm-Message-State: AB4q+uFSy6W7F/5oDBmLiuBPseSlCMmYMWhOQZhk5AKE4qm7hWFsPzrA
	NZgQLd/8PXuMjcUaaDrmsRxruxLEhu2w7AsFl0w/SPldKSWK6GT3lU7nTYADx8sSOz8U0d+wVJK
	qxD5BTPumjtLv1YlKU1iHvwt0tJ0Rp5Ealf/e9fUlzvgpiOhZQWr57iD26SqrAMNHty+d7B+Bua
	ZCGg==
X-Gm-Gg: AZFdTZefzQ1ppwW1a9y0X8ID6ZDYq15D27JnllDvayw0sGki2f5VpxsO8nDyl6edLss
	lfgGpItYO5ciDDdKH+WT3gaLZjvau1AXSCdSRnGiksWztlgXcB7h0WsihEdRGFFu9zt9DK06o9F
	8m8gMlLVXaA+/MOFFcXtJoY7U5Qhk6phb/qxHs2hq+gGvOjtn+4zrR57Qrn5G1PpJAH7CwVhhBS
	rgMJ5p18TpRyL4v931wf7j9jemSX6IJh+YRC9jn9kyUg3U7O4Oq4QTBFz+0Np+wnX2wjjlHLTxJ
	LGftAR2KTWF+fLNsH7zoU3dS1w8oYFy2f+chE6mihTTddxuvB4wmfAK5InxBhKC4GYV+EiCXLDT
	ITfRZZeJs9V1fBiSjgAAagzDeyk1leFgmTCher5ESfyc9eMMOWcLXcyaVpXAB2skEmJFLZfVxdc
	+ovZ7rpDg8uPKvRLLpqO/6e6N2E1R3079ZWqmcwRA3EWUYKw27qohhOOQwWuTgqMs7k21n0t1j
X-Received: by 2002:a05:620a:28cf:b0:94c:a6a7:6724 with SMTP id af79cd13be357-9520b8094a5mr174535385a.47.1797680971355;
        Sat, 19 Dec 2026 03:49:31 -0800 (PST)
X-Received: by 2002:a05:620a:28cf:b0:94c:a6a7:6724 with SMTP id af79cd13be357-9520b8094a5mr174532285a.47.1797680970899;
        Sat, 19 Dec 2026 03:49:30 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:29 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:58 +0200
Subject: [PATCH v2 11/18] iommu/qcom: restore context bank state after
 power collapse
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-11-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2612;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uDGmPPB+EKpLrDlFPuS7XHmtsDfIw8zp+LtnTngRMkg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8sdwmQnBnd8VXkXSxVbwBf3fr6HAYWYMM/r
 l+JgZksJqCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvLAAKCRCLPIo+Aiko
 1XgpB/0Qv8+g79J/rUNhbhYT9lQFYFa6d07Hato4QWjq76ftLTZAy3xD1XHYun2MOihtvZPgfE/
 IWLZ7adWZP5HbOnpNZjQBe093r17dRpv4pdk3YOKH8sI++WhK34Cb+XX1mkNmu1THoSt+gOYMT4
 SQHgvV4neP2ZfcsWYy4Si3ah4wrFb9lA32A3bq6F5ls2vNrOjw4EYbhT4drFFM/jAYXbZErRRE8
 hv/6copOo4zvAqJ6NhY/KHE4VcdiE+4S9iOxDQmMfZp/Ls8GhIryl9Gi768j2dggS7kEt5U65XC
 js30e+nLX6JaLCqYCyW/KaXsgFDfdyiTGmK4DfnMhrYRVqWI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: bBagUUdbuX7RZmW2HllQUnV2oixkgUoH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX8uNtFffnjdCf
 LRhGvY2i8NsWPOPpen1Ui4WD3FENZ5ca4G3kBwRYEiJK+zwMbCSIA1eVZOQVFGCZ9pp+4zmE++W
 DXAIm660uvEM/NjRGd4GtBqrmNXhXUItSe/8HJPbdmMOyN8fT3NbHxcievviypOkoCKESBHFLKr
 nu12+GuEJPYFbCAojmTojqdodaPrxu4Yy+siPphArL+HUkZfENCIfR9wtQ30tZusn73pjq/OcJ4
 QxmHcDRRUYXm/UVHOrJlb/UAqcrDM4gj+kSa5bkNp0BlWoIbRsBlgh3MwDKoZyybtxE+IARsia9
 ie+dNuIlRXX4xKMpNbA0N4QWoXlp8m1MDTkTD8nDbEAnOpHKxsxUmU+8NaKmmJ71Q6e3s8MH4Fo
 VfRxwnFqB4EYvO9BBtZcYdGiisOilKFEM3Phm9/KN9ojuSqtBIllBhkVxex821hQS1FVBmUxj4y
 Hc9luSEG6/k/ZNI2jEg==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b266f4c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=DguvtcLGRnFhd48z200A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: bBagUUdbuX7RZmW2HllQUnV2oixkgUoH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXzykSd/VANj65
 lXm2xq8Hy41K3EYp9fE8eB7BrDbLor0enHsLNyCwWuyoT0+vYF/kmkGWaApqRATCTRCDo+IlPE7
 kKorLhTaeYCdaCFdaH+h+aaTMk84+Us=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_034932_861644_6B261E43 
X-CRM114-Status: GOOD (  19.21  )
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

The MSM8974 QSMMU instances sit in MMSS GDSCs: whenever the power
domain collapses, the SMMU loses the global and context bank state the
driver programmed, and the next master transaction faults or bypasses
translation.

Cache the computed context bank register values at attach time and
replay the context bank programming on runtime resume, for instances
that opt in through the new ctx_restore configuration flag.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 61e2695c96a1..2e4c48028c74 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -49,6 +49,8 @@ struct qcom_iommu_cfg {
 	enum io_pgtable_fmt		 fmt;
 	/* the walker faults on the AF bit despite it being set */
 	bool				 no_afe;
+	/* context banks lose their state over GDSC power collapse */
+	bool				 ctx_restore;
 };
 
 struct qcom_iommu_dev {
@@ -76,7 +78,7 @@ struct qcom_iommu_ctx {
 	bool			 secured_ctx;
 	u8			 asid;      /* asid and ctx bank # are 1:1 */
 	struct iommu_domain	*domain;
-	/* programmed context bank state */
+	/* CB state replayed after power collapse on OS-managed instances */
 	u64			 ttbr0;
 	u32			 tcr[2];
 	u32			 mair[2];
@@ -994,6 +996,7 @@ static void qcom_iommu_device_remove(struct platform_device *pdev)
 static int __maybe_unused qcom_iommu_resume(struct device *dev)
 {
 	struct qcom_iommu_dev *qcom_iommu = dev_get_drvdata(dev);
+	unsigned int i;
 	int ret;
 
 	ret = clk_bulk_prepare_enable(CLK_NUM, qcom_iommu->clks);
@@ -1002,11 +1005,23 @@ static int __maybe_unused qcom_iommu_resume(struct device *dev)
 
 	if (dev->pm_domain) {
 		ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, 0);
-		if (ret)
+		if (ret) {
 			clk_bulk_disable_unprepare(CLK_NUM, qcom_iommu->clks);
+			return ret;
+		}
 	}
 
-	return ret;
+	if (qcom_iommu->cfg && qcom_iommu->cfg->ctx_restore) {
+		/* Restore context banks lost over power collapse */
+		for (i = 0; i <= qcom_iommu->max_asid; i++) {
+			struct qcom_iommu_ctx *ctx = qcom_iommu->ctxs[i];
+
+			if (ctx && ctx->domain && !ctx->secured_ctx)
+				qcom_iommu_program_ctx(qcom_iommu, ctx);
+		}
+	}
+
+	return 0;
 }
 
 static int __maybe_unused qcom_iommu_suspend(struct device *dev)

-- 
2.47.3


