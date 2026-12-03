Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DB3606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 14:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hUdo404n;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=S8IKsf1R;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=w5VyFuRw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=F/h732FxB/3BdzlzsliNfmynuOxX94WWtCE0JczmyT0=; b=hUdo404ncSlNAds0L/0YgNZy5p
	/LeFrqODr3901JO80v7rbu55cARMXknYtw+3M2rl07xhQUK6CSEIxH+XkkpZzdMOJdhEz20Ji6Z1s
	x48ZqT5xSoDFDkmbV1BGtGiKwno8059CnUGiuH49GXHzFUViNK2tcgmqit3AAmPThENxWp6KwoCIx
	z556CLaMeWtSsSKg8DJWs/7B091KbjowihpoXFSMyncvpsv681fX1yuhqfLleKZxcEoLZceuRXIkT
	WA0TCEYid5Efb79Wuc6LITUMsKPneHwMo42XNtFP0t2x3X/u4bRrJQJ6Pv2dBuX+e9cYYz+3YP6mf
	Xy6Dkcsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ89g-0000000F0hq-15Mq;
	Thu, 03 Dec 2026 14:51:28 +0000
Received: from flow-a7-smtp.messagingengine.com ([103.168.172.142])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ89a-0000000F0fA-2Qcp
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 14:51:26 +0000
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailflow.phl.internal (Postfix) with ESMTP id 412F913802FA
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 09:51:21 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Thu, 03 Dec 2026 09:51:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1796309481; x=1796313081; bh=F/h732FxB/3BdzlzsliNf
	mynuOxX94WWtCE0JczmyT0=; b=S8IKsf1RQ0inUADATrpcRvMHlh7vK2Q8kUcs4
	91rnF8DoagorPTcJ6rywtbYZaVnGj4+PzqRfB8ygmdmo92vuuPa2e0Ix6L4ja8st
	tYfnRO+v4SEkKVt3qxN/ro0kuDXeVK5QE7/vaqhiRr3qwi/lO75erjQ0qtCdbK9e
	Z3vnVPhS++VfYoFxQ6n9UEAiliZUBDbN5Me6zY4xdrfNK4kbWMKSYLDN5iYBMI9G
	b7I7o76Q+Nm7JVL2WUmDGzKAR41aOSa8epij0oMzgKYzsirbJrmmSdUkGpxIqm0X
	2tq0sD4akZupp9jBHZTQmz9VuFjiVLHInXMfnQ2jMK+MGKUbw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796309481; x=1796313081; bh=F/h732FxB/3BdzlzsliNfmynuOxX94WWtCE
	0JczmyT0=; b=w5VyFuRw2TjEvb4aj6pkuooft2aPTIeWAZWRD+ZNUrjiUCZzikd
	s/rd2KJ37YmIXNtL5S62QfXHfWm0cGsCXF1axAIz1UxcGgMVqpQgi9lKP0FSGvEW
	0ZivpOtwxHZ7l+HIRcsYG79nx3nsXNr7UMp6L4Op9Lky1TKyotITWNlzn2k7Z0S/
	wpBy2QPOSUBWRX+nXCD9b7CV5UflMDV0ZB5GciDchR1X96GqOrzfCATsVwMFanf7
	TcFh1HVm0OZb0nLLsA5lop7l468ZjyRd3eUtKa7GN9I7vOD698IxRATj/nHPw99g
	NFKYBrhgwyf8r43zQJobVYtRAMOdAQlBOhg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796309481; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:R1g1tKgQOZ91fkdJW8Mq092ZC/8C3q17PSAuNxXIfbsU8xY
	pqtO2AMtIqYclsaqb93Rirq1nLR7baHwlEHQN66nruM4ZIyidAX6u0nqigDoZbwt
	dMLveulmw7l8eOQueIkaR8CoE9hK8PYKrDyG33a8U1meioH1S57OFLtYOq+saR/o
	eI5qXiC63q9Q1hIPLcptxQlqyfWmV7sIHG2gExoUi6Azg26i7EpN+M86+3XOEus9
	F+6IiQbY7Dd0rhV5OR/bXrlxTUfSYe6edYHxucHz9D9LyUqodR94K8/IH2POdoHu
	HT/NHPCBgiMc3ZqzbYNwEhlDQfQFGygep7oIyRw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:pZUoqrUCAx3k3TK8PYUTxBOhoHgq1nsfTw/oBG5RtX4=:u6OkwhgSapacnCZYffERez8up4OnpgLDnmwCrhhDRLw=;
X-ME-Sender: <xms:6IERa2xhektboWc0drWdUW6ChZ-J-vvaB0WPPM3H7rhT6u3NWKGeOw>
    <xme:6IERa3fKsr5yZXUO9pTmgM9oZkTL0shk1bSVbz1V-C1CxN09jb5j6fsld2u5DxMWP
    5fryA7q9GdGNOWPtOkE1Ee-GjdCzH1lZH-is4MjLVnZFnw29rcQKnA>
