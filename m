Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89907606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 16:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bvGGCIcB;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=i39PWg/q;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=GNLOVe03
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WZcB7sNJv8H/b7ogcXsT4mf1ZLWf0xPIeL6eni+VGWY=; b=bvGGCIcBq5Zzrm
	kQhbd2cGOHINT0wimHuhAEMIfMo1gQPClX219OxAw3lmh4aXeeLmCsZAoNpmVkFopbhxm6IxBTZGS
	X0oyhHONtSizRo7Nb6QTNP47FHgAPqpXdcQZhAP7ivCNCJvCpMWwN/nJ4ALxZmLb9KX524sgbbwov
	dpCUKMdjudsmC8ykUbCtyNdkJMMIUdYyro+5EN7rfg+m0utQgbzU2oJtK/r31kyUYUIR181ilDEqB
	cyNRD7tdUCpO+rNjRSfdVjyeiR8xragfCORbiIk4IJsKax/mVq0Yu3D3KegoWvarVscbsLp+6+VTM
	Jbhbmd++6zLzTqyUh0yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmzx-0000000C7gw-1Rks;
	Wed, 02 Dec 2026 16:16:01 +0000
Received: from flow-a5-smtp.messagingengine.com ([103.168.172.140])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmzv-0000000C7fc-2mmn
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 16:16:00 +0000
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailflow.phl.internal (Postfix) with ESMTP id CFD1413801E1
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 11:15:58 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Wed, 02 Dec 2026 11:15:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796228158; x=
	1796231758; bh=WZcB7sNJv8H/b7ogcXsT4mf1ZLWf0xPIeL6eni+VGWY=; b=i
	39PWg/qaRP9ooZ5NoX2OlokYkUMsE1NccD96d9ws1P7W3bpn+w73qpbyEHnAIReY
	zJdbEu++j/29Cw58zs7sr/EluS6wzybQvYbhemL/3j4YHkKHBDbMcpSuHoDZqkdd
	xoTgkNIZQxS0XSjXwp1z4pftK5DTBe6tudAdTzhrRHAElNqSxlJttVZfiP9fog8t
	lyuXDGa1/cnc/ZjLlBO8dNTPYkJgGIvkyla04epJXDag/oq3GvhpzTYmY006x3bS
	gQE9Rqm1c+R89OQqRjZMQ6roNzn4/tiw5Ed+bhw/wQlPTD7ToDjqdGhZnPlS5dRs
	sFEYQRbdPcSESu3g/YWGg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796228158; x=1796231758; bh=W
	ZcB7sNJv8H/b7ogcXsT4mf1ZLWf0xPIeL6eni+VGWY=; b=GNLOVe03VSsxk87Jp
	U+o6qwkXgnUVwxLXSbhGYoeOYcYzvHqB4WCgMB8lcOIatL8z5Cql5Daa5XtHoUdT
	2VPolNgXZfO2QYwtG2kgAe5aPLuXwR7CFC9imhUPkGt4V0stOM7NBXCgrW4qHQPD
	4b5flQqQxDsLJGjnsh5rR1dLsU38ABJJ3Gh6mkcsBWhM+biI7PF0CjohHEveZzF4
	ekb6RQU4iL3iVnz3Ba2lCvpcH+G8SIMwGgrFAP7MB+z96bfVtq5HKlucyhJRSwpc
	PbQ+YyKRFPW6cgq+msCYRFBeHrkVvhbRiot0LH7U8qTPT0BMkmaj9FBffFYhh3Z3
	iqU9Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796228158; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:R3VXxFJ0puMyON5oPH/VT2JmayDOc0FzTFX3zW0SJDt4TmM
	uxvYGV01tvm8tWnfp6xXp5Uxe0A+GEpBhBRlUSUc8N8HGBOzU8yIQIHzPb+A2RXA
	eRabu8rHYS3Ak505PGPNXkbWCmFSP3KKiNAlbMnn3yDeoPWclS9U5kvrR1wH6ZjL
	g7CkyZhtxWFgvrniiJIszj5M/2L03zQUVF04w7PF708k5BOsPCUP1PwJ6qS0LIta
	zCiZxOjbtBVJL7ywBhIewVUNipUvT9GBLEwgK09HCA6QX3Fjw/3e451D/mrM6Nqz
	4VrUO5F52LPKE/vmmBFGHhh6z0iLpHeRqTBv0EA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:p0tnr9E2wNbZLrpsmKjyv2wqHYgDC9t5LKxPl00kR5Y=:VlybWv54muyYO421HS6mIW53qz3aNhFGTlnT7HG1hjk=;
X-ME-Sender: <xms:PkQQazIHkGlo6XdvGVXfmoy2MXuT8YhlmkVbERmo6xxS2brz2jlMLg>
    <xme:PkQQaxMHzO91LQNbb7mpW_iR5ERRRiZIWy_Vjxo_uMsmipHEeMqXiNHtYuq_JpixF
    OvDlylC3P2XSU2j_ZvL7tcgX22IGKywsCYf7x0XrjecYs2mblRTwA4>
