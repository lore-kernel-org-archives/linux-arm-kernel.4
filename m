Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28125606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 23:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j5wpjbKE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaqMNYGL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TmKSEYfdYsU8UB1N77LyVxhIGbUD1lQeKTrMa+ESL9c=; b=j5wpjbKEigyM7C49TTV/5zQBlf
	Hz/6x/9TCVwxzvW51QgwuvfKWmLVNyGjCWNYM84CnvHKIq2tgzbbkHlbGXd74JF9FtIuB4pVeOWlm
	fA+8KXuU2yj1fBjyRdhJRQd9jK3YVhesXdrnX8z2+uYsntHV0LVTNhBWcsgGQbwqlCKjbxN+o8V1H
	TLYgNmNnSWiKL4iHNB2k5zN4656e0ok4pOPFbCXMxF6BpzQKsquD06AQw75eeisKAXMlHCO6mBcLj
	QbFEY6QV+098ddOzx0RDP2bwlKRL3GSJLwczYyWXWAWl1Ha7inds83g3gq+O5nOudV8DgfyEGgOsf
	zNrrUbQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnsT-0000000GsZL-4Bvc;
	Thu, 10 Dec 2026 23:48:46 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnsS-0000000GsYf-0jpc
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 23:48:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E9349408C5;
	Thu, 10 Dec 2026 23:48:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796946523;
	b=gQNkrW0xSGmLi8/QU6+B3albVWTF5Sv6W+pXMy2XTLOmnX9ET+3t8uqfDdL4p8oh9r9Q
	 xFnNDXT2nBWYlbAsASgVaxM2rTi4+XQM27N+ER9zWvpKFWsLSS9Q8/5b50gWoINg5XD6K
	 Tm0emtbzZgY9HGjDIFnH4S6C1/c01Ou6OAWA7HnEAYjSuP7cxZvGQEk9yzGYiLYW+sZ3o
	 yqf3IEmU+LXSl8eRev5BxI7SxwodVL2pN+bg7sXs4/brL4NlHjcLH/xlTF4SPU1XEtn5y
	 vq9EqocEIOlLaQQ51JEwYQk1Gtg79e4+kOQroNxFBiRFRkzi2RbQzAWm9Txq4B3Fi3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796946523;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TmKSEYfdYsU8UB1N77LyVxhIGbUD1lQeKTrMa+ESL9c=;
	b=OBZaHrYDFIJbkG/jlpJD7yYA19+dYGNls7B4wWfdVLDbOrtLLlNp8WP26n1pUqbQlxki
	 m8X0Z3J+/G1e+nsHkG5runU4ZXqum/qey10//mk+NMV1MTz5d11Z6/MrrkuRUj3wx9ITS
	 i9hagltHVU1ha3fKtmByIrEPx57SJRgDDhBwf+HQHIjHLcUu+26KStI6tm4pYU1LB9Bxx
	 /HYUHOeJ7a+GU73G7ymWf4kpEY1N9KLUlOTDsu6x7s0ZMFy0N9Ojv5lDpteE2wYH3Oq1W
	 9Y1STjr5Th3e6x/x8IyIVCKrR4jMbbqjiljADU4JnrOERgR4Fk4unvI4VoL7Xh1uyRQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D8F7E1F00A04;
	Thu, 10 Dec 2026 23:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796946523;
	bh=TmKSEYfdYsU8UB1N77LyVxhIGbUD1lQeKTrMa+ESL9c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iaqMNYGLiaYPJ3LiLfeBunVo0MWwaha4wfk4AkYlc6CGcqDGywDkEH2/eUWqBIXiy
	 dIqkxRNrPGeMLDGAByMTmwy+Fiufn3cu5V+tDYIOMqCTyakvlwtN0/yKfNa2wEVM7g
	 /FhzonYJLnbPgTs3pt2V2B5sfg9IAxpb+5/1Yak30eDCHofC3QmxxRc1zdPfmnigB0
	 ukRt9NmhMdYhAPYPSmCki3c1K4w1V8LQO2G/YesXWfmTQJjiD03U2SyVfW3ni2cpe3
	 d07jdm33eHuCHn6zv7Ad83zx8W4S0otrNZmo7lmEn27CUkkriwO6yS9yyHNCvkPATk
	 y/RPUoqN+Hf1w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 67C1F52399;
	Thu, 10 Dec 2026 23:48:41 +0000 (UTC)
