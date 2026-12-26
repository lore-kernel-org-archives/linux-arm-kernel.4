Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478F7606A320
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 04:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JpycfqmX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xsm188Eq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cGodelc2QhSoXKaEQeRQbozd9dxbuGAEviYJKNd6y4o=; b=JpycfqmXeXo64C32yxlrsxfAn+
	64g7OxJtqCnmajsvozsUsGz1+/wSgRzL1Yt2zOlV5vtRX/JTUAQGwKDICZl7o17iC3ZBSq1LFcycS
	il7hBJdFjxgc0yHkURxsrd6IdxFopF7KeSOq+wFYQSq/rkK9Jqo9gfeWl+6vuj7eN4bJ4Li0UaYb8
	CZPwrCVyDXNNASCTaYErvp5QcZaI7m+bM7rk40l1Y6P9rPLFKT9Z0XChCd00zaHvVec4xBPTapVe/
	FZrdFOdUzPMhRpHrDZL0U6SNwe0SOs+RDgynCo0n0faZI7vKSaUNox9EWN9YU73Ni95mruknUEHMp
	GBsTa/bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJoe-0000000H01E-1MjK;
	Sat, 26 Dec 2026 04:55:36 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJoc-0000000Gzzs-27er;
	Sat, 26 Dec 2026 04:55:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E2092443D9;
	Sat, 26 Dec 2026 04:55:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798260933;
	b=vUx0lx+Fcec5g6opzVVovaKoDlmCx8WKll3XZ7Sqb4XLJyMARLTnHCzWP9i3c38wIpbk
	 Q6erzn6z1RcK5ClSdP5vZnCoDQYPYMQfIR14yzU6Ven+BMXHojPeNLHv5UqKO+sv4awha
	 AR1UJ6I4/Cf3Hxohj7GzjWd9HS9qzCecNlfYz2NqGrsPvs8sC0YFdAGfczbkbHd9s/EkC
	 P3Ov3NFHqKch3WGC5nxK2kUm5Vg4rzYC7ErarOzGK4t8LOKw7/JARgkzyy/KjtHKED3Qq
	 CFnNYTJLpb9zuGFxUtCgPHEGqosNpJRRYdj0kEp6rAUYm5V0//L/3m/JmL4+X9IcuQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798260933;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cGodelc2QhSoXKaEQeRQbozd9dxbuGAEviYJKNd6y4o=;
	b=T6mfJBXlGZj+DGl6zsjAaq1Gg+ti/ix5CTrXDeQzMrCydmKkMdY4QNKUBvp5eQDDvYr1
	 qyXJVbs89+kqxKijkebhOGhtjEa5Cr4WbGiKfazMg/S7Edg77U9v8RwmfnMZyWjn2iz2P
	 eID6b4bFmNBDtPoqw8k0Kl/0IX7bQ/FHekCycJ3CBQ1K+PvYIh8M8XniE3AiTd2rFwh5Z
	 ydBQ5M1599v2hHYHj4p4r4KauwUrD4K1abVoVwxw4MY7CzyZiUbEfrFUU3t5smQDMa9sZ
	 AUKiCwR3Xk4egRwiGyBOFqSLgGTMbzMNKbBT5a/Y2PftqY/AhWu2C7zzUBCuJstsV9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 194061F000DA;
	Sat, 26 Dec 2026 04:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798260933;
	bh=cGodelc2QhSoXKaEQeRQbozd9dxbuGAEviYJKNd6y4o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Xsm188EqgbjKBaOkyPTaORnR5IFqIa4IpZwlM+8sXGA72mM7LAfbHWC53H1dgnX2T
	 JoEuMTLmqG+PdyTzPDaeEYupx6A3Oy49Fmy9QVknO8rkHj252N2TEU7Vrp4UdwrRLM
	 P8cWJJ+tvJDaVEGEmn0ljXp3NQs/dtNG1Nr/KI7sPz9JMzvUmlyzumh+ht+FecCvEh
	 9I4+WPlr7yUgHAQri5Yrz/K515OEsUSFjLqq7YZO0BN5ZAtdKth250GBvkFjJadef4
	 QMs1LeA8DlOFUw/5lIU1GOLkuQuOayspFCA8oLg7gx7yYJUFypR999rk+po9kwQ0Hm
	 gzP47z8bz+vEA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 96B2D57B3B;
	Sat, 26 Dec 2026 04:55:32 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Sat, 26 Dec 2026 12:55:29 +0800
Subject: [PATCH v3 2/5] arm64: dts: rockchip: Add lid switch to Cool Pi CM5
 GenBook
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-b4-coolpi-genbook-dts-v3-2-b3988bb49215@vip.qq.com>
References: <20261226-b4-coolpi-genbook-dts-v3-0-b3988bb49215@vip.qq.com>
In-Reply-To: <20261226-b4-coolpi-genbook-dts-v3-0-b3988bb49215@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Andy Yan <andyshrk@163.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798260929; l=1908;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=EOYyTt3RyqPns7gt3bQT5rGRJ83BxI0uweP+IMt9TVE=;
 b=/gjvTlmJc305aq8G9mgYQAlrgS4Tvqo2Y7jsri559ALGZJITfCkXat04OJdfjCWAc2XvL3A9q
 yL3OMS7zX8nCslBaQ6jdyqfdncOD1QiBKMBfTFg1iX0lCn97YQwSIg0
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

Describe the Hall-effect lid switch on the Cool Pi CM5 GenBook carrier
board using gpio-keys.  The sensor is wired to GPIO0_PB0 (active-low)
with internal pull-up, 20 ms debounce, EV_SW / SW_LID reporting, and
wakeup-source with wakeup-event-action = <EV_ACT_DEASSERTED> (matching
rk3399-pinebook-pro.dts and rk3566-pinenote.dtsi so opening the lid
wakes the laptop while closing it does not).

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 .../dts/rockchip/rk3588-coolpi-cm5-genbook.dts     | 24 ++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
index 37d7b82ad..66e641d99 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
@@ -6,6 +6,8 @@
 
 /dts-v1/;
 
+#include <dt-bindings/input/gpio-keys.h>
+#include <dt-bindings/input/input.h>
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/soc/rockchip,vop2.h>
 #include "rk3588-coolpi-cm5.dtsi"
@@ -36,6 +38,22 @@ charger: dc-charger {
 		gpios = <&gpio1 RK_PC0 GPIO_ACTIVE_LOW>;
 	};
 
+	gpio-keys {
+		compatible = "gpio-keys";
+		pinctrl-names = "default";
+		pinctrl-0 = <&lid_pin>;
+
+		switch-lid {
+			debounce-interval = <20>;
+			gpios = <&gpio0 RK_PB0 GPIO_ACTIVE_LOW>;
+			label = "Lid";
+			linux,code = <SW_LID>;
+			linux,input-type = <EV_SW>;
+			wakeup-event-action = <EV_ACT_DEASSERTED>;
+			wakeup-source;
+		};
+	};
+
 	hdmi-con {
 		compatible = "hdmi-connector";
 		type = "a";
@@ -296,6 +314,12 @@ bl_en: bl-en {
 		};
 	};
 
+	lid {
+		lid_pin: lid-pin {
+			rockchip,pins = <0 RK_PB0 RK_FUNC_GPIO &pcfg_pull_up>;
+		};
+	};
+
 	usb {
 		usb_pwren: usb-pwren {
 			rockchip,pins = <1 RK_PD5 RK_FUNC_GPIO &pcfg_pull_up>;

-- 
Git-157)



