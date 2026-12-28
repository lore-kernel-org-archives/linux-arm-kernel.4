Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4DA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 17:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N1030yzk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdqRpefr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=EFoe4oY6N/xwYWyf7hz+2PTW234IaMX4exnBTywCuiE=; b=N1030yzkaaFzopS7ShQMTlVimg
	yRgjc9QB1YsMXwbQfD6lmERwBB4998RVk85b1BN/abN04Wn2i7aIFxRLJbQsaWihV+VRjUN8E5ZoP
	ZaHWFzFUIMCHtwiNBIwOKqlz1AHqsI7dk5THOHT0P7icijRdqadq+ZW5ySBEH1dq8r66LmduSg8HD
	osFGPxG2OMjlhZUEdo28GGHs9+8HCeYvlLzRDWsY+fI98B4xntYVFOqwm244sBVVc7V/QB/pNAlP3
	2zcO1o7QsNiHmz4c6IlVgLcukzWvCICO64z1NvgBOzXRugob7vj9eebNyFmTSyP2iMdJTaotzlAHp
	yme8Zdow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEEi-00000002cAy-3Rce;
	Mon, 28 Dec 2026 17:10:16 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEEh-00000002cAp-0lLG;
	Mon, 28 Dec 2026 17:10:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9A951419AB;
	Mon, 28 Dec 2026 17:10:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798477814;
	b=PBYglp8Ew0IaO5ZqpApuDsA7ciX4cd8tINnCrHq9kFgKWm9cVh0TbIHZg56/vGuqN9FB
	 /NbMjIYA5Bq74A6mJQGuJBw2nArRpWLWkvfIAj0VyBrRWMndYELzpSL/uZnM1r8tUMDIX
	 HFv7IMlnGDWzQ5vBXFz7C/H1XCLPEBgMEnnj/P239KrjILsT7tTAQxxHn2qI5AnzyRm0w
	 aEcf1RftFL2+LlUZC/fblNo2zRAGkA60GxtjiKu5S7JEbPmwWYGl6PUY+wk26W/TuRLTQ
	 3luIdZc9VeW7gyDw+DZZawwlSU48J6ZtkWXBwQa0dSUSYq21Yv8e02+a32CdtGeRP8Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798477814;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EFoe4oY6N/xwYWyf7hz+2PTW234IaMX4exnBTywCuiE=;
	b=Z2APzQgSfktA+eEohVtRwI4wXun32aKMlCSDwYNnj23cMU7VxgpoZTGngYPa5Sd1FNpC
	 6IMnRkGJM0ZUQ/bSqwoRQVJZooC/MOgq7czML3EDoTIT6LIOluUCyWVT7ByIOPDZtrN7r
	 opeYuGHHeBMHZ2c4nuNIzQ/qQxHruTrbr5iTXCdD2aTAYTg6xzRmykxoX1My4xGuyCDa7
	 FQjtFVo7YAjb6PH1YvxPYagKq6ZlBt4u2W3LgAfPrnKxRQhZT9JrM9JGs950Lqf4sclEM
	 vkuKDPsduK47BdfCZ3+22Bbw0Dm8zd4dfr36fhwD/YrPsAaWz2wusJVgfchT2rLCeWA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F14BD1F000D9;
	Mon, 28 Dec 2026 17:10:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798477814;
	bh=EFoe4oY6N/xwYWyf7hz+2PTW234IaMX4exnBTywCuiE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=CdqRpefrpHP8WlgJCuB9gBz+UPhCLA7z44u4E9SIKbIbZ7dstLjodzFygFd9fRMRe
	 FdklPcdNDDVPxlByK6fYWvPhDzjnIZxEWGMAAaxbCjDri3uKMurfEhPSiHZ1krR02k
	 jCSkCWBoO3mRQRvyK8r+GhuciCz7sKl85LReVRk7v/2NtjCdawQblpY/wKUq9cmEyl
	 5bKSfLhCPyJZ8cZtHIY8UOmiTarQaqwTAT8LRkEea6EsV7cqEgF1FbPlmMQFxlMPFd
	 aDs73vMqggfIF5ObyAg1UT3di+TCHEFjxmkJuBkeMFqHd+WSpi+VWG1Hbr51SCrnrn
	 0fqzEBk2xLQjg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5108458401;
	Mon, 28 Dec 2026 17:10:13 +0000 (UTC)
