Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B73606A684
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eDaWk23K;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=Zu6NxbTC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=q29YD0chRs1jICh+fsrISKm81Szl3ERxEWOc9RsfMf0=; b=eDaWk23K0AmYNd
	jPWUEGOVHsmgXBrmlrSi0gYrcsUSWcWyeajpKiKe99xutPrSV0QkacNk2VCeT403UO/VhyoIsdU/O
	uD27d2HLEbPOWs3GvhAjvFNyaFFA79wf8ETlw0Z9RWk70W+Kb85HyP6pnD9JHKQ5R63WmQe+W1chs
	2/4LYM+lug8g90sT0av0gxo+SP6E7VbEBZ7n4TDKYJn05oMfmOwWIHDnKnWChSMl8W8p9HYALaVuM
	NnrRaglmPwjuvQQ+xL88cqZhJB9n6ZPNpUX3Uhvi8vCY/MC5keRcuiEd7QJJuZA35TFsH+pdGk+mF
	mojX7ajSNvwFE0DLpRDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf6G-0000000FVXP-1nkL;
	Thu, 10 Dec 2026 14:26:24 +0000
Received: from mail.fris.de ([116.203.77.234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf6D-0000000FVSy-26kg
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:26:22 +0000
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796912779;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=q29YD0chRs1jICh+fsrISKm81Szl3ERxEWOc9RsfMf0=;
	b=Zu6NxbTCIfKiNJdPDOIx2EhJ5WI8RmSvGRagJcoDuzHhU7TKTJS/YDJs2EIPJMsIZqtuyQ
	lSb979fKKovRb7TouSSQTYxN0GUOIoY3qwvuP1uzQParJx/ipOkAueMSJlaCL9iAhrV4eg
	8ZPE9OF/R/QoDZE2JhCHc4v1pDctepPYCuB22y02bCHe4SpcMPilQmLt88+lSem7d8obkS
	TdjM3aEg3j9m4p1cZhCsdDszvO/y0xVO9ouxjfYtVsZwuQ3P0O9Nv/Hl7WrJkmD8VAXhAS
	O/zchXNN+X79EJKn94NRmTZRHadmjjpkGxtYTIp7wBx06POAZmctfZhN6erDdA==
Date: Thu, 10 Dec 2026 15:25:57 +0100
Subject: [PATCH v2 1/5] arm64: dts: imx8mm-kontron: Fix NOR flash SPI max
 frequency on SL module
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v2-1-75a389055afc@kontron.com>
References: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
In-Reply-To: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, 
 Oualid Derouiche <oualid.derouiche@kontron.de>, stable@vger.kernel.org
X-Developer-Signature: v=1; a=openpgp-sha256; l=1227;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=shbX6/11LSpHJbKcQ1FARUmYU0PlXASLvlsQxD86IdQ=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtqW2fAq90LvnUIMjzJb69j28X18Vn2yiWXnn4ojjdu0
 bG1Os/RUcrCIMbFICumyCLFb/Ha1izWR/5YdRTMHFYmkCEMXJwCMBG9tYwM75pauL5yz/nPmJdp
 c2h393/LPKX3Px6cWFLhvMRhIcvFVob/Xi4lspIBJu7fKvk9Vkq9f+iu5/9it6LGLeFdzba8h5g
 5AQ==
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062621_699521_BE2ED342 
X-CRM114-Status: GOOD (  10.24  )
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

From: Oualid Derouiche <oualid.derouiche@kontron.de>

The MX25R1635F datasheet specifies f_RSCLK (clock frequency for plain
READ instructions) at 33 MHz max. The 80 MHz figure only applies to
FAST_READ and other high-performance-mode instructions, not to the plain
READ opcode.

Lower spi-max-frequency to 33 MHz, matching the flash's f_RSCLK
specification, to avoid data corruption during plain reads/writes.

Fixes: 8668d8b2e67f ("arm64: dts: Add the Kontron i.MX8M Mini SoMs and baseboards")
Cc: stable@vger.kernel.org
Signed-off-by: Oualid Derouiche <oualid.derouiche@kontron.de>
Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
index 2076148e08627..dbdf503980fe7 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
@@ -64,7 +64,7 @@ &ecspi1 {
 
 	flash@0 {
 		compatible = "mxicy,mx25r1635f", "jedec,spi-nor";
-		spi-max-frequency = <80000000>;
+		spi-max-frequency = <33000000>;
 		reg = <0>;
 
 		partitions {

-- 
2.56.1


