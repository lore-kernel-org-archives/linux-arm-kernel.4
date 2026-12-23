Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0131606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dKQztoAB;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LcSLDHhn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OUrcJAXl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=h7iS9JBj703d1Xk1PW9qhCMZjQ9fm6lqOTLVCbLXmOc=; b=dKQztoABzrWLh5
	PtZES3UqOC73/+Zdbx5sFx5ahCMhOZOrOFICx3lSVylXodZxytdkAVoGRcHIZIvDYK7WQfh+F14da
	p4UE6D007w2gUvwqelWXDS44qK3liLZQj63vBWWdsIWigX8m0Q/FOqUualq3eiMeBkhXZW2rf4Wzp
	ym2wLEqkZzNzryvT33P3egrEX7lTbpYYJ0LW5lVmQIb4TnzBGt4vcxvuvGmDud6JKWJxDs7/GKHL2
	DiDb7l8XjXdevsOovCoDM3I8Gqn2kUUC72ymGpMLz7T0m5FTC/40+zyEDQarZFHpjW4yqt3S5voQP
	x4EcIhcfpUw6dB7rAA6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA4H-0000000BpwW-0oRy;
	Wed, 23 Dec 2026 00:18:57 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA3r-0000000Bpdk-1dKr
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 00:18:38 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN0DFLv2614884
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:18:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	h7iS9JBj703d1Xk1PW9qhCMZjQ9fm6lqOTLVCbLXmOc=; b=LcSLDHhnaMBgfEa8
	SZbxySl7DnAJICRZi4Ro1BL/gOV4RNsr0f2s73xQJUfFpZi1M8VQe5XjNu+FbLBK
	516UbtPVKU9dsUQMM5MTvLnKtGILowKUoIpk4xeUDVmrIRMUzMxOOGvhb40O8t+/
	ufPD1Y6nHK8Ajq8DPuKY8eY15rp8UXB7jS1H8pe8y7awkq3Lmn7HBy0CuEqL/TVs
	jpCfVZmFuOczLH7vraMgiLji4smwYsYypXJe3PiSNZsyXYk9/mgzIYWREeUvrdnD
	TO91hs4N3kHKQDkI/RkjaMwsJBYPOooJJ4iX8ePchAzIZ+8qS/5db0V4ogAWpWyu
	6cXTzQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp00kf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:18:30 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9531089004bso239553985a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 16:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985110; x=1798589910; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h7iS9JBj703d1Xk1PW9qhCMZjQ9fm6lqOTLVCbLXmOc=;
        b=OUrcJAXlbI2wVYNa/ycJaNVsrnvdINSDTC62zEr5UApVSasiVDK1vkfFCH50GtrIpw
         9dyAJs4jJwAy4aqQU6ufj41oSPiTx02FvUJUh+WLPlqtygw2+uITMARgy7MLwrlHI/bA
         PXXzTiRazAzCipDBVwsz+2FIiMzVLWniQC+obqAp/kyPwrApjZeowd7qxkfyx6VSIDnm
         R05X0iphoxJQpoGyHrMucxXwLDPPErKE1KEdR/OCfpA+O+hzrbkEtXBenSzoyA0y7fIs
         RmpOauzizxm/l84cNLZwA3jRW4EIEfLVyxr10Nrx102Ty7dU2NSlUwLRYITpY/JTWUiA
         VleA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985110; x=1798589910;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h7iS9JBj703d1Xk1PW9qhCMZjQ9fm6lqOTLVCbLXmOc=;
        b=gd4syLNFVYJvh2lqD0A9akdA59xDd6DVYe5mU0zOTAvBgYJw1YgE2OWrrElshlB3Eg
         wMOsNtFBzybDOgaHDduscQrfCbI+VCsBV0J30ijjCkDv6oGDOZjeUiBbnPIaXxSpKFWm
         bXgszHbm27Vyz6O14gDoN34LjoqIwcDPSeOWnQTG7RV+Ow0m9mzElpJIfcjEaIkbUXMw
         Hn2I811mcFvroU+ussI6c5OTlGVylESm69ka6Jz7zfwd/5cQwfLjuh2SbMLqqeOtGw/G
         m2cL1kKj63ondMYN6Kp2lPlVbScuEs2KgNVCioDXShKEos+oTvacspCvW9UKyJv6UJY6
         kwdA==
X-Forwarded-Encrypted: i=1; AL+hErHiIIBM9qHOTddRpIgEUkLriFqrdhsjkdgMl6DCM+FVBu+LmHcht+oOUgCnYiMyPZv9G3eShzf485hJCPBkyoZE@lists.infradead.org
X-Gm-Message-State: AB4q+uEoNG85Ins0j7x5xVixZIDWvVVK1UfDu7//Lw1Yca88OKXzsDf+
	oQnBr7+02vuFy1IOwFChu2r8qq1IrSuOvfXzQIUEaDaQD7xytSjhKvTGnBRLnth0FFZdxXNJhY0
	jH3SJwZaUCMp5QnllqRj6qTGx6kjjBKVHWATaC9djK3Bc5jYVftpYrDu46GQ+iqDgxflcHtKMUG
	RrfA==