From: Vincent Jardin via B4 Relay <devnull+vjardin.free.fr@kernel.org>
Date: Fri, 11 Dec 2026 00:48:37 +0100
Subject: [PATCH v9 2/2] arm64: dts: lx2160a: note that i2c6 and i2c7 share
 their pad mux
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-for-upstream-lx2160a-rcw-pinmux-v1-v9-2-9a25ae5b2aa0@free.fr>
References: <20261211-for-upstream-lx2160a-rcw-pinmux-v1-v9-0-9a25ae5b2aa0@free.fr>
In-Reply-To: <20261211-for-upstream-lx2160a-rcw-pinmux-v1-v9-0-9a25ae5b2aa0@free.fr>
To: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 Vladimir Oltean <vladimir.oltean@nxp.com>, 
 Ioana Ciornei <ioana.ciornei@nxp.com>, Linus Walleij <linusw@kernel.org>, 
 Vincent Jardin <vjardin@free.fr>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796946520; l=1880;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=TVYdq7mpFFcDbhrUlByJNGOIwq8gKyLYOxXJie+uUuk=;
 b=l1L8p32wC8s60Wu0Odo/6eCqXrBB3JO25FJ+lTuueLH6oRO9ugIm6aI6EYWppaB+zu12l/s7M
 waEqCFLQpDrAv3fM6GYKTZ3Mok8OpNYTPP0/+XSkJKYTJcw64cPMXCg
X-Developer-Key: i=vjardin@free.fr; a=ed25519;
 pk=hppgLeFpGpKOi7LNwGEZ4jOYofJCoGd4Jf1ltAabiLw=
X-Endpoint-Received: by B4 Relay for vjardin@free.fr/20260525 with
 auth_id=871
X-Original-From: Vincent Jardin <vjardin@free.fr>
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
Reply-To: vjardin@free.fr
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Vincent Jardin <vjardin@free.fr>

IIC7 and IIC8, the i2c6 and i2c7 nodes, exist only on the SDHC2_DAT[7:4]
pads, and one RCW field, SDHC2_DAT74_PMUX, muxes all four of them:
 - 0b010 gives both buses
 - 0b001 gives GPIO2[18:15]

Both nodes point at the same two pin states of that field. A board that
enables one of the two buses gets a working bus recovery from them, so
they stay in the SoC dtsi.

A board that enables both cannot use them: the pinctrl core gives the
field to the first controller and the second one fails to probe, and
the bus recovery of one would switch the pads of the other one to GPIO
too. Say so above each node.

Suggested-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Link: https://lore.kernel.org/all/avzGrorxOg2GmYOl@lxl00025.wbi.nxp.com/
Reviewed-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Signed-off-by: Vincent Jardin <vjardin@free.fr>
---
 arch/arm64/boot/dts/freescale/fsl-lx216x.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/fsl-lx216x.dtsi b/arch/arm64/boot/dts/freescale/fsl-lx216x.dtsi
index b0bb7bf94405..7bb593c01bd1 100644
--- a/arch/arm64/boot/dts/freescale/fsl-lx216x.dtsi
+++ b/arch/arm64/boot/dts/freescale/fsl-lx216x.dtsi
@@ -1029,6 +1029,11 @@ i2c5: i2c@2050000 {
 			status = "disabled";
 		};
 
+		/*
+		 * i2c6 and i2c7 share the SDHC2_DAT74 pad mux: these pin
+		 * states, and so the bus recovery, work only while i2c7 is
+		 * disabled.
+		 */
 		i2c6: i2c@2060000 {
 			compatible = "fsl,vf610-i2c";
 			#address-cells = <1>;
@@ -1046,6 +1051,11 @@ i2c6: i2c@2060000 {
 			status = "disabled";
 		};
 
+		/*
+		 * i2c7 and i2c6 share the SDHC2_DAT74 pad mux: these pin
+		 * states, and so the bus recovery, work only while i2c6 is
+		 * disabled.
+		 */
 		i2c7: i2c@2070000 {
 			compatible = "fsl,vf610-i2c";
 			#address-cells = <1>;

-- 
2.43.0



