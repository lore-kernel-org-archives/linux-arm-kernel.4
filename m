Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67C3606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 23:50:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1SJ1+QHI;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Y9Jrjs3p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MbVO9qgnxUSETFWlWw7RrYA4eI1yneUg2wAZfj0rBDU=; b=1SJ1+QHICgHlo+
	wwIw3zdq3xCy6LbVMKHHzETMSqrB98qxZ/r4FtsjpYdKdgvpqhRHWbWX6UVzhUtgmM1hoC8LQTgZQ
	PYrJUveLiEUxRx1XRkpFoaOGPn/+OxuZff7eXG+e61zc3mM/YNUFAnzknc6F3uDBD5ewwQGzUleaJ
	OBcVG36GQiaM3xsSNKKaKnZgpRl00kxGtczuxN5WIQC+HMXJftp2plo0ICPIv13gE0+eeHObHYv9E
	gl9CInIgcg+xIMgQvZmlI+btUWJniEVhoKAGNRGl0zzowaOZqoO9p+pSGXLR721CQOq0ii2G+bCtj
	au+xbG4uoYBVT9FEJb1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnuM-0000000Gsyq-2vaM;
	Thu, 10 Dec 2026 23:50:42 +0000
Received: from mail-pf1-x463.google.com ([2607:f8b0:4864:20::463])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnuI-0000000GsxF-1qeI
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 23:50:39 +0000
Received: by mail-pf1-x463.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so37548b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:50:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946637; x=1797551437;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MbVO9qgnxUSETFWlWw7RrYA4eI1yneUg2wAZfj0rBDU=;
        b=VeEmWEmN2NqefaMyWZ8UZZgqD23NPcKyvOIJjJD5Yho7kbEetZcyCI8ZqTirHVzwa8
         y9ihe4PsaR1+B1veRoXfOWBNwt0UYs8CosLUCWYr07ZgNzoQc7SDLsl0bBBPUCzPLP67
         hpJQloF+rsF6QN6sO6Jv1g0wtRRzMZDRZcG5IJZ8WmzhBql6dnxgccf10R6wmJBXSTuh
         nkaJGdxpPXGwl95dcWjiTh+7r54iFo4lQ5eXPqHsYhy4hSwy90Ec7x+HfoQpTypGxjS5
         wHLUX8y1qW8PBNsAwz6PDPQmKClmYXoeD6b1N1I2O/Rd3dMhXdVIA1qNyG9j0AGzV7s8
         nk8w==
X-Forwarded-Encrypted: i=1; AL+hErFxeGJ6hxMeSMUKjVnFp+QHsx/Xt4Hr/mJM/eYIy8q4ITZWGVpqrCzcAhaWE5rln94DxTcPrmq36wRE3viuZ0Sn@lists.infradead.org
X-Gm-Message-State: AB4q+uFJoNaOOoCcGDtRY+6AUTSm56HOSpKXvasFsffPcWoD9C/CZKl8
	ZgXziXzgo+d5+vlM9W5YqzAkf8KD0IEh3xT9j+pPisvnTeHSg+O3tGuIiEdOyG/m8rSZow/BN8c
	AH3YrdfFpj71RrlltSxViukqFbro321r/sJ4rF8FaeG9fMH8JoDOga4l2X8STvAbbGBprpXYIUB
	bUAcDvMgkrAhDsP3AoxKWBRV0ahgGGuSfNQqA4+/L31PQLGOL70TfrbYp1gIEhAJJeGReNdi5gI
	0xZKoNj14wZ7ASsNfueBEQCvENypTjIcvA=
