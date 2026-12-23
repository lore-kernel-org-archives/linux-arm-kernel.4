Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3CB606A336
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MCFm788A;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hw0I8I5g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G0bPbsLC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rWg2B8fLzHWUdyaSNN6BggzfIGX9qJfpsuNUBaLCfQ4=; b=MCFm788AWotp4r
	wok6j3tGB10BeuovtUJwh4WdDs33lww5gDHbBOdvLI4RnB4ScPsfbckPfVA+9V2FGJ+DUTYnDCc4K
	do1WIPmQss5TiaHDU1XX7mVe7O4yT5bLBK6k1PHcgqX6GgsrNfkD5hcMb9WDVuvf8BirOXwqmNajD
	NMJnIKIE1IAxbKh6gMNZzOprBmI7Ie/tyUeYNDD7f0MN4ewLwVeSGrqtJk09eoD5F9m6Jen+zhQsV
	NqwoJeSTt/za4/DGT4gjtxBp28UvvcYlpwRxkOteCQNa3gLiT9p9hW84QdmySGVfG+PQ6YZkBPF8K
	bYVEYGmKWkhs+Hlu5EHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA3Q-0000000BpCj-281y;
	Wed, 23 Dec 2026 00:18:04 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA3I-0000000Bp4P-1o1I
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 00:17:57 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN0DJ8n2615136
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:17:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rWg2B8fLzHWUdyaSNN6BggzfIGX9qJfpsuNUBaLCfQ4=; b=hw0I8I5gMC9qoVQq
	rGL4Rqkc3KHic5USa3ngMlmmz1FKUKj+YyH89lwT07CY7VJY4dPQAzoXQLCCdIr/
	NPfFhjDwTDG37fOQAh7bvwJ145rufr0rGp4o640EWAVjkwzJRA/LwclQRKeHLdCQ
	Yn4VduYR1jGka+9VuOqLrwR7VwlO/KhbPpqmtyDeji+aQoOHH8bPwM7jjhQm4Hcf
	OG5C7dNK8VU+7/2D5tf6IZ42rfe83M/1cdCs9o9CEDJ8brqsN1e7oT2bOWKopX4G
	5Ye/TBX0WrxrPCVk+k+o6KLt4uC0cpRhfxSNyVOtIjcJ2Cjma766cx+ftkm1/T/x
	8xYiiQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp00fh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:17:55 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-953fd87160fso84306885a.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 16:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985075; x=1798589875; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rWg2B8fLzHWUdyaSNN6BggzfIGX9qJfpsuNUBaLCfQ4=;
        b=G0bPbsLC9ZrlYM1qTk0jU6/aq9AkDb0KrLUq42jcYLx/qD/91Lyydzz5M9dMjzvcNk
         p/LN/OdHkRSeMxtCBgqUvjZU8/rUUVoRehNzPR9dfkgQkfyY2YRy6+dlSIoatteSPKy/
         OSY9bb1vn5VEKHzZE0MKfthttbAwI2z/NtmXfpW+OupcmIjR8gzk00fVibIr0QWSD3Qc
         L8F9zrgKGOYVD3vYL9Wbe3oOvDIl6Btqjo6XE8n5i5yvf9yyJ0r0R90TiV3r0JgrLqwP
         hUVxMYQX7Qgko1ZGrqnboT0R6dEdrjK1ANDemVlSdK04px9zOkz0wB6SmenNV95NbHSp
         fEPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985075; x=1798589875;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rWg2B8fLzHWUdyaSNN6BggzfIGX9qJfpsuNUBaLCfQ4=;
        b=dG7zi/AbG/k78dPKLPxgv6CIQY1yHD2HsGvrX6xKSmz0Ae9rWB6EbxZemZlFCPXtGS
         qb7sLFY2Y6Kc73qyxmpOWvTFeMIEBxRHuC/zUeeT7AtmW3idfZYM/igafSu2eEOQx247
         ezLPz0X9QEWR3b0Afl+302eNfeMF77YCSd4StzGCa7diKHPaEew873AJeuPA7yd6OkI5
         +7Gj4oq64dVWDHwG7ABCbaYidL7WbOq5rrJ+cK+2xBa1S9YzLlSheky3kjKDAs20Zp+A
         lEz4SLoMooNHVM+gQ4GDMRQuZ0szaATmHA2lz/RLD9MDiu1cMmfcdZ1HKnR7rO6Dx2fZ
         ENoQ==
