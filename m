Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C554606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BKikxZ/k;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjLpN3MW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rdHO622kUwt70HFVtdR1ArqTo9jyCaAMSFHdaKmCxsQ=; b=BKikxZ/k5gP0myQJsu+3UMai5B
	Vl+4TO9bX5mCc/lrOyrc3+cubaCwJHKMMkH2UM+s8aukbBtScsKvCQEvGMvamvViswl+obKHv9Aur
	vcuIByWMZFKsLGPRmlkW4SKHqc2AdEZNgzM6GJ1TMryCCNDwmAlNFcfKbfMWv5dYBfZnkrc3Tj0O0
	HDdbERHE+TArel9fmGZdtTSWqm2El9+U3FRKEz1BzHjWLGH6LE5H0kPou2mBRIcvo8ZZa7ljRrVyd
	6yd3D9TKXkabM25prfgLoTwmhzc2xU46M9cJ+HilRXRZ0jHJKAEyNHml+3YWnkbow8s81fAAoMKnN
	3qAyDcNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0kq-00000004WuD-2slC;
	Mon, 30 Nov 2026 12:45:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0kj-00000004Wri-0rsE
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:45:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C489B4342F;
	Mon, 30 Nov 2026 12:45:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796042704;
	b=nf4/o/6HEKC47gXcj00mcGKuFISX/M5lsEGmCSRwI7qeollvdmD5961QlY8TVRTbHODH
	 oTpzW/zJkNChJaP3Qh3d3Ud8YCc0YQw0xhYTVYWyegsVw9WmNipEbtH0vjaOmJ+gqCFz3
	 KrBkvJMdaz/HKVNNi+KQJ6Ih7r3aZ1uCygvZw6vQk8DsxZRbG+IqTT1Yz37jvLWSU12wA
	 YkFN9oC4LCnDYco83DSiat64oPRvQyDMwfWP6rzmB18RMGf7c4+WFH2dl+iBiKCnW0MHb
	 Elg7Uboev2PYuQkcOOcj4nglvVlvL+irlTLfuu7jpaZKK5SpWrh2p9GtCsZvA03D1qA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796042704;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=rdHO622kUwt70HFVtdR1ArqTo9jyCaAMSFHdaKmCxsQ=;
	b=GOQzmBIJ2UD4NYPjQ8qjEnxvxUNEmTD7Anglxg5AYDX+BX3kE5GtYUxABG1tZPdF8H/q
	 1HSTC9EliTfEvzZwmTobti4dgXbG9//24bwekPiIaDPVKVL7qCz0zGgVkJ0RAcmEXgf+J
	 tuPYlv7/ZyaNRmSQ/0JtcsvVGytOXHv3LP5x6hd9iVItDgorpTGdSa/hyRLZxcErIlCCX
	 avk+nJo3DJA+mCNUsg/vKO7sJ4VSOl+1gKKk6gEMWv/rD7CXicG/SKhN1To7KHBB/R918
	 4MhSiZ/y3jf/al/LNXa8p2iY96bSdtuGIXhNzAm7OfM6Mnds8CaWfR5ynryWzSfM2OA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 52F581F00935;
	Mon, 30 Nov 2026 12:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796042704;
	bh=rdHO622kUwt70HFVtdR1ArqTo9jyCaAMSFHdaKmCxsQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=MjLpN3MWtwczZb9waLSxWSSMmDADfnU/n1YP+LQHz2bvZq0ZFmRshR8slNR61JB2T
	 ELOsKELgLtHJtwkTxAISJZmYf46SlntAu+W/ce16ilCI/kWEQSsf4ZHoIrEla/YRHk
	 cza5rxrCz67zhSMpUDsETkpfbUdEOP+reL59CinfJZVCA101wBTcd+TNmOIfzKZnuU
	 TKwljNADv95zCarOLdJTj98LP2DoS5U5YEsOSU5edFg/faxoSQrX3rit8ZpcJzM2R6
	 PLFFs6mGsN4gubFj/8hJF6pi5waOEyLoswKfHeqtK2+jemyYOucWSbo3LStu4oCpTB
	 6JbwTKAdQVkog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AC7814E848;
	Mon, 30 Nov 2026 12:44:53 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH v3 0/3] ARM: dts: cortina: Enable CS7542 Almond+
 peripherals
