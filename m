Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D27A606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I2KzUEnK;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l7dtzCRq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AHLaucUB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2+g7kL3xKmlqvPXmJRacZqOIcB3wvmTRiaY0M3rL7KQ=; b=I2KzUEnKKtPV+/
	tCvd8QtIDU4ylQvzxfDyjAPBhTk6BptiDjtkt6UsWA70wuWwSRcY2v8d6SsIS1gdCM1Xc4jtc6K/j
	SA4gbupGFFdZSKtbZOSw7+Ebl9wHWNnpVgbzNSvyhpT7lpYhkktsTdeIFmKEO5DwsnHukJpFqVMRo
	dFvsanRhCxc0TJ+ZItB1awBPsM6T7Bz+uwChVIoHnd73YVUeTVcPSQcZC5eDcqAfdI/UVwrUjXqUv
	u78tSMmGdCzQj7dUq3XmVVHB/SnjN2Co7I9DVweHCsuZNJbf/VVyG+0OloXMf1eHwyD3CNaHgwyre
	PZDNb2VLVfFgZwSJ3TVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPq5-00000008Z2I-2rzO;
	Tue, 01 Dec 2026 15:32:17 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPq3-00000008Z0I-19h5
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:32:17 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6udC2101063
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:32:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2+g7kL3xKmlqvPXmJRacZqOIcB3wvmTRiaY0M3rL7KQ=; b=l7dtzCRqNgXHWxoF
	4hNqfRvnKeXPVDVJrOWsEoblyvBXYi+u5jqje8wo+vLdcfvD0ojBGrFErHE0WwZ+
	QmGUubPZO5o4mjUkWoNGJmMwrC0Dcior9i1VKp+D7/71+YZ3nqI3Z0x7bpF35J1z
	TnxO+/zGTge0ddHpWzV73dcq34jTyZCSEiY1dS024Wsr7d/f2aB+HSAssGl6SJcG
	WcELvNf+BeTOzDIX5OnsAIgVVUX9ACC/NB/QhmHYNaSfgm15okSj0J/UhE056LGE
	3+zp+26LVSxvICG67cjWPRV119/U2ZxOKtYuh4KDfOymYSxlz4Vj3y0NIahMLU3L
	LRaRvg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4thp5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:32:13 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-384c78aa0dbso14564122eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139133; x=1796743933; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2+g7kL3xKmlqvPXmJRacZqOIcB3wvmTRiaY0M3rL7KQ=;
        b=AHLaucUB6Ukf86NBIhRPFmaCM9B+6XOsQIEBFeu2t3TZFk+o+N89NbI2umxjA+/iZO
         fHcCNUrNpb4ED36VIEKPrUDEacKTb8S40s/O1f5Qr7D4d7zGPw2tPNT09O27VxTAc9SM
         SrhpCHAoAMVm1VIQ6NDAzE1TvN7m9sQW+LLSO1gwHrghRCgMpVvbPdxOtF57bhsTdWJD
         GuCRlb8ByK2q2ui/d2rCSpbR7gEZHvR6M1NFvxj6hTafV3bYU74m5cGTX2edxpHxGx0K
         ZWpsyxfmo/0H3p7Mis48R9ybL+YGQQGWSw4p0akDAi/Q191vCDWjcsPiqOSk4vDdlYTC
         0v1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139133; x=1796743933;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2+g7kL3xKmlqvPXmJRacZqOIcB3wvmTRiaY0M3rL7KQ=;
        b=hKAYqup2CCWgQuuhusy8DcjcJxwohcbXh7pIPEFLYWuw9aYfjqOLmAnJq0ygqec00a
         6nKpYDwnXRj3NsVcFsXpURmMpzlWD/+DFL27BCr87HMJBKF89SUye8GPs7BzUqS8RAtK
         WQlB/Ruke/GjHOnlDgyzq715QeRK3TVWcjdB7InFK8FmcgfCjMGrB5KIAy7EtGnPe11j
         H0kbyKJvIOstWCMPZXbeQu2w8fxmF7CDdZFVl3Lz2SUZ1WTlzpFbi6KCUiDBycZi7Cbx
         gGpTjXcxjmytbM47tQUKprZGTT0MnXMZgZjgeL3uM5iLVXN0MaObYwfDUTbWL1oSqiOf
         XwTw==
