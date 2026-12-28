Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1371F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 17:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BGnsjlkk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRz2KP6P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=h5PHDEc1KEV/bPfPJVnSwUlpXFlfUPw/Xd0z0SuTPVs=; b=BGnsjlkkkymUtsw03dyI8HTY02
	zaY4Zsfm7pRxDAwSSyYYsR2upVxrNtpiSJjYC6dvGFW9GUJXBnPCOPKw8WQE8QqmXa1hPjKNaHCI7
	sLVMKT2bQxWcOTF+JyzEe1XeY0tyouSP8OmU31tWlZ4zJ1FeT5qIZX7jWEPP/gm5m6LZsiAPwNVBv
	C96C2KL9zA4b7F8KukOoVbLSpCqB6Fvr6/oNo7Rt4T4TbBGvsK0qddNMm20udzs95YtOJefbxKWQd
	K4+O852r1TLLxDr8Iy2xRINvXOHNf+fGH4k+Ku82TKsPw3fq0aopz7np+twpXub6M1zj1wSqRys7O
	1zlh4KMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEYe-00000002eVU-05tZ;
	Mon, 28 Dec 2026 17:30:52 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEXU-00000002dVL-3pzQ;
	Mon, 28 Dec 2026 17:29:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A1E9544433;
	Mon, 28 Dec 2026 17:29:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798478980;
	b=Pg0az0IWwqhNYm56qbVVGmRsxtfr61YWisyMAyiwTGpuVv4CogGo1j/+91WKW1gzIykv
	 b4BNO/PZTiQ7CbA9H/8hxXsaRmyOyn7KaSdyluIaSt5Lbee8IF9cVTH/Tq8e3tkXyOUUE
	 hLUY2UFQpN8VpauJYBEI5Q7HyX0tBEIJ1NFIPE6Orn1QcPnpquDNC6BjjsL52pnkPOzTB
	 yOPhxs0PXhqNNDBESU817X5wylQBSIhsBuHtZNY5TWCamtQbqp3nXBcW1vwVLQy227CAg
	 YVHGP/wTTVvLiIxvsvT0EkHp7oku44ikPyMFInJIvQnICX47J8DAFt2EPx5jHOWL6lQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798478980;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h5PHDEc1KEV/bPfPJVnSwUlpXFlfUPw/Xd0z0SuTPVs=;
	b=XGeqOdhp+IXBQrpe2HPPU6+FE07KO8xU7PjzrXllDZPI0t2eJA4D9QafxM+I7RMqpVJj
	 Xh9wXBwryUuf15lOP769/vZcETvtDSL/rfig3J2j9BVhS3JfEMaBOqJ3LC5xxnh2SWWqv
	 lewxSUv/xVpaM3Ri7eQhALxBDIey6adCMMGVKjXwx7Gv6a2tGbZeUbECiARj2vgSUAaFr
	 IaVDGuvgbb4a3wioo2veke6+J4JIF18W4dzyeKKAor3TdUHZLQtfhOuOM28RpI2mJmCzP
	 p8nfqgv+CL60W+CWOjdMBk6doZLzKQuKeKxWpZOzG6izuaWqCDpxwoPseOz9nvAPZZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0FB5B1F00AE9;
	Mon, 28 Dec 2026 17:29:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478980;
	bh=h5PHDEc1KEV/bPfPJVnSwUlpXFlfUPw/Xd0z0SuTPVs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eRz2KP6PwRNsfRbE8vTgugbgcAO5tHWSCNWhlWqw97RHw1CBn64HJUCzFnl9rr/Bx
	 ur4yEI4Jf6lGUesqC9YdHJvxWJu5dG5zr2x4e68fUze0qmnUe6SJa9gvgl/Rx/LXEn
	 HvOzw9T+C67cpN/FSY7k9SQsYDlGZ0nVTZGPz0ZfO544vSSqnghiHc3oYFcaq7dGs4
	 pOOZdv5GkaPdolTq+7DgC3Iw1O6iyRqCfAClfgcqRhYIW21vyKboCZQlNvtPAISuNV
	 V+1nkgBGNdfZ/yuDjPJ0HcWbw3qRV1eC+byiToXxcM1icIlORj1+HkJUxmM0byzcrF
	 VILZOXAcTlI2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 903A158436;
	Mon, 28 Dec 2026 17:29:38 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Mon, 28 Dec 2026 18:28:47 +0100
Subject: [PATCH v7 10/11] arm64: dts: amlogic: Add HDMI TX PHY node for
 GXBB
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-meson-drm-create-hdmitx-phy-v7-10-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1263;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=mmoEpIA613C4x/jkwYogjiwwqnq86/49bAb6KLDRr8Y=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bRnFqWPafbdvnWWtyRaZCyPmr3eJHdWQbdlU8dN9rnd
 H+X/MTVUcrCIMbFICumyNI/1/LEu8tHz3zdo54CM4eVCWQIAxenAEzEuI+R4Wa61NwWlvenJzxf
 UHA2/c57Ud/U321POn/f/5ssmbdCYxIjw8HFv7r/tkp6T7Z0O1MVNlFrx+a902NfyNwzEZ8bbbT
 hKB8A
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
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
Reply-To: linux-kernel-dev@aliel.fr
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Describe the HDMI TX PHY as a child of the HHI system controller, with
the amlogic,meson-gxbb-hdmi-tx-phy compatible and reference
it from the HDMI TX node through "phys".

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
index 71bdb66e4f6d..0b6be5b39f05 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
@@ -316,6 +316,7 @@ &hdmi_tx {
 		 <&clkc CLKID_GCLK_VENCI_INT0>;
 	clock-names = "isfr", "iahb", "venci";
 	power-domains = <&pwrc PWRC_GXBB_VPU_ID>;
+	phys = <&hdmi_tx_phy>;
 
 	assigned-clocks = <&clkc CLKID_HDMI_SEL>,
 			  <&clkc CLKID_HDMI>;
@@ -324,12 +325,21 @@ &hdmi_tx {
 };
 
 &sysctrl {
+	#address-cells = <1>;
+	#size-cells = <1>;
+
 	clkc: clock-controller {
 		compatible = "amlogic,gxbb-clkc";
 		#clock-cells = <1>;
 		clocks = <&xtal>;
 		clock-names = "xtal";
 	};
+
+	hdmi_tx_phy: hdmi-phy@3a0 {
+		compatible = "amlogic,meson-gxbb-hdmi-tx-phy";
+		reg = <0x3a0 0x10>;
+		#phy-cells = <0>;
+	};
 };
 
 &hwrng {

-- 
2.56.1



