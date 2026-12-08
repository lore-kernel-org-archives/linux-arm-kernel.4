Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D97B9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 21:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ouSec/ta;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMhu0mTI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1mvoKRXy5LMrjLQXXhB53JGouSKP8p/DWLTmgO2c+Qw=; b=ouSec/taneXRjaNi4G5JPqq/rl
	oFUYYPY6Z1OGs96KyJzl+JRyBFV0NEGKB1YHvo1IRAOMwjvjfdZ0++43FmJSv/xzA361fea2GqsI2
	OcR52B1X1zaEPFYn+HtClEn5IWcHXVgwKOaz2m4bPl+eNlBU3CWI12Q3sidYok4tEXuA08xQhwr3T
	OXAlekrzssxVcXfXELVYPromAUmlpeYYMaf+LR6HXzCNt4jmurS2DOVcVizOiu+JCnDTPHEm6CHkj
	Gpg5oT2jZd8UQVkwQRP+WASkDjk19rv2APE3StRiPNXNrM/E3E85uyuAk+xSpex6icJJKg1KfVfMK
	Kv50ttuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2iv-0000000APvi-3Z7z;
	Tue, 08 Dec 2026 21:27:45 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2im-0000000APvJ-3xbJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 21:27:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 639A460108;
	Tue,  8 Dec 2026 21:27:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC2071F00936;
	Tue,  8 Dec 2026 21:27:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765256;
	bh=1mvoKRXy5LMrjLQXXhB53JGouSKP8p/DWLTmgO2c+Qw=;
	h=From:To:Cc:Subject:Date;
	b=ZMhu0mTIRo7ttHBwoL233wUtG5z6u9Vi9S5e2rzb+SReQ45ZQUtclTo5xb84128P8
	 EtLoo2uIZCSDuLarTD5riEooQ/poT8gElj+c5vW1z0nUP4x/tWScKPcWwCewWpmJqW
	 hxMwm+j9+E4eLRvzm3H0UL9PesWAg/lzq1GlpMs9B89Lzn2LFF7lJs6E7kYfmHimvK
	 sYBBzXmMlhZVW0lMuw/deHO1ycRSW5iOQIegQ2sOrn7ofzYbE4HOcQ1wh9RTVcaJnC
	 WD5vRay5kL0p/hlKOI0zSk+YNHjl8KfE9CJgS4jWhoLKmm/1xNM9SUGTX7cOoKlAs9
	 hadqCc+EZUzeA==
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Conor Dooley <conor@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Steen Hegelund <Steen.Hegelund@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH] arm64: dts: microchip: sparx5: Drop SPI "reg-shift"
Date: Tue,  8 Dec 2026 15:27:26 -0600
Message-ID: <20261208212726.2578180-1-robh@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove "reg-shift" from the Sparx5 DesignWare SPI controller node. The
controller uses reg-io-width and num-cs, but reg-shift is not part
of the binding.

Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
 arch/arm64/boot/dts/microchip/sparx5.dtsi | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm64/boot/dts/microchip/sparx5.dtsi b/arch/arm64/boot/dts/microchip/sparx5.dtsi
index fd3311b22ebc..f4c4a6c13dcb 100644
--- a/arch/arm64/boot/dts/microchip/sparx5.dtsi
+++ b/arch/arm64/boot/dts/microchip/sparx5.dtsi
@@ -178,7 +178,6 @@ spi0: spi@600104000 {
 			reg = <0x6 0x00104000 0x40>;
 			num-cs = <16>;
 			reg-io-width = <4>;
-			reg-shift = <2>;
 			clocks = <&ahb_clk>;
 			interrupts = <GIC_SPI 13 IRQ_TYPE_LEVEL_HIGH>;
 			status = "disabled";
-- 
2.53.0