Date: Mon, 30 Nov 2026 15:44:52 +0300
Message-Id: <20261130-b4-cs7542-peripherals-dts-v3-0-f9da13176728@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/41V0W5bNwz9lcDPuwNFSpQUDMP+Y9gDSVHNXZM4t
 V03RZF/H500Q2ysXR5s4xr3HJHnHFLfNnvfrb7fXF992+z8uO7X7X080C9XG7uR+w++rCOeNwj
 IKSEtmhfb15JxeQjkw43v5Ha/jEN8piBIsZrb3AT+YedzfXzm/vOvl+f9Z/3b7XAi/P7Gzj99j
 kMPL69tVPa+2Pbubj1cXylLn0LZPKdWTbkPstKaZNU5jZJ5Gfpy2J3v9/Jc7fXVb9+LxddiHx+
 XY19gSdOSdtABvf7x4U7W21/jrN9/hIdX8Hp/sOVYgmGiei1WvFf7f4bUXxk+PKzb5cjBQFV8C
 Eh8j3fU8G8DK0YJLQgGNADtXFvjdxCkRXZ3y+HLWL6Mw0mGtLSU2oDcbA5/VwmvDHa7tY/L/fa
 wztV3yzEFGWMnKhXE8VLTBznYzTMV1ulYoBQ1GUpGU63pqYUZLuLU2tOY1M5R4ty1mAnPzJB7R
 QKQ1nNKOkzAJXXRUs9RpQzLM3kPt1uhDJYzYqaGWGaBOSYT197PUcwzDvKK0mYvSQzcU8PcwXs
 rmWRi19EuUHWq9wwFufikkdwYQ92cimQ2AE4yR7WLvqB6gwKnn1EcLA1gLxBhnx6FzT44qVK56
 IsgUYxASDIrCxeIGMYhSZl0JmDKfmK4QHnj6QIdW+3CUazXCb0NZRuUWayk0uhCw9xdcu3OTW3
 MGLfa0WuEiUARTbsZDqoXfflJoFqRqdkYzhUhz1Cvc2StEELF2SbncxQxoEhLTCE5heijE6Ahm
 UrpIzdy6aOlc1SqiWq00dKglGHEOy3qahDLQayLIEoUCBcVSnikppEhbqMCjNZq4U4zTIyMDR5
 F8MWv/x6F2CifTNrHmIftol8PvtwEaQzDer8eXibCOGfAEutqyg8nIjpy67UTSjKSbDkNGZxji
 ojzoB7GNUx20bXGhiVmRCBomhrnsCR2yUQpFBomSDPifpE3KeEdFEXVlnMsUA/tBJNoje0q0m1
 EYvkcpdAIuLSkMybqpEyMgUKYVEuC+ItrmFQuUjp8hoPO3MG8c4uY1qKRIM4he6Kmfcbiuchbx
 Pk0mp1iJSWnMTGNmrVgcZtRMHoxKFXPUW2MOnFw6RDvlYikgRqzlshSigWXKYhH2pxun5t1f9j
 uvj5fdMf0fNl8N7X+5E4LQ2Gp5phDOVR6Y+gz6xHfMrWfMWEwxYrRTiJW63zL9PT09A/wxlBpi
 gcAAA==
X-Change-ID: 20261123-b4-cs7542-peripherals-dts-dfa20a5c748f
To: Russell King <linux@armlinux.org.uk>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Fil Dunsky <filipp.dunsky@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796042692; l=7025;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=ptL0wMLigYxxQTgJ+0xErZshPu6V2kpgwDemy9n768g=;
 b=hNFWjn7eQUsacPgFwxC8pxPuKxLnKZ/P8N/9MAS8d+TpvtF4+oSEOORrcQyoCb9MjX53Hx/KB
 MLh4FTuQTmdCYiS3zv/BhEPToTFjCKVytYemygZvj0PVdPpuYqsvbl+
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: filipp.dunsky@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the CS7542 controllers in cs7542.dtsi and the Almond+ wiring in
cs7542-securifi-almondplus.dts. Enable the peripheral drivers in
multi_v7_defconfig. Platform v9 supplies the minimal bootable SoC and board
descriptions; this series completes them using the subsystem bindings.

