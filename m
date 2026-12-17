Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB31606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 19:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lelUMpAv;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O8uO7BiG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KxsfTMj+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sl60gaXKf2S/omQ9OeiTibOiGyd2mDTKuPakxf5fkmk=; b=lelUMpAvxFBQE3
	iyUo3NibfL22WO80zAz/vsdeSXRfRJpOVLLjw/Ua7ggGGHXWClh856TKn031MPGNNIAQ2HDGpk9a1
	pv+Kbf8IGRHJhp6pssN2BQX6rUT5TM/wqkDB7FEgZil+6OwOBRTty+OE+cpoGnBDaZPMVvBT93td+
	bDv18Gx7Gvldtcc2Fq9UMSr3ASiYrT/OymHstknEZQPH+4Jw6Ys/NUPgqObZkcNWsqeBDTxH2DkWR
	S7t15M0/WMdVSPgjV7oUYXh8kZJKAXdW1AaiFJnKfwSttrqOZUNnmGRR8eSgLZLPQokoQaR3W1tCQ
	pE8GuAt+bdp7/T6OpmRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHQF-00000000IAt-2PMH;
	Thu, 17 Dec 2026 19:45:51 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHQ7-00000000I6W-3421
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 19:45:45 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJbFWN392518
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 19:45:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sl60gaXKf2S/omQ9OeiTibOiGyd2mDTKuPakxf5fkmk=; b=O8uO7BiG9garU+UN
	zYWaYl8v7kcwdYFkHX7XfWiaPSWOz/8YCoqDZy46KySe2nEFCGJi0kk9PMuuAAmv
	Qv+6ybnAA75lAwj1NsWThJgbhZTcFMBBLMK6BNUpzbsm7zXdzyGh8igdLm4k+i0K
	bE1qydu0RE7fpxyXRJPJXMEck2RMHWuRU8urycmwo+BA1Xo2EIMC/7wwYQKhI2mt
	8CO3o3Wned+ECTboLw8DQ7KiPyGfs3bqmLJsL2Z8vHnqDKJ3VxpiNDUx3K0JvE4f
	BCB37nB2ZOdxDIS5m/hKFhOrgD1OuJGKUUdI881Ep7gSCl+etc3n1DtlZHgFIGqt
	U96kiw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgkwav-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 19:45:42 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37beso258867685a.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 11:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536742; x=1798141542; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sl60gaXKf2S/omQ9OeiTibOiGyd2mDTKuPakxf5fkmk=;
        b=KxsfTMj+HzzL4nA7vMO1MEjfi3VMv85qqCFib6YJNnW+J4FP8gKPA466ppsPBC7oEU
         9GD/WrNZxfINCVOz4t+I6ZbMQHS+OsgIiet4pHsQZ9dUV18JkFVTAPQ/t/2/+tEJu9Jf
         Zfz3IZMTM6tiubvFiiZJUR89IfXeR9ECF3ZT6bBSRpOq9wozuIk1S4ctctUoiN8eZlos
         QO4S/fmataBEsC92feNeLK1jkZlCJIofoa8k2HwWewyo/pMOgd/TtzxlxU1A7sYseoT2
         QsGaIZMSSGw4wfYAEtaBxyi8ITayu40FSc8KliBiQoKHW9E6rgsSW/2zNqOhv1bCQTPT
         f8aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536742; x=1798141542;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sl60gaXKf2S/omQ9OeiTibOiGyd2mDTKuPakxf5fkmk=;
        b=kBFuDygsLx4f/SLuHTO5stzZ5/armdBUL285ZEdxgq3AGDkOY6qDMFbNQnLaM7iNdR
         l2eP0tMQkkWl3kCfuKBHMkbKY+BDnB/oo3+IcOEXLWBC8MUtn87Ldkcb93psxK75TY4f
         M5k4hmNQ2fCTuQ9Yk4afbVFLcehDBygPHjPEbO4XcWzbnKMJ9H/aPGjN1nvgCfwiB7Q1
         k1pseQiYhxA2ecun9VTPNFwhr1A8MsGWYTOvrZuf83FtATXnmk6xj8kHR7SScHZbPB21
         EXlZYTcADO6xSqGH8DADB5w1/ceC5NFqyJyotjrPFmJkllOtJg00Z70Hdutcb2JPMrZD
         oNBg==
