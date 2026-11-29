Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A18606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 07:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zt+/cib+;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=sVT8zJvI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1t2CJuQE+/kFLLfG3uMtrLpsXojllFv8ffoGRRFU8UY=; b=Zt+/cib+NS2Z+8U/2zBCaBrQe+
	JsP41bxIGZNuxrpAOAcvRENml3mM1nh+SzQz0L18QveIB3FSui2dDmFgq52TpDa66QFmoaFunfs8V
	F4nJvl6JPEOzO+IQzVM3qO7uqBcwfqHiKUdifDqEn1tUXVi3zIvBEqIVS36XpRsMInPt4rDYbY1XX
	+KdATP1hIhyzluNdIqXPBnDIYsGKIpVJjMHyiyE5yZGcILBhl1XLstX0mReCRlztKz3Yut81ag3kv
	GZiwG0scmw8lcaLk3G8wz+2k3aDytRWcx9wvj7dVGPFoaU127r7ut6g4hMKQA5Hf6cv7WsuE1T4lk
	LFtBppbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZ74-00000001dgi-3egq;
	Sun, 29 Nov 2026 07:14:18 +0000
Received: from out162-62-58-69.mail.qq.com ([162.62.58.69])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZ71-00000001dfS-2MNE;
	Sun, 29 Nov 2026 07:14:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795936448; bh=1t2CJuQE+/kFLLfG3uMtrLpsXojllFv8ffoGRRFU8UY=;
	h=From:To:Cc:Subject:Date;
	b=sVT8zJvIsljKlZWVVCngPxkLsRQ0gTeBScA6QJxtCTt2F4OLvkNDLDdjQLyM49Ts8
	 oevMGV3NQigK3bzHkMl1bcj8qtE3d2ll1t/ZXfDxl/zNCbgJDjw2uG/YzdXgvNh2PX
	 PTrFWCEXVIaYkmdAxaQ/p6+SGveaE1Ip6Tz3wUSs=
Received: from radxa-dragon-q8b.lan ([2409:8a7c:822e:e151:387e:72f8:fd6d:7686])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 3839D4C8; Sun, 29 Nov 2026 15:14:03 +0800
X-QQ-mid: xmsmtpt1795936443t2waklhyv
Message-ID: <tencent_B382712449C8A04716A7692D18730291F505@qq.com>
X-QQ-XMAILINFO: NVJ0hJNx7N5SkQyop+g054FH3JSWLvkv2NDh5TuwM8ZOQ73yPp15iMaE+x9LBR
	 B/FwCrtsUSt8ap8j+0+w1CcZiPm9syx5n0WBeAnbhD29NeNlxM+bzP/5umDmgJwWsUPyPH3Hp7wP
	 GrdKI0cNik3Q6EZgUhTkZrrrt2rHL//gWJ4bjYSYEXl/nZy2eMkYAHjMLBab6b2SIR15prEEwTQR
	 cpHpP9Oyy6obfvMOS+nNBS51ZK5E7FQmpUjzPlnX3xmhY/cZgCUIIs8lxRE7l5DsOxhddRusiJDQ
	 BVJOry1ZyBbuj9hvJ1aLYJGyMuxpZ8jVPVK2GGLb6nvHocNxcNyeGofa7JarAdYdIR8AnrhCLsHv
	 YTT1dONb8vTpjrFuclaccQc07uEUw3fYySvmB2GHCptsTK2awbH7tZglfhxb4no9l6LTwj6Pa/E/
	 SdgqVQvjCKI2KgIYn3gbaVBQI/lgNLTWRb/gqYJViadsDVzjQgyYmb5rj30IB9Vdmqty71ymQWye
	 +RLOX8EvgEgXnbK4rCGd5S+GoXYIQ9+YsRkh7JYjekhypBov1wRQRux/2d1Zh87zM934UOiOOzgx
	 tHdj8PalM2DnwsDU1hykJ70AGJgoxhcj+0wD+Qb6VxU16UoPM/rS6glloKtDVmEgM92O3CXKfIwr
	 Ul8nBVj6MNFEJxdnmJfIr/N0xdlYm6yNMQkok/Ne4PcZHXj+N3SQsEYjk+R8c8mQkiNsnNN96L88
	 qXOdPEcz09k6BlO0275UQI5zDmt/U1MsCXbBZWe0ufJu66C6j3lLaUa34Hu7wRQOcAFt/MteWmcp
	 BU6KqDlIM9V5JeAGspikLb2pO7xV+j2/4nirPZkrJB3WTR/c+zaDlr671DLgWYnj7vYVuZPRFxbg
	 h8rblIXeK9ajIvdLppOz5/7qMyZBxkzKI2g06bE55WZInIurUwMkyc6fZiEMcE4As1Zl1fTQbdMM
	 G/ekZBUFXIl0eXBcQILqi9h9OXhUv9yCJ317q9ZTg2vKCREaJn99qE42eMnAsYgKiD7Vf0R57g3w
	 nYMDM5IpOSujf91Cn1oeGRUWqK28NlKNcqlVzccFmlMBFslp95
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-USESPAMBG: true
From: Abduwaris Nurmemet <daabu@qq.com>
To: linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] pinctrl: rockchip: fix RK3308 SDIO WiFi by setting I/O domain voltages early
Date: Sun, 29 Nov 2026 15:14:00 +0800
X-OQ-MSGID: <20261129071403.4890-1-daabu@qq.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_231416_202468_4C4C3D8A 
X-CRM114-Status: GOOD (  11.91  )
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

Hi,

on the RK3308 the SDIO controller is only reliable at 50 MHz when the
I/O domain feeding its pins runs at 1.8V.  The generic io-domain driver
is probed after the MMC controllers, so on boards where domain 4 has to
be 1.8V the SDIO card is enumerated too early: the bus either fails
with -84 or only works at a very low clock.  This is what happens on
the Sakura Pi RK3308B with its AP6255 WiFi module.

The Rock Pi-S solved this by programming the domain selection from the
pinctrl driver, which probes before the MMC host.  This series does the
same in a board-independent way:

  1. document an io-1v8-domains bitmask property for the pinctrl node
  2. program the mask in the RK3308 pinctrl probe
  3. use it in the Sakura Pi RK3308B DTS, together with the 50 MHz
     SDIO clock

Tested on a Sakura Pi RK3308B running 7.3.6: without the series mmc2
fails with error -84 and no wlan0 appears; with it the bus runs at
50 MHz and the AP6255 is usable.  The same property has been carried in
the Armbian kernel for the Rock Pi-S for a while.

Note: the property name is not vendor-prefixed.  I am happy to rename
it to rockchip,io-1v8-domains if that is preferred.

Abduwaris Nurmemet (3):
  dt-bindings: pinctrl: rockchip: document io-1v8-domains
  pinctrl: rockchip: program RK3308 I/O domains before SDIO probes
  arm64: dts: rockchip: fix SDIO WiFi on the Sakura Pi RK3308B

 .../bindings/pinctrl/rockchip,pinctrl.yaml    |  9 +++++
 .../dts/rockchip/rk3308-sakurapi-rk3308b.dts  |  3 ++
 drivers/pinctrl/pinctrl-rockchip.c            | 37 +++++++++++++++++++
 3 files changed, 49 insertions(+)

-- 
2.47.3