X-Gm-Gg: AZFdTZfNlwWv95XruOGuaBIdBm2w6oHMu7IzXegnEhXvpx0Zw1u4vqwEJCrqY6kWTT1
	eCzWhrt1Y7s8caoy5Yn+IsemezIc5y7kbhhZRQpNSIbla2YHzjaSSmIIK4VLTPvi8GBTJvAfSYl
	4RN/Iq9QXFvOm1L36wVhW9mvM8thhFRp8zBLYdySiVgMRvQSA9nEE/8j3XEwz6Q1JujAeMb3bBF
	NJg+W9tCjsF7HKw+VnItGS3MZ0W8+/CX5+K/4gdAGc01zxHJuE8r9KZgHoQ7YLw+EBX9cCoa1yV
	blklzYpkYKAFjWVHxwHo4kagKzVL9gAEvsG3kMdvoRTv0JLoVrP3mt09QLIP6f+4GgL+y3CcxQE
	xLIrmgqkE2dc1IcAJBlvYfDQC8g1ac0XyzER9u+7JYtDERSyJS1eC3tXGazehahtwXaFp6yAWbd
	IW4fBJVSFL7WnX5SY1Xm4Vpp5I6pJOnIrRrMsdc2l8hNrWSYLDfaF1D4veZKnyAQ8pgXY3BOR3
X-Received: by 2002:a05:620a:28d4:b0:953:7f8f:94c6 with SMTP id af79cd13be357-955a15b8af8mr901276985a.13.1797985109535;
        Tue, 22 Dec 2026 16:18:29 -0800 (PST)
X-Received: by 2002:a05:620a:28d4:b0:953:7f8f:94c6 with SMTP id af79cd13be357-955a15b8af8mr901273185a.13.1797985109023;
        Tue, 22 Dec 2026 16:18:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:13 +0200
Subject: [PATCH v3 19/19] ARM: dts: qcom: msm8974: add the IOMMUs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-19-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3922;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=RS26wH/cTtet5PWraTdbTnOFnS0yNR6n13kYbT+TtiQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMHRPNtkYs+BhiPMXZG6ZniijMZp/WGN2u/O
 ivitroZG+CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTBwAKCRCLPIo+Aiko
 1b4HB/97BRfWEf85pJTU4FPGEqmn8KjV8WsUGP2Zqg+n7oVApMTc0K6FsI2XRZ50bSOGfd7X7AQ
 3A68YELNQOKpha9yPg2dugIBboZj+lARYApXcipEbq/tZfGYsqZRl9/2C32F7b5UWR7Ik/HdVsI
 Hf5BUK47v9qXjokbxxM+t+NzgggoN98M6tk27DNeQZbV4mNvFCXcwzgxAVdgCymVzmemYdHHfcd
 XICf1zFkcpS6ixXhmyj5i5KuHoW4rLOCj+Y5qIOmQaeslUV5TgFPwmC746QrQgLw61fsvXWipqm
 v6A0vxuupipAcsc5OW6ghr5rYjDxp9wRRvH9m/LIwtuhai+Y
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2b1356 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=5oyyMpkzxQLgYe2Amf8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: _n8z0-3ylN8bvyLWHgw2FRyYrIHoKqfR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX0c2Y2KWd9RMK
 6GwnaYxiDPm0Sd4495sh7xLFfoeYrnDoMlZBNh1EDabRQsVpY3X7IeseDOg0dI83rUJ0P3ZLA1W
 vIZD5WxXTdrsMbYRUitM7enJjVdXH0Y=
X-Proofpoint-ORIG-GUID: _n8z0-3ylN8bvyLWHgw2FRyYrIHoKqfR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX/Ww+DfBGCZia
 JuVU5ScySc+uwv0A03NMHL7VZhQMc5KfkW2F12GdwG/fH5SABvsbsAeWzYwz71qWtAasbmSMC2C
 iViqduXpD04k1CvqN101LcDBQ3wdhbxk6zCO8++uRLiPyGsd2uL+uvEAhmiIro4J23300Ahm+0e
 6OdcfvaVBl6nwWuWZyZpE+xK/G5ps1eeqQcmvDrxSnBAGz5NMiazk4nmBawgb4hs2TNnqQxyfao
 0CF5b5H6+HxPZGfeLIEPcCEnafmq3CCkp+uaFiwANTtPV3Kb6Cdsn852UwPcpjlVeNnlAHGJc2H
 p3tMtWyfeTly4F9br3ea2uuAA79PoUT21a8T0BeKwWyfuz4/JbUuLk5ooYKh97VRuV5aC9g3NS0
 evrU7L0n/3DrKAWgxfb9aVdHlyiLAaJv2mKZcbHzrzUwaja3ooPofMa3s2d/SMLAK5FW+doQaLA
 CwGUodP6bHZbOQcRATQ==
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
X-CRM114-CacheID: sfid-20261222_161831_576168_DA84B1BF 
X-CRM114-Status: GOOD (  15.49  )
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