X-Forwarded-Encrypted: i=1; AL+hErHxQJq5FuaxPSWHkuBw0gQZf9CZXN57mXz3IXLjCQ8vo0nLQ03OOc8ex+sJxXCNlhWJ+T9+LAj2hxKFZV4xwfXE@lists.infradead.org
X-Gm-Message-State: AB4q+uGzCUhDK8Af2+V1RF6CzK5HGEHi2A5SpJLD5F9jac4juW1ahXK3
	Ehr0xWB5YnMTiU0W3ch7DHoN9U2DVquSL8U7IizQezSZJR4L6n5ARZU2yxC+hFXHQ1fplwLYd2g
	vmUw7Pff+Q/3BN1gCvPcmV5WKTKcrzyIQZKiwCl9q4Akxtc2Jw2TxM7SPmJhV5KnwzwOif5xQLh
	C72A==
X-Gm-Gg: AZFdTZeGD5Mk6Y/0TzVSMpftc6wxjZlRgRD19xx8hXxpsZ5CbSNYsQMnPUztGXCeSOE
	S96dAKcD4rVJf5MgWEN3knXiPBE+X6BEG6mLAJ4axiBW+rCtwmwkFMDEQJ+FO9/jeavgo1RgfBF
	Cl/YwF5x9ULOmBWycr/LvA5C4bBrmLu9g1s310dL3B+8od4VKMfLFvkVbmx618MfEaaxboOu9q5
	79o/+vEG8Mt9RKJ26GrrDcbvTP4DdZNV04uCt/r4e967nx4Xdikfvn+CNcfHpj274mwTcclKnuR
	fJ2IOqYlR2/1vcxZtjf5qd1Hdsyj8YzcJ9dILQZSpmmJIkb1IYj8iufyy+y07MOmfXiDeBnQrA0
	1lb4j2TtkRsG2yDYn7JgRpWSZ0HjH1IjhbrzUf8kudP/ZaRBOYtCG48v5ughI/6wtyGcZJVsPn1
	yDkGkymfyFtZ8S1yCkNngOOaPdn2eG21DsX9WnJoN/lBKAj8PdiM6ju/LWQ+K4Lm3TeReSjG3E
X-Received: by 2002:a05:620a:1a0e:b0:94c:a0c9:3bbd with SMTP id af79cd13be357-9562c1f0593mr712524385a.56.1797985074756;
        Tue, 22 Dec 2026 16:17:54 -0800 (PST)
X-Received: by 2002:a05:620a:1a0e:b0:94c:a0c9:3bbd with SMTP id af79cd13be357-9562c1f0593mr712519585a.56.1797985074156;
        Tue, 22 Dec 2026 16:17:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:03 +0200
