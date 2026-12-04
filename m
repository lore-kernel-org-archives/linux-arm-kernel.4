Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED79606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 17:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mm/jvHqS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2zF66Dq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T335nqIEJtBjASRuQPdjEQD7SCRSBJ+wKGGMpIizaIo=; b=mm/jvHqSqOU+On
	i71eLTo9wK2Pu7QI97iKBXMOZtmXSX8C218VvYhAK8SeASliTP26gu0XnYnCc5zAZ4XNGtUhpismo
	wJiNCdRymUP2Wyjxh4H5RZC6peOznPcMi88EBqry8MRzFN+UxrkOvFMuA3pfGzx+mMhSk5uwgt+i+
	m1472XyPm9049QQL66xOFConXleqyYVCyt3ntv1IzH65FSHLl+I8dsT8AkK9o5WhezaeGeWaaAuRk
	eaj8dtASDqmQeDyoUPsbTQwziONLn7nZ2Bl/UeN8J280PzbcjAQB/80wrBZrYYzNf4+kGaAsbCjLM
	Th6LI7fe20PoI/XZKtgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWr8-000000011UN-1QEU;
	Fri, 04 Dec 2026 17:13:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWr2-000000011SS-1RRM
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:13:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C6508623A6;
	Fri,  4 Dec 2026 17:13:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91D241F00A10;
	Fri,  4 Dec 2026 17:13:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404431;
	bh=T335nqIEJtBjASRuQPdjEQD7SCRSBJ+wKGGMpIizaIo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H2zF66Dqh+oXrnwEnKoAKH+lLifETrRM3BsXGBI6ENOXLjwpG6sg+BTv39ka18P7G
	 MyQ/xUYNtenmFpXZWHh+56bSJI6pettGOX0fWxWUvAVLRbmdQuDk7cpOPAmjIZybWd
	 T9RqBUdLMXrLV/fdZFB184BOdb69vwNkHy00VhguV67plRfJjpj3ht7Iv7ypiMRzdI
	 vAtcPu4pe5b7b+hruWwKApbWEabCG/o5RbCRZWaEb0Ze1oPTgO+G5SqGJEhMYbVIlv
	 TzDkjyUF4XjdhFaIzLZO7qg0VOkT2khjhtOBZ1gxoJjCi4mNgcz2r0fqlaMICg52Tm
	 ynQR/EIHJgaGQ==
From: Chen-Yu Tsai <wens@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	=?UTF-8?q?Ond=C5=99ej=20Jirman?= <megi@xff.cz>,
	=?UTF-8?q?Cl=C3=A9ment=20P=C3=A9ron?= <peron.clem@gmail.com>,
	Jagan Teki <jagan@edgeble.ai>
Subject: [PATCH 6/9] arm64: dts: allwinner: h6: orangepi: Add cpu-supply to all CPU cores
Date: Sat,  5 Dec 2026 01:12:56 +0800
Message-ID: <20261204171319.745792-7-wens@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204171319.745792-1-wens@kernel.org>
References: <20261204171319.745792-1-wens@kernel.org>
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

All four Cortex-A53 cores on the Allwinner H6 share the same VDD-CPU
supply (AXP805 DCDCA+DCDCB). Add cpu-supply to cpu1 through cpu3 in
sun50i-h6-orangepi.dtsi so every core describes its power supply.

Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
all four DTBs only add cpu-supply referencing dcdca on cpu1-cpu3.

This patch and commit message were drafted by Antigravity (AI coding
assistant) based on the board schematics and user direction.

Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 .../arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
index fbf881ccaadc..f77a6c496a75 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
@@ -74,6 +74,18 @@ &cpu0 {
 	cpu-supply = <&reg_dcdca>;
 };
 
+&cpu1 {
+	cpu-supply = <&reg_dcdca>;
+};
+
+&cpu2 {
+	cpu-supply = <&reg_dcdca>;
+};
+
+&cpu3 {
+	cpu-supply = <&reg_dcdca>;
+};
+
 &de {
 	status = "okay";
 };
-- 
2.47.3


