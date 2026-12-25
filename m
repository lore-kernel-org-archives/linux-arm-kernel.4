Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEE4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 15:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=labCcYF7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9+uJJ9aQEfAEK5agYhYEW1SgalxaGyT1jK8bx3uZdOk=; b=labCcYF7apHG9aM5LK84ajaz37
	Ynu4dzVHEhgieP5l9NTlHXTRGHrtqYPcl4qWb2y1QJ2Nj4mcdj+DWwZdb3R+5Ag8XrVQNbGcbsBux
	Qf0oq54lcGk5JNOlAueh8tfhz/KwQsZ8vTul391a8vlpNXp6H9Vv9tMzwOlcNXNTyDW6SI6ztSEZt
	I5pPRmHECR6ss1g+4RjyA2ITmtFa6ZjsaPsj7Pn9fI0yyMMZ4fMvhhUcoOBqenAm2M14OPakZ4ik7
	ob8UyvrADhyh05mYCIFOYF10QnV8EWSCJUZzsa5U05xQcD1pjZfDAchZkioif8UlxXzHaec3po/sp
	hRpOexbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh6rl-0000000GSlr-0L7P;
	Fri, 25 Dec 2026 15:05:57 +0000
Received: from pidgin.makrotopia.org ([2a07:2ec0:3002::65])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh6ri-0000000GSlS-0k3R
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 15:05:55 +0000
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xh59Q-000000002z7-1P6L;
	Fri, 25 Dec 2026 15:05:42 +0000
Date: Fri, 25 Dec 2026 15:05:21 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: wens@kernel.org
Cc: Enzo Adriano <enzo.adriano.code@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>, linux-gpio@vger.kernel.org,
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on
 A733
Message-ID: <179821109342.3559438.2839600250701466742@makrotopia.org>
References: <20261221131357.2904549-1-wens@kernel.org>
 <20261224-0345Z-a733-pinctrl-auto-reply@gmail.com>
 <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_070554_220789_D785B881 
X-CRM114-Status: UNSURE (   8.55  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chen-Yu,

On Fri, Dec 25, 2026 at 01:29:57AM +0800, Chen-Yu Tsai wrote:
> Norman, Paulo, Enzo, Alastair: could you check VER_REG (0x03000024 with
> bit 15 set), GPIO_POW_VAL (0x02000048) and SGPIO_POW_VAL (0x07025348) on
> your A7S / A7A / A7Z / Orange Pi 4 Pro boards? For example:

Orange Pi 4 Pro (schematic v1.3.2), your sequence, read on a running
Linux after the regulator core had disabled unused supplies:

  VER_REG (bit 15 set)  0x19038101 -> bits [2:0] = 1 (Rev B)
  GPIO_POW_MOD_SEL      0x056dfaa9 (as set by the kernel, see below)
  GPIO_POW_VAL          0x020ff880
  SGPIO_POW_MOD_SEL     0x0005555d
  SGPIO_POW_VAL         0x0000000e

GPIO_POW_VAL and SGPIO_POW_VAL per bank, with the supplies from the
schematic:

  PC, PE, PK      00  1.8 V (CLDO5, BLDO1)
  PD, PF, VCC-IO  10  3.3 V
  PG, PH, PJ      11  1.8 V (BLDO5, CLDO5, BLDO2)
  PI              11  1.8 or 3.3 V, fitting option not checked
  PL              10  3.3 V (ALDO1)
  PM              11  1.8 V (CLDO1)

So the low bit follows your Rev B description, 0 = 3.3 V and 1 = 1.8 V
outside C/E/K, and the high bit is set on every bank with a field
outside C/E/K.

PH is a 1.8 V bank on this board: RGMII to a YT8531C whose RGMII I/O
runs from the 1.8 V rail. Writing only PH's field at runtime, and with
a kernel that sets PH from its 1.8 V supply for 0b11:

  0b10  no frames in either direction, stmmac TX watchdog
  0b01  traffic passes
  0b11  traffic passes (35 MB copy, checksum match)

That fits the Rev B table: 01 auto, 10 3.3 V, 11 1.8 V. So 0xaaaaaaaa
breaks Ethernet here, while 0x55555555, or 11 taken from the bank
supply, works.

PC carries a 16 MiB SPI NOR at 50 MHz; there is no eMMC. Full-chip
reads passed with PC at 0b10 and at 0b11, and write, erase and
read-back passed at 0b10, so the NOR does not tell PC's modes apart
the way Norman's HS400ES does.

The values were read with the help of a coding agent; I reviewed them.

Daniel

