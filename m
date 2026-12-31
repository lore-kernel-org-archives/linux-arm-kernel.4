Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B15F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 00:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rzabqjJz;
	dkim=pass (1024-bit key) header.d=ya.ru header.i=@ya.ru header.a=rsa-sha256 header.s=mail header.b=aUvUg24l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vL9eGOJSVIc+QoFneV1eR9umHHPzgKtWj7pL8ieDWQQ=; b=rzabqjJzWYOKjrTwUgp5sM5pNB
	Rbf32cLWuse3rNxTGlOhhmZOSrZa7yc8a7UHkViSwe5xY8XqS9ZTMq2NYyE0ZMQ59hN1seE56PlI5
	OCCNsvGSksOsk4Pv76wPej57iZf7zsdPCGiP8zx7jfaAexCLErQqnb6Bs/zhPutgnQHSA9a7l9LPQ
	6ekYp9/w4GBa/fX/otBuYKxv2KrY3DDoaJXLfJ5qn5uArDnWpvmN/2MKxncTwBrG1WNy+6fN+Ot5G
	Cl7C/L+HWfsJV4HPteab+AdK/hjS0QcgucRpF8X+kkuCmPz5MsgXj5RynuCgMmxx3a+Lf9Yxv2+PH
	iltFME7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4QA-00000006hu7-0PE6;
	Thu, 31 Dec 2026 00:53:34 +0000
Received: from forward105d.mail.yandex.net ([51.250.60.165])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4Q4-00000006htZ-3PC0;
	Thu, 31 Dec 2026 00:53:31 +0000
Received: from mail-nwsmtp-smtp-production-main-74 (mail-nwsmtp-smtp-production-main-74.yp-c.yandex.net)
	by forward105d.mail.yandex.net (postfix) with ESMTPS id 0A765100030;
	Thu, 31 Dec 2026 03:53:21 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-74 with ESMTPSA id HrbOEmFWNuQ0-r48xmZtt;
	Thu, 31 Dec 2026 03:53:20 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ya.ru; s=mail;
	t=1798678400; bh=vL9eGOJSVIc+QoFneV1eR9umHHPzgKtWj7pL8ieDWQQ=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=aUvUg24laPHG9SOhL9d0QmfmtYoOVwvbOpWp8Ysi9B7qzbRrWvoeTDyiZKRAhqO7e
	 GG35W96/rPgqZsCDGXKnPFMxuBwfDNi14EQjdjIJdrbWfIA61tlBhGlCxJQsdDRPij
	 jAOUhrLmCKJdD4AlhTKJyprD92wNmtMyGYRDC2nY=
Authentication-Results: mail-nwsmtp-smtp-production-main-74; dkim=pass header.i=@ya.ru
From: Artem Plotnikov <gmnie@ya.ru>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Kaison Deng <dkx@t-chip.com.cn>,
	Igor Velkov <iav@iav.lv>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Artem Plotnikov <gmnie@ya.ru>
Subject: [PATCH] arm64: dts: rockchip: Enable the NPU on ROC-RK3588-RT
Date: Thu, 31 Dec 2026 03:53:16 +0300
Message-ID: <20261231005316.934-1-gmnie@ya.ru>
X-Mailer: git-send-email 2.55.0.windows.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_165329_373775_1C55D446 
X-CRM114-Status: UNSURE (   8.56  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the RK8602 NPU buck regulator on i2c1 (reg 0x42), wire it to the
NPU power domain, and enable all three NPU cores and their IOMMUs on
the Firefly ROC-RK3588-RT.

Tested on Firefly ROC-RK3588-RT v1.0 with the rocket driver and Mesa
Teflon (MobileNet V1).

Suggested-by: Igor Velkov <iav@iav.lv>
Signed-off-by: Artem Plotnikov <gmnie@ya.ru>
---
 .../arm64/boot/dts/rockchip/rk3588-roc-rt.dts | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-roc-rt.dts b/arch/arm64/boot/dts/rockchip/rk3588-roc-rt.dts
index 02d532c..f2e637d 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-roc-rt.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-roc-rt.dts
@@ -422,6 +422,28 @@
 	};
 };
 
+&i2c1 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&i2c1m2_xfer>;
+	status = "okay";
+
+	vdd_npu_s0: regulator@42 {
+		compatible = "rockchip,rk8602";
+		reg = <0x42>;
+		fcs,suspend-voltage-selector = <1>;
+		regulator-name = "vdd_npu_s0";
+		regulator-boot-on;
+		regulator-min-microvolt = <550000>;
+		regulator-max-microvolt = <950000>;
+		regulator-ramp-delay = <2300>;
+		vin-supply = <&vcc5v0_sys>;
+
+		regulator-state-mem {
+			regulator-off-in-suspend;
+		};
+	};
+};
+
 &i2c3 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&i2c3m0_xfer>;
@@ -572,6 +594,10 @@
 	domain-supply = <&vdd_gpu_s0>;
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu_s0>;
+};
+
 &pinctrl {
 	audio {
 		hp_detect: headphone-detect {
@@ -667,6 +693,36 @@
 	status = "okay";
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
2.53.0