X-Gm-Gg: AZFdTZdnMdt9pQq+R7qh5mh6ZlVkiFu88YQ0ZvhS79qL6SL+mL4jIPBNqYUlLpMLbne
	cuH9/bp2VG+kmc61jgUGrRELcjnuL29xF1ssscy87NvPI4J4eN3Ln0fui9B/qaxRoqkvpg1Zwkw
	uSPE7y/a25Q9mb0THexuRCvkwYWOKjfmi5BHZ9cIWsddpsB1qUkDF6QJXe+hjQEwVQiDcBU8pwI
	o2jTZo2o9a3rtbV9pTH24zsC/fu7fAvMzGvMUlTifoBIN7MsSUZVlvJn1VzYjeUifWh3hpY8xGe
	ZsC/Of5U6JD/+aIAqVdhMgI4MVoR1yNAXCdwr2RWqliH2tEBtckmlTRKUOmwMNpwFuBFhVA3wzc
	7W3B7j49cNQo+u77VeWoZFuUg086WkD416cmrtUqaoqukYC/y9o9NFPzRE6/aPO74Ru9nJFY60L
	AWHrq3xncxXdbTDN0rxk+XyMoWxhfSDCC2bKL+9DrFljA=
X-Received: by 2002:a17:90b:5306:b0:3b4:184c:c20e with SMTP id 98e67ed59e1d1-3b8ba1df8d0mr544803a91.4.1796946637368;
        Thu, 10 Dec 2026 15:50:37 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bf33550bsm119326a91.4.2026.12.10.15.50.36
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:50:37 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e66b88b31so1141551cf.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796946635; x=1797551435; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MbVO9qgnxUSETFWlWw7RrYA4eI1yneUg2wAZfj0rBDU=;
        b=Y9Jrjs3pxCqFfM+au8czZZujEQpKwxRCu3IT0y94GRQNiMMXqSIGUAk76e/nBzgL0G
         9r67tGYzKKpOqkDrIiek6Xq8qIaZTlX8BhWjAeWRS+4gtG2gLV6xjdSr8Ik4WRMN/Rq0
         esbiZej1IJ3Bxqgtn+rA74DSMAqLnITcC+CFg=
X-Forwarded-Encrypted: i=1; AL+hErFOm0rh201ZD/zLLI/Ww7yYQuq7SyyEUVdEx+FWEtiKemLgz9PFfN7S/BBhX90WlGfd5wSJZ20Rs7gUVLkvR3iT@lists.infradead.org
X-Received: by 2002:ac8:5a03:0:b0:536:6bbc:6187 with SMTP id d75a77b69052e-55e991b96e9mr20562161cf.31.1796946634643;
        Thu, 10 Dec 2026 15:50:34 -0800 (PST)
X-Received: by 2002:ac8:5a03:0:b0:536:6bbc:6187 with SMTP id d75a77b69052e-55e991b96e9mr20561751cf.31.1796946633999;
        Thu, 10 Dec 2026 15:50:33 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a761f12sm4799201cf.12.2026.12.10.15.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:50:32 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: soc@kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Kry=C5=A1tof=20=C4=8Cern=C3=BD?= <cleverline1mc@gmail.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Andrea della Porta <andrea.porta@suse.com>,
	Artem Novak <artem122novak@gmail.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	Peter Robinson <pbrobinson@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	khilman@kernel.org,
	bcm-kernel-feedback-list@broadcom.com
Subject: [GIT PULL 2/5] Broadcom devicetree changes for 7.5
Date: Thu, 10 Dec 2026 15:50:17 -0800
Message-ID: <20261210235020.1277655-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210235020.1277655-1-florian.fainelli@broadcom.com>
References: <20261210235020.1277655-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_155038_492316_27A338CB 
X-CRM114-Status: GOOD (  17.11  )
X-Spam-Score: -2.9 (--)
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
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://github.com/Broadcom/stblinux.git tags/arm-soc/for-7.5/devicetree

for you to fetch changes up to 13d835fc8c6eeaf5a8624527428147dddb155cfb:

  ARM: dts: BCM5301X: enable gmac0 alongside gmac2 (2026-12-09 12:27:25 -0800)

----------------------------------------------------------------
This pull request contains Broadcom ARM-based SoC Device Tree changes
for 7.5, please pull the following:

- Krzysztof corrects the indentation in the bcm7445 DTS file

