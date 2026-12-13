Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8DA606A692
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 10:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yg75LnqD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSnMkgDO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dnyZ8eTG7CdJp9w0DHVuArmhj0cADZLl6dYeDi2uVLs=; b=Yg75LnqDoWeKoy4JSsMGxpk3WP
	SYsu5d7Tma5fbZsNSPqJ63zknKXFbaHZN6aCcEVYiEkw4z4HKasCoTVZDWSp+QWv9QFajxiTDX3jG
	U+EYEKCePk/GSnRpruy22b/K07HByaDlgB+TSMoEetPXJmFBiYTB/vzxoNx0bMyulrdjDeRdefe3C
	6WSFCLVXnIPIEJHye23o/M9ewT8uba4GrEBWVy8DYrbykDR9Tu0uJn9ZDK4n1nTNFCkjKY70TnWqX
	In9zno18swRuU4Bt4NmjuJebxEjI2Bxrtrl6jYD1SvnXWfEgXUjX8fwdVdcBbrO72Pk7/d4Z2JZ2d
	IXsFyySQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xch55-00000004cvn-0RCJ;
	Sun, 13 Dec 2026 10:45:27 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xch52-00000004cuA-0pIo
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 10:45:25 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c5336a723adso297588566b.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 02:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797158722; x=1797763522; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dnyZ8eTG7CdJp9w0DHVuArmhj0cADZLl6dYeDi2uVLs=;
        b=hSnMkgDO1wGbcEE9NzwWPhRG3rVErFCx3efGMjZbYYNDHv9ArPjDgEGyxy9qE2lX1O
         M1NvXvGdk5hKwTdplIvXA2r8eKeZrTPRYmf7BD1m8MTXtBeu+ClgDOM4YWaJvsIIT5So
         nIGBX0aU2FsduaEwuxX2v+N2AqHjWWalySHXZqmL2GV96uI28WY9aiLCHnhPiDdsROVP
         kTMrH9f+woorhNl9Ry7DNHHUkgoRQUAl+NbExO1R7Xujzw7FGjJHG25XUs7o/pehHN9f
         uVXPVoVKVsa5seOnCCQ7OvJO+YUedun5PfEqZY7FjprFR1QtvqacXX5Mjbx6L9O6r+FP
         hvgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797158722; x=1797763522;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dnyZ8eTG7CdJp9w0DHVuArmhj0cADZLl6dYeDi2uVLs=;
        b=g0nnU+McVnESWrLcLAcnNTnXQE9zkZp7hCfIoMN18bZ29Evi82XDVZT0NkNOGXL4Z9
         +/TMgKnN01FjgSunKLPIx8IYTeekEzxv9+PD0Uj7uhKw4X8Iom8lN1tDI1mhXowWzZP1
         PyzjtbWHO9IhEqpmRfKTdoRbVvGF70vXd40MPPy5e+MPSRAvYP+3AENYKc7MmDFEV8kI
         LyrqJE77YPZCfwqetWHWY61gFS4LEaGF6kjC2k7osOEQClofyFt/vlNmlpcIFWkP9AOF
         3EJKSGCmPlip99m8qticdSyqiLdeDfqRzQj4/RhdnEn16NMZWMykjG3NTX8OBsPBHM9F
         ZbfA==
X-Forwarded-Encrypted: i=1; AL+hErG3eGVKd+Rrv8jpqUaJ5bxrQVxKV4A+fleV5ZVFcEn+kYZc979EzfydyNhb5Vo86MYs9v/08+T9sFHj30fry8Fe@lists.infradead.org
X-Gm-Message-State: AB4q+uEo13/Hz+EvpS5zLy/uy1fZCjAWl/thDKHueK1urGDPW9P8uj1p
	HmqmZa1CDcwLlpPl6tZuaXXaJkxhltDr5igulS3na5hVKf8tRHErvtFj
