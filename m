Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07291606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vyug9bK7;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=lxWoFGCf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0kM6kMT0O0qa7RteENv1sJhTuNX+074YwdO90txgTYQ=; b=vyug9bK7fWxs9e
	eV+Oakio9k0DND+5fY6VtwoMzIUcSW/mstYl0lWwETVeR/9g/4/qA6KQG8ArJbAszTVFfgvvBea2E
	lHgqHsu3eoPOgkfpfRdroqGXcF6CipTvGJrDfAwG5B6c0JNWYtrhgDAhrULL/NIo8jYI+00t5LqBo
	egLwiwLrQAmZPiLRAEzJKuOoQXTTbxPo8YtRzJLgE+fvaRbQi8MtvqnUbtSEmJwx0FeduqDwfiRjf
	RTdsg1bnVBk2pakd8SyuqoZ6/wKOjZxKt78B3XQAVp2tAWWalYGQRuKC67RRdqSPCjunCaWJFdIu4
	ObWl9nY0qFUegopsME0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf6S-0000000FVm8-0dO5;
	Thu, 10 Dec 2026 14:26:36 +0000
Received: from mail.fris.de ([116.203.77.234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf6G-0000000FVW0-1KUZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:26:29 +0000
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796912781;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0kM6kMT0O0qa7RteENv1sJhTuNX+074YwdO90txgTYQ=;
	b=lxWoFGCfkXiHeG3CBnBq5rDxLHmaTjUKq9BNAOzyjahIP//gn1rnPiTJeXRFonbP2F2sZx
	zdoBIytanfA/JtjUGLn/1AVRjktmVGm5HVOztZzKK1PUFnCVVWvJ/s0Jx7mwwjt+vC44Lb
	wawaOGQsKmJXwRuLNsZADexaKQxhv1/O2Q60xGq7N4RK9EXaY3zrqc2dieHZ+++hRuqrpd
	lmOvJyOqhM3IOcy7Vt9SkEYj0skFrspR4LzwtG6NAIoqKmY3mnKj0zZHQxHocJZuRwtUZM
	11YKOqn8HHHurgNXNSI68AMDS0JRYn6AHnQtneD6VXB98nOKxp6lQG6GJ+0qFA==
Date: Thu, 10 Dec 2026 15:26:01 +0100
Subject: [PATCH v2 5/5] arm64: dts: imx8mp-kontron: Run eMMC at 200 MHz in
 HS400 mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v2-5-75a389055afc@kontron.com>
References: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
In-Reply-To: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Frieder Schrempf <frieder.schrempf@kontron.de>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1387;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=d81nR9gZz7Y/1mqNUouCrxNDSa5Bzc1nBxqD+Kys3to=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtqW9eOFc8kv37zkUiL2eWYppVycmK2KpNF56EfjVWrd
 u1yldzWUcrCIMbFICumyCLFb/Ha1izWR/5YdRTMHFYmkCEMXJwCMJHqEwz/k8z/Sc7SO7isfonK
 asc40fIT26/vL8ky/pgUe3TyeY5PWxgZertmSgl7GVWd/LzNqdbbYim74vkpRULeL8W38BsINfG
 wAgA=
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062624_522554_9ABFF753 
X-CRM114-Status: GOOD (  10.03  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frieder Schrempf <frieder.schrempf@kontron.de>

The USDHC1 root clock is left at its default of 200 MHz. In HS400
(DDR) mode the driver divides it by two, so the eMMC bus only runs at
100 MHz instead of 200 MHz.

Assign 400 MHz to the USDHC1 root clock for the OSM-S module to get
the full HS400 bus clock. Also select SYS_PLL1_400M as parent
explicitly, as the clock is not reparented on rate changes and would
otherwise depend on the parent selected by the bootloader.

On the OSM-S i.MX8MP this raises the O_DIRECT read throughput with
4M block size from 159 MB/s to 260 MB/s.

Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi
index ea69c639b30b8..a6ffbb4186a62 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi
@@ -392,6 +392,9 @@ &usb3_1 { /* OSM-S USB_B */
 };
 
 &usdhc1 { /* eMMC */
+	assigned-clocks = <&clk IMX8MP_CLK_USDHC1>;
+	assigned-clock-parents = <&clk IMX8MP_SYS_PLL1_400M>;
+	assigned-clock-rates = <400000000>;
 	pinctrl-names = "default", "state_100mhz", "state_200mhz";
 	pinctrl-0 = <&pinctrl_usdhc1>;
 	pinctrl-1 = <&pinctrl_usdhc1_100mhz>;

-- 
2.56.1