- Rosen continues providing fixes and enhancements for the BCM5301X
  family: enabling and using gmac2 as the CPU port, specifying the
  switch and adding NVRAM nodes (for MAC addresses) on a large number of
  boards, adding Wi-Fi/LAN WMAC definitions for the EA9200, fixing USB3
  on the EA6300, adding missing phy-mode and fixed-link properties for
  DSA/switch ports, and renaming bus nodes

- Artem replaces the deprecated LED fragments on the Raspberry Pi Model
  B and Zero and removes a redundant CM1 LED node

- Kryštof adds the DMA channels to the BCM2711 spi0, i2s and sdhost
  nodes along with the corresponding SPI binding update

- Peter adds the RTC wakeup/alias and the EMC2301 fan controller to the
  CM4 IO board

- Gregor adds the reboot modes to the BCM2835 firmware node

- I enable SATA on the BCM958625HR board, make its SATA DMA noncoherent
  and add the NSP SATA IDM registers

----------------------------------------------------------------
Artem Novak (3):
      ARM: dts: bcm2835: remove redundant CM1 LED node
      ARM: dts: bcm2835: replace deprecated LED fragment on Raspberry Pi Zero
      ARM: dts: bcm2835: replace deprecated LED fragment on Raspberry Pi Model B

Florian Fainelli (3):
      ARM: dts: broadcom: Add the NSP SATA IDM registers
      ARM: dts: broadcom: Use noncoherent SATA DMA on BCM958625HR
      ARM: dts: broadcom: Enable SATA on BCM958625HR

Gregor Herburger (1):
      arm: dts: broadcom: bcm2835: Add reboot modes to firmware node

Kryštof Černý (4):
      spi: dt-bindings: brcm,bcm2835-spi: Add dmas and dma-names
      ARM: dts: broadcom: bcm2711: Add DMA to spi0
      ARM: dts: broadcom: bcm2711: Add DMA to i2s
      ARM: dts: broadcom: bcm2711: Add DMA to sdhost

Krzysztof Kozlowski (1):
      ARM: dts: broadcom: bcm7445: Correct indentation

Peter Robinson (2):
      arm: dts: bcm2711: Add wakeup and alias to cm4 rtc
      arm: dts: bcm2711: Add emc2301 to the CM4 IO board

