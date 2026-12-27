Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51544606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 18:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RFIhGueB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P82P1l9T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LC2Qvb9jK2++JnzQPQ+0XTF4UiwXZbEYnt+k8z8TtTk=; b=RFIhGueBgWE9KEPFEqmJqwbT+m
	ScwwnGolmW/IWNtBIixKRpOiGGGNASV4TVWT2mkQImU11gaiCWAUgJ+7WwdNjA3o6nRwQxJd51X1I
	qPkvZTvbUFKyGZ19Y5zjNwObco7OWMvfjUZcCKV2xIPVuUMVEm8hj5JyBsHB6vk/Kf86yGM3aJYnX
	6SAYS9TkWk6nXyXyf0CvsLxtfHnWU3glMdcatGFiua+PHMCSd0yfKn6JhMre4LOggXtkrZ6O/tjXo
	gsQw9eRgSqcMCKODbOHkeoLmXYqMgK9mBOiJzOZkRLmS1W9tNVbRoKdsQHNxoXk2qyaKc+i7jlZll
	NHbh/fYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtMf-00000001Dbo-3ws9;
	Sun, 27 Dec 2026 18:53:06 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtMd-00000001DbZ-3fsY;
	Sun, 27 Dec 2026 18:53:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E2754601C3;
	Sun, 27 Dec 2026 18:53:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798397582;
	b=ylCDi+UmmgrdYIQgL2aY6EuL/UYyHN/ThMCab/4OzsI41Cx1JxAIPw2i8DbL8DZ7KFjk
	 XHb4WzfKYEC40IhvvmXalOTImmnLNmEwltcH47YN5g1PPr4UxMWxTFJsJcQNj8/PrdV/l
	 pBB328eto/cymFdm/UoTOHSIehKVdLhCvwFYdoYHFNt2M94W3X8kFy73P/LE5FPYoiXtt
	 opsHSuDnZv/Mj4qgWQM7p5Qd4ksjyqQBCOVEVe4KZJU5BSSsBAfUwmxlu7G6iYrxCXVEw
	 xycOqwizIRKQEInNo+jNx8p83jHU+Vn+ntuyOvf5UtILMvWA8h6LowlrIMjhrj/xuxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798397582;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LC2Qvb9jK2++JnzQPQ+0XTF4UiwXZbEYnt+k8z8TtTk=;
	b=KdgfzyCJrwoD51K8ENK91GmX3JBn1vzCO2wnvByogRDItF37snOkez6Nz83W2IarKZS4
	 c919EmzFX/Mg3M9irSSJuIBNCa1brbfa9NAqKf65rea2PlBKNMXQYRAp2Wn40DYmpZV7o
	 wKxX63EsIiLvWfHGIBF+2h+spl9hsRyuLNP12sqKA4AXBtJYHwhYs+0uchlqDeCH5zzus
	 c8j/95YRoqaYVJy24El0ag7HAx/OQrpkS81uqhIbr8e6jBMNHAMaLUMRFyhWQlj9ate7n
	 38X0FEzSUJmPoG1Tvw2Vkz9mzBDpTXF64mjOJgNhs7WDHq+ibbRQ/4lVKpuAZDFsQ6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 201871F000D9;
	Sun, 27 Dec 2026 18:53:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798397582;
	bh=LC2Qvb9jK2++JnzQPQ+0XTF4UiwXZbEYnt+k8z8TtTk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=P82P1l9Tlf2hUjiw8H7NouwO4Wfc1mbi5u3+HnpgJaW6b9UKaZOu3//pHHgWVsFYx
	 IcaHEZpo4JUvkKDKOl1u2FGVcKOe7xH+EuWc0ISNCmQI2UaJ6V5cDLsZkmHMCZfwTa
	 YNVd8D2QV1AWFih3CpMwYObCmYiIWhXQTXNIzXx89hkXZ7pGEUmQAySPW0eQSkAj36
	 L+9K0E3+IojZ5PFtX9YiESwjEnnw7KG47rzovSaRc03a1iBURsw0xSqBbnsJEAKhQX
	 joZjhao7GMKoSeyYHJwIw6lJKNS6hyms7gMkwMyuwCVK0pajGQcwuRK0TIYEsasLn/
	 bsA28B28qZQWw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D3C658193;
	Sun, 27 Dec 2026 18:53:01 +0000 (UTC)
