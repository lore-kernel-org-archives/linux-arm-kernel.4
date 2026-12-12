Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B6B2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 14:25:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D2AACpju;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZLlwzr6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AlLWloABaNEsrISs3xEiMs8mIlfLUSihBGf3yB5+yU4=; b=D2AACpjuwkF0GZHL2IOSybBQle
	Enfnsg6NK3ELg7lapfRRNEW4V7bm01sY+EdT559O5wNvbYifMmkdDAEOM3QB/guvIQBUv5wGSLHyj
	U9p/aMDFQOp8kExZuvTZJidXoJyH7nGG6a32qD+xGv9kSez1wOSGkyzCIaRbXjUg231iXvlgk4cHd
	Kd4lwgzZ+iqAEk3rOMI/H5rLsF3VKB1en5AzlMbqyFCcRJ9RZlbF7DTzqdwpRyF/AApI0OIyfJM4U
	XJFkrOh5pocYfksbkSeuKtzGSzWlznll/AV+dIKxsptP0bMYyRR9zLBGpt1kjluS9XQQoWKjzMk6q
	86aEwadw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcO2e-00000003ANO-2xby;
	Sat, 12 Dec 2026 14:25:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcO2T-00000003AI2-3bBc;
	Sat, 12 Dec 2026 14:25:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 99E5F45347;
	Sat, 12 Dec 2026 14:25:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797085529;
	b=Oi0pG9xigJVyX0sSAQDdqGdM6QQzTf7nzKtrLuEzeQ6emo3RThMFyAnHoe/JuKAbhLWy
	 j02R4y9EfhX2klCWr2MS7rmdyz4kIqSt8/+8sISUUkZb5YmkKsWYXNhjtz9ruZ39z966n
	 6Bo76mKjsFqnkK2ikmI21ui/Ew7XH1jVYHLmGXF2ba/Egk8AHYrNwDM9E8DpGmMMiIBjB
	 IqcteBBwSGFH2dtSPVCxF3Y8Q6VYKQDfGHUHATA/n/VWgizHUvgzNbfBGVf1sA6471Vtc
	 8GrxXGWVrgxaRqW0KF+BWoOdVNKr0pwCETFuC74OFL0KxuAbewur+auOQnI+oLLip8g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797085529;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AlLWloABaNEsrISs3xEiMs8mIlfLUSihBGf3yB5+yU4=;
	b=ysp6xBuWlZFHX1tjYxa/keGR/EGtZAf/wLGX9MQtTdN20/IZR5PyQLaulXIoT5ugfMOL
	 42CvTdI8E7SRkhnYL6SOoiRU+7rbBbFYI2GkZdGv0ETFUUN+b47FtVgboFObJcJNXK9XH
	 zcvd962y3+7CGTNutQBtBjLwU4DajXSFo0fSgKPe3hDzLDmY8DlSqfjP/LXA2Zi4bmz2p
	 li6iP0AXRWRd+P0TmR07cCSpukEtGowONBP1ytkzp3c23rLk3swytp4Ke4s159/H+m/Xm
	 DGIN6aL432Rjic3AhA/RKvbePMQOnSi25wMecLQ5biWk68+CQraho8IFE8s22kVqsaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D07961F00936;
	Sat, 12 Dec 2026 14:25:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797085529;
	bh=AlLWloABaNEsrISs3xEiMs8mIlfLUSihBGf3yB5+yU4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PZLlwzr6qYmynoB4wpraN7l/cnD/a4fjRiiUmIptI56A2iKciyQR9WZiEV2qoeLta
	 9oLZFLemuc/8I84f/fnM+8nugAurVrsDFo2T5dg4I9bDATZdNSBean5LftvOyANOM+
	 8U7/pZEPg9GQm4NmIL3rM0oIAwDS3nLvTUsvCfCQRyIBQkZ7OBc97Uxvc/uk8eyrW9
	 ymhKK8U3s930eqD8rhfhyfJHhNsVrGgJW8WSLlFoMqve5O/7BurP39H7NRecypJfwn
	 BxY5KAXfMDWMeAMj8kFF56ya7vovqsv7TyB3tpmSWq80sq7c5XECormgyyaAYlYtzb
	 CLQ0Zwl4o4kaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5CD6C52F05;
	Sat, 12 Dec 2026 14:25:28 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 15:24:59 +0100