X-Forwarded-Encrypted: i=1; AL+hErGnrU4VqSLvfaefb/to9dPZ+bj6WGDCcaVZ9xZBju15wJTnWSWwR0YKrFQpQvPE/0YHPS+Zxz90dNT0MmeJLRAO@lists.infradead.org
X-Gm-Message-State: AB4q+uGiyFLAQaP0SunnbIxO7SVZi1OAWu/fxvcUXBs1dgdajVbIpMN6
	xhw8ODXorZWdk3sMN4IrjSHLIgeoOar3agayYxwgCTf0URqM0dWIy7np5qFcqUt6djr6joAz5fU
	bWwjtzhj14kB7NE7JFgDVwikohRoB0ArfwJevPzYE9IzsRhvcqBHMnnRL4PcVFDX5MCXA6Lwmw8
	lH4ltpiCiqzQ==
X-Gm-Gg: AZFdTZcWtyfE8+AIuCBMOT8aG7PA0NeXhrDWK/BhD6feiqCafOH26FA4D1RuF8GfdAh
	U6z5HTmuE8es3kzypOwk7AuUyCcfMzr8cWxsZiIA80BHilZRnjvHwpK/upTYDOp2UResoygc3JF
	45BA9zrpmXPLER73zC0HQPFGhuassZKBe3YiknpzWGEWz0eT1r8jGhKWg9FudL0Shu7VUjXxo5e
	PBe56xHjE4qAlOfbnSFPbqKk1fXGabi++oqzn6EdX07dP6UOkmbtjA/Z0xXYswNc40nJ55f5oMF
	+At0aKt+mA98RDFDwc8+u32VBsSXxAIWqXQ7dVnQ0IvKwDl4xBdmgVYxGLb9cPNMv/a3Mj/+1nB
	PNb0wTNA2Hhn/emzL0fkh6QaeEoYBWjSYZm+r8S2F+8C4uPo79W9HJ4Ji24E2Jr5Xf4kmyQkjgi
	YusXLaBEZzO9NVACFE+LFm6N7SMDJXit/FMqtamNZQHj6VmWatkyf9WBnOB0lcd2DkghgLDWIM
X-Received: by 2002:a05:620a:8009:b0:93f:3120:6c82 with SMTP id af79cd13be357-94f13b339a3mr458743285a.78.1797536741579;
        Thu, 17 Dec 2026 11:45:41 -0800 (PST)
X-Received: by 2002:a05:620a:8009:b0:93f:3120:6c82 with SMTP id af79cd13be357-94f13b339a3mr458736685a.78.1797536740965;
        Thu, 17 Dec 2026 11:45:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:45:29 +0200
