Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3D7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sh0H5U8D;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SXJUD+zC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMC+lhJh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iCrMMBxBcL1P1pQSG6SJaZo8D6q+rZqqMeOQPBA1ok4=; b=sh0H5U8DTqI4Hp
	vhf9ahr6FbbI7uqx7kqmR4QF//vfM/X9nGj06C0zJfiFOGlnZ5Mi53dzRzXIYIWf3cci9qQFnxTrs
	V0wGzc6V5FLDs9X7mDeGy0rYmp7ioBvlvXLkYesBtUZPS+ohmZBaXtfZ0oXWp6SD4GdSahPGg9x8/
	WMuWsVF918kIF6+gLKSir/sv5IhoWga4q9U4AdyhwSvJ5i1ASF2CyW6sBmQEgP7d65vP3sRrtTWLn
	jEM9fUCPLWLBghRnS+Op0eLgnNe0oROZ17glmrloBlZXaQE5wUBHvy3k85A4mF0ObCbFwG8eXrf4n
	z994o8uwPvugYSMtdbFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA47-0000000BppK-3Egn;
	Wed, 23 Dec 2026 00:18:47 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA3U-0000000BpID-1k7K
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 00:18:19 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaBbk3566750
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:18:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iCrMMBxBcL1P1pQSG6SJaZo8D6q+rZqqMeOQPBA1ok4=; b=SXJUD+zCpUcQaW8o
	7iAOC4AK4S6dNCmZJZ62gpSFEQeQIYadJDxxjtEaXyieyO1LvPEMku9bnxEirdp0
	EXun5OL4BVxOYop6qLy96OZlRDoQb4dJIn3VSjzgqhkvLFFaQXTCbp/mAv6Z1fR8
	eT+9ByxbIGMXqNCHyH6P7OQH7QxrY5L1p14CCnKkUaPPlH4yYNn3m/MldneP8WMw
	tS9n0rIU3Nu0a/4Kh+q4nBxNJtsAaZhg8L+UbavjQ0/n5znakPXBWyq5bKezdLrG
	l5ImkFhJo70yepNP47RSP8QUsN5GQ8JMDTGlXqjQbpTRA6BS3k5gXLi56dGEr+vH
	FriGHA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj1s12-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:18:07 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9264e2269easo9771066d6.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 16:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985087; x=1798589887; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iCrMMBxBcL1P1pQSG6SJaZo8D6q+rZqqMeOQPBA1ok4=;
        b=aMC+lhJhTDb9g/lMGIXLTdjn2cvh7fOmKn1B+Q+bafxEQpB/HTggwC1vCsC1Xzzg8T
         OWgr7SryJEfAuu0P49o3XO7JjJ5gewPM0vGTtJAWAERWW2TpCBy84osFwY5N64zc7t/y
         03n3SUGD2TibrJIpjatvvy39Tqt428fVSjIDK4xIN50rUtoFUYshAgaL67pCVKulD7de
         kJO6HeLzo20czlWvOC4ilXdk1J6RrOROmf7IeDul9X3DxvBAD4QpvGS7RUU2Lwka1NaX
         CV/BIhPdO1bJ0RHcOsY7FjtttEi/9Y91XaaYvcWnEJAzPZhywV5EdirTuQi2ACr2qOph
         e1xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985087; x=1798589887;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iCrMMBxBcL1P1pQSG6SJaZo8D6q+rZqqMeOQPBA1ok4=;
        b=AfHmhVzNvVSMmFW8cIlmfzcNCgvUboXWe9xKZlOEijgxIC0CMA9sulJ8pVg3DhipPW
         d4ABVUbPJ9x22qZ8xq9lYKF4H4eew/4D6xDkFwfqCOdlOxqSEyereRBr6+bs7r0WinVt
         TfkGP9A/XMmBpBEt+zRg1GQYh4eYxwRRNS7SJisyw+giZwzwlYk7kT3UXNAOGFZhe71V
         7Zr3rSuu/mZrTafsaK8BeFYDs8vZcJ9Iln3aCYBpx6L4ODOO5REnqWdFSzwFhbI8nLnR
         pHEJ/1YX9qe0yL4roDb2XZ9v4jjBrC3WX+ZB8tbyn18h/V23EzSZ/FlZEMBVMhnq5usS
         FHoA==
X-Forwarded-Encrypted: i=1; AL+hErGqVBOEWv31JMZkQL99XpN8OaEyaQWYMCamiauzFhAXQ9axF8xv0jpSPCnYFvZAe9dK/oLz4+qZ9Grt29SLtPYZ@lists.infradead.org
X-Gm-Message-State: AB4q+uF82Ulmy07kz62QQ9i9faBzmmSfmP9v7iGtSJhJeML07YlR+DZA
	x1LqMTyMuD4X84q14P+44GnB37ze/zHFOUFAdmmcIJxr3lXovFU8bLaWj4TTp46WZm5hsoqcrH9
	G92PD4eXnVoYom2YU4ZLY8GmwhDof/eMtNiWsZNu4Vtp8s3VIpna7KKs01C0KW/MgW8mQC8gDog
	0l7Q==
