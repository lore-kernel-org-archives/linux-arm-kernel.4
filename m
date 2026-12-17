Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76132606A331
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 04:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X6TnSt+I;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SzxIDpx4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Fxk4QCpJrUGZG4S9hTe9LB3jYSTTHAEkGlPJyb5VVqE=; b=X6TnSt+I1TLEzmr4ye4afAZCD4
	JPWnMwNOvca4OQWe+AsoAl4LKmEcdYQgxKW/Es2nrB/MMjgj2umFVLqYpHMX890b3aWQhWOvJgH0j
	aloWG6C833gnY3UxUP9P21n+ahHqV3XCNFbFNLalAlBUX8wRk9sX/UMN0waX5E42MICQLHYXwrrLB
	F2IWlOZyUHArohOWtcFtBVA0TUbbgl5RttkXDV8pZupLjY/ZIVnDaWsW8afIdoU6nM9Bebs/AzJsX
	4y2gPkvoQbJ+vk9RSpyzl/37nppgTqVqyjV1uF20PJ2yzQG61gJd0UGv4SeffZSd6xQ2Ekh0t2O/3
	p0DNRJMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe2tC-0000000Ff21-2hd3;
	Thu, 17 Dec 2026 04:14:46 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe2t9-0000000Ff1M-2u7D
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 04:14:45 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-386bd881d39so595126eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 20:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480882; x=1798085682; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fxk4QCpJrUGZG4S9hTe9LB3jYSTTHAEkGlPJyb5VVqE=;
        b=SzxIDpx4C8oFbPKaB/X1nyNf+wswGwg06kk2tQz5e3fsT4bOKvcWYQhU3P4Nt2nrjN
         cY5Csw39MKX9+BKFtC64DLCt3ZSyBgV725Vt2kzUksCC9fcboB6NaZXYM3MPVSjGsxZC
         jmsCtmVAPDcpjwNgwNoAEwzIgJ5iNxxWDYgXHe4MmSk8eftAWYciaVSeUmachmhEhXsa
         weqAaYVLQB0K9hrP53CjkdworejooEVIvMXbRgNAH9rKQqo5Ur4FJ06xOPWgtT4frGRW
         eqiacppaU7viy5pcZc4RsMcTqNS2GnZsb6b22qnDygz+YHIU9VIuIl+A+Hq3oGvcE0k9
         vRSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480882; x=1798085682;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fxk4QCpJrUGZG4S9hTe9LB3jYSTTHAEkGlPJyb5VVqE=;
        b=OVuu9gehHcwtY0LPCZE8ItMjl1Sy3LORPGJtzqSoM0Yz+gTPvcnGDXirJeY0qwp8/E
         R3d0Y1GN8JWQhzmq6clZLjmv/OVYRtRMnosQMNykbLEJZyTwoVyxAp/4cTpBNJ7adWXm
         YZPNY1FacKH2wdLK0vGDsVNCn7EBwWmPoT6u2DjjHWpMykuM/0kl6HdoON+HfwCEB1H1
         Pa+kakc1hkiacdz+1gAKkVyTvE5zAMYo2gZ4BJTMkHPvtqg1eRcFdflzZS5sZXYGIvv7
         MRIjM9M6Yo2S2v+lwMnCeFgX9HPCnl1tx4Zx7mOqCXdxNLxJV+rFcqukCd47oAFrLQTJ
         N+uw==
X-Forwarded-Encrypted: i=1; AL+hErG7tQWhIabW9KBsChR/0VjT4Qxjn42iHuOhqxbMGWKDEWFd7IKG9u1001IucNTATDz8uQ6qSpltc1EH6+azT/nG@lists.infradead.org
X-Gm-Message-State: AB4q+uGGWqrQaZRgGacHyZ2yhzJcQKnBsbTP/AcnO8z/KYVpjFuKPYcQ
	hqCiSPF5FoXC61zXFfhR100nurfze5Pxn4I4MNlEmjrOsRMx8EzWwMqD
X-Gm-Gg: AZFdTZcSxbS58fkRakaP7+pUE9LoFZTV+zfc/VOh1VWB+mpKdJV6DB6nTeBiIO0WrVl
	4VR6rv13Cyf4dzTMW6/v4/JY3VM6ytHJ674L4urLrAsM/5lHOTGsZG8CTO6EZ987yJns1NDvyTF
	sAd98QXKb69PRrSVRsweBvFKtzIljob11r7IhwELLDkrwNWOGLyj1ZYsNa5LVad1gxkBUwBpAmW
	+0Z85tHbOxrJErcbXsZCP/iTgk5xs2j8VNDcNkYzkJz/cyfLcDyb0vIEI0Qpx8p6mPTkKy/YBt5
	hiPiwBlPbXVig8OcnFNBr7t1u0g1qa3HXfvKj/4JEten4X0InmCQEXuDp0Jl6hQyGZvgfuPZ/Fx
	fJQqOy843CcqVT5ci4RHvlwd3lD9b7RxuDyWsL2O95udsXzcgcUsMWKjgdJuS411iot0Hp3Rrhl
	8La6CrBRcNEAgfCt1FufMBFYfby0iD6/r5vOJQYeID2PfTpoX53SDqkYj4n8PI4ifnwSa24/nwV
	SsjnmliqtAWpRWdvrz7gPbCHOYJSN/oRD7pHqjVcKJdpym2InuO+dXJaGra5Ex7vzD3FBzzday3
	fVeFnISrkfZt7ePwfD2/FBh+niqDCryu5PHkB8iIpEMbZ2MivVPaW+GoOUnr2VO0UzB4cfKJBkA
	OBfKqf00C2gihFQ==