X-ME-Received: <xmr:6IERa7umJctAikcwTyIKivghgxWUosAfkf2osA5L6BxAVTxNNuixF8qO_G1SAQ>
X-ME-Proxy-Cause: dmFkZTF27c8hsgPdrK0YfBLnRDk/ZSTA4FrbyhNJfOfwuBcJ9y6JumH3J43eO94hKFFpOu
    Tl9AYm0BclR4ShrWWksUlyTBj9Nb6/vznWps0+4WyZxvxMX6gb5v1HqxRHYvBFDu7CMYT/
    i0R4RVk8cSkVyAvewUw4l8OjnVdll11S4EUunHl4olnePSd+Wnmpig2Id9Dp/JM0c4CPvi
    r2kDu4Tyz0Ad2IpRWIdwrMw9JUuRChs+lapSLMiFG/KuO19uwi3R/MGZEsj+6PJG8gtagC
    DFCHXz8LuG6HJpWzPWOJNy6A9HXnE1xvX/a9M5w5DnywXCOW6rMPYn05lXRZCQ5UAmK7qQ
    28+J4yb3PiPPpkzYCapt88RBlwJFK9KzecR61WVe+QjFrFhVSsd/pcL0WfHv5OW3OUk2Jb
    4FDXA47/jqvhDdEF1OU4yE/5jfKlQbUg7tFLJNLzo61TBOouPx4BOS31xAiQLrATnbxRdV
    tC8ubi30TJJjyX6J/SCEYsGadEZTkSK+qLzUO5Jv+jQ5rFgkVhrUEEWX5i//uMXYI0+Iea
    seK0xCSnoLTKU4dAh9NM+tsJo93bvMk6vyRiJLjPtfbMybSIImhQkxJ55jQI2vqvuIgAIj
    hw9wKzieMlbRHf3x5gGQdD0Uy9DqUwp42iACtVOi3nwFFesKjYmeRPU3pZ8A
X-ME-Proxy: <xmx:6IERa8A-Vs9YuZGOvNESgQCBU-ygDY2rLF8b6mCbqSu_hbi2fFilhw>
    <xmx:6IERazHLlP9DALISiajPq9x1o0KgRgRXG_CxfEHYTz0HsLxj7Crg4Q>
    <xmx:6IERa8sJ9ZAgdGIM7qXZBSZTGKVxfTRBGqCvmxPHAq5v8tkTei4fTQ>
    <xmx:6IERa5keATNWqnRRtbT71SSMw3MgPpCO6f4kNtC0jKf-Xha9wHbI9Q>
    <xmx:6YERa3AO2Pbys2YLtsevd8DgP5NBN1xfEjbsoYWV3tArn9gnK4KLtXIj>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 09:51:14 -0500 (EST)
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
Subject: [RFC PATCH v2 0/4] ARM: Add initial support for Novatek NT9856x SoCs
Date: Thu,  3 Dec 2026 14:49:47 +0000
Message-ID: <cover.1796308246.git.evan.zean@fastmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_065122_982201_6F074DB6 
X-CRM114-Status: GOOD (  13.63  )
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Novatek NT98560, NT98562 and NT98566 share a Cortex-A9 CPU, a GIC
and an ARM global timer. This series adds platform support for these
SoCs and a device tree for the NT98566 EVB 2V3. The EVB uses the
existing 8250 driver for its UART0 console at 115200 8N1.

Changes since v1

- Use the SoC part numbers and split out the shared hardware description.
  The NT98560 leaves external DRAM to the board. The NT98562 describes
  64 MiB of DDR2L, and the NT98566 inherits its DTSI and overrides the
  memory size for its 128 MiB of DDR3.
- Add the EVB DTS and DTB build target in patch 4. The root binding
  requires the board compatible followed by "novatek,nt98566".
- Use one MAINTAINERS entry for the platform, add the SPDX identifier to
  the DTS Makefile, and fix the CPU property order and UART node spacing.

The four patches apply to v7.4-rc5. The ARM zImage builds with W=1 and
ARCH_NOVATEK and MACH_NT9856X enabled. The root binding passes
dt_binding_check, and the EVB DTB passes dtbs_check.

Previous posting
https://lore.kernel.org/r/cover.1796227386.git.evan.zean@fastmail.com

Evan Zane (4):
  dt-bindings: arm: novatek: Document NT9856x platforms
  arm: novatek: Add NT9856x SoC support
  arm: dts: novatek: Add NT98560, NT98562 and NT98566 SoCs
  arm: dts: novatek: Add NT98566 EVB 2V3

 .../devicetree/bindings/arm/novatek.yaml      | 32 ++++++++
 MAINTAINERS                                   |  8 ++
 arch/arm/Kconfig                              |  2 +
 arch/arm/boot/dts/Makefile                    |  1 +
 arch/arm/boot/dts/novatek/Makefile            |  2 +
 arch/arm/boot/dts/novatek/nt98560.dtsi        |  7 ++
 arch/arm/boot/dts/novatek/nt98562.dtsi        | 12 +++
 arch/arm/boot/dts/novatek/nt98566-evb-2v3.dts | 21 ++++++
 arch/arm/boot/dts/novatek/nt98566.dtsi        | 11 +++
 arch/arm/boot/dts/novatek/nt9856x.dtsi        | 75 +++++++++++++++++++
 arch/arm/mach-novatek/Kconfig                 | 22 ++++++
 11 files changed, 193 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/novatek.yaml
 create mode 100644 arch/arm/boot/dts/novatek/Makefile
 create mode 100644 arch/arm/boot/dts/novatek/nt98560.dtsi
 create mode 100644 arch/arm/boot/dts/novatek/nt98562.dtsi
 create mode 100644 arch/arm/boot/dts/novatek/nt98566-evb-2v3.dts
 create mode 100644 arch/arm/boot/dts/novatek/nt98566.dtsi
 create mode 100644 arch/arm/boot/dts/novatek/nt9856x.dtsi
 create mode 100644 arch/arm/mach-novatek/Kconfig


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

