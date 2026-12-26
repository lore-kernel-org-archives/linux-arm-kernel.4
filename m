Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E918D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 04:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0HuZqoWF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YdHcApvK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AjkrvCodvBd0HmR1K0PBfuLYXAd8z/d1HNGIvYCoT8w=; b=0HuZqoWFuhynJ6TQ0a5ofrxFhc
	SALQ4ZaXiJ7gbXDN6VhF8yACMSjmbk6clZa2/wc2HVfUB15HZ+bXI0B1dYTXthiT0EAvbZ9CH0VCh
	e9V05Tz01MyYCn0OJ/T+5NU6dXSuWWdtCrNbZKtMLaiAaA0DaJH7f6EFVEfuob5Ya3Pp1SJUL3Z+v
	Gwa5386YeVtpg8OE967djlRdme78crtTEH4fLOtxrYFjvRbdLUV2BiZK66JSrN29sF+7X2hUNs8nO
	fFtJcjoOvJOEkTHtbmwOtLiX4oQKxhQyu+jvOnwXyiMVLrd7mp7hUgamgb3rlVhoht9ayNf/4CeI2
	BZy/TLNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJol-0000000H08H-3Tof;
	Sat, 26 Dec 2026 04:55:43 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJod-0000000H00U-0LMo;
	Sat, 26 Dec 2026 04:55:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D4D6D43FB7;
	Sat, 26 Dec 2026 04:55:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798260934;
	b=G5/dPmNpHG4iW4swRK2VP1l2CiB2D7CX1ReUWAO8bC6n7lCj7aB0/gu0y544B3C0Ccu7
	 oE5wcSzPRZ0m2t5JVkxjl2/22z5XyhbtYDUPmLRhFQQ0QyW7T2+x2jblQq7Dv/yZq7TFv
	 PSuJ4a7kS/7SFuEnXzqJ0NlXjXuAWegQw/yUVa1uOI4ua7eTrIpePplLLYvtVfgCL+Ooy
	 grIxl12OBlwg7gmwYeAcd36KKthJSYHP9QJDjFcIkEb2Zg5+eWyW36m0165F1ttFzhfQE
	 kISqfedeQF1C0ZOvln06ByHy+be/2DSVJr2eiiwsnhhC2hY34V5u5IzQMLgjfwRn2lA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798260934;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AjkrvCodvBd0HmR1K0PBfuLYXAd8z/d1HNGIvYCoT8w=;
	b=nUeWx0DLQw/TjlR0Z2cMmt6nHQ4ZbXMg86bBLicrxKBF9JIfj/wu+bHW8mRI0E01s9l4
	 WPO5aKF+UTWiBhQIWRqV/3mKQcwvIDLRAJcDqZ6oVRWPTMp1coyzFDYxrqXPvOpuXFnfp
	 qCgD/TmfFeQKtOzv07nIl2IP50gZFr8w9xMbYJDO80fMBKDzVQD7Jcu6m3NJv6f9dWTf9
	 Ar5ASuPuYrmUci95UnG3DW+47+NgGXTBor5UV08VumZWNt10Db7OVs3cU25mdLI3iJXU2
	 /Y2794obW1k8ma/kH0lQO2zXDPZ6K215azvhRq5XPX8NN80Ql8NoxuYAYAyaU6xirtg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DB80E1F000DB;
	Sat, 26 Dec 2026 04:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798260934;
	bh=AjkrvCodvBd0HmR1K0PBfuLYXAd8z/d1HNGIvYCoT8w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YdHcApvKugkU42QddJRlAuV205xunFDJlhJSbQ6eW0ZM6W/xszaY7/xJgbK5esmcS
	 wLvlUsBV0FGI0fuT/WfwEYm8Qhmy+B109zzt8oXk8DRehYa2P/IB0wqyWstBUQdh+C
	 O4ydaJWzbmXK/X/m/SUHP5ONz4yjBZbCQpDYS5SQLQjCmP1XwkS91HFocyM//HJLg2
	 JsGGiMD9UxTWfAXbkFWBfJCXagLmEX4MzpymfpCDX6dY2cOYotbaETqDVducsb1LfB
	 sMiy82f+TgYTZZXeOPBL72Bod00tG33ZVLxk19jYq8+IxIoYcsexYxc6CaZS11tVw0
	 jCT5AXMchAupw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 63AE257B46;
	Sat, 26 Dec 2026 04:55:33 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Sat, 26 Dec 2026 12:55:32 +0800