Subject: [PATCH v3 09/19] iommu/qcom: support the short-descriptor
 pagetable format
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-9-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6806;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ClkxKCaaEFbO9C4Qsb2lxhh44wBhjr0zw59G4Dqq/YY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMBCzRz9XvImPT9rW0lJft/feyYF3GQKu+SW
 vwpJ14ltTuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTAQAKCRCLPIo+Aiko
 1QrMB/4n49MLFnitDAG+9LLlzlZXIUtt+l/UpKQJ+Y+LQYaXqVbREnqPKQ3PeWrXzLRkzxXf4QZ
 mhszO5vpFD4Np2PsCMLDdw/hl8/5si/ywM7lKWHr52AlUa1jFwupYzH4awirA8pHtIebRRKjhBl
 UWtCLinj3pdiTflxmBOz0CgiRYQSkBiO5+42myZb5li4G+QJzqWEm4IzGukoiV/HOnpoAOT4zSW
 kLyR5gQNH5q+Nk7So7w9lspeh6CAwqitf7HK12ReMzv2rEfW7jVf+QNpmgRF7IIjpTc0wVQfKn+
 vN/Dzam4EDaK7m5GJvtJK5hyoCZm5IiWawHIrRwtnH8XdkwO
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2b1333 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=aiaqajgxMVtR3Km9lW4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: uXtATIN8StStjgd6kbcvNkHdS3R0OJ_l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX4EOe+4TnpjOZ
 uexDavir2kd+K7weJsS3hZpESFDa8UQVKiy2GoCH+OcAQqFzT+WFkzqbsu3blzkXs3Ul2yJoSWc
 mx/CllbcMSNDp+eSaDI0sl0q0v5yhAs=
X-Proofpoint-ORIG-GUID: uXtATIN8StStjgd6kbcvNkHdS3R0OJ_l
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX9kZOChRkiVhc
 mHkXqeJ+SDIM0N2DAj8FDeHEFqQ3SnfBy+Cyaykbc6/IidJ79/Ih2MLYJFulOFRgjT9yo93ivyU
 9bjnEGnViDXUweY3NruMhD3/xJjPdhblDEw7ZiKOKFtFoiWOoETWWrOfKmLaLdwHLTd8N7ByNAv
 xiZ3HTq0RRG82JMiIItt2/FhUgI/vyxiAxAhBItDmWuj7vaNXoS4lpfMyEvc9uaJ7WXfY8hY2QL
 9VB5mMUOLuzt/ZJCLhM26aAloYUcsFFpVLtSiywsYxmOzBVH19Vr7GfgyY/l+1RKTSmd40khNOV
 R0mTMi6TdDK+IN/3CfIeMvHImlqElOVe5nU34tHrROXTjFunO92B89+0+MgeCecdJHF2p+CLaxh
 HOhe43WGzZn2urPCajhEc9uqH5Vh4X7k4eGfNFjLWuPZYhBMsuq7Z5kNb3S19PiMFuS9a5sn7DF
 jGd4MpjmdWmnGAGshKg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_161756_591962_3B737334 
X-CRM114-Status: GOOD (  24.26  )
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

The MSM8974-generation QSMMU table walker raises an access flag fault
on every access, even though the AF bit is set in the descriptors. The
LPAE tables this driver hardcodes always have the access flag checked
(SCTLR.AFE has no effect with TTBCR.EAE set), so the display and GPU
instances on the APQ8074 dragonboard fault on their first fetch. Only
the short-descriptor format allows the check to be turned off. The
downstream kernel only ever used the short-descriptor format on
MSM8974; its LPAE support was reserved for the newer APQ8084 IP / TZ
revision.

Introduce a per-instance configuration structure, selected through the
of_device_id match data, carrying a pagetable format field. For the
ARM_V7S format, program the ASID through CONTEXTIDR instead of the TTBR0
ASID field, write the TTBRs as the 32-bit registers they are in this
format, reuse the MAIR register offsets for PRRR/NMRR and restrict the
output address size to 32 bits. Program TCR before the TTBRs, as
arm-smmu does, so that TTBCR.EAE already selects the right TTBR format.
No instance sets a configuration yet.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/Kconfig               |  1 +
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 61 +++++++++++++++++++++++++--------
 2 files changed, 47 insertions(+), 15 deletions(-)

