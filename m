Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64128606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 23:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z8e8JdTF;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=vtkgRCFt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LyQJGl2Fm2ObMWDVQk7Y41ckac3hcitFrf7Zk/1LAiw=; b=Z8e8JdTFubiE7q/Je9bcDSiaXs
	zyoM7zmUGgQ/4sAF8CQLNzq6s2iU9L8MerKeMziPq3pGQHGAz7S1iS0OdPpgRh/MqHssMZSOgswH7
	a9kX8F+BANvLRIAU5B9ip36c8dBkqabwWv5zEJP9dXkm7SX9uvy4BvunLpObbv6g2yaCgv6sxAXr3
	9/4bVYAidSEREHYV9iI5s2A3zOCkxGp7Nk7LVaOI1wXMyEav5ek+wEydGLVaOvTs/BBu3/H1iMDJ2
	+ZaFC30S3KSRZ71cMb+ejC8pgeIf2cMHpZgLb++e4oAtD93KzbkH/skN3dkrJUcnLQj4FgQ+/bv4A
	65gzZhug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ3t-00000006sEe-32CJ;
	Sun, 20 Dec 2026 23:11:29 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ3r-00000006sEI-0vTc
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 23:11:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=LyQJGl2Fm2ObMWDVQk7Y41ckac3hcitFrf7Zk/1LAiw=; b=vtkgRCFtz/h3lITAnPOARl5If6
	h6LhZqXwBQDSR1KjQFuIhtquA6YhHn1oCQQyjeNpts+M8OlsBn66PbNKaQrlUOIa2/xFsShURnuh4
	ysK6I+Ya3NRGMLGJfnhX0Vv2i7uZRW4cPzq/kmsSkA2+KgcUs39cZI/bOpXiCppcL1imZkfiPPUfS
	E55WPTJaMux/77H2gr/26qY3UCHX/IN7H+NS8ixzENMfXOD/CG7SDfe7TYBYAtvCE2jeSh5/qLOPX
	nmnH/BgddTVIeoFZV8cFfgngF98dU2W0BRecM+TjOczDHpCKh+nblClsQzmv0mPZ18WHhFz6OS3yd
	SDBRlVfQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <bage@debian.org>)
	id 1xfQ3f-000J2T-22;
	Sun, 20 Dec 2026 23:11:15 +0000
From: Bastian Germann <bage@debian.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Bastian Germann <bage@debian.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] arm64: dts: allwinner: a64: enable HDMI output on Pinebook
Date: Mon, 21 Dec 2026 00:11:03 +0100
Message-ID: <20261220231107.29000-1-bage@debian.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: bage
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_151127_298620_DF4193C7 
X-CRM114-Status: GOOD (  11.17  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Pinebook has a mini HDMI port connected to the SoC's HDMI output,
but it is not wired up in the device tree. As a result, once Linux
takes over from the bootloader the DRM driver does not probe the HDMI
pipeline and the connected display goes dark.

Describe the connector and enable the HDMI controller, using the
vcc-hdmi rail (DLDO1) as supply. The internal eDP panel keeps using
the separate mixer0 -> tcon0 pipeline, so both can work at the same
time, as on other A64 boards such as the PineTab.

Signed-off-by: Bastian Germann <bage@debian.org>
---
 .../dts/allwinner/sun50i-a64-pinebook.dts     | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a64-pinebook.dts b/arch/arm64/boot/dts/allwinner/sun50i-a64-pinebook.dts
index 86d44349e095..6a9f2c4f9643 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-a64-pinebook.dts
+++ b/arch/arm64/boot/dts/allwinner/sun50i-a64-pinebook.dts
@@ -35,6 +35,17 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	hdmi-connector {
+		compatible = "hdmi-connector";
+		type = "c";
+
+		port {
+			hdmi_con_in: endpoint {
+				remote-endpoint = <&hdmi_out_con>;
+			};
+		};
+	};
+
 	gpio-keys {
 		compatible = "gpio-keys";
 
@@ -134,6 +145,17 @@ &ehci1 {
 	status = "okay";
 };
 
+&hdmi {
+	hvcc-supply = <&reg_dldo1>;
+	status = "okay";
+};
+
+&hdmi_out {
+	hdmi_out_con: endpoint {
+		remote-endpoint = <&hdmi_con_in>;
+	};
+};
+
 &mixer0 {
 	status = "okay";
 };
-- 
2.47.3


