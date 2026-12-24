Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F498606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 16:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3msLYm2a;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZODGVwcz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CO3xksDEgtwHyGMqL4cQmxTgaHPbGV6t9oMo2bWcKzY=; b=3msLYm2aoPPbI84x/TLTOlBkDX
	bUBEpINyjzWYWN0tPquMpactVYpOWJBh6fru+sR8bdCdzUQypiEmpWiemc7PQJgXF2//ZUn0+aNRh
	1AdUzK+XvTPGB4n1vpIMDPfWBdMTBpyPIc4Dgff7H3bRSRSBEEr6i2b65T9ZmPZyxMDIgx1riGCWo
	2gT1Clm46k/JIePTEmUNHPbgfgThidpuduTh75RL1KEh3eLEYiB9Ee6YEqtWh5Blkh9Ee2nmlm72j
	11+CnqyZtw95BeCX9a97GCaGOtzBrUWz7tnle9XCcbIJZnPjekmV6jDbi6aPVQt+x5wbkeXNJJThO
	ChaNiZcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xglY6-0000000FSml-2Ccp;
	Thu, 24 Dec 2026 16:20:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xglXa-0000000FSKa-4407;
	Thu, 24 Dec 2026 16:19:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AC1CF4482A;
	Thu, 24 Dec 2026 16:19:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798129182;
	b=iUH11WHoykl+M1A7YhnKiY/4c5twgtQPOssUYibMrLA91aERvvai5nsnf61Wwu8qJvfT
	 k5pDBSHwn9xTSnx86cZ0WG3t7wjivWrC+MJnrD8v4d6ccQ2Bcd5jKLBxFuBqP9aIZ2em4
	 90CxneNnSzlT+muiEFIupmj3iGVAeGJJnHui3Jk8TEybMq9f7DGbO8zG/TWzMVaU37ArD
	 poGpZQtBkg0UVSe/7Zr+TSSVr8coKhG4xK14zKWPsv0d/h2+GZPBOvrbnsfSvtlVwNmue
	 v1G1EfoFYOGwjS4FL2y1J0orNlEayAQ/23CAoJYRZoIDBmbnWqFdDj1G1pm2xxFf5Kw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798129182;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CO3xksDEgtwHyGMqL4cQmxTgaHPbGV6t9oMo2bWcKzY=;
	b=uDbZTbkFXqdZNRNHGiIH3jJoBsdluh0Pq3v+m6VBCN/DzsMAO3t5g5Fqa4go8+HqWiaV
	 ZMZDu5wRqvFjE4veWQju6AN5t/Fr4V/wOandOsXzmsaLW7/YjknfRpEBe9BiqMKKAdLOg
	 pEQzutBILO66zLdN/5rBpVhW3L5+ryPmA8+r/Qi7MsKnSyXVImbew5K9QWlhqSJxiXBWE
	 SXaVFObSHhdAiZRTd3yFaahuAPyEKVHmZQTY/ZQgW3z3PyzbgOYqMhiqM4z3sRNRyzlDF
	 mFKZZc8SYNwPFB2Dl/kePM1eyMgyE5p5bz2yGJskRVBxWMk1h9KBJY/rn1mSkyASDqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E52941F000E4;
	Thu, 24 Dec 2026 16:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129182;
	bh=CO3xksDEgtwHyGMqL4cQmxTgaHPbGV6t9oMo2bWcKzY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZODGVwcze+lQreYag2uMa/GSk9o2UO2hqUzgLPulSTmm4BRpJKwP/EK79/j+kuzur
	 447yp4HkgxBxNQqF5QT9XuwdaRy9RmgKuAbzYZQwv3hVz3WgBYnQCKLrCgQUlysUyN
	 Q+5W2j9U+bhyD6kGbldYQcYcRTck1kEK0eLit3ybUAzP9qWk5xS3X+DJITa1gIvQxD
	 QAM9gxHBIzNPrqvqMOFrEmoBjkTlesU457vb8J9C/Mw6yw2jCVlLogQ/AMUcvOKbOy
	 7SpcWUhHn6D3DIK6V0G2iuPPVFl0H3W7MIK1wJaWmkQ/IH4SHkiWi8PYLP5zdZHh6t
	 ilHwGLOD49kdQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 768B057615;
	Thu, 24 Dec 2026 16:19:41 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Fri, 25 Dec 2026 00:19:42 +0800
Subject: [PATCH v2 5/5] arm64: dts: rockchip: Enable the NPU on Cool Pi CM5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-b4-coolpi-genbook-dts-v2-5-ecb1fac4b5aa@vip.qq.com>
References: <20261225-b4-coolpi-genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com>
In-Reply-To: <20261225-b4-coolpi-genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Andy Yan <andyshrk@163.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798129179; l=1775;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=+KOr3xyCiYnk5BliDOTPJCAfyBSjjP6XWmF/yoBLgRw=;
 b=auqYFnrlvPzMFU/xqm6ILIazYSRvkUy4/AEuZx1wOq4CL5sMTMXeGAM2qGgF45kR+/DMt9+2S
 NK3O8dAMJGWB0CfSHKhH8PfEIbRbhRFur81nUlkpF7WRV176Pr9YbYF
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
CM5 GenBook and CM5 EVB.  Leave regulator-always-on unchanged on
vdd_npu_s0 for now since dropping it has not been verified with a full
rebuilt DTB yet.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 .../arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi | 34 ++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
index 1791de390..3c7aaddb7 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
@@ -284,6 +284,10 @@ &pd_gpu {
 	domain-supply = <&vdd_gpu_s0>;
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu_s0>;
+};
+
 &pinctrl {
 	hym8563 {
 		hym8563_int: hym8563-int {
@@ -304,6 +308,36 @@ yt8531_rst: yt8531-rst {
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