Use the global syscon for clocks and seven independent network-engine
resets. Describe all three PCIe Root Ports, with one owner for GPIO92
shared by the Wi-Fi endpoints. Put endpoint addresses and factory NVMEM
cells on the actual PCI children. Both QCA8337 CPU links use rgmii-id,
matching the tested board wiring. The MDIO input is the APB clock, as
confirmed by a differentiating clock-domain measurement on Almond+.

The NAND node describes the AXI clock, interrupt, data aperture and
separate flash reset from the vendor resources and posted NAND v5 binding.
The NAND driver has passed the recorded Almond+ checks; that is driver
evidence, not execution of this publication commit. The board properties
follow the tested OpenWrt integration.

Validation: the final sources pass unsuppressed preprocessing/dtc and
complete board schema validation. Reset/clock specifiers, PCIe addresses,
shared PERST ownership and NVMEM cells were checked explicitly. The final
dependency stack is checked with b4 against the base commit below.
Earlier combined revisions passed full native ARM builds and RAM tests;
no new hardware result is claimed for these DT-only changes.

Clock/reset/pinctrl v6, MDIO v4, Ethernet v4, NAND v5 and PCIe v3 are now
posted. Prerequisites select their published code and binding patches;
independent MAINTAINERS-only additions are not needed by this DTS stack.
The bindings and drivers can proceed through their subsystem trees, with
this board series following once those dependencies are available.
No offload-specific overrides or personal LCD package are included.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
Changes in v3:
- Use the published v6 global-control bindings and reset provider.
  The symbolic DTS reset references are unchanged.
- Clock/reset/pinctrl v6: https://lore.kernel.org/all/20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com/
- Link to v2: https://patch.msgid.link/20261128-b4-cs7542-peripherals-dts-v2-0-ccab93aac77f@gmail.com

Changes in v2:
- Remove the board APB-rate override in the same patch that replaces the
  fixed APB provider, keeping the DTB buildable after every commit
  (sashiko-bot).
- Clarify that the existing watchdog node changes its clock provider; it
  is not newly introduced (sashiko-bot).
- Validate the Almond+ DTB after each of the three patches; final tree
  contents are unchanged from v1.
- Link to v1: https://patch.msgid.link/20261127-b4-cs7542-peripherals-dts-v1-0-7ce24b842b3a@gmail.com

To: Fil Dunsky <filipp.dunsky@gmail.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Kees Cook <kees@kernel.org>
To: Tony Luck <tony.luck@intel.com>
To: "Guilherme G. Piccoli" <gpiccoli@igalia.com>
To: Russell King <linux@armlinux.org.uk>
Cc: linux-arm-kernel@lists.infradead.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Fil Dunsky (3):
      ARM: dts: cortina: Describe CS7542 peripheral controllers
      ARM: dts: cortina: Enable Almond+ board peripherals
      ARM: multi_v7_defconfig: Enable CS7542 board peripherals

 .../dts/cortina/cs7542-securifi-almondplus.dts     | 342 ++++++++++++++++++++-
 arch/arm/boot/dts/cortina/cs7542.dtsi              | 321 ++++++++++++++++++-
 arch/arm/configs/multi_v7_defconfig                |  16 +
 3 files changed, 666 insertions(+), 13 deletions(-)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