X-Gm-Gg: AZFdTZe/Vs998PTY8zriFchmbgTc9nECOcwuHzcx12tmGqB+rIdGxSYyNHjG40YGtGw
	iapMSInCNqekZ7PgWH9XR8ufIOQXiAsipk0saGfssE9EgmfqCAi+4eP2dHqxPRyDXHElOVh+DhJ
	8KuheJaGspZhCbEDAfQofE3oaa+of+00SgsumJjKyFQK++3cnVaaSpT4k6cmU/ZZs/rxqoGDjRF
	KMrGSwO+gZBe4L4e4CDShq3tXouMeijzGRl+/Psj1LJHozdHLrBdzccOYKMfy5J7RlKwZqh81Wb
	NLH+viJZU3ZN/Ti6N4VxmmEeg2ACzyxqAc39UGlznboFLF3l2cXcoNVkmdyj2x9m/OklqebSaHp
	BSl/41Rqhinhm+tdg97FkYhXEygJT9PGzvKa+zwrF4sHYPVZF4sHfi2/u2+Ju5J9fy4qtusrfQT
	7J9SW3FfgObJgmLVVhO0C11xuv+JTHg6HvpLcRGTKT3ItBR4PM570qt/2142Q546BoyW1Ek1Pe+
	Wdb2/Ep0Ucpuee7Q3RtTyrvnwsSvb8HFqj2BHtMbwCt3HaEM/SYZlgThNo1cjCCmOT4WDvOo/PL
	qakqB2DwgYrQfMlnFNpcgwuqkQ==
X-Received: by 2002:a17:907:e8d:b0:c55:88f8:755 with SMTP id a640c23a62f3a-c55eddffb48mr241724166b.42.1797158721888;
        Sun, 13 Dec 2026 02:45:21 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6d35sm56115666b.52.2026.12.13.02.45.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:45:21 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v4 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Sun, 13 Dec 2026 11:45:13 +0100
Message-ID: <20261213104515.2030408-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_024524_249220_CD3A0A21 
X-CRM114-Status: GOOD (  16.61  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a driver for the SYSTEMPORT Ethernet controller in BCM47622
(BCM6755 on ASUS RT-AX56U). UniMAC is like in bcmsysport, but the DMA
engine is different, so it is a new driver.

Tested on RT-AX56U WAN port: iperf3 TCP 940 Mbit/s both directions,
ping up to 1500 bytes, MTU change, link down/up. With my local LAN
patches I also tested routing and NAT between WAN and LAN at about 1G
line rate.

Changes since v3:
- stop: if the DMA does not stop, do not free the rings (leak them)
- stop: disable TX queue again after TX NAPI is off, stop it before
  register_netdev()
- RX: read RDMA_PINDEX with readl() for ordering, reset the descriptor
  status when the old buffer is reused
- UniMAC reset: do not keep an old SW_RESET bit, read back before the
  delay, same for the TOPCTRL flush
- stats: use u64_stats_t
- Kconfig: fix the name of the SYSTEMPORT driver in the help text
- all from Sashiko; add Conor's Ack on 1/2

Changes since v2:
- RX: do not drop frames with RSB byte 0x0e bit 0 set. It is not an
  error bit, v2 dropped all TCP frames (ping still worked)
- probe: stop the DMA left running by CFE after a network boot
- RX/TX NAPI: ack the interrupt before the last ring check (Sashiko)
- TX: fix tx_cons ordering with smp_store_release/load_acquire, drop
  too long skbs, try_stop on a full ring (Sashiko)
- lock UMAC_CMD read-modify-write (Sashiko)
- set max_mtu, RSB and frame must fit into one RX buffer
- name the IRQs <ifname>-rx/-tx
- binding: describe the interrupt router, drop the mdio node from the
  example, BCM6755 uses the BCM47622 compatible (Conor Dooley)

v3: https://lore.kernel.org/all/20261209080642.24787-1-wafgo01@gmail.com/
v2: https://lore.kernel.org/all/20261206193516.136771-1-wafgo01@gmail.com/

Wadim Mueller (2):
  dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
  net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

 .../net/brcm,bcm47622-systemport.yaml         |   75 +
 MAINTAINERS                                   |    7 +
 drivers/net/ethernet/broadcom/Kconfig         |   13 +
 drivers/net/ethernet/broadcom/Makefile        |    1 +
 .../net/ethernet/broadcom/bcmbca_sysport.c    | 1212 +++++++++++++++++
 5 files changed, 1308 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
 create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c


base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
-- 
2.56.1