X-Gm-Message-State: APuU4Z8FlFQ4IbJxw0AVXzaimJy61CUPpYCNtDYY9ukQ2KXdan3RQswF
	8UglQwHkjvvtA9Hr//SCTvY4cPELzsvC4A4XYWcjUNf1XoBid87xv6o8amJtA5thPxuVEcJf8vj
	gevyRLSZIKaFtanBUJ7S7OqjlOhSn4oQ/HLVZf3rnLfNtV013HW2ozUQMmPKx4Te/MJRh1dnYPi
	0ToA==
X-Gm-Gg: AZFdTZfjQJT9SWweGlChU2BMRvjMJLc+TvQg7be8lxWUSSHEtM9N2BBBhKEE6FQ3lpA
	5iUy8+0fqBFFiKip/35ktGuNjHN1Q+vO141f7O5+OES3OpsWswQnF5chIwzbbusL4GucuAI04PV
	bxOSzAtfFtp0Ww3b0i//b7cBUKvvYYthZna54SnqP2TScyQesZemiWLmoe+zWJrOryf01y32r2c
	CCUNwsRsiIhGMMaBWelyr9OuzK6vW/+1amFFP0G3jUtogdekRTieJel1AV9lOLO1+KgPAXSnJ1H
	Nho5UmN9MisNDVIgL8abHIhTlEIYYycQvcCOimJBhA7IK6DwepFrsuhkcv5tEOvaeD9+ESrSonF
	U4iO1s1vli9+pdJ5daRlbErA3fwjePyOkJcRRL/BFuffYUxLdPUMvjlakKbFOkQRQvf42rep9Dm
	Jtd5At
X-Received: by 2002:a05:7301:714:b0:386:ff69:eb0a with SMTP id 5a478bee46e88-386ff69ef8bmr9942021eec.34.1796139132520;
        Tue, 01 Dec 2026 07:32:12 -0800 (PST)
X-Received: by 2002:a05:7301:714:b0:386:ff69:eb0a with SMTP id 5a478bee46e88-386ff69ef8bmr9941890eec.34.1796139129473;
        Tue, 01 Dec 2026 07:32:09 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:08 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:32 +0530
Subject: [PATCH v5 02/21] iommu/arm-smmu: Add interconnect bandwidth voting
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-smmu_interconnect_addition-v5-2-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Val Packett <val@packett.cool>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=12525;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=adCwqiptJjNZs/laYZ5Jf08uJM2mSCznAtEFpu8vmNI=;
 b=Q/p7tKVfvs43yf02oya8bbAWjjuuYHLR/ZUMee469pHfM/ZSNPkkKGhK38N76Ib8apmi4V0r8
 Le61bWsXeKkCKHNSc4Bqa06FAlmJnI1DMq16DzCQkt2PqFW+1I/24Jb
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX9SC4xEwkxwfv
 bfjNioyrIKBGBZSloM0voet1zft8HJZAAc5JGHQhUy8DgGxFjBUuuVRa9C7iWiE25E9De4/5EwX
 9aLhKAprPEFrpSWTfQ+0hdl0Z16fdh/WvEBqbitZvaQHqpTcs5SyehTuAe6yEkTKWT0M8ExoD4B
 Qjtg7qlcukUC0Wej9i+RVIZL59F8MFLUFvGJPdQ41ia5Rxmv3jKyvLu60UXoacoEGkMM2J1RhM+
 VybjTSwe1Rk1UcfMrNeAKmBFIrzYsb6fEia5V0fqp87r2y3cr2Em+uDnzC6dTkFvWFrBVItwhdW
 jm+YHB++5a0EciFL3T0YkvQ5e7gs80dwO4gO6WxSDrr08/JwlDXKTS7ZZ3pxgL2g54KonkAn1O4
 PQstzFO+vZ0F212Mpcy/Sh/xqvgfZEyYUjLIRE+8CT6Kg4rW/us8ZT1J+JUAcSu+21AyVuPWG2c
 /MFTeS8VgDBnp2CkHcA==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0ee87d cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=XHcSWrAp5dBF00xDRBcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXzp+xwRlCWR4c
 bWCJusIVlq5iZS3x/BGo2Pjo9JL+YCwAf8r9XqC0q+W8igu/x77bPCMe6HeOpIWvG3ENAa7K1X3
 DOr4C9Ln99XDzc6hg+vC/2s57YQrqG4=
