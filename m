Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16079606A692
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 06:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XTDtW4uh;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fhA1SAR7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dpRxnq6V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O23UswUFyFonxWatm6N15tCm5Vjl3euDkQiLDjqyYG0=; b=XTDtW4uhdJzlt2
	/fda63ev/aOBr9V2kuUnLOe8Mk3bSVa0H3fBjdy1D2iEOWB0ieVXpILaxavVoNFkXeaPXRU+x5Y/x
	lzzBiBn220AG7lgUDHs7nghhHT9b4z2pq+7dN6hJnkrzsaQ56akoTIoxL6oJDpVXRwpmLfCayEG/+
	gJOIFcw6x9KAjN4oloxxDaYfA4ljcMyJL6pyKU7Bu9twVLm7+x2zzLKxB0mRrMCHBx3aozJGXaTj+
	1tt0hdBaTosTjGRcmOI3qOfeJk3H83ywjkKNdH4mrWfHghpG2YmTfdKMWNB8bEoCrq3mRjtwH0y/9
	+9kxn8ZKOvx4jeOsfHAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeReb-00000001Mmq-00dr;
	Fri, 18 Dec 2026 06:41:21 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeReN-00000001MjA-2Zhc
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 06:41:08 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3b9VK391936
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 06:41:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O23UswUFyFonxWatm6N15tCm5Vjl3euDkQiLDjqyYG0=; b=fhA1SAR77bM2zjNh
	iYSV5FteLreha5oaCNUvH7uNKmht70qBSAM3I1XoIgECQsCPuJZ/TCZnZTnf9FMD
	MRIds+YLsLptRyCsCcOghptV8NN79NUyj4Db8+V+wEkw06r7MnZ89lFISNsJH+n/
	nXMZ57opnqv2XmzsxNKVcKGYzqkuLBAE5l2HXnuHjxprgcs02I0B0Oqw3vE5F3z+
	zQ23XmrAbP3CdfWNrdD4/86jnny6adHuf4CR6QX3FVMSgAwYzRsJQF4MIKChGGRW
	SFYc0aaFc6e2Q5Tqx6zaX1efvfQ10JWVg6gMqay5FJR1mHM6SN1xTiBD4OwnpNGm
	ZrRVZw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5ht87p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 06:41:07 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so1241239a91.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 22:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797576066; x=1798180866; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O23UswUFyFonxWatm6N15tCm5Vjl3euDkQiLDjqyYG0=;
        b=dpRxnq6VsIxOQO+LF8cuXBykGO9OBN+kmUnqsFillbaVMp3gu6k3njHP/C2hqS1UyL
         nlSKKxSwgoOjNffwF9W0gDrudWmJ+diDus5HLfbPbMqTwEw/uSSbI9QQ8lhxWqsxl5KK
         PuxuADv3wfZg70dbZt6cqiStl5y5sW3GhI8SfQKUBdPbOdm0wsOuVmCLKlZC+gXPV2v6
         61KJPzvhJyMyganwr5nEg35ZWj87wVfIYG4PO9chLxaJEq0AnvMckDtnksPCbFmdgSun
         Eao5ikfuiig7bZjBqBcFgqvKIMFJmQf8mqNsj0FF5+NmTVTEtxmZHUuhJNF3heoraAI4
         ufSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576066; x=1798180866;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O23UswUFyFonxWatm6N15tCm5Vjl3euDkQiLDjqyYG0=;
        b=Spa2WHWQGAN6mips/Nw/wnSkU+/Ob7j/cipnktGl7pRDE6tPX5g+OGiTOBOM6CIvVF
         O/VB9c2JDZCrqhwercxv/HIRJfhrAgxbvexHlgQc5BY0UKp/QrkS0HaPutu6OIa3Hl60
         J8oC0x2ebSzfHCAFcbOGPgA/DfKJyCsXDtFsWfEuxdX9Xj5w1vPVUnYUsECLffSpxf1e
         kyN5zcVTP2a9+b5/g0IOuZPj72LeWGzr14V/SFE7bFwe4hIw0jfMeK4CwgiB3nmX587Y
         rbQiXKSIBJUpNPmzs5BeAwNOA8qC0R7YcZzuAU0IQoI0Bc3Ym8PSBl/RNQpTrljz3Dzx
         8LcA==