X-ME-Received: <xmr:PkQQawphaHUYYcx3s21V-BWmvOgqpoxFhg8GafBg8KL_oYBwf-6OEnNk8NY5-1U>
X-ME-Proxy-Cause: dmFkZTGK+PCTWlRQRc/MbiEHq19DU++FyOpd/rVZL79TGAkTCxsMjOJpkZFhSicJWNzUfe
    asEXf6VHP1GZ+mX9AwXVwLm03dzviO4HS1o6uo1Y4SpsNFCtS1IcGrYgBJ6PDCrIKRe+2n
    mXePoG4m5bYQzgdVCHpn1dH4YOC7F31G43mH0MpPtknat3qWr2TjIfz7DOZA979UF8QELW
    zXG2TVaq4DEi5FUL1AMFPivdFvmKdjsaD2PeoMKDG7Rmdf7XXpiU4pVHLyx8j1RoA3Oym1
    7yMJ1xjRPgxiTYMqMLPwAePlWDis9/XEQL0Dqx8Hesc0nZIfniiTR48TH6BmieTt3vMVGz
    KqHTL5QZ/P+3x7hZBQAopmYNvCSTWBcD04m/mF7sSeyOxeXL0G8Tb4ljbxlAR3Avmnu0sz
    W9hHoNMiLWQNwnMLRFEgNp2crxh+/j9SbORw/bdsnKmrItfVR3i4Gh2F1+BIZQUcXKN9Kx
    S9AjjExDhu02LDQ65BQjHJ+vZeicNh6GfolFxV/WbzQP/Txy47Yh5OvinaR/sf9sCRZhJ9
    utQjpqZX8K21aFAOCzgA/IRleWZcHsijU839pkkiQ6jH+fZqYDUxKtSTOo9c661hjqtzzd
    iffa0bycgf+NNNE/STEeORQrdfP/9eshjswrsZRs9TKxQQPSOB1DnQVCCP9w
X-ME-Proxy: <xmx:PkQQa0Iwxl9nQXXV0lYi9SD0Nnb6rtKpwVyWkOJ-BFpkNI4mN6I3gA>
    <xmx:PkQQa33LWy0vRZxwbDs4nNP_ihYIQ3PBDk9bF86xbP8S2v3zIarwBw>
    <xmx:PkQQa9U_m40_x5CrwlvarbnSYlRp644hu32Sw16YgcxbJJo8-X_n1Q>
    <xmx:PkQQayzTT4WhG-NOoIEnGWo-kuiQq5WTJJkBxVAD61-BW5w44-HJCQ>
    <xmx:PkQQa4Ef9mxfzV5panUqykfHbg5O-ifRfpo0sZxSqQ4rKOcKx05fVunM>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 11:15:52 -0500 (EST)
From: Evan Zane <evan.zean@fastmail.com>
To: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Cc: arnd@arndb.de,
	linux@armlinux.org.uk,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	alexandre.belloni@bootlin.com,
	linusw@kernel.org,
	fustini@kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/3] arm: novatek: Add NA51089 SoC support
Date: Wed,  2 Dec 2026 16:15:39 +0000
Message-ID: <08de0c51e04b7c42c6eaf4738c1da74048331cfa.1796227386.git.evan.zean@fastmail.com>
In-Reply-To: <cover.1796227386.git.evan.zean@fastmail.com>
References: <cover.1796227386.git.evan.zean@fastmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_081559_777927_2CCA8781 
X-CRM114-Status: GOOD (  14.21  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add ARMv7 platform support for NA51089.

Signed-off-by: Evan Zane <evan.zean@fastmail.com>
---
 MAINTAINERS                   |  1 +
 arch/arm/Kconfig              |  2 ++
 arch/arm/mach-novatek/Kconfig | 22 ++++++++++++++++++++++
 3 files changed, 25 insertions(+)
 create mode 100644 arch/arm/mach-novatek/Kconfig

diff --git a/MAINTAINERS b/MAINTAINERS
index ab5350eaacc5a..42951d66a72c0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3374,6 +3374,7 @@ M:	Evan Zane <evan.zean@fastmail.com>
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 S:	Maintained
 F:	Documentation/devicetree/bindings/arm/novatek.yaml
+F:	arch/arm/mach-novatek/Kconfig
 
 ARM/NUVOTON MA35 ARCHITECTURE
 M:	Jacky Huang <ychuang3@nuvoton.com>
diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index 0cc289a7184ab..051ce5addff9e 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -421,6 +421,8 @@ source "arch/arm/mach-mxs/Kconfig"
 
 source "arch/arm/mach-nomadik/Kconfig"
 
+source "arch/arm/mach-novatek/Kconfig"
+
 source "arch/arm/mach-npcm/Kconfig"
 
 source "arch/arm/mach-omap1/Kconfig"
diff --git a/arch/arm/mach-novatek/Kconfig b/arch/arm/mach-novatek/Kconfig
new file mode 100644
index 0000000000000..466cfb84f80d8
--- /dev/null
+++ b/arch/arm/mach-novatek/Kconfig
@@ -0,0 +1,22 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+menuconfig ARCH_NOVATEK
+	bool "Novatek SoC support"
+	depends on ARCH_MULTI_V7
+	help
+	  Support for Novatek ARMv7 SoCs.
+
+if ARCH_NOVATEK
+
+config MACH_NA51089
+	bool "Novatek NA51089 SoC support"
+	default ARCH_NOVATEK
+	select ARM_GIC
+	select ARM_GLOBAL_TIMER
+	select CACHE_L2X0
+	select PM
+	select PM_GENERIC_DOMAINS
+	help
+	  Support for Novatek NT9856x (NA51089) SoCs.
+
+endif