X-Proofpoint-GUID: VuKpPnzHMaNaQZuRGuJVpX-S4tfe79RH
X-Proofpoint-ORIG-GUID: VuKpPnzHMaNaQZuRGuJVpX-S4tfe79RH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_073215_688535_54B202BC 
X-CRM114-Status: GOOD (  27.14  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Qualcomm SoCs using the ARM MMU-500 as the adreno SMMU, the GPU TCU
sits on GEM_NOC as an independent AXI master and requires an active
interconnect bandwidth vote for its registers to be accessible. While
other clients typically satisfy this requirement implicitly, certain
corner cases (e.g. during sleep/wakeup transitions) can leave the SMMU
without a vote, causing intermittent register access failures.

Add support for an optional interconnect path to the arm-smmu
driver and vote for bandwidth while the SMMU is active. The path
is acquired from DT if present and ignored otherwise.

The bandwidth vote is enabled before accessing SMMU registers
during probe and runtime resume, and released during runtime
suspend and on error paths.

Generally, from an architectural perspective, GEM_NOC and DDR are
expected to have an active vote whenever the adreno_smmu block is
powered on. In most common use cases, this requirement is implicitly
satisfied because other GPU-related clients (for example, the GMU
device) already hold a GEM_NOC vote when adreno_smmu is enabled.

However, there are certain corner cases, such as during sleep/wakeup
transitions, where the GEM_NOC vote can be removed before adreno_smmu
is powered down. If adreno_smmu is then accessed while the interconnect
vote is missing, it can lead to the observed failures. Because of the
precise ordering involved, this scenario is difficult to reproduce
consistently. Additionally, GDSC power state transitions in adreno use
cases can independently drop the interconnect vote, further contributing
to this race.

The design difference between QSMMU (SMMU-v2) and SMMU-500 explains
why an explicit ICC vote is needed only for the latter:

QSMMU (SMMU-v2) — SM6250 / SDM845 era: The TCU is NOT a separate
hardware master. It is integrated INSIDE the SMMU-v2 block itself.

  GPU SS
  +----------------------------------+
  |  QSMMU (SMMU-v2 @ 0x5040000)     |
  |  +----------------------------+  |
  |  |  TCU (integrated, no       |  |
  |  |  separate AXI master port) |  |
  |  +------------+---------------+  |
  |               | page table walk  |
  |               | issued on same   |
  |               | AXI port as GPU  |
  +---------------+------------------+
                  |
                  |  qxm_gpu0 / qxm_gpu1
                  |  (GPU data + TCU walks share same NOC master)
                  v
             GEM_NOC -> LLCC -> MC -> DDR

On SMMU-v2 platforms the TCU never needs an independent vote because
it physically cannot be active without the GPU data path also being
active.

SMMU-500 — SM8150+ / SA8775P / SC7280 etc.: The TCU is a SEPARATE
hardware block with its OWN AXI master.

  GPU SS
  +----------------------------------+
  |  +-------------+  +-----------+  |
  |  |  GPU Core   |  | GPU TCU   |  |  <- distinct HW block
  |  |  (rendering)|  |  + DVM    |  |
  |  +------+------+  +-----+-----+  |
  +---------+---------------+--------+
            |               |
     qnm_gpu0/1        alm_gpu_tcu    <- separate NOC master port
            |               |
            +-------+-------+
                    v
               GEM_NOC -> LLCC -> MC -> DDR

On SMMU-500 the TCU has its own master port — it can be active (e.g.
page table walks during wakeup) while the GPU data path is idle,
leaving GEM_NOC without any other voter. Hence the explicit
MASTER_GPU_TCU -> SLAVE_EBI1 vote is required.

Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Tested-by: Val Packett <val@packett.cool> # sm7325-motorola-dubai
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 50 ++++++++++++++++++++++++
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h |  4 ++
 drivers/iommu/arm/arm-smmu/arm-smmu.c      | 61 ++++++++++++++++++++++++------
 drivers/iommu/arm/arm-smmu/arm-smmu.h      |  2 +
 4 files changed, 106 insertions(+), 11 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 795e8ec7e8fa..eee20811eede 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -6,6 +6,7 @@
 #include <linux/acpi.h>
 #include <linux/adreno-smmu-priv.h>
 #include <linux/delay.h>
+#include <linux/interconnect.h>
 #include <linux/of_device.h>
 #include <linux/firmware/qcom/qcom_scm.h>
 #include <linux/platform_device.h>
@@ -608,6 +609,45 @@ static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
 	return ret;
 }
 
