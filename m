Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D5F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nw8Q20rG;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=AVZikGXZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=iwfTlZHA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=x7hfHSH/O90j1CaTDA6rTJCGp1zndVzU1PFbGCfXpuA=; b=Nw8Q20rGmksLRek2REFp42H8ra
	pGEPrlurGLXf4SQ2322IDDQeUT4ehbrkKk2a3CslDHrNDozj/11qna2pK8sylB6BCjiVX9b5JdpoF
	CybYcOzj7XkJFjFVRTNg/g/vE5mgC71v38//TQsqlGiEadNQIjgSbs2ztTb1/KJ3kyUoOd1Agr4f2
	Vf2XqOUXu64MHZhr9renUMbR1g9nuGwQNXvrCfBL6JvjA9jravsuDhgRB42SbCd+zn0g8fphCxEJP
	jZ9QGtHNvgukKMWdW7zjdNu6vSeBzkRrAQL8kx+1FAt9eGM7UspJ1jAvPEfWmEF/alpA7KOfIJgd6
	iCqwoyNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8rM-0000000FA7H-3lAX;
	Thu, 03 Dec 2026 15:36:36 +0000
Received: from flow-a1-smtp.messagingengine.com ([103.168.172.136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8rJ-0000000FA6l-39TR
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:36:35 +0000
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id CEE3313802D1
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 10:36:32 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Thu, 03 Dec 2026 10:36:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1796312192; x=1796315792; bh=x7hfHSH/O90j1CaTDA6rT
	JCGp1zndVzU1PFbGCfXpuA=; b=AVZikGXZumHb0rEZqmOLz6q0dianyG1vfJPlD
	DCVr8cCr4pkIASpLmLXEn3jdzb5KBL88G9GWKsK7r3UQ23rP+OKa24u5fnXXqAnn
	PMVhPngwiN1YTch34nGsLHC+DcxbPNH+DRcsA/R+dp3ARIh8MGXbt33xV6n8rhNT
	CmhZTcDIMlZDyNSFOqQh1i/Xn25hRXKxucj3rTGfz2TONYRJnFmW0HV094VENv9+
	RbrQ0HLDt9GOZqx02sZLy4eEXq55gM+P1UUmanNeU5VlvDYHxTSGwNzQpnbM/Q5y
	RHXn0K12fi0tDfmYajbI4Ao5L5Q5xhX2fXdfvEBhxFcslXkMA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796312192; x=1796315792; bh=x7hfHSH/O90j1CaTDA6rTJCGp1zndVzU1PF
	bGCfXpuA=; b=iwfTlZHAwDEXLXXILZ8jAB1HIPtHbAklsc8pqdeuI+v4glOITUb
	ZlS8mLacrdk9NR7RPP6U/F0Vg+nX8w/91eNM5ds7baRB4tlKhzz8CoS/8itsi8eA
	GSpsmbAEVipb4W0JPdIM9+n3NUhvK2GQd7uH1q7Rf3bHC40VuReOkNO9k6SJUL9F
	F2u/2OmBWGNa/AH1CAKkGnSeWqy7cS2hTOpoaVeBMfogt0AnqzzhqRXAhXeiC2YW
	oEN6EP5T1w6lqHKudZHRTPhEy5tUks/IZTSFufeuxTd+R4wR+3ojrb9f0lL4NrFF
	5IdGOTShn8f2lmWz1ZvjeWuLtuBMaWwJ8bA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796312192; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:bTrf0Gc7ApGT7HMrH6tW14Qo97IK12XFRzGFFLzPdJSpcGI
	4NlizzjEdK/vaJdPSuCI3WHdkeYcLz/wJsBYz6JmZoKA6Hz3ROBAwHFJiGW02lHP
	kt9geK0xYORr89y3NSgAqTLv8sZa2Y32cCTrCUYHtpw+siXpJmpX7ClS0oBrBiQI
	guzowSNO+RUe9Q4xp7peZA0n9WWZw2wiytxuII9y9nzwQSccXHdXLw1OquXy/EP4
	9RdhBIA2hHIj3Af6nBf7fRUfNnUBweabjJbTxzbM70YXbqns1582/Rqw/tfqjgbv
	tzkUf2i9yb7+4FliKrJQ/FIGmq5s7nBp+sBIHtQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:PsYACqcVY1EVGUfZ9omziM5ZG6iNsZ3blzLWuyl0gps=:Kox38IpbLl0zkSK/OrWv0vA2N0nUywHi6SIZkIP1eXM=;
X-ME-Sender: <xms:gIwRa_9rQ7lp8bb2GCBquhWdxHShbn9PnPc72SEkXcs42ScuGtQsJQ>
    <xme:gIwRaw5dUFYH4I577yDtSVLQDOJctQnFM_BNQmQw8sgsCGDFgMeY8YOdP-_g3etU7
    sCmvO0ewre5t8yoIwVk51w5CraZ1GLamGgFMKFKYV45w8QCIZTNJU4B>
X-ME-Received: <xmr:gIwRawa7JABshltTF5P3qFL3iZ8mIAbcApEEzPuid4_nGMv_6tx1JGO9EoI>
X-ME-Proxy-Cause: dmFkZTG0kzGQJEfNyMwzoYd9hbW7r9eR14aoMv8/IlIkz0+IMb6BrF2xtJOFUhib1kQPOa
    31rh1c81nduvH2sOFza+zvrcq09bTxUtDHZXVfUYMAL2dqf1plG4WZdyYWZ96ECeO4orUW
    2HGq7MDUKhq+GIU0vD7358dThxFzuG0K74gOpam3rkltkrkAEvtMmJ1c/xVxSt7U77Onkh
    JtoyyZepHg+kFU4LNqQEn9Oyh7sh9aovU2KyEYU9DxDjx7SaWhefQPf2CW8jzyShbXpfja
    X/FyXygoZgsVK0XzdP1UFm6sEjjnohpBIawkU03LF8W6oRwI9LlaIkSJKTo9HEgpO3ZvLa
    rl6rJoAfReVFosZLsECws9wtWi9XPY4Leay1q8lGQMPSDOJi4YF0kBCUbLpvkwHhNJH0z+
    wv2veIshc+ewFAjHJT/zPB5kyy4GBoGgLqyD/dmhxlFF4zQcxGcxzSWUh7v4YcWwnMr/jt
    3eb8f6zUA0PsIjubdQS4/lwumMaMvT4Pg8FOdbJz87V/qUF5v8EVTtkYxa+GDN2RUIul43
    O8FtYtTyI1TuByQIf68fuAiwVK4X5S5tWARiOveE337Rvn9GUL4E09mfzwpTgNE6DSvXz1
    qqA3Wx/444ZeWUjbNR+qiBRms/vAP5D90VJUVPOURf+RQC266CFpCdX3/dBQ
X-ME-Proxy: <xmx:gIwRa69EUUstigim7Pz7hmyrjbnHsq6g-eb6ORWdENgT7BAERiRmxA>
    <xmx:gIwRa_QLHwsbJNWA_sLJ1CkaJdAQ1Ow0P_c9PUOrOJYej_whwM7HiA>
    <xmx:gIwRa9LOxX7PoSoeu2V619cW8VqmfMfgihVwiVBr_LVNheQJCtwPbA>
    <xmx:gIwRa5RMXbq5_x8I2CDwflEpaWKImkj71FNvUP1NIhpEl4I7rgOSLg>
    <xmx:gIwRa6NbSZZRL4_15SIoZzMEWMM-geNgCiVsSOTNeGBe3vCUY61WmMUt>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 10:36:27 -0500 (EST)
From: Evan Zane <evan.zean@fastmail.com>
To: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Cc: Russell King <linux@armlinux.org.uk>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Drew Fustini <fustini@kernel.org>,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Evan Zane <evan.zean@fastmail.com>
Subject: [RFC PATCH v3 0/4] ARM: Add initial support for Novatek NT9856x SoCs
Date: Thu,  3 Dec 2026 23:34:36 +0800
Message-ID: <cover.1796311961.git.evan.zean@fastmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_073633_955620_C6D67588 
X-CRM114-Status: GOOD (  15.26  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Novatek NT98560, NT98562 and NT98566 share a Cortex-A9 CPU, a GIC
and an ARM global timer. This series adds platform support for these
SoCs and a device tree for the NT98566 EVB 2V3. The EVB uses the
existing 8250 driver for its UART0 console at 115200 8N1.

Changes since v2

- Drop the standalone "novatek,nt98560" and "novatek,nt98562" entries
  from the root binding. The NT98566 EVB 2V3 is the only board in this
  series. Its board compatible is followed by "novatek,nt98566".
- Drop "select PM" and use "select PM_GENERIC_DOMAINS if PM" so the
  platform can be enabled with power management turned off.

Changes since v1

- Split the device tree into a shared NT9856x description and one DTSI
  per SoC. Add the NT98566 EVB 2V3 and its DTB build target.
- Consolidate the MAINTAINERS entry, add the SPDX identifier to the DTS
  Makefile, and fix the CPU property order and UART node spacing.

The four patches apply to v7.4-rc5. With MACH_NT9856X=y, the ARM zImage
builds with W=1 under both PM=y and PM=n. PM_GENERIC_DOMAINS follows
PM in both configurations. The root binding passes dt_binding_check,
and the EVB DTB passes dtbs_check.

Previous postings
v2: https://lore.kernel.org/r/cover.1796308246.git.evan.zean@fastmail.com
v1: https://lore.kernel.org/r/cover.1796227386.git.evan.zean@fastmail.com

Evan Zane (4):
  dt-bindings: arm: novatek: Document NT98566 EVB 2V3
  arm: novatek: Add NT9856x SoC support
  arm: dts: novatek: Add NT98560, NT98562 and NT98566 SoCs
  arm: dts: novatek: Add NT98566 EVB 2V3

 .../devicetree/bindings/arm/novatek.yaml      | 28 +++++++
 MAINTAINERS                                   |  8 ++
 arch/arm/Kconfig                              |  2 +
 arch/arm/boot/dts/Makefile                    |  1 +
 arch/arm/boot/dts/novatek/Makefile            |  2 +
 arch/arm/boot/dts/novatek/nt98560.dtsi        |  7 ++
 arch/arm/boot/dts/novatek/nt98562.dtsi        | 12 +++
 arch/arm/boot/dts/novatek/nt98566-evb-2v3.dts | 21 ++++++
 arch/arm/boot/dts/novatek/nt98566.dtsi        | 11 +++
 arch/arm/boot/dts/novatek/nt9856x.dtsi        | 75 +++++++++++++++++++
 arch/arm/mach-novatek/Kconfig                 | 21 ++++++
 11 files changed, 188 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/novatek.yaml
 create mode 100644 arch/arm/boot/dts/novatek/Makefile
 create mode 100644 arch/arm/boot/dts/novatek/nt98560.dtsi
 create mode 100644 arch/arm/boot/dts/novatek/nt98562.dtsi
 create mode 100644 arch/arm/boot/dts/novatek/nt98566-evb-2v3.dts
 create mode 100644 arch/arm/boot/dts/novatek/nt98566.dtsi
 create mode 100644 arch/arm/boot/dts/novatek/nt9856x.dtsi
 create mode 100644 arch/arm/mach-novatek/Kconfig


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