X-Received: by 2002:a05:7300:2146:b0:387:4d80:eebf with SMTP id 5a478bee46e88-38a7258570emr706282eec.5.1797480881734;
        Wed, 16 Dec 2026 20:14:41 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm18143399eec.27.2026.12.16.20.14.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:14:41 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 0/3] Fix poweroff restarting the board on Firefly-RK3399
Date: Thu, 17 Dec 2026 12:14:23 +0800
Message-ID: <20261217041427.926-1-yaozhonguwl@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_201443_738121_798E2FAC 
X-CRM114-Status: GOOD (  15.30  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Firefly-RK3399, poweroff can bring the board straight back up.
U-Boot reports a power-on reset. The vendor kernel drives GPIO1_D0
high during normal operation and drops it before requesting shutdown
from the RK808. This series describes that line and the vendor's
200 ms settling time in the device tree.

GPIO1_D0 must stay asserted while the board runs. Releasing it
prepares the board for the RK808 shutdown write. The PMIC still
performs the power-off. A gpio-poweroff handler would pulse the
line and expect that sequence itself to turn the board off.
Keeping the GPIOs with the system power controller lets the driver
acquire them at probe and release them in order before the write.
The 200 ms delay follows the BSP. I have not measured the minimum.

The vendor also releases GPIO1_B5. Mainline assigns that line to
pwm-backlight, which deasserts it in device_shutdown() when bound.
This series leaves that assignment alone.

Changes since v6
----------------

* As Heiko pointed out, the final power-off callback runs with
  interrupts disabled. Move the GPIO operations and settling delay
  to SYS_OFF_MODE_POWER_OFF_PREPARE. Keep the PMIC register write
  in SYS_OFF_MODE_POWER_OFF.
* Shorten the comment in the probe path shared by I2C and SPI.
  Declare the loop counter outside the loop. Register the prepare
  handler only when the power controller has power-hold GPIOs.
* Carry Rob's Reviewed-by forward. The binding and board diffs
  are unchanged.

Testing
-------

I built the arm64 Image and Firefly DTB and compiled the RK8xx core,
I2C and SPI objects with W=1. I booted 7.4.0-rc3-firefly-v7-adb with
CONFIG_DEBUG_ATOMIC_SLEEP=y on a Firefly-RK3399 with an RK808.
I used a minimal initramfs and the installed Armbian DTB, which
already describes the GPIO and delay from patch 3.

With DC power connected and USB Type-C disconnected, the test
recorded the RK8xx driver bound and GPIO1_D0 held high by the
power-hold consumer immediately before requesting power-off.
The activity LED went out and stayed off. The board did not reappear
on the network during a two-minute observation window. This was one
power-off trial. The log ended before the power-off syscall, so I
could not check for atomic-sleep warnings during the final callbacks.

The v6 cover letter describes the earlier comparison with and without
the GPIO on a downstream kernel. The previous versions and review
history are linked there.

https://lore.kernel.org/all/20261101154053.3874-1-yaozhonguwl@gmail.com/

Claude Code and OpenAI Codex assisted with the original analysis,
patches and commit messages. For v7, Codex helped address the review
comments, build the kernel, prepare the test harness and summarize
the board results.

Yaozhong Li (3):
  dt-bindings: mfd: rk8xx: add board level power hold GPIOs
  mfd: rk8xx: Release power hold GPIOs in power-off prepare
  arm64: dts: rockchip: fix power-off on Firefly-RK3399

 .../bindings/mfd/rockchip,rk801.yaml          |  5 +-
 .../bindings/mfd/rockchip,rk805.yaml          |  3 +-
 .../bindings/mfd/rockchip,rk806.yaml          |  1 +
 .../bindings/mfd/rockchip,rk808.yaml          |  5 +-
 .../bindings/mfd/rockchip,rk816.yaml          |  5 +-
 .../bindings/mfd/rockchip,rk817.yaml          |  4 ++
 .../bindings/mfd/rockchip,rk818.yaml          |  5 +-
 .../mfd/rockchip,rk8xx-power-hold.yaml        | 42 +++++++++++++++++
 .../boot/dts/rockchip/rk3399-firefly.dts      |  2 +
 drivers/mfd/rk8xx-core.c                      | 46 ++++++++++++++++++-
 include/linux/mfd/rk808.h                     |  4 ++
 11 files changed, 115 insertions(+), 7 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/rockchip,rk8xx-power-hold.yaml


base-commit: 65e4fd942f72a9dba0e4e257290c4fa1aa756854