Since the switch to DRM_GPUVM the drm/msm driver can't work without the
IOMMU, breaking display and GPU support on MSM8974 (and MSM8226).

Describe the IOMMU instances and point the GPU and the MDP at theirs.
The display and Venus IOMMUs are TZ-secured and follow the MSM8916
qcom_iommu convention: ranges points at the context bank array
(base + 0x8000) so that context node offsets equal the context bank
indices. The GPU SMMU is OS-managed and is described as an arm-smmu
instance.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 74 +++++++++++++++++++++++++++++++-
 1 file changed, 73 insertions(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index e405cf754c57..6b50782b22d6 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -1969,6 +1969,8 @@ mdp: display-controller@fd900000 {
 				interconnects = <&mmssnoc MNOC_MAS_MDP_PORT0 &bimc BIMC_SLV_EBI_CH0>;
 				interconnect-names = "mdp0-mem";
 
+				iommus = <&mdp_iommu 0>;
+
 				ports {
 					#address-cells = <1>;
 					#size-cells = <0>;
@@ -2136,6 +2138,28 @@ mdss_dsi1_phy: phy@fd923000 {
 			};
 		};
 
+		mdp_iommu: iommu@fd928000 {
+			compatible = "qcom,msm8974-mdp-iommu";
+			reg = <0xfd928000 0x2600>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+			#iommu-cells = <1>;
+			ranges = <0 0xfd930000 0x1000>;
+
+			clocks = <&mmcc MDSS_AHB_CLK>,
+				 <&mmcc MDSS_AXI_CLK>;
+			clock-names = "iface", "bus";
+			power-domains = <&mmcc MDSS_GDSC>;
+			qcom,iommu-secure-id = <1>;
+
+			/* MDP_0 */
+			iommu-ctx@0 {
+				compatible = "qcom,msm-iommu-v1-ns";
+				reg = <0x0 0x1000>;
+				interrupts = <GIC_SPI 47 IRQ_TYPE_LEVEL_HIGH>;
+			};
+		};
+
 		cci: cci@fda0c000 {
 			compatible = "qcom,msm8974-cci";
 			#address-cells = <1>;
@@ -2191,7 +2215,7 @@ gpu: gpu@fdb00000 {
 					<&ocmemnoc OCMEM_VNOC_MAS_GFX3D &ocmemnoc OCMEM_SLV_OCMEM>;
 			interconnect-names = "gfx-mem", "ocmem";
 
-			// iommus = <&gpu_iommu 0>;
+			iommus = <&gpu_iommu 0>;
 
 			status = "disabled";
 
@@ -2212,6 +2236,54 @@ opp-27000000 {
 			};
 		};
 
+		gpu_iommu: iommu@fdb10000 {
+			compatible = "qcom,msm8974-gpu-smmu", "arm,smmu-v1";
+			reg = <0xfdb10000 0x10000>;
+			#iommu-cells = <1>;
+			#global-interrupts = <2>;
+			/* context faults are signalled on context interrupt 1 only */
+			interrupts = <GIC_SPI 229 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>;
+
+			clocks = <&mmcc OXILICX_AHB_CLK>,
+				 <&mmcc OXILICX_AXI_CLK>,
+				 <&mmcc OXILI_GFX3D_CLK>;
+			clock-names = "iface", "bus", "tbu";
+			power-domains = <&mmcc OXILICX_GDSC>;
+		};
+
+		venus_iommu: iommu@fdc84000 {
+			compatible = "qcom,msm8974-venus-iommu";
+			reg = <0xfdc84000 0x2600>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+			#iommu-cells = <1>;
+			ranges = <0 0xfdc8c000 0x3000>;
+
+			clocks = <&mmcc VENUS0_AHB_CLK>,
+				 <&mmcc VENUS0_AXI_CLK>,
+				 <&mmcc VENUS0_VCODEC0_CLK>;
+			clock-names = "iface", "bus", "tbu";
+			power-domains = <&mmcc VENUS0_GDSC>;
+			qcom,iommu-secure-id = <0>;
+
+			/* VENUS_NS */
+			iommu-ctx@0 {
+				compatible = "qcom,msm-iommu-v1-ns";
+				reg = <0x0 0x1000>;
+				interrupts = <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;
+			};
+
+			/* VENUS_FW */
+			iommu-ctx@2000 {
+				compatible = "qcom,msm-iommu-v1-sec";
+				reg = <0x2000 0x1000>;
+				interrupts = <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;
+			};
+		};
+
 		sram@fdd00000 {
 			compatible = "qcom,msm8974-ocmem";
 			reg = <0xfdd00000 0x2000>,

-- 
2.47.3


