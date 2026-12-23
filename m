Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4B0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 11:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qai27HgQ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Obg2KT6N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GZjr/GOi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KVDVerEsRMCShyb9iRjH6GbDDatMHcjDJV0ECJdglUA=; b=Qai27HgQ+aVxW3
	vcrqnL7JfY+zegp85lqgEEwKObo2KMvb1ljAkarflneoc970wY1YWq9KGDfB1QXqmHzZY6dXWW/9K
	Qlod9Hu41yKrxtQkespzYnYxdL9AKZjU2AeJXpzVNYz460jlvoVL50crgmaKH6UNX+FKdQvO4R2QQ
	+3H1idkBEYPRAX/pyWlBRhSwi9vsEnmdyIjg+rKg5k0yLaHNNweSJMr+miUiuFVPNicy3BxaYZcoA
	8UTBvbc2EOclMFX0DKUaDW4GLyCUs6u/68Xc5C2j0Sp0k6c7/b7dKfS/7XpLo8BFXgHJt1yPkZoYv
	yVA/SmkyVaIoHabYxDRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgK5R-0000000D1r5-1rh2;
	Wed, 23 Dec 2026 11:00:49 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgK5J-0000000D1nd-1dwS
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 11:00:42 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pEEd2160392
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 11:00:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KVDVerEsRMCShyb9iRjH6GbDDatMHcjDJV0ECJdglUA=; b=Obg2KT6Nn1Yma4go
	raBMOdag8Kxb5EF50LJwd2Im6g/ii5CaDIRL50eNbiRL/Z8TUckBWMoFiOPyw1hb
	IbET8U49Mv/IKYAoUT8d+MkY8RW90D1fBuzfjpZHtRid70tzictuXR5T7XMHNrpV
	z/HOs5gXDGINpir+gakRB4XETDmUXYYQ3Zs5L5hyNerGBxHHCbp2VB2tWHD7t0Km
	lwShbNUo8ClVCS5s3IIUPCp/z5D6SZRrisVbNaP780U4ricIsbmUjTqFwdkXiI+V
	EXhkQ/erkrU5tJh1nqQTh1043lYN2dkRS6dh/2NIdFh4hD0+IsmGwTkraeXsMy6o
	QlsSig==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9st8qyk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 11:00:40 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so1506836a91.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 03:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798023639; x=1798628439; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KVDVerEsRMCShyb9iRjH6GbDDatMHcjDJV0ECJdglUA=;
        b=GZjr/GOiar1PFx8qtEIYE2jcDfbKZchWGX0/LBGPsht8w5JMpyEd4ga15kL9HqyVg2
         5m9n0D5RsZrMz+YmoiKkN7n3c5EwkYCKmywgrFJEjy51SL2EH+cIzZ5BtziemrZXL31J
         wRp+fPl8lX8+B9zOkqCGWF+pPqdeva8iU75K5rYRpjkJQZhGPyrw0boqoTEu062WHNcN
         gjLj7MhhfQG6QUksXAxwiDinKGnP0SvsLugVAqTG+3LuPAGqZHbsuSU+jTF06sTHfdid
         65XENehqJRGCLukkMuFPBbZFmmFQ7qzbYgUrPOiOXDu+g2vsaMlnXebGOoBzwQw0b65g
         kk6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023639; x=1798628439;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KVDVerEsRMCShyb9iRjH6GbDDatMHcjDJV0ECJdglUA=;
        b=g7v9HbTQ81vqIuSY32P7mjrnkr80+bWOE/Fk0OLQgOVTeYVs/Lrb9RcGji75w/giLW
         806zbdfWnsC54fj0BVDgds7Tw2B9T2Sk2h0zxiqyXNU2oVCFZ9g2IjysDCDXwb2rmeES
         ZcP7zoWA/nh4PXSqwNM0qk0DvLQVOcAh+6GIolcajhopy96+x6j2l45Exyq1bZOcaW4V
         iW2run2kONXatx+XJULQA1ZsoX+dV85ySjfkNPAWpGvCHsctI1EgggYEbDMpfru72qkt
         G8hSMKHrQlEh+So/lgPRAF8dLPUbKodj7yakVI5KZoBT2MsccBShvcOagSm/daSErP1m
         El6A==
X-Forwarded-Encrypted: i=1; AL+hErFo38vBdMM7doh5jAlqk3jfQzvEFlFV+Yj6M/f9efW5+PmDGbr0UxtEOaPfLTA5jsbwvCmj+NU2FuIlqfi6Dfsz@lists.infradead.org
X-Gm-Message-State: AB4q+uFUQSQcEvp1aOqiltUNo2ZaCSCDZyzlrTsI3TmbuABZ8x4JGHWb
	5EJhG9kk7I9VsImC0XwENaznkKoIal+UO+n3/8XNA4jv5VqPEJVaLhjbyDW1CoPYylxZ1+N6JX2
	KjJR6JTXcPIkdFz2k2C75DVo74Cc+QQkBiFMpnTf3cAnX4Ndv1UL0T9vsynjq+eXNLBgZdTh/24
	9gkA==
