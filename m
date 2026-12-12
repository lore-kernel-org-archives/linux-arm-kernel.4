Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 898FF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 14:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lFmwb4+P;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNLz5WUH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bTMXM5ADn3rUW4WohsnRCov/DKuhicjofFyNNS9vNnw=; b=lFmwb4+PEY138n+WmpglC8iPJ5
	YTBWo64VFFC8kC9dqvx9KyCk59OG7fRa5+2v3zTcSzIDime7IIgK4qyI5g9MtV08C1EUOfew+Xl4J
	JCZypBvsC6Ekx551TtRgmkvM1Vix8vpXyIIu0IdgwU4XYCMEx+Dcl6dNtMS/I7giRbsJw+gwW7xze
	h1jisvpsE+GpkVHRJLtGVKUsyAa3tAxLAiP2OuDuL2qHKi0jgD6PWBw2mgH1/YqT9bpXW+E4befrn
	/nTwSGxpKRQi0fomkxVmvWD4TDTfpsUUXPUpyDLWGNPyOI6cQ6cM/tOJXZ5PKfgko3lcd7WNgTLu7
	onYQwSGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcO2l-00000003ARV-2GwK;
	Sat, 12 Dec 2026 14:25:47 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcO2U-00000003AIB-1Hcx;
	Sat, 12 Dec 2026 14:25:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BA8C243CF6;
	Sat, 12 Dec 2026 14:25:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797085529;
	b=DN3NQsv1FJSPHlarbaQnQ4VO/Vtc4rB6fMCcDoJH0QWWNbLhot1YqxSZzapMmnCU9A6U
	 TOEZi97j34/nf38OFZm/CA7fAxDPQaO3ZvBOxJowlytfYQJVVabS2pNoEI9c51Sbxgrti
	 Ci/PpaSO+oSgtalAS8iiEYOdtcImiXket/TzSWH5QYwT2JPvCSvWwFKzs8V8sbsfaXgCs
	 Ml2a5+7Zid+bf6w9BkP8Ya9W1Vu/Uhxkrl3wghiCgajKc2aKpsHSRPLO+eZ5reVGTrEoZ
	 ifVqThE2qORKGv6xBp2jkMmnztPrQxPEEIFjcZX3Us1vV5HDuF8UTk/JkiCFKXF42cQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797085529;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bTMXM5ADn3rUW4WohsnRCov/DKuhicjofFyNNS9vNnw=;
	b=Lnti/dRIvXhUFO4gwviIZwkSO3dWEMqkStUoha35j+FM3YAWNhFssF5YUZVbvfUCj7HC
	 /mTFdIOBVYudWohwyD+zVwHrk2B/2W4A7UBmdYLDyxOGnYnvQiYLuLJjM4HRJaCUTrPsM
	 d2GO4OY1740lXJX03zRvhp+WBZiCEyzm/hY+OcZXTV7lgIviK1SOtJkn4q1U/zs2UorIr
	 qHenJjct30/tua4umepg8tdvbgST+3WgrL3a1mLlZla7yp91g83T2iHjtr4UlkvGW1sEj
	 xDC2fJZrCjTfe0yDdZJxLnLwbIboQWx2aM4zVm1G/S2ZluQb0MHzqPWoixaAM3pJZxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D56F1F01562;
	Sat, 12 Dec 2026 14:25:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797085529;
	bh=bTMXM5ADn3rUW4WohsnRCov/DKuhicjofFyNNS9vNnw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jNLz5WUHWg0UQOiGi9ILN+OKvPuRp+CkC6JG8q4HD9tUgNtDVRWXKQS70gPj1nSVB
	 tSMphlJ1OR/fmMpos9vbuvCj/SxOH5YsF10lATR8dsNqn32mxlGkkm0YGSb98TdNVO
	 0X394AGQS9z3JDWqBL5E2Rj9DP0GzOHj4RuFxO0mWU23j2/XSIbzET81TTIZSpE0zH
	 NJ28480TQp/pZ8oQkyny1BRs8/f9CzeyHnrd5X8rWomVdS1WVJY35dW1pnCKOkjNfk
	 8QO51cb8u5G80EYcaAIc0RnzKcyhsCj7YndulxQ1b7VOCJwAVFWEsNxPFlJ3HuCacf
	 Hu7e2VQcK5P+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8C28C52F09;
	Sat, 12 Dec 2026 14:25:28 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 15:25:00 +0100
Subject: [PATCH v5 3/3] arm64: dts: rockchip: enable hdmi sound on
 rk3588-h96-max-v58
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-dw-hdmi-qp-bridge_attach-v5-3-7cd2428bc15c@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797085527; l=1017;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=AM73d1waMpm9rM0w1rm4G6kzqGK4F9Y6gt9LHrnxAlg=;
 b=wSIJRFfmdw/wVi9z4ZtKvT7Az93eqIRZelLLKYhJ+bTCvEPknXcr1ly64Me0QorgvnHd/oC5c
 iFSLK7i92xFAr0ctX8lVduhZl0rREAeJgEtisKhzzfsMtAaelp4xR8+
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

Tested-by: Viktor Oreshkin <imselfish@stek29.rocks>
Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
index 437e89c3a8a52..5d1c45a080f6e 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
@@ -229,6 +229,10 @@ hdmi0_out_con: endpoint {
 	};
 };
 
+&hdmi0_sound {
+	status = "okay";
+};
+
 /* HDMI DDC bus fails on this board if Schmitt trigger is enabled on scl */
 &hdmim0_tx0_scl {
 	rockchip,pins = <4 RK_PB7 5 &pcfg_pull_none_drv_level_5_no_smt>;
@@ -294,6 +298,10 @@ hym8563: rtc@51 {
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



