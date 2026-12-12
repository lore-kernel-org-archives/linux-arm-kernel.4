Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FAAE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 06:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oKc7Ex3q;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=gcXlaoDu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Date:Cc:To:From:Subject:Message-ID:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZnXU4JDiXrWq9EtT52DJKEsoUYnIUWXfWEEXZ8H9xDs=; b=oKc7Ex3qmp77o6b22gBrMOnwrr
	TXVnr3vXkZqHC2Rv+EN0A5QypUNxjCuPrf12gBKPlZZR0Y/l9SsTLQQCQMPhTI7ch6LwpddWBQrNV
	wtrImRhkCe35Y5Yvq2ZH7nOG+M4rjI8itV4jZW0iPQAF+n+MBGlcfEZ1VuzIzgBK6Rb4vFmV+i+np
	k2n3pgq0dCpMi9bQAwyqAE1RnWndtTyd+V7kL6AdIIW+P7g1+oyKoxZDV762kIXzWHocEiToG4EqV
	ruvDh8UaCStlupuWztGkCF2+Pc/0L/9UicT1QgnovEi4FZQV4iLix3VJLQOEvKk2hyblmXjCOgYr9
	43ewwC5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGIb-00000002Zuf-0Wm3;
	Sat, 12 Dec 2026 06:09:37 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGIW-00000002Zth-3q58
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 06:09:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797055762;
	bh=ZnXU4JDiXrWq9EtT52DJKEsoUYnIUWXfWEEXZ8H9xDs=;
	h=Subject:From:To:Cc:Date;
	b=gcXlaoDuz+hqZUneWqh4SwlH7mEPhIXza5ZD466S0MAfDxya+maFm8uG+g3qhq8Ac
	 2sIuI1cv5HowvmrfIPXHz7pggxIpqQ6jMYj6QmP4RoV5O8+vuieSfvBYdjP4p8jtqZ
	 a4LdfsdBSjYPwwHcI4oXdV3raGcP4IB3YLyNenjmhCRFkdEI/jlxRkYT0g5dhc1Bt3
	 HzkFtyWnbGXOOc/qsyT5NXT5y6ASBLkOvl/ohthH0IB1i7e3DnG0UuMBDfJs/3hF9f
	 3X6MbR+Y39G2X0HuzHxRCrInpIBsA3afA45Y7Sakym5/QF2aaVc+M9IZVML4LP09G8
	 SK2lxE2JuGybA==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 856DA60866;
	Sat, 12 Dec 2026 14:09:20 +0800 (AWST)
Message-ID: <e82fd43655a30b4136d5513bf93c1e475207fad8.camel@codeconstruct.com.au>
Subject: [GIT PULL] aspeed: First batch of arm devicetree changes for v7.5
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: soc@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Joel Stanley <joel@jms.id.au>
Date: Sat, 12 Dec 2026 16:39:18 +1030
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_220933_345424_D66E5748 
X-CRM114-Status: GOOD (  11.64  )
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello SoC maintainers,

A bit of activity on the ASPEED front this time around, having not had
much time to dedicate to merging patches last cycle.

Please pull!

Andrew

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git tags/aspeed=
-7.5-devicetree-0

for you to fetch changes up to 5b5aef54019395591f2dd98b2fd60c947b8840b1:

  ARM: dts: aspeed: g6: Add missing uart nodes (2026-12-10 10:54:02 +1030)

----------------------------------------------------------------
aspeed: First batch of ARM devicetree for v7.5

Significant changes:

- Migrate SPI NOR nodes out of aspeed-g6.dtsi

  Historically the flash nodes were declared in the DTSI as a matter of
  convenience. However, that was not a choice of reasonable modelling. Most
  platforms overrode properties in the flash nodes, so Jacky pushed the
  remaining properties into the platform devicetrees and removed the flash =
nodes
  from the DTSI.

New platforms:

- NVIDIA MGX Vera C2 BMC

  NVIDIA MGX Vera C2 is a dual-socket, air-cooled 2U server reference platf=
orm
  based on NVIDIA Vera CPUs.

  - https://www.nvidia.com/en-us/data-center/products/mgx/
  - https://www.nvidia.com/en-us/data-center/vera-cpu/