From: YuChia-Kan via B4 Relay <devnull+raspberrykan.stu.hqu.edu.cn@kernel.org>
Date: Mon, 28 Dec 2026 02:52:57 +0800
Subject: [PATCH] arm64: dts: amlogic: disable eth_phy_mux on Xiaomi Mi Box
 4
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-mibox4-disable-eth_phy_mux-v1-1-48e50cd9200a@stu.hqu.edu.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CMBAG0KuQWTuJFCXEqxhDOuXDjpGftGBqC
 He36vJt3kYRQRHpUmwU8NKo05hRHgpy3o53sHbZZI6mLo1peFCZ0ok7jVaeYCy+nf27HdbEsL2
 gqatKzo5yMAf0mn759fZ3XOUBt3xH2vcPBEnB0X4AAAA=
X-Change-ID: 20261228-mibox4-disable-eth_phy_mux-eafbe8633b5c
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, YuChia-Kan <raspberrykan@stu.hqu.edu.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1279;
 i=raspberrykan@stu.hqu.edu.cn; h=from:subject:message-id;
 bh=2JtZfOcIsOJ8aWstvyqXCqx6NoslOH5MWJU9yLm+sxQ=;
 b=owEBbQKS/ZANAwAKAZoNcluxItUHAcsmYgBrMV6L/igtZ3dwZpCCD0wO4nbPdeSY2pHXW6sU5
 gzH7FwjdyGJAjMEAAEKAB0WIQTDd02egjFwFlgfDD2aDXJbsSLVBwUCazFeiwAKCRCaDXJbsSLV
 B6CBD/0RyXUW8/d52jC0JGawxhoZN02AUH1pHVRSWYAH4LaIiTIV3YGB08PYpIrddC+3d8yqA2V
 OdduG7pGWdKWFtezGpudcRLXd3J117fpQIQtgbxcVdem2SNV5ca90khpfg2N93Bla3/uw18GoDN
 DApNDdfIdqpzV5/YelVfoyamhLmm+kwMQdUx2xq0yDWXZSpVgldzOZ2UtxRJIuiE1e+BnWmC0NH
 kpNEbm/9abI4kX90w4IuYwCgEB4LR4BWwU3E/xrrf6bDs7kcqPfTrF/pcgcwP6LMMrdaQ6HSOcn
 /6NFZmOKN4apxVNtW63kPUs88ceKebrgBIU7K6LEGYAATFFz5bjaPw7NuskRGqru+BtUH06Fo1Q
 Y4uDqzL4/XmHO2pb7AbkqLzXR9lLOE3KI/MczEUDGqTpiU36qtp2wCoN+Tdn0nVMZD7PDWQzLYT
 XZDg697BSw+7FDr2xsmNqa79kuFeQF/DVPgUi5rFpTelDSEimX3+UBWIBY37HhT/A7d6VlM2wbp
 /W1q2xAtKzcKAJofWBTuOrX/K1WqBeeWP7PQvTaM06jeMXIu1VEC0oy7OTfrsJoSFgkKXGpaE6k
 Yrp+RBMeQDTSLV/U2WBYetI+NEzkUzm+uyEUQDLUQs0sQfcgomkl85pkj3TLYrGw1Jc0NWECROM
 PT/2aFmOAsDIYMg==
X-Developer-Key: i=raspberrykan@stu.hqu.edu.cn; a=openpgp;
 fpr=C3774D9E82317016581F0C3D9A0D725BB122D507
X-Endpoint-Received: by B4 Relay for raspberrykan@stu.hqu.edu.cn/default
 with auth_id=2020
X-Original-From: YuChia-Kan <raspberrykan@stu.hqu.edu.cn>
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
Reply-To: raspberrykan@stu.hqu.edu.cn
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: YuChia-Kan <raspberrykan@stu.hqu.edu.cn>

The Xiaomi Mi Box 4 does not have an onboard Ethernet port, so
the board DTS disables the Ethernet MAC.

However, the eth_phy_mux node inherited from the SoC DTSI
remains enabled, even though its parent MDIO bus is unavailable.

Disable eth_phy_mux as well to avoid leaving an unusable
device enabled in the device tree.

Fixes: 36f28822232a ("arm64: dts: amlogic: add Xiaomi Mi Box 4 support")
Signed-off-by: YuChia-Kan <raspberrykan@stu.hqu.edu.cn>
---
 arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts b/arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts
index 3b293dc31..f9a971cdd 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts
+++ b/arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts
@@ -232,6 +232,10 @@ &ethmac {
 	status = "disabled";
 };
 
+&eth_phy_mux {
+	status = "disabled";
+};
+
 &hdmi_tx {
 	status = "okay";
 	pinctrl-0 = <&hdmi_hpd_pins>, <&hdmi_i2c_pins>;

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-mibox4-disable-eth_phy_mux-eafbe8633b5c

Best regards,
--  
YuChia-Kan <raspberrykan@stu.hqu.edu.cn>