Subject: [PATCH v2 1/5] iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
 SDM845 and SM8150
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7804;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=2iZ145wiLeY2TWkYfwhdUfcR9ORCxXdUtUuG6yvZTwo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDvdUwc3qN17KhcAHpcNwEjHy1wAoNovrrDYL
 hnJK1vmtjSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ73QAKCRCLPIo+Aiko
 1bVDB/wJIqu7u5gZcm3Sq1xAjFrnoecfE1bXNYYfmFLxX4AWTVgqGRViHJf1a00q9iipEer1Rlh
 w7IXx/vogUtc+2e/xEjYueW8oM6Nq/bwiDJwTqcDhXugQmYkeKbhgp/vS8jfEB80g4/pZV73EtD
 8w4SkPfCF07HAaAUV+/1hBDFU5GeQdfqU/ctW5FsVqEec+ImBehO3C7P34bNmbWZlxln2jqoCTC
 51gRtyI68Rq0R8m7lbFxzWdSawWFfKQFSkDTIYGhArTganHQQoid6umqu8IX4wSWcBM37dkiB4W
 6In6ER+wh7y44kXysaDL83hyCs7DrRDwRSa6be32eXEDl3k5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: qfMA6MgLHibfKtPkFwyDeMxPNSWzuQsY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX1P5gJGEODvJ/
 bwwqMjVG1XkFKED6h9P0F2+UHQ+l+6qnhC+t7AzeYuXla7gJglZd6NjYk0FC3C111lwr+2xSJu2
 TCDcvov15u6BlpzNaXd3FyMMUNzvOLZuhYhN4JcehAqESVBLX3tT2vdnfOGzKKOUP3OHmx6O+7x
 GQFEVk7gEztTFC9tEU/3sbQgnGj+f8UGrRTBTmAqYXQAMLQXzd/rPHESLfnkl4uXvH8hDG7iL+W
 40xoSaPbblnU4ogmb+iSeq8hfinYROaVaiS4hQUFg7bFMJR1lbtVpKVfc9a2IUqmhcBcSIBUfz2
 oAuzGmnTvmDGi1aE+XONLhCH9S3y444S7kLPtGPhGSJHk/Hza12qx+o+XY8I8ioIp0/G1f6BGE1
 rbFd4VDDElE3+oJZjxt8/RywdGpPdjJts99Enh3BZeKLYDke2vapAQldfrtDj8B3eUeDqnEowh0
 HVHaUCzW8JOzEZ+btJg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX5d4B+71oyJTI
 MvPxShq96umvpztzgL3IeXUo7sUsWvDSNxDCKUKJVnQ7GeNy+qAlS7pKui3etZ+oqHn0x1FkNL3
 2mgQ0NF/DYukj/uZgR2xBHFxF+F4KXg=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b243be6 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=ZpuclY3ltSY_Chx0AGoA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: qfMA6MgLHibfKtPkFwyDeMxPNSWzuQsY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_114543_924880_6E8D17E9 