Subject: [PATCH v5 2/3] arm64: dts: rockchip: fix hdmi ddc on
 rk3588-h96-max-v58
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-dw-hdmi-qp-bridge_attach-v5-2-7cd2428bc15c@gmail.com>
References: <20261212-dw-hdmi-qp-bridge_attach-v5-0-7cd2428bc15c@gmail.com>
In-Reply-To: <20261212-dw-hdmi-qp-bridge_attach-v5-0-7cd2428bc15c@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>, 
 Viktor Oreshkin <imselfish@stek29.rocks>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, 
 Joachim Eastwood <joachim.eastwood@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797085527; l=1938;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=gTlPiMKl/o/PTENDLbx88v/A2hpVzJQXplKy4i3EOOA=;
 b=4S4dwyf6nmnnVjLbUdfjsuocl9RfCffRDCHKyw0mjR7VLNNEwjx/6RRamdKjv66vqZ4Ymyf/2
 oe7mipSoD3iAT97i23gUDxALoxPIji7KIJoY1IxeEKNhS19qZMGsZIn
X-Developer-Key: i=joachim.eastwood@gmail.com; a=ed25519;
 pk=ZN/8xWtdYaSd5oEfloYSZ1a+/ri0n0VZqjlEeHlbXFU=
X-Endpoint-Received: by B4 Relay for joachim.eastwood@gmail.com/20260701
 with auth_id=846
X-Original-From: Joachim Eastwood <joachim.eastwood@gmail.com>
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
Reply-To: joachim.eastwood@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joachim Eastwood <joachim.eastwood@gmail.com>

Fix HDMI EDID reading by removing Schmitt trigger input on DDC SCL pin.
With Schmitt trigger disabled reading EDID works fine on two tested TVs.
Exactly why this is necessary for this board is not known. But there
must be some kinda design flaw and/or signal integrity issue.

Fixes: b53864811b35 ("arm64: dts: rockchip: Add H96 Max V58 TV Box based on RK3588 SoC")
Tested-by: Viktor Oreshkin <imselfish@stek29.rocks>
Suggested-by: Viktor Oreshkin <imselfish@stek29.rocks>
Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 5 +++++
 arch/arm64/boot/dts/rockchip/rockchip-pinconf.dtsi  | 7 +++++++
 2 files changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
index e869f7ecf93ce..437e89c3a8a52 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
@@ -229,6 +229,11 @@ hdmi0_out_con: endpoint {
 	};
 };
 
+/* HDMI DDC bus fails on this board if Schmitt trigger is enabled on scl */
+&hdmim0_tx0_scl {
+	rockchip,pins = <4 RK_PB7 5 &pcfg_pull_none_drv_level_5_no_smt>;
+};
+
 &hdptxphy0 {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/rockchip/rockchip-pinconf.dtsi b/arch/arm64/boot/dts/rockchip/rockchip-pinconf.dtsi
index b0475b7c655ae..8e4d3ba3ca114 100644
--- a/arch/arm64/boot/dts/rockchip/rockchip-pinconf.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rockchip-pinconf.dtsi
@@ -367,6 +367,13 @@ pcfg_pull_none_drv_level_5_smt: pcfg-pull-none-drv-level-5-smt {
 		input-schmitt-enable;
 	};
 
+	/omit-if-no-ref/
+	pcfg_pull_none_drv_level_5_no_smt: pcfg-pull-none-drv-level-5-no-smt {
+		bias-disable;
+		drive-strength = <5>;
+		input-schmitt-disable;
+	};
+
 	/omit-if-no-ref/
 	pcfg_output_high: pcfg-output-high {
 		output-high;

-- 
2.56.1