diff --git a/drivers/iommu/arm/Kconfig b/drivers/iommu/arm/Kconfig
index 9a7bebe16f39..97d230fcabf8 100644
--- a/drivers/iommu/arm/Kconfig
+++ b/drivers/iommu/arm/Kconfig
@@ -141,6 +141,7 @@ config QCOM_IOMMU
 	select QCOM_SCM
 	select IOMMU_API
 	select IOMMU_IO_PGTABLE_LPAE
+	select IOMMU_IO_PGTABLE_ARMV7S
 	select ARM_DMA_USE_IOMMU
 	help
 	  Support for IOMMU on certain Qualcomm SoCs.
diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 571e92f5de83..0e71b8693919 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -44,10 +44,16 @@ enum qcom_iommu_clk {
 
 struct qcom_iommu_ctx;
 
+/* Per-instance configuration, absent on msm8916-style instances */
+struct qcom_iommu_cfg {
+	enum io_pgtable_fmt		 fmt;
+};
+
 struct qcom_iommu_dev {
 	/* IOMMU core code handle */
 	struct iommu_device	 iommu;
 	struct device		*dev;
+	const struct qcom_iommu_cfg *cfg;
 	struct clk_bulk_data clks[CLK_NUM];
 	void __iomem		*local_base;
 	u32			 sec_id;
@@ -58,6 +64,11 @@ struct qcom_iommu_dev {
 	struct qcom_iommu_ctx	*ctxs[];   /* indexed by asid */
 };
 
+static enum io_pgtable_fmt qcom_iommu_pgtbl_fmt(struct qcom_iommu_dev *qcom_iommu)
+{
+	return qcom_iommu->cfg ? qcom_iommu->cfg->fmt : ARM_32_LPAE_S1;
+}
+
 struct qcom_iommu_ctx {
 	struct device		*dev;
 	void __iomem		*base;
@@ -70,6 +81,7 @@ struct qcom_iommu_ctx {
 	u64			 ttbr0;
 	u32			 tcr[2];
 	u32			 mair[2];
+	u32			 contextidr;
 	u32			 sctlr;
 };
 
@@ -249,13 +261,19 @@ static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 	iommu_writel(ctx, ARM_SMMU_CB_FAR, 0);
 	iommu_writel(ctx, ARM_SMMU_CB_FSR, ARM_SMMU_CB_FSR_FAULT);
 
-	/* TTBRs */
-	iommu_writeq(ctx, ARM_SMMU_CB_TTBR0, ctx->ttbr0);
-	iommu_writeq(ctx, ARM_SMMU_CB_TTBR1, 0);
-
-	/* TCR */
-	iommu_writel(ctx, ARM_SMMU_CB_TCR2, ctx->tcr[1]);
-	iommu_writel(ctx, ARM_SMMU_CB_TCR, ctx->tcr[0]);
+	/* TCR first: TTBCR.EAE selects the format of the TTBRs */
+	if (qcom_iommu_pgtbl_fmt(qcom_iommu) == ARM_V7S) {
+		/* The v7s ASID lives in CONTEXTIDR instead of TTBR0 */
+		iommu_writel(ctx, ARM_SMMU_CB_CONTEXTIDR, ctx->contextidr);
+		iommu_writel(ctx, ARM_SMMU_CB_TCR, ctx->tcr[0]);
+		iommu_writel(ctx, ARM_SMMU_CB_TTBR0, ctx->ttbr0);
+		iommu_writel(ctx, ARM_SMMU_CB_TTBR1, 0);
+	} else {
+		iommu_writel(ctx, ARM_SMMU_CB_TCR2, ctx->tcr[1]);
+		iommu_writel(ctx, ARM_SMMU_CB_TCR, ctx->tcr[0]);
+		iommu_writeq(ctx, ARM_SMMU_CB_TTBR0, ctx->ttbr0);
+		iommu_writeq(ctx, ARM_SMMU_CB_TTBR1, 0);
+	}
 
 	/* MAIRs (stage-1 only) */
 	iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR0, ctx->mair[0]);
@@ -273,6 +291,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
 	struct io_pgtable_ops *pgtbl_ops;
 	struct io_pgtable_cfg pgtbl_cfg;
+	enum io_pgtable_fmt fmt;
 	int i, ret = 0;
 	u32 reg;
 
@@ -280,10 +299,12 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	if (qcom_domain->iommu)
 		goto out_unlock;
 
+	fmt = qcom_iommu_pgtbl_fmt(qcom_iommu);
+
 	pgtbl_cfg = (struct io_pgtable_cfg) {
 		.pgsize_bitmap	= domain->pgsize_bitmap,
 		.ias		= 32,
-		.oas		= 40,
+		.oas		= fmt == ARM_V7S ? 32 : 40,
 		.tlb		= &qcom_flush_ops,
 		.iommu_dev	= qcom_iommu->dev,
 	};
@@ -305,7 +326,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	qcom_domain->iommu = qcom_iommu;
 	qcom_domain->fwspec = fwspec;
 
-	pgtbl_ops = alloc_io_pgtable_ops(ARM_32_LPAE_S1, &pgtbl_cfg, qcom_domain);
+	pgtbl_ops = alloc_io_pgtable_ops(fmt, &pgtbl_cfg, qcom_domain);
 	if (!pgtbl_ops) {
 		dev_err(qcom_iommu->dev, "failed to allocate pagetable ops\n");
 		ret = -ENOMEM;
@@ -324,12 +345,21 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 			continue;
 		}
 
-		ctx->ttbr0 = pgtbl_cfg.arm_lpae_s1_cfg.ttbr |
-			     FIELD_PREP(ARM_SMMU_TTBRn_ASID, ctx->asid);
-		ctx->tcr[0] = arm_smmu_lpae_tcr(&pgtbl_cfg) | ARM_SMMU_TCR_EAE;
-		ctx->tcr[1] = arm_smmu_lpae_tcr2(&pgtbl_cfg);
-		ctx->mair[0] = pgtbl_cfg.arm_lpae_s1_cfg.mair;
-		ctx->mair[1] = pgtbl_cfg.arm_lpae_s1_cfg.mair >> 32;
+		if (fmt == ARM_V7S) {
+			ctx->ttbr0 = pgtbl_cfg.arm_v7s_cfg.ttbr;
+			ctx->tcr[0] = pgtbl_cfg.arm_v7s_cfg.tcr;
+			/* PRRR/NMRR share the MAIR0/MAIR1 offsets */
+			ctx->mair[0] = pgtbl_cfg.arm_v7s_cfg.prrr;
+			ctx->mair[1] = pgtbl_cfg.arm_v7s_cfg.nmrr;
+			ctx->contextidr = ctx->asid;
+		} else {
+			ctx->ttbr0 = pgtbl_cfg.arm_lpae_s1_cfg.ttbr |
+				     FIELD_PREP(ARM_SMMU_TTBRn_ASID, ctx->asid);
+			ctx->tcr[0] = arm_smmu_lpae_tcr(&pgtbl_cfg) | ARM_SMMU_TCR_EAE;
+			ctx->tcr[1] = arm_smmu_lpae_tcr2(&pgtbl_cfg);
+			ctx->mair[0] = pgtbl_cfg.arm_lpae_s1_cfg.mair;
+			ctx->mair[1] = pgtbl_cfg.arm_lpae_s1_cfg.mair >> 32;
+		}
 
 		reg = ARM_SMMU_SCTLR_CFIE | ARM_SMMU_SCTLR_CFRE |
 		      ARM_SMMU_SCTLR_AFE | ARM_SMMU_SCTLR_TRE |
@@ -860,6 +890,7 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 	qcom_iommu->max_asid = max_asid;
 	spin_lock_init(&qcom_iommu->pm_lock);
 	qcom_iommu->dev = dev;
+	qcom_iommu->cfg = of_device_get_match_data(dev);
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (res) {

-- 
2.47.3