From: Tom Fitzhenry via B4 Relay <devnull+tom.tom-fitzhenry.me.uk@kernel.org>
Date: Tue, 29 Dec 2026 04:07:17 +1100
Subject: [PATCH] arm64: dts: rockchip: rk3588-quartzpro64: enable HDMI RX
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-rk3588-quartzpro64-hdmirx-v1-1-42772940c395@tom-fitzhenry.me.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6CQAyF4VchXdPEzuBk8FWICy5VKpFLBwyB8
 O6MmrP6FuffIbAKB7glOyh/JMjQR1CaQN2W/ZNRmmgwF+PIGI/a2av3OC2lztuog8uwbd6iK5I
 jl8XlliqI/1H5IeuvXdz/Dkv14nr+BuE4ToMslI59AAAA
X-Change-ID: 20261228-rk3588-quartzpro64-hdmirx-16164646931b
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openssh-sha256; t=1798477808; l=1484;
 i=tom@tom-fitzhenry.me.uk; h=from:subject:message-id;
 bh=BC0Mbs9pF/Y5iSOpZ00OnwUsoiA3ggD+q/GMrI2rQgM=;
 b=U1NIU0lHAAAAAQAAAEoAAAAac2stc3NoLWVkMjU1MTlAb3BlbnNzaC5jb20AAAAgDXehCuTKA
 LHgb0dV4iN0i0u2llSZLYgKMx+YPQY94aMAAAAEc3NoOgAAAAZwYXRhdHQAAAAAAAAABnNoYTUx
 MgAAAGcAAAAac2stc3NoLWVkMjU1MTlAb3BlbnNzaC5jb20AAABAw/Zm/GSbZ2lECaxNqyS3t4s
 p3TVwXwodIgxn5Ffgmorm3f5Pa1enEyJLwNEuz3wcQsj8g+XlEr65NUv0TMCSDQEAAPOJ
X-Developer-Key: i=tom@tom-fitzhenry.me.uk; a=openssh;
 fpr=SHA256:iW7ZhkItpYkdkVqq2vhEns5lEAcinyFe0f7Wyyt9NdA
X-Endpoint-Received: by B4 Relay for tom@tom-fitzhenry.me.uk/default with
 auth_id=2025
X-Original-From: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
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
Reply-To: tom@tom-fitzhenry.me.uk
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>

Enable the HDMI RX controller, its CMA reserve pool, and the
HDMIIRX_DET_L HPD GPIO (GPIO2_B5) on the Pine64 QuartzPro64.

Signed-off-by: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
---
Reviewed and formatted with Gemini; tested on a Pine64 QuartzPro64.
---
 arch/arm64/boot/dts/rockchip/rk3588-quartzpro64.dts | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-quartzpro64.dts b/arch/arm64/boot/dts/rockchip/rk3588-quartzpro64.dts
index b2336c36da01..855f8f3fee72 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-quartzpro64.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-quartzpro64.dts
@@ -291,6 +291,18 @@ &gpu {
 	status = "okay";
 };
 
+&hdmi_receiver {
+	hpd-gpios = <&gpio2 RK_PB5 GPIO_ACTIVE_LOW>;
+	pinctrl-names = "default";
+	pinctrl-0 = <&hdmim1_rx_cec &hdmim1_rx_hpdin &hdmim1_rx_scl
+		     &hdmim1_rx_sda &hdmirx_det>;
+	status = "okay";
+};
+
+&hdmi_receiver_cma {
+	status = "okay";
+};
+
 &i2c2 {
 	status = "okay";
 
@@ -352,6 +364,12 @@ &pd_gpu {
 };
 
 &pinctrl {
+	hdmirx {
+		hdmirx_det: hdmirx-det {
+			rockchip,pins = <2 RK_PB5 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+	};
+
 	hym8563 {
 		hym8563_int: hym8563-int {
 			rockchip,pins = <0 RK_PD4 RK_FUNC_GPIO &pcfg_pull_up>;

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261228-rk3588-quartzpro64-hdmirx-16164646931b

Best regards,
--  
Tom Fitzhenry <tom@tom-fitzhenry.me.uk>