X-CRM114-Status: GOOD (  24.32  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On SDM845 and SM8150 the SLPI picks the SMMU stream of a fastrpc session
from address bits 32-33, like the other DSPs, but unlike them it doesn't
strip those bits from the address it emits. The fastrpc driver maps the
session buffers below 4G and hands them to the DSP with the session ID
in bits 32 and up, so the SMMU looks them up at an address that has no
mapping, and every access from a translated SLPI session faults.

Give the domains of those streams an IOVA offset matching the bits the
SLPI leaves in place, and apply it whenever the page tables are used.
The DMA API keeps allocating ordinary IOVAs, while the mappings land at
the addresses the SLPI actually emits.

SC8180X uses the SM8150 SLPI streams but strips the bits, so it keeps
the plain SMMU-500 data.

Fixes: 81729330a70a ("arm64: dts: qcom: sm8150: Add fastrpc nodes")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 28 +++++++++++++++++++++++++++-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h |  2 ++
 drivers/iommu/arm/arm-smmu/arm-smmu.c      | 21 ++++++++++++++-------
 drivers/iommu/arm/arm-smmu/arm-smmu.h      |  1 +
 4 files changed, 44 insertions(+), 8 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 583bd58fc7b5..9b279ed7d381 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -454,6 +454,21 @@ static const char * const qcom_smmu_500_tlbival_errata[] = {
 	NULL,
 };
 
+static u64 qcom_smmu_iova_offset(struct qcom_smmu *qsmmu, struct device *dev)
+{
+	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
+	u16 sid;
+
+	if (!qsmmu->data->slpi_sid || !fwspec || !fwspec->num_ids)
+		return 0;
+
+	sid = FIELD_GET(ARM_SMMU_SMR_ID, fwspec->ids[0]);
+	if ((sid & ~0x3) != qsmmu->data->slpi_sid)
+		return 0;
+
+	return (u64)(sid & 0x3) << 32;
+}
+
 static int qcom_smmu_init_context(struct arm_smmu_domain *smmu_domain,
 		struct io_pgtable_cfg *pgtbl_cfg, struct device *dev)
 {
@@ -463,6 +478,7 @@ static int qcom_smmu_init_context(struct arm_smmu_domain *smmu_domain,
 	int cbndx = smmu_domain->cfg.cbndx;
 
 	smmu_domain->cfg.flush_walk_prefer_tlbiasid = true;
+	smmu_domain->iova_offset = qcom_smmu_iova_offset(qsmmu, dev);
 
 	/*
 	 * Qualcomm SMMU-500 has an issue with TLBIVA/TLBIVAL where only
@@ -809,6 +825,7 @@ static const struct qcom_smmu_match_data qcom_smmu_v2_data = {
 
 static const struct qcom_smmu_match_data sdm845_smmu_500_data = {
 	.impl = &sdm845_smmu_500_impl,
+	.slpi_sid = 0x7a0,
 	/*
 	 * No need for adreno impl here. On sdm845 the Adreno SMMU is handled
 	 * by the separate sdm845-smmu-v2 device.
@@ -824,6 +841,15 @@ static const struct qcom_smmu_match_data qcom_smmu_500_impl0_data = {
 	.icc_init = qcom_adreno_smmu_icc_init,
 };
 
+static const struct qcom_smmu_match_data sm8150_smmu_500_data = {
+	.impl = &qcom_smmu_500_impl,
+	.adreno_impl = &qcom_adreno_smmu_500_impl,
+	.cfg = &qcom_smmu_impl0_cfg,
+	.client_match = qcom_smmu_actlr_client_of_match,
+	.slpi_sid = 0x5a0,
+	.icc_init = qcom_adreno_smmu_icc_init,
+};
+
 /*
  * Do not add any more qcom,SOC-smmu-500 entries to this list, unless they need
  * special handling and can not be covered by the qcom,smmu-500 entry.
@@ -849,7 +875,7 @@ static const struct of_device_id __maybe_unused qcom_smmu_impl_of_match[] = {
 	{ .compatible = "qcom,sm6375-smmu-v2", .data = &qcom_smmu_v2_data },
 	{ .compatible = "qcom,sm6375-smmu-500", .data = &qcom_smmu_500_impl0_data },
 	{ .compatible = "qcom,sm7150-smmu-v2", .data = &qcom_smmu_v2_data },
-	{ .compatible = "qcom,sm8150-smmu-500", .data = &qcom_smmu_500_impl0_data },
+	{ .compatible = "qcom,sm8150-smmu-500", .data = &sm8150_smmu_500_data },
 	{ .compatible = "qcom,sm8250-smmu-500", .data = &qcom_smmu_500_impl0_data },
 	{ .compatible = "qcom,sm8350-smmu-500", .data = &qcom_smmu_500_impl0_data },
 	{ .compatible = "qcom,sm8450-smmu-500", .data = &qcom_smmu_500_impl0_data },
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
index 12c3eda780dc..880ebec7438a 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
@@ -32,6 +32,8 @@ struct qcom_smmu_match_data {
 	const struct arm_smmu_impl *impl;
 	const struct arm_smmu_impl *adreno_impl;
 	const struct of_device_id * const client_match;
+	/* SLPI SID base; the SLPI leaves the session (SID bits 0-1) in address bits 32-33 */
+	u16 slpi_sid;
 	int (*icc_init)(struct arm_smmu_device *smmu);
 };
 
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-smmu/arm-smmu.c
index d233781dfa22..0a6f03ad45ad 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
@@ -835,7 +835,8 @@ static int arm_smmu_init_domain_context(struct arm_smmu_domain *smmu_domain,
 		domain->geometry.aperture_start = ~0UL << ias;
 		domain->geometry.aperture_end = ~0UL;
 	} else {
-		domain->geometry.aperture_end = (1UL << ias) - 1;
+		domain->geometry.aperture_end = (1UL << ias) - 1 -
+						smmu_domain->iova_offset;
 	}
 
 	domain->geometry.force_aperture = true;
@@ -1267,15 +1268,17 @@ static int arm_smmu_map_pages(struct iommu_domain *domain, unsigned long iova,
 			      phys_addr_t paddr, size_t pgsize, size_t pgcount,
 			      int prot, gfp_t gfp, size_t *mapped)
 {
-	struct io_pgtable_ops *ops = to_smmu_domain(domain)->pgtbl_ops;
-	struct arm_smmu_device *smmu = to_smmu_domain(domain)->smmu;
+	struct arm_smmu_domain *smmu_domain = to_smmu_domain(domain);
+	struct io_pgtable_ops *ops = smmu_domain->pgtbl_ops;
+	struct arm_smmu_device *smmu = smmu_domain->smmu;
 	int ret;
 
 	if (!ops)
 		return -ENODEV;
 
 	arm_smmu_rpm_get(smmu);
-	ret = ops->map_pages(ops, iova, paddr, pgsize, pgcount, prot, gfp, mapped);
+	ret = ops->map_pages(ops, iova + smmu_domain->iova_offset, paddr, pgsize,
+			     pgcount, prot, gfp, mapped);
 	arm_smmu_rpm_put(smmu);
 
 	return ret;
@@ -1285,15 +1288,17 @@ static size_t arm_smmu_unmap_pages(struct iommu_domain *domain, unsigned long io
 				   size_t pgsize, size_t pgcount,
 				   struct iommu_iotlb_gather *iotlb_gather)
 {
-	struct io_pgtable_ops *ops = to_smmu_domain(domain)->pgtbl_ops;
-	struct arm_smmu_device *smmu = to_smmu_domain(domain)->smmu;
+	struct arm_smmu_domain *smmu_domain = to_smmu_domain(domain);
+	struct io_pgtable_ops *ops = smmu_domain->pgtbl_ops;
+	struct arm_smmu_device *smmu = smmu_domain->smmu;
 	size_t ret;
 
 	if (!ops)
 		return 0;
 
 	arm_smmu_rpm_get(smmu);
-	ret = ops->unmap_pages(ops, iova, pgsize, pgcount, iotlb_gather);
+	ret = ops->unmap_pages(ops, iova + smmu_domain->iova_offset, pgsize,
+			       pgcount, iotlb_gather);
 	arm_smmu_rpm_put(smmu);
 
 	return ret;
@@ -1390,6 +1395,8 @@ static phys_addr_t arm_smmu_iova_to_phys(struct iommu_domain *domain,
 	if (!ops)
 		return 0;
 
+	iova += smmu_domain->iova_offset;
+
 	if (smmu_domain->smmu->features & ARM_SMMU_FEAT_TRANS_OPS &&
 			smmu_domain->stage == ARM_SMMU_DOMAIN_S1)
 		return arm_smmu_iova_to_phys_hard(domain, iova);
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.h b/drivers/iommu/arm/arm-smmu/arm-smmu.h
index b9d0cbb94b63..d499d413ebee 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.h
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.h
@@ -380,6 +380,7 @@ struct arm_smmu_domain {
 	struct arm_smmu_device		*smmu;
 	struct io_pgtable_ops		*pgtbl_ops;
 	unsigned long			pgtbl_quirks;
+	u64				iova_offset;
 	const struct iommu_flush_ops	*flush_ops;
 	struct arm_smmu_cfg		cfg;
 	enum arm_smmu_domain_stage	stage;

-- 
2.47.3