- Intel JNCRP BMC

  JNCRP is an Intel x86 server platform with Intel Xeon host processors. It=
s BMC
  is an AST2600-based platform management controller on the platform's DC-S=
CM,
  providing out-of-band management of the host through KCS, network and MCT=
P
  over I3C.

- Intel AVCRP BMC

  AVCRP is an Intel x86 server platform based on Granite Rapids processors.=
 Its
  BMC is an AST2600-based RunBMC module on the platform's DC-SCM. RunBMC wa=
s
  chosen to enable a broader BMC ecosystem and implementation flexibility.

- ASRock X470D4U BMC

  The ASRock Rack X470D4U X470D4U is a single-socket X470-based microATX
  motherboard for Ryzen processors with an AST2500 BMC and either 32MB or 6=
4MB
  SPI flash.

- Meta Ventura2 BMC

  Ventura2 is a Rack Management Controller. It is a modular device designed=
 to
  manage liquid cooling systems and monitor hardware states within an IT ra=
ck.
  The system uses an AST2600 BMC for management.

Updated platforms:

- AMD:
  - Anacapa: Drop an EEPROM, add fan and I2C MCTP controllers

- ASRock:
  - X570D4U: Fix temp sensor, fan tachs, NVMEM cells, GPIO line names

- ASPEED:
  - AST2600: Add missing UART nodes

- Meta:
  - Yosemite4: Remove Floating Falls nodes
  - Ventura2: Add ADCs, GPIO names
  - Bletchley: Tidy style, add second-source LED and RTC controllers

----------------------------------------------------------------
Carl Lee (2):
      ARM: dts: aspeed: anacapa: Remove unused EEPROM
      ARM: dts: aspeed: anacapa: Add NCT7363 fan controllers

Cosmo Chou (4):
      ARM: dts: aspeed: bletchley: Sort i2c device nodes by address
      ARM: dts: aspeed: bletchley: Fix style warnings
      ARM: dts: aspeed: bletchley: Add second source PCA9532 LED controller=
s
      ARM: dts: aspeed: bletchley: Add second source ISL1208 RTC

Dawid Glazik (3):
      dt-bindings: arm: aspeed: Add Intel AVCRP and JNCRP boards
      ARM: dts: aspeed: Add Intel AVCRP BMC
      ARM: dts: aspeed: Add Intel JNCRP BMC

Dirk Chen (1):
      ARM: dts: aspeed: anacapa: Add MCTP I2C controller node

Jacky Huang (10):
      dt-bindings: arm: aspeed: Add NVIDIA MGX Vera C2 BMC
      ARM: dts: aspeed: Add NVIDIA MGX Vera C2 BMC
      ARM: dts: aspeed: facebook: Declare SPI NOR flashes on boards
      ARM: dts: aspeed: ibm: Declare SPI NOR flashes on boards
      ARM: dts: aspeed: nvidia: Declare SPI NOR flashes on boards
      ARM: dts: aspeed: ampere: Declare SPI NOR flashes on boards
      ARM: dts: aspeed: asus: Declare SPI NOR flashes on boards
      ARM: dts: aspeed: inventec: Declare SPI NOR flashes on boards
      ARM: dts: aspeed: Declare SPI NOR flashes on remaining boards
      ARM: dts: aspeed: g6: Remove board-level flash stubs

Jammy Huang (1):
      ARM: dts: aspeed: g6: Add missing uart nodes

Kyle Hsieh (6):
      dt-bindings: arm: aspeed: Add Meta ventura2 board
      ARM: dts: aspeed: ventura2: Add Meta ventura2 BMC
      ARM: dts: aspeed: ventura2: Add LTC2305 ADCs
      ARM: dts: aspeed: ventura2: Name the COMe presence GPIO
      ARM: dts: aspeed: ventura2: Name the USB-UART bridge reset GPIOs
      ARM: dts: aspeed: ventura2: Name the 88E1512 PHY reset GPIO

Renze Nicolai (4):
      ARM: dts: aspeed: x570d4u: Remove w83773g temperature sensor
      ARM: dts: aspeed: x570d4u: Fix fan tach channel assignments
      ARM: dts: aspeed: x570d4u: Give unique names to MAC address nvmem cel=