X-Gm-Gg: AZFdTZc+XCfXFLrBbog4SQHbcuVvfCY4bQOcZGzEouW9bvLJa60BbUlgCNgxb07mTTT
	VL9+RgJsCJo7SYX+wiHWHpBfFoLvbiDr6ik3MRyzjBVyCRu9VXBdc9ISkMJHnGUuuyomCIbEBzT
	j8LZEFHOM0HqTaEIz7ozd8XiPQNA5RQulO1/H8TriCIU2Eh2+ZWzFczrBYJll70RqPzDtmA1E1d
	rzdqUzfPcD1aKscABg0Db6QJVjz5MMX3fPIe5kAuvLP4o3Kr2CUPAHGhxYgJkJyOPeOTjY5e4IS
	9wWRO8BlglrkCx+XpsSk+abBFzWSr3CVoXzfcLla1D1evVa9dJMxjcPYM8HMZooinozPTsmJ9Jn
	HCkRPh6ep+7tMBi4UiasL24M1pRxUsbRrkz/wKsOkJ47C5XVPnD9l0fyF+m6WoTEBmslGv6yCKb
	c5yG3EADDA022J3gNZupU88wposxENwCbYrvJPJqq8kNpi/Q5obzJ4d7EOg/Da8EFzmwCcMA0u
X-Received: by 2002:a05:620a:454f:b0:953:2649:e4b2 with SMTP id af79cd13be357-9562c6c762dmr681496085a.32.1797985086476;
        Tue, 22 Dec 2026 16:18:06 -0800 (PST)
X-Received: by 2002:a05:620a:454f:b0:953:2649:e4b2 with SMTP id af79cd13be357-9562c6c762dmr681491085a.32.1797985085982;
        Tue, 22 Dec 2026 16:18:05 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:07 +0200
Subject: [PATCH v3 13/19] iommu/qcom: halt the micro-MMU while programming
 context banks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-13-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4591;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Km6Nar7eM+GrB84KSGFD6AIgVfpiYz0I+adKcwhtl2A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMD6701BTqePlWYKxGkp7IkoqXI5Z54QdHCg
 EKccyBBRHGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTAwAKCRCLPIo+Aiko
 1b2vB/4xIk8jS06VUvRi3KTHQ6WFClWIZ+YQ1pWyaJP/11nIDtkLvzpPY/GvtlZOZohu7Jt6G9O
 08o0uMtf/eDoQqrVACQPy4E9s4kcylBFs0ExJd7hz4uuGCeMJwGekXZSLGyMPS4OjmIJ/YHZTFi
 BgnszByCZRqvg127LIuZIBwmtHwW0mY4UOHlB8uNzU/QlMHVISUtjiEO1qzZvMmWoSV+gYq36O0
 UqpjnkMj177X7sUUi2rUsN7LYHjsBfqkvltA0R8+p7Se21hTS6jqEUNergZjukyVjlyCGJ7P/Z4
 WGvQm8+OiIif/+SjQmR25kijrR1qlkp/lmKzfhoWpiFO8naT
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b133f cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=3K1L26fHcIV91VHLagoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: ZY93LJAY-0HaN-DfCLRLUBgH5EF1cDUZ
X-Proofpoint-ORIG-GUID: ZY93LJAY-0HaN-DfCLRLUBgH5EF1cDUZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXxGO9DZqjWfmu
 ZuyKooA8gAUI8NWymBMI1Ohn4SLJFdRA7xicXIaAhwFY87AB+K6cXhcpfSvlyhg8VBLxxFxql3u
 xnfvrdw6K3KQs6KN3He44xRMjTOXrjU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX+hRn6wMUhCgi
 L5X+gWEOzBr/tFhbkFCqDNdxVEciQRbnIOWP29qsxK3bZmsevNRxdlMjAG2vnkRwIm9OLXlF816
 Siuw723sNjVw+HxChn4O5Cwn2Nr73vmyGd4iMWAgkWdNfyzXX0YhCwueCqwJTnDUcA2x/+BuOXl
 Zdx+blzBVA75XwlV6Ewv2nv0DLEp42M4x9toFbJv62tkW1JRtTkoanEVqdsXRBVW2aQlDV9xNNk
 PcmOBikHcKnvobxDfQDe8cPtIgRdCdrOFzj7WZrSq44uMGkXt6oQXZga+QhHXJxJFIOxTh4Wuem
 MDEjGUuopfCmbqEo+PdXyqdXpc/ROt2n94F/w44Xso/llrVeuOElxGP/HONyXlTiXWLV0rx0NSQ
 ycfyZx/EtYIqhjFRRw2D2Hllu8opjbP5gj0r4x9azzKztQYUDQ3nGcwCXoSEmglxFsvtDNevjby
 r5ej8PBT86X1VmoB3hg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_161808_614897_2CD77199 
