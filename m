Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1FC606A691
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 05:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vN3cJtb/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlEcsy4j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=V2FTtpSe7s6+RFOD7c8Cpni5gwPMoo7DieMsKVjVKqs=; b=vN3cJtb/oT0ydgkmViD34Tk0F3
	t3+Z3Z0FAXnAUO3I2Duask/8eZRrTNFuZzt8neIpQXC6/DMcSInB3xY8GFTWrX7CASFFBdeWpFhhr
	dsZxTXyqnW+wPlayD6O4C+5PlVnFg5HRaGub1WwhUSD793a/muKgVEaIIuN3aQAk8KtpMLKj8TPP9
	ARKLgpEhuwPQb7ibnGF218n6aP1irdJ5LQdNm5sJqmyC6cD+EqAuPUby70TKF/pZxEY+T+k04bJuZ
	3GNhGtLrXZnvWw/MDF1UmUYcmK13sfdOxQpJgflAjr9JjuYz7cl8xD3nkuOiJeK/nshVBzwdmowk8
	CaE3VHYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcyGA-00000006Dlm-2Geq;
	Mon, 14 Dec 2026 05:06:02 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcyG9-00000006DlJ-0zrB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 05:06:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 02DCB60D74;
	Mon, 14 Dec 2026 05:06:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797224759;
	b=Rffc0uR9RxNULw0ZrcrNVHWx7bfTA3RaI7HBUUN6fNmX1BdaEESmRLzW1WnRxyUC42Wm
	 YWElCzSOb+RUG5/4tgeSsNL0H71DnkzlabzpVNK6UEOkqUoVdertZYrdjuUxnMp379PJa
	 VyVflIJCtBU3AosbvvjDX1l4CoA66e/I1K3me/9aFKprZDnFJFBtaYzAIDVKOlH6iaC0M
	 txrEs5xUNq7mRFWciSp2o8Xm8pvGkbCxRbSbvlAPd194vfIpejMBO272dcLXwoXwUSuwC
	 wc0nO2sxfrDeKZVQJ9JlhmydG9NdV6HypGALFof5FhBv0Fnuchq3h1KW7Iljco8NKYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797224759;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=V2FTtpSe7s6+RFOD7c8Cpni5gwPMoo7DieMsKVjVKqs=;
	b=E/Rb2koxZUG59pGQS/YFwz9hgUsrg1ZN00TNIraWbYeDYh28JXz9jfm3ub8SxF5zHrDL
	 hDaujrpsCur33RnEz0biAk6IXdOArngG3SRYpt4Ut8b9EPbLZ/ulrMNe2h/9C0bv2vCy0
	 gBJn/4GxF0X7YdW4eV/M9ewOqXipMTCBOFclZYL+z5a8YmNvDG/jlx3JbwNi5HfWgiiH5
	 5mT/9KWAucFq+5WV5oP8wwgtELCy1qoOoGIgjWQtcgDMs/ezM0YMW+rVSTb7IqdpdWbGV
	 8BGD7HZDQdirB7ulDFCVO/n6yq0j59yqLeEaoCRWQh8b6DfOnoADe/dl+q28s8e5ifw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8F7D31F01564;
	Mon, 14 Dec 2026 05:05:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797224759;
	bh=V2FTtpSe7s6+RFOD7c8Cpni5gwPMoo7DieMsKVjVKqs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=jlEcsy4jNr6gRO33cbqmdfZJaX2qymLs8cod78Axf/SD8Igc5iH7ruHlkusOTIM3Z
	 oS7Aq0VcXDoolrBliFJm4rWN2tZNvJE9AA+dj9qEm5DEmtns/ZQCnf5gt6wRsEt+X4
	 LGpw2mEKuJm8GIsO25dyRitQhIk66C6gs+osNYBmT5Ube2PXv5CZvGQHozGHBenZJr
	 WmMWaF2WVPA+rqYsVzoJ5Y+GjwhtmGlNu2TYFAKV+1TAAgxgh5bZqo2vHA+Fce96HY
	 ohIDJVr9YeH+Mey4B21PDKP+Mr9Yotmww+gg8ma84oLU6UGgMUtF9MVLNzJ1bZ1fnr
	 g0Ei7WOJ3r7CA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D5F1A53949;
	Mon, 14 Dec 2026 05:05:57 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH v11 00/10] ARM: Add support for Cortina Systems CS75xx and
 Securifi Almond+
