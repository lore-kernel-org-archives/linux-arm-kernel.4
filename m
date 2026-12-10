Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6316F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 20:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SgV2gNvQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OO29oUm6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KkTWJXO/bVcUZ/07o5Y6uokTv5umgdK/FnL86qQ3Eqs=; b=SgV2gNvQtWKqmUQnKrxqDi/x1g
	MOll6Ohrv47F8BaXhFngTs2UGZHrL1/R0S+6WuwVgCenmskzhc6lk8Amc1vVvyTk4Trt3MgJ+cfbT
	VQKevXFPowknuXXDd258lbj0UYSg1YHKcevFBxu6PTIV51pj9g0AEbMqEPptMDjVHhok6HMXWzXXr
	wqtr6iyrafWxVG3PNtO6ZkgdSBiclDC408jsw3oeJe0QYh4oIst9Nzna2aWOxRL4Q1t53S8wen9tj
	lSWHDeHgETres4joyxE9PC5KDPjrOt7ERla2uloUR8boIty6nGWLPkLpD7vz5lD2u2GG9Rz6d+k7m
	4c21QAvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblEw-0000000GcQW-1eia;
	Thu, 10 Dec 2026 20:59:46 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblEk-0000000GcIL-42BZ;
	Thu, 10 Dec 2026 20:59:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7EE2F41B5D;
	Thu, 10 Dec 2026 20:59:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796936374;
	b=A4TI4w+Ljzcvgd+/hdRZq5yEHCY8Uz+LMGBCPwL15aafbv5GDJwXccMhQxLnmR1mIwJF
	 p+4mRCMVSZ/nYt8r2j4mufvuGMSoM0WZd3cNH6jo8itWDU49tp/D3uirivpF3cAzvscg+
	 bapb4V3gi/Z1kb/1s8L05fkHyjrRfDBzAk1tLl8U3tAMtXBY+IlMhtHSM4HTroOKDkiWq
	 j2Vnv3ffu9s1miebdGxmimVux3gJXtSvAvU47M/yRkZHSRGEA5eXkboqUU9kUl01ri3hf
	 UCyk4JC2+1CcFFndZhpEMyJ80sE4uZqKryTA1Jxc/8J42tDpZA8pzA/2I24TCz/Ik3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796936374;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KkTWJXO/bVcUZ/07o5Y6uokTv5umgdK/FnL86qQ3Eqs=;
	b=v89NkPLbywE9x6RIhNCkYQANzWrMS4LZP5WgRdJF7GJ44YEzKffths4N4iUg3xaHKThm
	 MzA+Rfe2T2DyaNPeJ825mmAPp82AhzY4o2ouPEaKC9HKvSuxrdOi8XNsi+44AI2zHgJIL
	 qQKVPNp7e9VHD2rEHagmW0mMysU6OcK8oeA1aeBo4//5NLO199yl7nSDTmBRB3ruNOufv
	 6gdYDyEAQcOP3TU53cGsdqbn9ixAiJxZZ2E+JqgiZm0ZeMuSTU7IhmE1REHC54WcORUbH
	 RY1Jxg0gHXf3UIw4ty+PqVYYNPIZE0taEyyZ3dw9AzASBTmgK/84CZej+7xVyomWSxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 86FBE1F00A10;
	Thu, 10 Dec 2026 20:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936374;
	bh=KkTWJXO/bVcUZ/07o5Y6uokTv5umgdK/FnL86qQ3Eqs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OO29oUm63ZNQUvjV2j7ck/kzEAcpb+C68UOVZHePnhPjccNk2sZPqddHpENanSLQa
	 OPljP00M1DH7Whovh+oNVRg/55/StdgU0CwNUNdHHKRydBfQP0RYllMUBE+4d2VAKb
	 +YB9rKD0GR6e9LPQFxaWiDcC6WiduKNzwnNkY/2P2z0xx+csqv0wqKD5W+YlTMAWxI
	 qRWdR4/bcxtpYYU88paS0+wyGW7zMsGpG6W8WIdteyFAfzw6DXNqLaESuADXHAUU2j
	 w469zYnjtEjBlpTqGjW3YQIqmproPpIt/BxkfHnwQMiYilVlLSOEzTI3MX1UbwgluL
	 TtT1IJF5UcPog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 12A6152301;
	Thu, 10 Dec 2026 20:59:33 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 21:59:12 +0100
Subject: [PATCH v4 1/2] arm64: dts: rockchip: fix hdmi ddc on
 rk3588-h96-max-v58
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-dw-hdmi-qp-bridge_attach-v4-1-f68ba87b630a@gmail.com>
References: <20261210-dw-hdmi-qp-bridge_attach-v4-0-f68ba87b630a@gmail.com>
In-Reply-To: <20261210-dw-hdmi-qp-bridge_attach-v4-0-f68ba87b630a@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>, 
 Viktor Oreshkin <imselfish@stek29.rocks>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, 
 Joachim Eastwood <joachim.eastwood@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796936372; l=1159;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=YvXG9VBoxixQtQihnZoUjUoUule8GYdTq6/jzTaaYPE=;
 b=Eym2gV41vT52BN/AYTO56rxTKXTt/GcsbPcLFRwqKsg6i4GkkBff9Cz7H4tZZU0NHLjSaIdP8
 pC81OfwHFcqBWv5TsOQ+niX5A8Xrde0BG+0yUrCyiNcPALv8oiLLWjm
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
With Schmitt trigger removed reading EDID works fine on two tested TVs.
Exactly why this is necessary for this board is not known. But there
must be some kinda design flaw and/or signal integrity issue.

Fixes: b53864811b35 ("arm64: dts: rockchip: Add H96 Max V58 TV Box based on RK3588 SoC")
Suggested-by: Viktor Oreshkin <imselfish@stek29.rocks>
Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
index e869f7ecf93ce..94fda3bbfbc69 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
@@ -229,6 +229,11 @@ hdmi0_out_con: endpoint {
 	};
 };
 
+/* HDMI DDC bus fails on this board if Schmitt trigger is enabled on scl */
+&hdmim0_tx0_scl {
+	rockchip,pins = <4 RK_PB7 5 &pcfg_pull_none_drv_level_5>;
+};
+
 &hdptxphy0 {
 	status = "okay";
 };

-- 
2.56.1