ls
      ARM: dts: aspeed: x570d4u: Add some GPIO line names

Sean He (1):
      ARM: dts: aspeed: yosemite4: Remove Floating Falls board nodes

Tan Siewert (2):
      dt-bindings: arm: aspeed: Add ASRock X470D4U BMC
      ARM: dts: aspeed: Add ASRock X470D4U BMC

 .../devicetree/bindings/arm/aspeed/aspeed.yaml     |    6 +
 arch/arm/boot/dts/aspeed/Makefile                  |    6 +
 arch/arm/boot/dts/aspeed/aspeed-ast2600-evb.dts    |    4 +
 .../dts/aspeed/aspeed-bmc-ampere-mtjefferson.dts   |    9 +
 .../dts/aspeed/aspeed-bmc-ampere-mtmitchell.dts    |    9 +
 .../aspeed/aspeed-bmc-asrock-x470d4u-data64.dts    |   15 +
 .../boot/dts/aspeed/aspeed-bmc-asrock-x470d4u.dts  |  381 +++
 .../boot/dts/aspeed/aspeed-bmc-asrock-x570d4u.dts  |   25 +-
 .../aspeed/aspeed-bmc-asus-kommando-ipmi-card.dts  |    3 +
 arch/arm/boot/dts/aspeed/aspeed-bmc-asus-x4tf.dts  |    6 +
 .../dts/aspeed/aspeed-bmc-facebook-anacapa.dts     |  107 +-
 .../dts/aspeed/aspeed-bmc-facebook-bletchley.dts   | 1616 +++++++----
 .../dts/aspeed/aspeed-bmc-facebook-catalina.dts    |    6 +
 .../dts/aspeed/aspeed-bmc-facebook-clemente.dts    |    6 +
 .../dts/aspeed/aspeed-bmc-facebook-greatlakes.dts  |    4 +
 .../boot/dts/aspeed/aspeed-bmc-facebook-harma.dts  |    8 +
 .../dts/aspeed/aspeed-bmc-facebook-minerva.dts     |    6 +
 .../dts/aspeed/aspeed-bmc-facebook-rainiera6.dts   |    8 +
 .../dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts   |    6 +
 .../aspeed/aspeed-bmc-facebook-santabarbara.dts    |    8 +
 .../dts/aspeed/aspeed-bmc-facebook-ventura2.dts    | 2928 ++++++++++++++++=
++++
 .../dts/aspeed/aspeed-bmc-facebook-yosemite4.dts   |  100 +-
 .../dts/aspeed/aspeed-bmc-facebook-yosemite5.dts   |    8 +
 arch/arm/boot/dts/aspeed/aspeed-bmc-ibm-sbp1.dts   |    6 +
 .../arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dts |  328 +++
 .../arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts |  295 ++
 .../dts/aspeed/aspeed-bmc-inventec-starscream.dts  |    6 +
 .../aspeed/aspeed-bmc-inventec-transformers.dts    |    6 +
 .../dts/aspeed/aspeed-bmc-nvidia-gb200nvl-bmc.dts  |    5 +
 .../boot/dts/aspeed/aspeed-bmc-nvidia-msx4-bmc.dts |    5 +
 .../dts/aspeed/aspeed-bmc-nvidia-vr-c2-bmc.dts     | 1266 +++++++++
 arch/arm/boot/dts/aspeed/aspeed-bmc-opp-tacoma.dts |    9 +
 .../boot/dts/aspeed/aspeed-bmc-qcom-dc-scm-v1.dts  |    9 +
 arch/arm/boot/dts/aspeed/aspeed-bmc-quanta-s6q.dts |    6 +
 .../dts/aspeed/aspeed-bmc-ufispace-ncplite.dts     |    6 +
 arch/arm/boot/dts/aspeed/aspeed-g6.dtsi            |  112 +-
 .../dts/aspeed/ast2600-facebook-netbmc-common.dtsi |    8 +
 37 files changed, 6610 insertions(+), 732 deletions(-)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-x470d4u-data=
64.dts
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-x470d4u.dts
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.d=
ts
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dts
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-c2-bmc.dt=
s