Date: Mon, 14 Dec 2026 08:05:55 +0300
Message-Id: <20261214-b4-cs75xx-v11-0-982af5114756@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XPzU7DMAzA8VeZcibIjpM64cR7IA753Iq2dWpLN
 TTt3UmH0ErRjo78+1u5iCH3bR7Ey+Yi+jy1Q9sd64D4tBFx54/bLNtUH4QC1YAjkEHLOLA5nyU
 QeRVBswEr6v6pz6U932Jv7z/z8Bk+chznwLyxa4ex679u1yaa925dBFSL7kQSJGRIyB6cjeV1e
 /Dt/jl2BzF3J/1Q6ipTUQaSA2qsWkuzlLSUpkqdWXlPlhK5tWweyqZK4mwLucYFjmvJd4mol5K
 rtAW5kLUKg15Lu5Dqzz9tlaY4xgApNu7fTfdQuiqxRAwOQgLHa4lwpwrcrzvt/Vi6/iDrwlwwH
 Jkgsde4LFyv12+YACvYUwIAAA==
X-Change-ID: 20260930-b4-cs75xx-033a2c047508
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Drew Fustini <fustini@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Jason Li <jason.li@cortina-access.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 soc@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797224756; l=3764;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=W+UNVn5ZmEic+3jY8UyKFGGVAYTK+RQyZBYbtuMBzLA=;
 b=uB9d+nS/1/Q6dD62W2Uo5BleGQplIXsW/FmAxdIG4cVGwvQ+fbGUaCS7rNYw0Dc5v30xs02zF
 9pdXKfwoPzQCGj8214n8ZcZiuXCmKzwGNeIp7duDAgXN/04mznT3D63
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series brings up the Cortina CS7542 on the Securifi Almond+.
It includes SMP support, a UART driver and early console support.
Please take the serial changes through the SoC tree together with
the platform and binding patches.

Changes since v10
- Keep the MMIO resources and FIFO depth fixed.
- Send a pending XON or XOFF when the TX FIFO has space again.
- Serialize probe and removal, and keep polling RX available on close.
- Use the baud rate selected by the divider for the timeout and
  termios. Preserve B0 and the hardware sampling point.
- Suppress overrun markers when both IGNBRK and IGNPAR are set.
- Add module authorship and rebase on v7.4-rc7.

On v7.4-rc7 I built the ARM UART driver with and without console
polling, the module object and the Almond+ DTB. A host test using
serial core and TTY helpers covered the receive masks and three
input clock rates.

On an earlier build I tested the fixed resources, queued XON/XOFF,
polling RX and rebinding on the Almond+ with the console detached.

I tested this driver on the Almond+ in a v7.4-rc6 RAM boot with both
CPUs online and the console on the LCD. With a 150 MHz input clock,
I checked the divider, RX sample point, frame time and TCGETS2 speeds
at seven rates and across a B0 transition. I also checked the receive
masks for all 16 combinations of IGNBRK, IGNPAR, INPCK and CREAD.
These checks used the local board DT and a read-only test module.
I did not inject a physical RX overrun.

OpenAI Codex assisted with the changes and tests.

Previous revision: https://lore.kernel.org/all/20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com/

---
Fil Dunsky (10):
      dt-bindings: vendor-prefixes: Add Securifi
      dt-bindings: arm: Add Cortina Systems CS7542 and Securifi Almond+
      dt-bindings: arm: cpus: Add Cortina Systems CS7542 enable method
      ARM: goldengate: Add support for the CS75xx SoC family
      ARM: debug: Add Cortina Systems CS75xx UART0 support
      dt-bindings: serial: Add Cortina Systems CS7542 UART
      tty: serial: Add Cortina UART driver
      ARM: dts: cortina: Add CS7542 SoC and Securifi Almond+ board
      ARM: multi_v7_defconfig: Enable Cortina Systems CS75xx support
      MAINTAINERS: Add entry for Cortina Systems CS75xx

 Documentation/devicetree/bindings/arm/cortina.yaml |  31 +
 Documentation/devicetree/bindings/arm/cpus.yaml    |   2 +
 .../bindings/serial/cortina,cs7542-uart.yaml       |  52 ++
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 MAINTAINERS                                        |  11 +
 arch/arm/Kconfig                                   |   2 +
 arch/arm/Kconfig.debug                             |  16 +-
 arch/arm/Makefile                                  |   1 +
 arch/arm/boot/dts/Makefile                         |   1 +
 arch/arm/boot/dts/cortina/Makefile                 |   3 +
 .../dts/cortina/cs7542-securifi-almondplus.dts     |  46 ++
 arch/arm/boot/dts/cortina/cs7542.dtsi              | 127 ++++
 arch/arm/configs/multi_v7_defconfig                |   3 +
 arch/arm/include/debug/cs75xx.S                    |  37 ++
 arch/arm/mach-goldengate/Kconfig                   |  19 +
 arch/arm/mach-goldengate/Makefile                  |   2 +
 arch/arm/mach-goldengate/platsmp.c                 |  72 +++
 drivers/tty/serial/Kconfig                         |  24 +
 drivers/tty/serial/Makefile                        |   1 +
 drivers/tty/serial/cortina-uart.c                  | 644 +++++++++++++++++++++
 20 files changed, 1094 insertions(+), 2 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20260930-b4-cs75xx-033a2c047508

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>