Subject: [PATCH v3 5/5] arm64: dts: rockchip: Enable the NPU on Cool Pi CM5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-b4-coolpi-genbook-dts-v3-5-b3988bb49215@vip.qq.com>
References: <20261226-b4-coolpi-genbook-dts-v3-0-b3988bb49215@vip.qq.com>
In-Reply-To: <20261226-b4-coolpi-genbook-dts-v3-0-b3988bb49215@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Andy Yan <andyshrk@163.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798260929; l=2041;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=z+afVgzzcHkIjPY185OJYQujmWp7riIufzgmTELpSkg=;
 b=rmhvlR4yBdkKHXSrbRTNwMt1Jutks74YtN7eITh8fDf1ZZh/RugbsoHRSsdntvhg0kRBMqlu6
 uiCHXv2O8X/D+btUaumMqZQhVPWRdDSk5ZPOFiEQOn5p11MJq3JE2z8
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: Pnut@vip.qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruiqi Liu <Pnut@vip.qq.com>

Enable the three RK3588 RKNN NPU cores and their corresponding IOMMUs
on the Cool Pi CM5 SoM, and wire the existing vdd_npu_s0 regulator
(RK8602 at i2c2 0x42) as domain-supply on pd_npu and as both npu-supply
and sram-supply on rknn_core_0/1/2.

The vendor devicetree shows that the single RK8602 buck regulator on
i2c2 feeds both NPU logic and NPU SRAM on the CM5 SoM shared by Cool Pi
CM5 GenBook and CM5 EVB.  Drop regulator-always-on from vdd_npu_s0 to
match vdd_gpu_s0 so pd_npu can power-gate the NPU rail when idle.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 .../arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi | 35 +++++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
index 1791de390..fc9316cea 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
@@ -189,7 +189,6 @@ vdd_npu_s0: regulator@42 {
 		reg = <0x42>;
 		fcs,suspend-voltage-selector = <1>;
 		regulator-name = "vdd_npu_s0";
-		regulator-always-on;
 		regulator-boot-on;
 		regulator-min-microvolt = <550000>;
 		regulator-max-microvolt = <950000>;
@@ -284,6 +283,10 @@ &pd_gpu {
 	domain-supply = <&vdd_gpu_s0>;
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu_s0>;
+};
+
 &pinctrl {
 	hym8563 {
 		hym8563_int: hym8563-int {
@@ -304,6 +307,36 @@ yt8531_rst: yt8531-rst {
 	};
 };
 
+&rknn_core_0 {
+	npu-supply = <&vdd_npu_s0>;
+	sram-supply = <&vdd_npu_s0>;
+	status = "okay";
+};
+
+&rknn_core_1 {
+	npu-supply = <&vdd_npu_s0>;
+	sram-supply = <&vdd_npu_s0>;
+	status = "okay";
+};
+
+&rknn_core_2 {
+	npu-supply = <&vdd_npu_s0>;
+	sram-supply = <&vdd_npu_s0>;
+	status = "okay";
+};
+
+&rknn_mmu_0 {
+	status = "okay";
+};
+
+&rknn_mmu_1 {
+	status = "okay";
+};
+
+&rknn_mmu_2 {
+	status = "okay";
+};
+
 &saradc {
 	vref-supply = <&vcc_1v8_s0>;
 	status = "okay";

-- 
Git-157)



