Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 900B0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u2MOQb1X;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WNjJvoHt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ENRJcXrqPVYzCiWJUjAy3tqrb4Rs0kQzpio/NoaAF2A=; b=u2MOQb1Xzmgy2qCTcOZUOXw8Uk
	rHrT3wdy6Kz/2Q4B00qs8FvGjGosjPS9L/NKJosN6v1QFYR4bQqFq5r+Cy9usQ1KSWP3s7eRMb+r5
	1+U+mJa1U6JadTdZCpLKVocjV0VVU33uswQC5Atj7gawKYY/0rvuQ2Trxuv7ZwJaR7QfvbecfytGq
	0KaDEW7t3KmsuEuAUoGn7zcU1Rp0AYHzAeVSkijTqUZJvFwagZRyKUW5SC/cYGrS9tc+9Av2w2x2C
	ve3my+nteeXQBzad3pWV14tOiE1Yy8H9ACZP30g4CppooVo0nKlAgwjnHol3ICe3D09H9VEPVkffQ
	QZN3verA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagie-00000007YMn-30Dg;
	Mon, 07 Dec 2026 21:58:00 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagid-00000007YLr-1iAF;
	Mon, 07 Dec 2026 21:57:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2D7F64550A;
	Mon,  7 Dec 2026 21:57:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796680679;
	b=uGRmeTYJw68emhxM4L8Rv52g1koGLVfkO8kDwrzNKBkUOZfVOiPEgySHlAQYEQJN7f4y
	 gghTl7hjMxuexRTv1dtm7EGW4B2cBx8qAeb/zvph2v/uAv41zR8mRGRZ6YFBBUbINju0H
	 7/RXJ62sZxr8/avkzPWJBCZoQddcbfakfAqJMuDrFEFSkhF/VBYJ8x8nssMRDDlWUEqum
	 xywMG2RbAfmdN1FM9175fZ0rOgaff5HiBT3fnbt8mPAyMJv5eizDHws/5Xu2Ue4GXgcb+
	 Ljy7x7i2YmOZi45MiP8vQl6r8foszS3zHtF2CfDHSqi2L4i0vNWXcKX7J4rGCYgYW+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796680679;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ENRJcXrqPVYzCiWJUjAy3tqrb4Rs0kQzpio/NoaAF2A=;
	b=GZpPeEa/YZJFKrk+SaJsgwaeYcxSBoZ9UrFnk2iHKIfC3kWB4sDb1n0KDO/pOQdmB5/a
	 E04XNpWvfQJRyn3ptMKgrUiPid7EF3XiDhJkbGj9QpjDgHJAPEaDEXX1tIZB7zjsORKi7
	 CDYqdtIjWqnw4Ls27MptfYcBuA3M5okerN2eJOICuMZE21H7zuvdRG0AKjAqn4ura9v7s
	 MUJiRVmBrFjJeGrtaIlhqv3z1xBT0GmzbquHdqwD9FotkolS6fxqlDcGmi7ObyxpE/0WW
	 ArCirFTl70khAzAWg8UlDak2lwDzh3qxmgMsknLGbjVumMsXPmHYT8hUt7s/hXGv2rg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 74D6E1F00A06;
	Mon,  7 Dec 2026 21:57:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680679;
	bh=ENRJcXrqPVYzCiWJUjAy3tqrb4Rs0kQzpio/NoaAF2A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WNjJvoHtYoQNM1UNy1LyRtMQ602L1VRgAnkbJVboMFOlASQlQWhEwkyUDd1JecRnu
	 4XWisbatnn4JB9EKNl2CSEyxfxOe9pKLlCRrmK+FNyu90ce5hz2h6sq1ihyZaH17r5
	 hKuR6PI+e7GkV6UIkQnAOi0wnrYZ4k2AqJe16GyDqu4uPihwwc3jsyB9MY0Jbqx7yi
	 g99Y2ATQrWtpsdBqIIt1htoYEj0yY/NFee5SUKeBw7YOolSIzkFvhEPNjJ8MkNHwro
	 3XiTnjq2+/my3PEYihZ1LDMYE6qR79bfqQOD4+kvC3+KTwer7vkon+TWxd+dZ7s95w
	 bpPNlBXn7ku6A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F23B450F3F;
	Mon,  7 Dec 2026 21:57:57 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 22:57:16 +0100
Subject: [PATCH v3 2/2] arm64: dts: rockchip: enable hdmi sound on
 rk3588-h96-max-v58
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-dw-hdmi-qp-bridge_attach-v3-2-088dda295def@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796680677; l=838;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=R3z6i01cu6WfJ7R7lp0y+1wcsQIfMIjda41icKlzC7Q=;
 b=BN8fQ9yAwAIb+Gx2DnCp88z5w+3BXHOFwnDPTOZILJhCZ1vp9MvgX3aY6TM3H3pwDkzXrBRAe
 ZXdbOto2IPpBQq201yzO+wTaOovK8JFbng1XlPJmgPidlPVLvL8geid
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

Enable hdmi0_sound and i2s5_8ch to get sound over HDMI.

Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
index 8833d04480da5..ad0733aebbba3 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
@@ -229,6 +229,10 @@ hdmi0_out_con: endpoint {
 	};
 };
 
+&hdmi0_sound {
+	status = "okay";
+};
+
 &hdptxphy0 {
 	status = "okay";
 };
@@ -289,6 +293,10 @@ hym8563: rtc@51 {
 	};
 };
 
+&i2s5_8ch {
+	status = "okay";
+};
+
 &gmac1 {
 	clock_in_out = "output";
 	phy-handle = <&rgmii_phy1>;

-- 
2.56.1



