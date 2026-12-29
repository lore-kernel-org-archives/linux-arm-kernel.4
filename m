Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2268B606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 16:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qM3Pou4j;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=e4fLuvlt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Fr/cMTLhzMPLdJDf7Vz68AYeFlkCHMYQp2W7bLT3P1Y=; b=qM3Pou4jbOeE6j
	QVH4V++k2LoUDXJx15p0ZIafPnxYi47jM4HirF8s3K/2k3Xwahm2cS9Vt/SEwAi8xthf/e0Lv5Lfw
	8lgmSZUN/B+R4IYfimZG8CgMwvH9hexlK2GWjD1DcGRa39arYPCC6/Zo0FViSNUJbwhFh1XduHKyH
	WvKDxRT3PI30rdJl8h9bBde7vx8uttoTENsXQR2/mLqAECst6noCVvysLp+GXMZ/SDGzdd7zF4nQE
	Ca8mIqyQxQXaGxj1gudH5Nto6i9fRGxoR56kxbEj7mIqw0w+mG/rtRT5vwdkUDbl4I74Rs0iUkzT4
	Cbv3ADHOLY1PJSmjnyNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiaWV-00000004JkF-0KJq;
	Tue, 29 Dec 2026 16:58:07 +0000
Received: from mail-24418.protonmail.ch ([109.224.244.18])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiaWR-00000004Jjc-0oxt
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 16:58:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798563477; x=1798822677;
	bh=Fr/cMTLhzMPLdJDf7Vz68AYeFlkCHMYQp2W7bLT3P1Y=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=e4fLuvlt3mEpa9F3wHapH3SMQsyT3/FpjzDv2fqo7B47CtzRLQ3tbHLXK6OVWGmKZ
	 UoyHJy5hxBSTfS3q9P5y2gktjs3W9chJOC7tEcK8dvxDnOthb5hAbLsuAobMvE1fNr
	 5FqEOPNTNrx91VwHfjEJg+1RBOUXVOfVqgB6xJPleStaP83+Vbn2WcFXFOWEOLOGbg
	 HHCcAKUh99uk6XsLV33GHaQRrVhy9R2sb0Y8v6/YEaw8Z+Okl5reoiCk09Jy9Rj92u
	 PIKHceVUnRNv6ZwQwwLxqFKK5nw3cAWQ7fZFxNL9vec3kO2UmsKDwcNKXkmXd7rn3o
	 PWkAGdfpV14fA==
Date: Tue, 29 Dec 2026 16:57:53 +0000
To: Enzo Adriano <enzo.adriano.code@gmail.com>
From: Norman Herms <dockseed@proton.me>
Cc: wens@kernel.org, Linus Walleij <linusw@kernel.org>, Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>, Andre Przywara <andre.przywara@arm.com>, Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, Alastair D'Silva <alastair@d-silva.org>, Daniel Golle <daniel@makrotopia.org>, =?utf-8?Q?Paulo_Jos=C3=A9_Rolim_Braga_Filho?= <paulojjj@gmail.com>, linux-gpio@vger.kernel.org, linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
Message-ID: <GsSfLn7gaQJUMjo5981L49dJm0iAb1mU49hi6i2h6CESwcd28ey7YHgDvbMCxaXeSfN-Mn7w5oLZ7SanirGl3Jd12uzl6V2I8vzNZV9gfQk=@proton.me>
In-Reply-To: <20261226-1905Z-a733-pinctrl-rev-reply@gmail.com>
References: <20261221131357.2904549-1-wens@kernel.org> <20261224-0345Z-a733-pinctrl-auto-reply@gmail.com> <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com> <CAGb2v66SPP4rKPT6H4hLwH3kPUSO8VeX8jDAZ1wS0xRUOBWtkw@mail.gmail.com> <20261226-1905Z-a733-pinctrl-rev-reply@gmail.com>
Feedback-ID: 144388465:user:proton
X-Pm-Message-ID: a615c516a0868d68d265408e731fbcc4c81af328
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_085803_910012_856CC2FB 
X-CRM114-Status: GOOD (  11.78  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chen-Yu,

On Fri, Dec 25, 2026 at 01:29:57AM +0800, Chen-Yu Tsai wrote:
> Norman, Paulo, Enzo, Alastair: could you check VER_REG (0x03000024 with
> bit 15 set), GPIO_POW_VAL (0x02000048) and SGPIO_POW_VAL (0x07025348) on
> your A7S / A7A / A7Z / Orange Pi 4 Pro boards? For example:

My Cubie A7S with eMMC is Rev B. This is your sequence, read today on our
6.18.71 kernel:

  VER_REG            0x03000024  0x19038101
  GPIO_POW_MOD_SEL   0x02000040  0x0119ADB0  (on our kernel)
  GPIO_POW_VAL       0x02000048  0x020BAC80
  SGPIO_POW_MOD_SEL  0x07025340  0x000AAAAA
  SGPIO_POW_VAL      0x07025348  0x0000000A

PF reads 0b11 here. The SD card was running SDR104 at 1.8 V. Another A7S
of mine, without eMMC, gave the same five values on our 6.18.70 kernel.

> AFAIK, HS400 is not supported in mainline, but HS200 is probably a good
> enough test case.

The eMMC is on PC, supplied with 1.8 V. On 22 December I tested all four
values on this board. I changed only the PC field, while the card was
runtime-suspended, so the resume initialised the card again with the new
value. "4/4" means that 128 MiB of random data read back correctly four
times at 200 MHz:

  PC     HS200   HS400ES
  0b00   0/4     0/4
  0b01   4/4     4/4
  0b10   0/4     0/4
  0b11   4/4     4/4

Every failure was -110 at the switch to the fast mode. This fits the
Rev B table for PC as well, with 0b00 and 0b10 =3D 3.3 V, 0b01 =3D auto and
0b11 =3D 1.8 V. GPIO_POW_VAL was 0x020BAC80 every time.

Enzo, this should answer your two questions: with 0b10 in PC neither
HS400ES nor HS200 works on this board.

This is one board with one eMMC, on our 6.18.70 tree at that time, with our
own mmc and pinctrl patches. I did not run your patch itself.

One correction to my mail of 27 November that Enzo linked: I have not
tested a boot where the boot chain leaves 0b10 in PC. I only changed the
field at runtime.

I can boot the new version on the A7S without eMMC, with the SD card on PF.

Measured by AI agents (Claude) on my boards.

Thanks,
Norman