+static int qcom_adreno_smmu_icc_init(struct arm_smmu_device *smmu)
+{
+	struct qcom_smmu *qsmmu = container_of(smmu, struct qcom_smmu, smmu);
+	int err;
+
+	qsmmu->icc_path = devm_of_icc_get(smmu->dev, NULL);
+	if (!IS_ERR(qsmmu->icc_path))
+		return 0;
+
+	err = PTR_ERR(qsmmu->icc_path);
+
+	if (err == -ENODEV) {
+		qsmmu->icc_path = NULL;
+		return 0;
+	}
+	return dev_err_probe(smmu->dev, err,
+			     "failed to get interconnect path\n");
+}
+
+static int qcom_adreno_smmu_runtime_resume(struct arm_smmu_device *smmu)
+{
+	struct qcom_smmu *qsmmu = container_of(smmu, struct qcom_smmu, smmu);
+	int ret;
+
+	ret = icc_set_bw(qsmmu->icc_path, 0, 1);
+	WARN_ON_ONCE(ret);
+	return ret;
+}
+
+static int qcom_adreno_smmu_runtime_suspend(struct arm_smmu_device *smmu)
+{
+	struct qcom_smmu *qsmmu = container_of(smmu, struct qcom_smmu, smmu);
+	int ret;
+
+	ret = icc_set_bw(qsmmu->icc_path, 0, 0);
+	WARN_ON_ONCE(ret);
+	return ret;
+}
+
 static const struct arm_smmu_impl qcom_smmu_v2_impl = {
 	.init_context = qcom_smmu_init_context,
 	.cfg_probe = qcom_smmu_cfg_probe,
@@ -659,6 +699,8 @@ static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
 	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
 	.write_sctlr = qcom_adreno_smmu_write_sctlr,
 	.tlb_sync = qcom_smmu_tlb_sync,
+	.runtime_resume = qcom_adreno_smmu_runtime_resume,
+	.runtime_suspend = qcom_adreno_smmu_runtime_suspend,
 	.context_fault_needs_threaded_irq = true,
 };
 