X-CRM114-Status: GOOD (  20.21  )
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

The context bank registers are reprogrammed underneath a live translation
front-end. This happens at attach time, again on every runtime resume
for instances that have to replay their context bank state after power
collapse, and SCTLR is cleared again at detach time. Rewriting SCTLR,
TTBR0, TCR and the MAIRs while the micro-MMU keeps accepting client
transactions races the in-flight traffic against the new configuration.

The hardware provides a handshake for exactly this: setting HALT_REQ in
MICRO_MMU_CTRL, at the start of the implementation-defined register
space, stops new transactions from being accepted and reports IDLE once
the outstanding ones have retired. Downstream drives it through a
qcom,iommu-enable-halt property.

Add the handshake, under a per-instance flag as the handshake is not
wanted on every instance, and bound the wait rather than spinning
forever, so that an unresponsive front-end degrades to a diagnostic
instead of a hang. MICRO_MMU_CTRL is shared by all context banks of the
instance; the context bank programming is already serialised, so take
the handshake under the same lock.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 52 +++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 2bcb5fb8839e..af4159ff0d99 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -35,6 +35,14 @@
 
 #define SMMU_INTR_SEL_NS     0x2000
 
+/* The implementation-defined space sits two 4K pages above GR0 */
+#define QCOM_IOMMU_IMPL_DEF		0x2000
+
+/* Micro-MMU control, at the start of the implementation-defined space */
+#define QCOM_IOMMU_MICRO_MMU_CTRL	(QCOM_IOMMU_IMPL_DEF + 0x000)
+#define MICRO_MMU_CTRL_HALT_REQ		BIT(2)
+#define MICRO_MMU_CTRL_IDLE		BIT(3)
+
 enum qcom_iommu_clk {
 	CLK_IFACE,
 	CLK_BUS,
@@ -51,6 +59,8 @@ struct qcom_iommu_cfg {
 	bool				 no_afe;
 	/* context banks lose their state over GDSC power collapse */
 	bool				 ctx_restore;
+	/* the micro-MMU must be halted while its registers are programmed */
+	bool				 halt;
 };
 
 struct qcom_iommu_dev {
@@ -261,11 +271,49 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return ret;
 }
 
+/*
+ * Halting the micro-MMU quiesces the translation front-end: it stops new
+ * client transactions being accepted and waits for the outstanding ones to
+ * retire, so that the context bank registers can be reprogrammed without
+ * in-flight traffic racing the change.
+ */
+static void qcom_iommu_halt(struct qcom_iommu_dev *qcom_iommu)
+{
+	void __iomem *reg;
+	u32 val;
+
+	if (!qcom_iommu->cfg || !qcom_iommu->cfg->halt)
+		return;
+
+	lockdep_assert_held(&qcom_iommu->cb_lock);
+
+	reg = qcom_iommu->global_base + QCOM_IOMMU_MICRO_MMU_CTRL;
+
+	writel_relaxed(readl_relaxed(reg) | MICRO_MMU_CTRL_HALT_REQ, reg);
+
+	if (readl_poll_timeout(reg, val, val & MICRO_MMU_CTRL_IDLE, 10, 100000))
+		dev_err(qcom_iommu->dev, "timeout waiting for micro-MMU halt\n");
+}
+
+static void qcom_iommu_unhalt(struct qcom_iommu_dev *qcom_iommu)
+{
+	void __iomem *reg;
+
+	if (!qcom_iommu->cfg || !qcom_iommu->cfg->halt)
+		return;
+
+	reg = qcom_iommu->global_base + QCOM_IOMMU_MICRO_MMU_CTRL;
+
+	writel_relaxed(readl_relaxed(reg) & ~MICRO_MMU_CTRL_HALT_REQ, reg);
+}
+
 static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 				   struct qcom_iommu_ctx *ctx)
 {
 	lockdep_assert_held(&qcom_iommu->cb_lock);
 
+	qcom_iommu_halt(qcom_iommu);
+
 	/* Disable context bank before programming */
 	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
 
@@ -304,6 +352,8 @@ static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, ctx->sctlr);
 	/* Translation has to be enabled before the master resumes */
 	mb();
+
+	qcom_iommu_unhalt(qcom_iommu);
 }
 
 static int qcom_iommu_init_domain(struct iommu_domain *domain,
@@ -510,7 +560,9 @@ static int qcom_iommu_identity_attach(struct iommu_domain *identity_domain,
 
 		/* Disable the context bank: */
 		mutex_lock(&qcom_iommu->cb_lock);
+		qcom_iommu_halt(qcom_iommu);
 		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+		qcom_iommu_unhalt(qcom_iommu);
 		WRITE_ONCE(ctx->domain, NULL);
 		mutex_unlock(&qcom_iommu->cb_lock);
 

-- 
2.47.3