change-id: 20261123-b4-cs7542-peripherals-dts-dfa20a5c748f
prerequisite-message-id: <20261122-b4-cs75xx-v9-0-1fc1b90bd097@gmail.com>
prerequisite-patch-id: 104c6fb668f30ac8c2c5b3b6c524c18caa8808c4
prerequisite-patch-id: e7d503348cbec7558cd084162133f8e34df1c1bc
prerequisite-patch-id: 1d5770db02b983d012f6c58806fbf3f5291a06c9
prerequisite-patch-id: 8515988ae3509d4289a8d845803353f5ed412982
prerequisite-patch-id: 6c0137d52f201d8ec085ee6cc7b2d49af15583d8
prerequisite-patch-id: f591d13e0d394441e3cd28149633c1133bfb79ee
prerequisite-patch-id: b3dad3ee0f7e08ea9e942fd83f3d2a06ff8fb164
prerequisite-patch-id: 4fdf33aaedc9ca7f4d7a59b48e4ae55c497462e4
prerequisite-patch-id: 9b4a468b7b74861017ef533ba0a5574bc14b212e
prerequisite-patch-id: 1f232c94dd3fc0d862203b7c0c1449e6ba9a6859
prerequisite-message-id: <20261120-cs75xx-intc-v5-0-f2be75c5e97c@gmail.com>
prerequisite-patch-id: d1aa6857057b1e76a68ba14d4ea17352ffa90c7e
prerequisite-patch-id: 1fd32c18f2d4a7700528bf45da72b30b62744171
prerequisite-message-id: <20261119-cs75xx-gpio-v6-0-37aeda0aaedd@gmail.com>
prerequisite-patch-id: 7189d6a033e0e18b87b72f3f9b49a1c71a97a2b8
prerequisite-patch-id: a70999df9edd8fbb4ea81ca7e782aa89f52b4a06
prerequisite-message-id: <20261124-cs75xx-i2c-v8-0-d0800b967886@gmail.com>
prerequisite-patch-id: 1ccad6a46a6b3391a0244edbdbc4949b6614e271
prerequisite-patch-id: ac9ec16b2e96d5580a256823ab1330098380ae32
prerequisite-message-id: <20261121-arm-twd-wdt-v9-1-8118d048cfde@gmail.com>
prerequisite-patch-id: e8d416021a43d45b01ac95877bb1c42a46d30153
prerequisite-message-id: <20261124-arm-twd-clock-notifier-v1-1-62933570ae27@gmail.com>
prerequisite-patch-id: 66eb0299dcb45847726974805c675a856fea149d
prerequisite-patch-id: 27fe25055bcadb3c3fbc8b6788f31c2fb791df38
prerequisite-patch-id: ae69b5cca6f4604972300a89411bdca0ea19ab57
prerequisite-patch-id: 55dc4f1e91fc85340c4422438225f50fdf636799
prerequisite-patch-id: 66fccae72a8f951ac0ee182490e98543af29bd89
prerequisite-patch-id: 7fbe9405265ef3d1ec62811415a46c0061afd7c8
prerequisite-patch-id: 07e805007e8d5e0c1d06e50a9ffe799f9d61bb35
prerequisite-patch-id: 5301369d9b5f76a650c5e6c01b63bf10634e9ffe
prerequisite-patch-id: 5e86fea092879a6940e7f098db6cd346ac515837
prerequisite-patch-id: 49ea479e68bcdf4bb792e712130b22cb9cc2d378
prerequisite-patch-id: ebd89772638cdde67204f9859648c532072f8f64
prerequisite-patch-id: 3602aa81630ee3e18d9302c23cba59d483ea9d81
prerequisite-patch-id: 1713798d81d3140dea98cb980a4bac9aa22a3780
prerequisite-patch-id: ead1ebcb89468d700d8875693f405460d6d5a2c8
prerequisite-message-id: <20261124-b4-qca8k-two-byte-header-init-v1-1-c644025b69fa@gmail.com>
prerequisite-patch-id: 48d4c38319b803b22db91864e3321abdb6ab32b0
prerequisite-patch-id: 9d8ec97932a1c3a4c41dad64e27364d395e8821c
prerequisite-patch-id: 1b20a366220308b1864130aaef2a53816101f442
prerequisite-patch-id: 0a571205b2bb84488ae379a21ab734caa9cd15a6
prerequisite-patch-id: b08306581bf5dcd6d5543b00ee75105dc67c2355
prerequisite-patch-id: def18de6690ce96865075b4bb64cb8138b9f8cf7
prerequisite-patch-id: 6a6f50f93cfd1e3df21d74b525ecf4882e5c057b
prerequisite-patch-id: 8dd7f2d65905ec5c2dc0bc66b56301048436a6d1

Best regards,
-- 
Fil Dunsky <filipp.dunsky@gmail.com>