@@ -668,6 +710,7 @@ static struct arm_smmu_device *qcom_smmu_create(struct arm_smmu_device *smmu,
 	const struct device_node *np = smmu->dev->of_node;
 	const struct arm_smmu_impl *impl;
 	struct qcom_smmu *qsmmu;
+	int ret;
 
 	if (!data)
 		return ERR_PTR(-EINVAL);
@@ -692,6 +735,12 @@ static struct arm_smmu_device *qcom_smmu_create(struct arm_smmu_device *smmu,
 	qsmmu->smmu.impl = impl;
 	qsmmu->data = data;
 
+	if (data->icc_init) {
+		ret = data->icc_init(&qsmmu->smmu);
+		if (ret)
+			return ERR_PTR(ret);
+	}
+
 	return &qsmmu->smmu;
 }
 
@@ -734,6 +783,7 @@ static const struct qcom_smmu_match_data qcom_smmu_500_impl0_data = {
 	.adreno_impl = &qcom_adreno_smmu_500_impl,
 	.cfg = &qcom_smmu_impl0_cfg,
 	.client_match = qcom_smmu_actlr_client_of_match,
+	.icc_init = qcom_adreno_smmu_icc_init,
 };
 
 /*
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
index 8addd453f5f1..12c3eda780dc 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
@@ -6,12 +6,15 @@
 #ifndef _ARM_SMMU_QCOM_H
 #define _ARM_SMMU_QCOM_H
 
+struct icc_path;
+
 struct qcom_smmu {
 	struct arm_smmu_device smmu;
 	const struct qcom_smmu_match_data *data;
 	bool bypass_quirk;
 	u8 bypass_cbndx;
 	u32 stall_enabled;
+	struct icc_path *icc_path;
 };
 
 enum qcom_smmu_impl_reg_offset {
@@ -29,6 +32,7 @@ struct qcom_smmu_match_data {
 	const struct arm_smmu_impl *impl;
 	const struct arm_smmu_impl *adreno_impl;
 	const struct of_device_id * const client_match;
+	int (*icc_init)(struct arm_smmu_device *smmu);
 };
 
 irqreturn_t qcom_smmu_context_fault(int irq, void *dev);
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-smmu/arm-smmu.c
index 798ab2ed5369..4d365c16bb26 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
@@ -2180,16 +2180,25 @@ static int arm_smmu_device_probe(struct platform_device *pdev)
 	if (err)
 		return err;
 
+	if (smmu->impl && smmu->impl->runtime_resume) {
+		err = smmu->impl->runtime_resume(smmu);
+		if (err) {
+			clk_bulk_disable_unprepare(smmu->num_clks, smmu->clks);
+			return err;
+		}
+	}
+
 	err = arm_smmu_device_cfg_probe(smmu);
 	if (err)
-		return err;
+		goto err_impl_suspend;
 
 	if (smmu->version == ARM_SMMU_V2) {
 		if (smmu->num_context_banks > smmu->num_context_irqs) {
 			dev_err(dev,
 			      "found only %d context irq(s) but %d required\n",
 			      smmu->num_context_irqs, smmu->num_context_banks);
-			return -ENODEV;
+			err = -ENODEV;
+			goto err_impl_suspend;
 		}
 
 		/* Ignore superfluous interrupts */
@@ -2204,13 +2213,15 @@ static int arm_smmu_device_probe(struct platform_device *pdev)
 	for (i = 0; i < global_irqs; i++) {
 		int irq = platform_get_irq(pdev, i);
 
-		if (irq < 0)
-			return irq;
+		if (irq < 0) {
+			err = irq;
+			goto err_impl_suspend;
+		}
 
 		err = devm_request_irq(dev, irq, global_fault, IRQF_SHARED,
 				       "arm-smmu global fault", smmu);
 		if (err)
-			return err;
+			goto err_impl_suspend;
 	}
 
 	platform_set_drvdata(pdev, smmu);
@@ -2223,14 +2234,17 @@ static int arm_smmu_device_probe(struct platform_device *pdev)
 
 	err = iommu_device_sysfs_add(&smmu->iommu, smmu->dev, NULL,
 				     "smmu.%pa", &smmu->ioaddr);
-	if (err)
-		return dev_err_probe(dev, err, "Failed to register iommu in sysfs\n");
+	if (err) {
+		dev_err_probe(dev, err, "Failed to register iommu in sysfs\n");
+		goto err_impl_suspend;
+	}
 
 	err = iommu_device_register(&smmu->iommu, &arm_smmu_ops,
 				    using_legacy_binding ? NULL : dev);
 	if (err) {
 		iommu_device_sysfs_remove(&smmu->iommu);
-		return dev_err_probe(dev, err, "Failed to register iommu\n");
+		dev_err_probe(dev, err, "Failed to register iommu\n");
+		goto err_impl_suspend;
 	}
 
 	/*
@@ -2246,6 +2260,12 @@ static int arm_smmu_device_probe(struct platform_device *pdev)
 	}
 
 	return 0;
+
+err_impl_suspend:
+	if (smmu->impl && smmu->impl->runtime_suspend)
+		smmu->impl->runtime_suspend(smmu);
+	clk_bulk_disable_unprepare(smmu->num_clks, smmu->clks);
+	return err;
 }
 
 static void arm_smmu_device_shutdown(struct platform_device *pdev)
@@ -2260,10 +2280,13 @@ static void arm_smmu_device_shutdown(struct platform_device *pdev)
 	arm_smmu_gr0_write(smmu, ARM_SMMU_GR0_sCR0, ARM_SMMU_sCR0_CLIENTPD);
 	arm_smmu_rpm_put(smmu);
 
-	if (pm_runtime_enabled(smmu->dev))
+	if (pm_runtime_enabled(smmu->dev)) {
 		pm_runtime_force_suspend(smmu->dev);
-	else
+	} else {
+		if (smmu->impl && smmu->impl->runtime_suspend)
+			smmu->impl->runtime_suspend(smmu);
 		clk_bulk_disable(smmu->num_clks, smmu->clks);
+	}
 
 	clk_bulk_unprepare(smmu->num_clks, smmu->clks);
 }
@@ -2283,9 +2306,18 @@ static int __maybe_unused arm_smmu_runtime_resume(struct device *dev)
 	struct arm_smmu_device *smmu = dev_get_drvdata(dev);
 	int ret;
 
+	if (smmu->impl && smmu->impl->runtime_resume) {
+		ret = smmu->impl->runtime_resume(smmu);
+		if (ret)
+			return ret;
+	}
+
 	ret = clk_bulk_enable(smmu->num_clks, smmu->clks);
-	if (ret)
+	if (ret) {
+		if (smmu->impl && smmu->impl->runtime_suspend)
+			smmu->impl->runtime_suspend(smmu);
 		return ret;
+	}
 
 	arm_smmu_device_reset(smmu);
 
@@ -2295,6 +2327,13 @@ static int __maybe_unused arm_smmu_runtime_resume(struct device *dev)
 static int __maybe_unused arm_smmu_runtime_suspend(struct device *dev)
 {
 	struct arm_smmu_device *smmu = dev_get_drvdata(dev);
+	int ret;
+
+	if (smmu->impl && smmu->impl->runtime_suspend) {
+		ret = smmu->impl->runtime_suspend(smmu);
+		if (ret)
+			return ret;
+	}
 
 	clk_bulk_disable(smmu->num_clks, smmu->clks);
 
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.h b/drivers/iommu/arm/arm-smmu/arm-smmu.h
index 26d2e33cd328..ed08f86cf99d 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.h
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.h
@@ -455,6 +455,8 @@ struct arm_smmu_impl {
 	void (*write_s2cr)(struct arm_smmu_device *smmu, int idx);
 	void (*write_sctlr)(struct arm_smmu_device *smmu, int idx, u32 reg);
 	void (*probe_finalize)(struct arm_smmu_device *smmu, struct device *dev);
+	int (*runtime_resume)(struct arm_smmu_device *smmu);
+	int (*runtime_suspend)(struct arm_smmu_device *smmu);
 };
 
 #define INVALID_SMENDX			-1

-- 
2.34.1