X-Forwarded-Encrypted: i=1; AL+hErFHpLUQwqzy6b/HzH3qpZHngbLgKDzXcxFjEosznjNWzMJjrSVmuGF/mkkuj2gZhP7VA/tQfw4uVn2CvRyUu6OY@lists.infradead.org
X-Gm-Message-State: AB4q+uGbdRxL9NQsVBHdstnHwRjzeH8AdTkFEiDmzOSZ5P54+bNs6Zge
	6dNRsk52PF4y6I7ZBYKjt6qRSAELdW6dzEXr38CGnLV0tf/adTd8dfA5QbLFP97frbmC1fNwzOo
	86RqnRSOPCezWLmlgJhEoUiznou4tw3Z13hyYJWUcIEagUEyI8WeHIFjO8QOh9uQ9FXwv4274QA
	wbGQ==
X-Gm-Gg: AZFdTZe6/p6mjs6VusLepSlSxTKW60CQWMfMXblMp2GUqhEmpT+fu68JNFSZ1in3xux
	xjn4Ixdae5irQHg0oiR4JzaiiMlfW8ZnNxu0LmNSTkyoIDWEMOCL8EvTa5G4r5vBOiHNl+BGKA9
	L7H7K3gMBCLM+8CaoyhI5Xe57Cdx8taaT9I3JtYY/RBILsSkX7qbubqmguqzgorzf3snR8W7fn0
	d1b4VKpMpeyjHjiTC8CGL7wAhpvvgz9ONhZ2bgzrDxwB0y0D7zk94GuHJC48g5KUVeNmXSgTuHX
	v8Jh759gvNi2/CHCQmRNusUYG2ZpVQumjihm0hw5H8uJVoNY6ulJ0HIir8GnyVRI1xgf0YJfxQF
	t9jyXZDxNa+L5ySMZOi5a9G9f49/rNPcs22DyDmtsTzrtIB3uNFhVH6WeoakN1L1PkLQlLPGDJU
	eD9BFvVGqptAulGVs=
X-Received: by 2002:a17:90b:39ab:b0:3b9:5a57:2f9b with SMTP id 98e67ed59e1d1-3b9701f7364mr3293215a91.19.1797576066327;
        Thu, 17 Dec 2026 22:41:06 -0800 (PST)
X-Received: by 2002:a17:90b:39ab:b0:3b9:5a57:2f9b with SMTP id 98e67ed59e1d1-3b9701f7364mr3293193a91.19.1797576065815;
        Thu, 17 Dec 2026 22:41:05 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm9779152b3a.34.2026.12.17.22.41.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:41:05 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:10:32 +0530
Subject: [PATCH 2/2] arm64: dts: qcom: monaco-arduino-monza-camera-imx577:
 Add DT overlay
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-monza_sensor-v1-2-b2bc4891c1fc@oss.qualcomm.com>
References: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
In-Reply-To: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797576047; l=3749;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=SLTRyX6XsCazuCD36jNK5HJl0dltfLXwApfJCGb254g=;
 b=J1J3wNnlb/Z5qUdV4zfJCBnvWRhICHCP+US3mhJGPRRFg7QwME5+Gnt+kwBdIK83Tdd9uHssx
 k1ycs047QD1C43e8z8tGR4UQve7KwAxdqEfxSZWWxPopKxl3l6M9Xr+
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24d583 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=nFBmfCUKH4FirDOTGbYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: ECaQO9mLWtJ_I6dBsOk4QhqZAhBDn_0k
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX+p3cx5qO1hp8
 ArZ7ujFlYRNw/l1ijrbd8kwppEyI1feD5jPVhCyrnSRr89+3q7evnFJFOSxBAIfXjf+g0EpLGh8
 OXsvQE0nv5Z51baR2FXwXBGVql9TDfpVpXQq80vD/9WqiosHrykLFrHYeWeL6IzBIO6hqRjv7XI
 M0iHEV8mG6W+AuSIv/O81fRnJwSXs8oJRo28nd0BwaAwrafSbD/hsyfvzYW2JNeqDekek+wpKOX
 tp74zmK6zYD5ffbT90xVU1zWqDYVuqn8GUJvTVR2qqTHOU/UZfOx45wZ+CtL1O4kQXneSoMjaxs
 QBzwXuM6sEgcQe61m3mVQOnL2e2r0La4M2MWrmFS0qi1saUdstYzQc7vPPLIDz2JvwDyFoAGZ4Z
 dstG0fIYpILcy6ZEJFROG1LYGt2E9Cg5D2YV4Sql/TrJrV2nQ1qpqbnAf1uRlqP3nZpz8qn7mfy
 4Uw12buuyPUOMnhEmPQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfXy0GfSaMZzUH1
 Q/tfxMJovJdpjmXDBj/37wnCssDMe+lgvKcC0tUZoNOUe3modyrq/U6H0GiTTPwXFTDb3Hxcsm1
 FS0+MzPVIc/ejDTL/89z+Lu4QrbZl0Y=