Rosen Penev (44):
      ARM: dts: BCM5301X: EA6300: fix USB3
      ARM: dts: BCM5301X: R8000 add NVRAM with MAC address for WAN port
      ARM: dts: BCM5301X: AC9: set WAN MAC from nvram
      ARM: dts: BCM5301X: DIR-890L: set WAN MAC from nvram
      ARM: dts: BCM5301X: SR400AC: set WAN MAC from nvram
      ARM: dts: BCM5301X: Add missing phy-mode and fixed-link to DSA switch ports
      ARM: dts: BCM5301X: EA9200: add Wi-Fi definitions
      ARM: dts: BCM5301X: panamera: add phy-mode to switch
      ARM: dts: BCM53573: add phy-mode and fixed-link
      ARM: dts: BCM53573: Rename mpcore node to mpcore-bus
      ARM: dts: BCM5301X: panamera: remove reset-names
      ARM: dts: BCM5301X: EA9200: add LAN WMAC
      ARM: dts: broadcom: rename pl330 DMA nodes to dma-controller
      ARM: dts: NSP: MX6X: use qca8337 internal PHYs
      ARM: dts: BCM5301X: AC87U: specify switch
      ARM: dts: BCM5301X: R7000: add nvram node
      ARM: dts: BCM5301X: N18U: add nvram node
      ARM: dts: BCM5301X: AC68U: add nvram node
      ARM: dts: BCM5301X: AC56U: add nvram node
      ARM: dts: BCM5301X: AC56U: specify switch
      ARM: dts: BCM5301X: AC68U: specify switch
      ARM: dts: BCM5301X: N18U: specify switch
      ARM: dts: BCM5301X: R7000: specify switch
      ARM: dts: BCM5301X: EA6300: set gmac2 MAC address from nvram
      ARM: dts: BCM5301X: EA6300: specify switch
      ARM: dts: BCM5301X: phicomm-k3: add nvram node
      ARM: dts: BCM5301X: phicomm-k3: specify switch
      ARM: dts: BCM5301X: R6300 v2: add nvram node
      ARM: dts: BCM5301X: R6300 v2: specify switch
      ARM: dts: BCM5301X: EA6500 v2: add nvram node
      ARM: dts: BCM5301X: EA6500 v2: specify switch
      ARM: dts: BCM5301X: R8500: add nvram node
      ARM: dts: BCM5301X: R8500: specify switch
      ARM: dts: BCM5301X: WZR-900DHP: specify switch
      ARM: dts: BCM5301X: WZR-1750DHP: specify switch
      ARM: dts: BCM5301X: WXR-1900DHP: specify switch
      ARM: dts: BCM5301X: Archer C5 v2: specify switch
      ARM: dts: BCM5301X: Archer C9 v1: specify switch
      ARM: dts: BCM5301X: DIR-885L: use gmac2
      ARM: dts: BCM5301X: use gmac2 as the CPU port
      ARM: dts: BCM5301X: enable GMACs in boards that use them
      ARM: dts: BCM5301X: drop label = "cpu" from CPU ports
      ARM: dts: BCM5301X: Archer C9 v1: enable gmac2 alongside gmac0
      ARM: dts: BCM5301X: enable gmac0 alongside gmac2

 .../devicetree/bindings/spi/brcm,bcm2835-spi.yaml  |  12 +++
 arch/arm/boot/dts/broadcom/bcm-cygnus.dtsi         |   2 +-
 arch/arm/boot/dts/broadcom/bcm-hr2.dtsi            |   2 +-
 arch/arm/boot/dts/broadcom/bcm-ns.dtsi             |  17 ++++
 arch/arm/boot/dts/broadcom/bcm-nsp.dtsi            |   9 +-
 arch/arm/boot/dts/broadcom/bcm2711-rpi-cm4-io.dts  |  21 ++++-
 arch/arm/boot/dts/broadcom/bcm2711.dtsi            |   9 ++
 arch/arm/boot/dts/broadcom/bcm2835-rpi-b.dts       |  14 ++-
 arch/arm/boot/dts/broadcom/bcm2835-rpi-cm1.dtsi    |   6 --
 arch/arm/boot/dts/broadcom/bcm2835-rpi-zero.dts    |  14 ++-
 arch/arm/boot/dts/broadcom/bcm2835-rpi.dtsi        |   2 +
 .../boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts    |  52 +++++++++++
 .../boot/dts/broadcom/bcm4708-asus-rt-ac68u.dts    |  52 +++++++++++
 .../dts/broadcom/bcm4708-buffalo-wxr-1750dhp.dts   |   4 +
 .../bcm4708-buffalo-wzr-1166dhp-common.dtsi        |   3 -
 .../dts/broadcom/bcm4708-buffalo-wzr-1750dhp.dts   |  35 ++++++++
 .../dts/broadcom/bcm4708-linksys-ea6300-v1.dts     |  51 +++++++++++
 .../dts/broadcom/bcm4708-linksys-ea6500-v2.dts     |  52 +++++++++++
 .../boot/dts/broadcom/bcm4708-luxul-xap-1510.dts   |  10 +--
 .../boot/dts/broadcom/bcm4708-luxul-xwc-1000.dts   |  10 +--
 .../boot/dts/broadcom/bcm4708-netgear-r6250.dts    |  27 ++++--
 .../boot/dts/broadcom/bcm4708-netgear-r6300-v2.dts |  52 +++++++++++
 .../boot/dts/broadcom/bcm4708-smartrg-sr400ac.dts  |  29 ++++--
 .../boot/dts/broadcom/bcm47081-asus-rt-n18u.dts    |  52 +++++++++++
 .../dts/broadcom/bcm47081-buffalo-wzr-600dhp2.dts  |   3 -
 .../dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts   |  35 ++++++++
 .../boot/dts/broadcom/bcm47081-luxul-xap-1410.dts  |  10 +--
 .../boot/dts/broadcom/bcm47081-luxul-xwr-1200.dts  |  13 ++-
 .../dts/broadcom/bcm47081-tplink-archer-c5-v2.dts  |  35 ++++++++
 .../boot/dts/broadcom/bcm4709-asus-rt-ac3200.dts   |   2 +
 .../boot/dts/broadcom/bcm4709-asus-rt-ac87u.dts    |  37 ++++++++
 .../dts/broadcom/bcm4709-buffalo-wxr-1900dhp.dts   |  35 ++++++++
 .../boot/dts/broadcom/bcm4709-linksys-ea9200.dts   |  75 ++++++++++++++--
 .../boot/dts/broadcom/bcm4709-netgear-r7000.dts    |  52 +++++++++++
 .../boot/dts/broadcom/bcm4709-netgear-r8000.dts    |  23 +++--
 .../dts/broadcom/bcm4709-tplink-archer-c9-v1.dts   |  52 +++++++++++
 .../boot/dts/broadcom/bcm47094-asus-rt-ac3100.dts  |   2 +
 .../boot/dts/broadcom/bcm47094-asus-rt-ac3100.dtsi |   9 --
 .../boot/dts/broadcom/bcm47094-asus-rt-ac5300.dts  |   2 +
 .../boot/dts/broadcom/bcm47094-asus-rt-ac88u.dts   |   7 +-
 .../boot/dts/broadcom/bcm47094-dlink-dir-885l.dts  |  13 ++-
 .../boot/dts/broadcom/bcm47094-dlink-dir-890l.dts  |  14 +--
 .../dts/broadcom/bcm47094-linksys-panamera.dts     |  16 ++--
 .../boot/dts/broadcom/bcm47094-luxul-abr-4500.dts  |  14 ++-
 .../boot/dts/broadcom/bcm47094-luxul-xap-1610.dts  |  10 +--
 .../boot/dts/broadcom/bcm47094-luxul-xbr-4500.dts  |  14 ++-
 .../boot/dts/broadcom/bcm47094-luxul-xwc-2000.dts  |  10 +--
 .../boot/dts/broadcom/bcm47094-luxul-xwr-3100.dts  |  13 ++-
 .../dts/broadcom/bcm47094-luxul-xwr-3150-v1.dts    |  13 ++-
 .../boot/dts/broadcom/bcm47094-netgear-r8500.dts   |  52 +++++++++++
 arch/arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts |  52 +++++++++++
 arch/arm/boot/dts/broadcom/bcm47189-tenda-ac9.dts  |  20 +++++
 .../arm/boot/dts/broadcom/bcm53015-meraki-mr26.dts |  27 +-----
 .../dts/broadcom/bcm53016-dlink-dwl-8610ap.dts     |   2 +
 .../arm/boot/dts/broadcom/bcm53016-meraki-mr32.dts |  25 +-----
 arch/arm/boot/dts/broadcom/bcm53573.dtsi           |   9 +-
 arch/arm/boot/dts/broadcom/bcm7445.dtsi            |   2 +-
 arch/arm/boot/dts/broadcom/bcm94708.dts            |   4 +
 arch/arm/boot/dts/broadcom/bcm94709.dts            |   4 +
 arch/arm/boot/dts/broadcom/bcm953012er.dts         |   1 -
 arch/arm/boot/dts/broadcom/bcm953012hr.dts         |   4 +
 arch/arm/boot/dts/broadcom/bcm953012k.dts          |   4 +
 .../boot/dts/broadcom/bcm958625-meraki-alamo.dtsi  | 100 ++++++++++++---------
 arch/arm/boot/dts/broadcom/bcm958625hr.dts         |   5 ++
 64 files changed, 1086 insertions(+), 271 deletions(-)