X-Gm-Gg: AZFdTZfweC1i2zjzhiwHiSE4scQVj9h++AGSOu+herdbo91Bx8uN4u+MNXYc1Ix31XI
	bWcEUWoBzuoBQu7ICsQDOpyn/E3Yw3+l2ycxN/evTR7Jaedv/b+JHQIV0wBMmQDvbj3oHnAIzZd
	spatDeZa07i1SIsEkx9Aa2huzBKqtulZNwTSfQlf2XAzTijlw4OqSGOJCvh5DhiEvyoIg6DGsrb
	D93+YegshVLMX7kX2B4X9Hjjxvr0s3ut3Wac9TQbZ2Z1n3b7jiM6+cAbzexVleaHTyhD0vgVjUY
	a+sLw/9qOq10PHBmbz0x+7J1578Id3Ig8GiF8pl/jKXxdr3yP2bqLIOH9rjfedGqSpbweyWv2uo
	IojRNznuaKHcaTmGGzDBn5THfRAFOaXHMtXOqhiG7v0baswPcfpGTM/PrKSgfjZacXg+Y2ELW4z
	ymO8ehVKpFi7XA7xI=
X-Received: by 2002:a17:90b:1847:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3bbbb8e08bdmr4420594a91.55.1798023634287;
        Wed, 23 Dec 2026 03:00:34 -0800 (PST)
X-Received: by 2002:a17:90b:1847:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3bbbb8e08bdmr4420544a91.55.1798023633736;
        Wed, 23 Dec 2026 03:00:33 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm3296897a91.1.2026.12.23.03.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:00:33 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:30:05 +0530
Subject: [PATCH v2 3/3] arm64: dts: qcom:
 monaco-arduino-monza-camera-imx577: Add DT overlay
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-monza_sensor-v2-3-b1abc59269db@oss.qualcomm.com>
References: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
In-Reply-To: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798023605; l=3758;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=27ouODUoPKgnCna07k6yZjmWSyMJ74QBwIbppQFhNVE=;
 b=46QJEgduSy1sNx5RfMdHza02wuKdYiSzvzzaSVprAbYpSLrDQmCWHMPAzrquWTYOCvhgXVecc
 CUAQSShbz1iBBp1BK4U1XKLNEStizGWYnTwv6+4N0m7r3YpBqKFjSOp
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX/SF1UHM8O5gb
 stD0aAzK7FON7FQ7jxEP0IVSr1cM3KPngQf2fPW3UyAwRDjCzP4SKXSIzFlR8+xA4pjMOn7qm4A
 1GJyIFS3rd4o4LSM45GYWj3DRe2PUXA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX7FrVDzTDEoUE
 iKS15yftSCU63kF97xpsC0EXSag7koJvFV+xY/C4IVQ32ye8fRiny6u9JrrDxL8wt29OB3kwpR8
 60GLiDvWAdaF1s9ZpNYGM80PytRQJ44nticeFvZGx23bV+w8+uSIMkjCO2ypPa78TkxXb6THc5/
 eY8PrjKe2IvlQ1ZFoTTuu8tPY8BB5I2N8Yai4EdtkOCEsEgHcU6FzA4OQ/mNCS54/ztzou9qaf9
 xU8RQ85rZ7oahLkw5bQ/WGyoJwT6ys0FibYZtE5+LNryUji4D41GKt+CLj+BwX3DFOU3NSkraf9
 iaOOtUYePu+wPwfge2TQpesRx4YqWl7OTKcxRae1bPN7ixGzRt2iBjndsjZYUS1ucEmEs3JFgbZ
 CqmajzMaRxcbPw6S0MrpDlCMgAJ+hHo0vOTcCh/0seDijHc55b4nrelaUqClV/DlGLlFWKnJNQX
 t0q1/xsek7T5UFF98Ug==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2ba9d8 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=nFBmfCUKH4FirDOTGbYA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: sXq6ruwgW-kymdHsxtHuN_0_QLl2DNdR
X-Proofpoint-GUID: sXq6ruwgW-kymdHsxtHuN_0_QLl2DNdR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_030041_575498_44F5E1C0 
X-CRM114-Status: GOOD (  18.71  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../qcom/monaco-arduino-monza-camera-imx577.dtso   | 71 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +-
 3 files changed, 75 insertions(+), 1 deletion(-)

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
index 0000000000000000000000000000000000000000..dee2f4d8cb5876b677fac0ca641704ba90d2ee9e
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso
@@ -0,0 +1,71 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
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


