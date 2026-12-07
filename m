Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4B7606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kLlil7+g;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ec1OA/Rm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9OCC2YIKFes/6EkVO+/r+cAw+FDaIpoCd+F+w17xGLo=; b=kLlil7+ga2dJ7462RAHDArGB1X
	jeW3BDgWaAehU3I221AaKhpm1WqzyW5cjQGkzTY656XTVtPicNXNv38iaPGW/cBmBKwtsSmOukkbm
	WOFoo/6wL5beDB+th2k+7zXPHa2fhIUpGPO9ou5gW4s0gWUauGu1ahMq7BiwZcNx5FH803oYelzh3
	lHjBf5BNAKEJxGu7hL382eQaZLyPMGYnQbELDW5Obc16pP9Cd3J5C6fVmdQZ8DpUDDud4RnRgrexr
	hsYdOccNeLpwkm7R01mGzEZN2HV9PSQokrclF+SLaPrJLkt4jLSuHQjCSjQ3vrp3KC+OJ/8YnO0ff
	BV2cfycg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagie-00000007YMx-3TMm;
	Mon, 07 Dec 2026 21:58:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagid-00000007YLq-22Cd;
	Mon, 07 Dec 2026 21:57:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E1EE143776;
	Mon,  7 Dec 2026 21:57:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796680678;
	b=G7RhkvHppsOZ5jsiyMuK6iEi4TgHv1IkDAiM3yfCxLgOc6vyPGzlarFEUaPyUBMx/7Al
	 MHabNDUAnxQ3fukepIqni/tQ858IFTG7FP7k7dfYM+E6wD10JK/5jppo37UvNQFZHWbfH
	 dr8elgB9rn4bOZVmR5TZFovdCCPsAL5yNPvt+nVHI75dSEnQ9mYSOEfDSRwrNjNf369yV
	 kvNYewA1dodvWmd+ZuGeK2oB8HFk4jVSJ8st3V5f4MdXP8ObNkN3gJ4uRERxIu+3BVjTF
	 iY7YiLakWR8nvGRBqLk+QEfxMuxP+ElOUC2k/7xBrQk/JJZ70oKN5XtIYy1vpks4Lew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796680678;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9OCC2YIKFes/6EkVO+/r+cAw+FDaIpoCd+F+w17xGLo=;
	b=NOUkME4p3n1RXmqHf3PcnkTBdh31Hg6EY6+qAcnWpbZ0OjtZhE3i3/54ebl4HKWvdrHm
	 oSqJuWGpfmAoFORRIvN18/OoFDpv9+ErYNnO5rGTOh5Kep34jFexYXHjyGBZWz3rDmWAS
	 8T7GubRTYBrjMtgfmvGiIY+DNo9DcG6vQZrI0eWZdRlel2n+p5P+2Nd2pVz6PBqxWnT3h
	 jT9b1HH+JRd5Q2PjAj1SVyv28kXDaYuJxLT9yDFMOebzs9L+LDqSqbuoh8exXg47cbDGT
	 2MUCAYAxjVaBqGEwLvDNFAvJxM4Jz/sboa/iFcjaFVRU8lXp7+6THKV3qT/g8Km0R5w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 48F9B1F00A04;
	Mon,  7 Dec 2026 21:57:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680678;
	bh=9OCC2YIKFes/6EkVO+/r+cAw+FDaIpoCd+F+w17xGLo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ec1OA/Rm0Quib8pBqKp7E08gGM4aNGIEuRGtrxGuDF26Vl3L6aKa+N8l9B+XZDoSW
	 /lU9UkEdExUer/43Mv0HqzHZcECQP+rkl1oUnRkNPezJLG9TR55QbhIOBemfjdFqzm
	 UxZhWOOJy14DAkJp7C3WYrlBts3ZnQ1SivykZuVTSnoCwNMxQL9F+3j2H6AvgPze1J
	 yyBaqWG27XGdHDsKjKMT1Jz3nm9bv7FkNBxenXQfxURCXh1p4OrbmjFtHoLaV7p+Nz
	 +hcJqq8OIv0HSdGkBLy9O9aR7ooIHRHsFA5raScePyuIbXonezzeeLCf2Akg+LTDrq
	 jTU1HkpoEhefg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C62CE50F32;
	Mon,  7 Dec 2026 21:57:57 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 22:57:15 +0100
Subject: [PATCH v3 1/2] arm64: dts: rockchip: fix hdmi ddc on
 rk3588-h96-max-v58
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-dw-hdmi-qp-bridge_attach-v3-1-088dda295def@gmail.com>
References: <20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com>
In-Reply-To: <20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>, 
 Viktor Oreshkin <imselfish@stek29.rocks>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, 
 Joachim Eastwood <joachim.eastwood@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796680676; l=1223;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=D+PA1ucHCPIbbLcTZWRrR97EKL2p8oPOO8tOdskWUKE=;
 b=LdTApzJVWTt0B+bUT4ZTlYjrOD9SyM9X4mhdXiGrS554p6uXt1VJ7r5Wmxw50TtyYB5ZXkSqN
 I2X1En73m8wC/AbD3NG2sD5hLuI6yWoWc4OLFhWPvvePKXPimmnJjKR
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

Fix HDMI EDID reading by enabling pull-ups on DDC SCL and SDA pins. With
pull-ups enabled reading EDID works fine on two tested TVs. Exactly why
this is necessary for this board is not known. But there must be some
kinda design flaw.

Fixes: b53864811b35 ("arm64: dts: rockchip: Add H96 Max V58 TV Box based on RK3588 SoC")
Suggested-by: Viktor Oreshkin <imselfish@stek29.rocks>
Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
index e869f7ecf93ce..8833d04480da5 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
@@ -348,6 +348,14 @@ hdmi {
 		hdmi0_tx_on_h: hdmi0-tx-on-h {
 			rockchip,pins = <4 RK_PB1 RK_FUNC_GPIO &pcfg_pull_none>;
 		};
+
+		hdmim0_tx0_scl: hdmim0-tx0-scl {
+			rockchip,pins = <4 RK_PB7 5 &pcfg_pull_up_drv_level_5>;
+		};
+
+		hdmim0_tx0_sda: hdmim0-tx0-sda {
+			rockchip,pins = <4 RK_PC0 5 &pcfg_pull_up_drv_level_1>;
+		};
 	};
 
 	hym8563 {

-- 
2.56.1