X-Proofpoint-GUID: ECaQO9mLWtJ_I6dBsOk4QhqZAhBDn_0k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180026
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_224107_704300_C88F7ECD 
X-CRM114-Status: GOOD (  18.16  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Monaco Arduino Monza board does not include a camera sensor in its
default hardware configuration. Introducing a device tree overlay
to support optional integration of the IMX577 sensor via CSIPHY0.

The IMX577 module provides the sensor clock from its on-board oscillator.

Co-developed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../qcom/monaco-arduino-monza-camera-imx577.dtso   | 72 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +-
 3 files changed, 76 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615ea764d10ce2682d58c810a9cda087..0ddf349fbdaf8f2edef9455d84cdec597084baa9 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -94,6 +94,9 @@ dtb-$(CONFIG_ARCH_QCOM)	+= milos-fairphone-fp6.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= milos-nothing-asteroids.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza.dtb
 
+monaco-arduino-monza-camera-imx577-dtbs	:= monaco-arduino-monza.dtb monaco-arduino-monza-camera-imx577.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza-camera-imx577.dtb
+
 monaco-arduino-monza-el2-dtbs	:= monaco-arduino-monza.dtb monaco-el2.dtbo
 
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza-el2.dtb
diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso
new file mode 100644
index 0000000000000000000000000000000000000000..36f3235649f745dd7e3eb48e5afd1982a4fb7378
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso
@@ -0,0 +1,72 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/clock/qcom,sa8775p-camcc.h>
+#include <dt-bindings/gpio/gpio.h>
+
+&camss {
+	vdda-phy-supply = <&vreg_l4a>;
+	vdda-pll-supply = <&vreg_l5a>;
+
+	status = "okay";
+
+	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		port@0 {
+			reg = <0>;
+
+			csiphy0_ep: endpoint {
+				data-lanes = <0 1 2 3>;
+				remote-endpoint = <&imx577_ep0>;
+			};
+		};
+	};
+};
+
+&cci0 {
+	status = "okay";
+};
+
+&cci0_i2c0 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	camera@1a {
+		compatible = "sony,imx577";
+		reg = <0x1a>;
+
+		reset-gpios = <&tlmm 64 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam0_reset_default>;
+		pinctrl-names = "default";
+
+		clocks = <&cam_clk>;
+
+		/*
+		 * The IMX577 module derives its supply rails from the connector's
+		 * 3.3 V input using on-board regulators, so the sensor supplies
+		 * are not controlled by the SoC.
+		 */
+		port {
+			imx577_ep0: endpoint {
+				link-frequencies = /bits/ 64 <600000000>;
+				data-lanes = <1 2 3 4>;
+				remote-endpoint = <&csiphy0_ep>;
+			};
+		};
+	};
+};
+
+&clocks {
+	cam_clk: cam-clk {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <24000000>;
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c72e46af1e0ba4a249a77e6490311..95f467a333b793c2903bd641cfd57efb5e24bb0f 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -29,7 +29,7 @@ / {
 	#address-cells = <2>;
 	#size-cells = <2>;
 
-	clocks {
+	clocks: clocks {
 		xo_board_clk: xo-board-clk {
 			compatible = "fixed-clock";
 			#clock-cells = <0>;

-- 
2.34.1


