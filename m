Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B15606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HlpCnuqB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ywDphb6O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ot9ehfznC7g/tHUo7N8nIyh2JH4JSIZcQv87taIagHM=; b=HlpCnuqBDaNNGy
	iUq8viVEfxTm1GvszEEUMbpvBVQE3WgGTknzFehSqEZ03bhxwLVeUrg2ZFKEJMYgfltSMsENTTre7
	IAnGi6D9bc9tfnAExjzJTwxdvxP970Re4PU94McHhPy2siNpKYzS50oZfeFT2nTLMQ+KE5SP+o4NJ
	eDE8HDUji6Lds5xEjeavhlGqz5CpqORxJK2S8JAtiSgqUpkw6B0zj90LomV8sEEIKlOdWlYWXLzsW
	/tkoVryXj1AGh/Wlqjy6E4cIqLBi39FZ3xSfpfUHq7ziSKoyb3gCBnOXDjsSFnCRacfnu6q7S8N4n
	4eI/ZzF1KydeUaICk+1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0m2-00000006Xdg-0nof;
	Mon, 14 Dec 2026 07:47:06 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0lz-00000006XcO-3H8j
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:47:05 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so30446535e9.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 23:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234422; x=1797839222; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ot9ehfznC7g/tHUo7N8nIyh2JH4JSIZcQv87taIagHM=;
        b=ywDphb6OzE/yuFNEYe41YxpXAk1AdrfaJZQnufwNMQlPJfE3flL+yCSzoaGfOgDXkq
         JvZUIlFrJPj6tfkq8M6hufYSbEhtH+eNSI5PvhkrBSd9YpUEdtdLdKSyEaGBFguKhQMn
         Be7HVBQn2CxlJ/FreMEjuql5Q3pu+/C3ioJFwkvrwNuLPkIFDueIrxF38AJBz04y6raw
         YTyi5urOaBwYXLWLGtS+leePpYGdt+kZr7AyL5tMcRjR545Dm0JiAoz89qhdlXthwYLk
         QrK5IgYXtOwxeFNjeoYFcKYGglnGHFlIlbdYhS9QCRxfxdnlf2l9dN70b8GE7dp2hbqM
         m+Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234422; x=1797839222;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ot9ehfznC7g/tHUo7N8nIyh2JH4JSIZcQv87taIagHM=;
        b=x+xXlTgDtMCGKEaj2IbpEs7hVxzxprV5nPaQk4Y3ZPv5M7umHML+3gj4aXmsWRbJTg
         Z6otNAjr7fVDhbQSfyzF62Co1bkJ82hLKN8Bge5gfy47qDy2qjrvjRxOv+BfdY2btT4G
         KYicCzW2rT+rT+J+uIL9YqpOI9UcTAgfRLfyAm1z46TRudaZwCAr2+GH/KWvg/j6Q8Gv
         9RYnyK5j8AB3PYqXG/i3Q9JJkTCzAKZkKqQQ8BXeoYWCl+6Y3Z59aVsQ4pENJkFg7+tO
         rTP1VxL221oaKM846MZv28pP5cVU05OtJcobBQAIWtPtbWoISM5R4TGZjBWWXrSjkBFW
         mYTw==
X-Forwarded-Encrypted: i=1; AL+hErFRs8VR7MlZQHT3aLVVaefdcOXrx2GcZez6/7vpR9qf5pN0Yl42dq39GNNHsbAtZI/G99xO22FkNcC4ewAMnI/5@lists.infradead.org
X-Gm-Message-State: APuU4Z9gdq2scErt1FGaB2pV/B0vn6X7jgP8+/YzowdBz4reeQ0rw3La
	QNlb0Rqpizs4bjh4eYS7FmD/Hv1cqch5Y6/gOfrprbd6XWtwk1UAjnHs
X-Gm-Gg: AZFdTZesX3UQXpgi4sE3DJxZM53JxyqFk2B3QNCF3ZBA2iRDtdGZGcXrbrPk5PHq3ti
	n4vgXIW0U2TrCpQmjqDa16HxxxIUndwkciEzzQySNZRv/bMKAUXItAcAB6Bq1nvCjKwsZJkwptO
	llSVKynVssT7cNzqXb9UG8KbsagNPGpRUH9TRqf/cvg3sqUPZ96UIF48wA06lLO3VyjjhMgFszP
	+6KoA3yl7E6DX1Li/VcDwd3POQbnmDmJ6ID3PqGAM5g2AopBs1JhM6Qv4Sb7wskQBoKbVRNDU/Q
	IYK2Cj0Q8ujoIQvX9TVVgX/c6qgoRgoYsGmmMRNdCsuiRSwau4cchZ5ljD0OuxmkX1IAHiU1XNM
	3Q2vHHjthwzGczfe/uPxd9hrS+x+2oFxh95zepNb96aA9dfiZmRZgC0EcA7roh8KovgeQD4phaR
	nl6ArXuRNwdRGKnNNDOFVjdw9rg6eiBUmX857FMDSMfCbRqeilUHgRwBM4TOEA0YtldCC372gDc
	xgt+QJFo4EqwoYHIM9q52oMVbk49JJOXDUD/5TtKWU1jq6baaP8rVUjOVyByQnUPy/wjCSUiyX+
	iqlIMKKzLTEI4FFdBk2f3O94ZC+yYZ6VK34Nu/EywVWBgOXApywdZwxjbj3e7j6Nhb8A7V5nZ13
	q3+0JA8bnCc63aBB9EGNsvL8f9por+RqZMJMYNfL4HZTaSVZPpaNclsOnP3yPYcbJu06QU6aD5i
	HRdA7ZHw+JOjRD+oRwvDWI15Vubjl+FKQPJLuxSQ==
X-Received: by 2002:a05:600c:310f:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bc3686ed96mr93812995e9.7.1797234421565;
        Sun, 13 Dec 2026 23:47:01 -0800 (PST)
Received: from navid-pc ([2a01:4b00:a856:6220::a10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a1518b4sm7304629f8f.1.2026.12.13.23.47.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:47:01 -0800 (PST)
From: Navid Ghahremani <ghahramani.navid@gmail.com>
To: =?UTF-8?q?Stefan=20D=C3=B6singer?= <stefandoesinger@gmail.com>
Cc: Lee Jones <lee@kernel.org>,
	Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	krzk@kernel.org
Subject: Re: [PATCH v2 00/24] ARM: zte: Add support for Sanechips ZX279128S and ZTE ZXHN H3600
Date: Mon, 14 Dec 2026 07:47:00 +0000
Message-ID: <20261214074700.1277386-1-ghahramani.navid@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <zyhheUsXRh-gOLAQBbI2mA@gmail.com>
References: <20261014072109.1759502-1-ghahramani.navid@gmail.com> <rum7uPffTpawXUWooWWkfg@gmail.com> <20261113003523.3659602-1-ghahramani.navid@gmail.com> <zyhheUsXRh-gOLAQBbI2mA@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_234703_857265_9B8A4DB1 
X-CRM114-Status: GOOD (  26.20  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefan,

Stefan Dösinger wrote:
> I prefer to put it in a new file - zte-zx279128s-crm.c sounds good to
> me. The ultimate decision is up to Lee Jones though.

Thanks, then v3 keeps Agustin's own MFD and reset drivers.

> The PLL turns out to be the same, so my naming it pll-zx.c turned out
> to be the right call.

It does look the same. Here are the answers to the hardware questions
from your review of RFC patch 7, all measured on my unit running the v3
base from RAM. I used the free timer2 of LSP0 as a counter, set to the
32 kHz clock, and put every register back afterwards.

REFDIV divides. The audio PLL reads 0x000409ec and 0x15525460, and the
counter got 65909 ticks in about 2 s. With only bits 23:18 changed from
1 to 2 it got 32952, and back at 1 it got 65903 again. REFDIV 2 with the
integer and the fractional multiplier both doubled (0x000813ac and
0x15a4a8c0) gave 65911, the same rate as before.

The 32 kHz clock comes from the audio PLL. Setting bit 31 of its first
word stopped the counter, and clearing it started it again. Clearing bit
12 of TOP_CLK_EN stopped it too. I have not found every divider between
the PLL and the timer yet.

TOP_CLK_EN bits 3 and 10 read back 0 after writing 1, and the other bits
did not change. I left the unnamed high bits alone since the CPU and the
DDR may hang on them.

For the missing LSP clocks and resets I read through both LSP blocks.
Bits 3 and 4 of the peripheral registers look like resets, bit 3 for the
register side and bit 4 for the counter. The details are in my reply on
the binding patch. LSP1 offset 0x20 reads 0x800 and I do not know yet
what it is, so I am not naming anything there.

You also guessed that LSP offsets 0x4, 0x8 and 0xc have clocks. They do,
those are three timers, and the devices sit at 0x1000 steps like on your
board, timer2 at 0x94403000 for example. The v3 driver has their clocks.

The ID registers at offset 0 match your table where the devices are the
same. The three timers read 0x02020000, the UART 0x01060000, the SPI
flash controller and the SSP in LSP1 0x01040000, the two I2C and the
MDIO controller 0x01020000. Both LSP controllers read 0x00010000 at
their own offset 0, where yours reads 0x00752100. USIM reads 3, and TDM
and efuse give an external abort even with the register clock on, so
they need something more that I have not found yet.

Mux and divider are not exclusive here either, but the divider is in
front of the mux. On a timer, bit 9 picks the 32 kHz clock or the
divider output, and the divider (bits 11 to 14, bit 15 does not stick)
divides the 25 MHz clock by its value plus one. With the 25 MHz input,
values 0, 1 and 3 gave 25.0, 12.5 and 6.3 MHz, and with the 32 kHz input
all values gave the same 32.8 kHz. The vendor kernel and the v3 driver
had the mux pick the undivided 25 MHz, so I fixed that in the driver.
Bit 10 reads 0 and ignores writes, so the timer mux has only two inputs.
The other LSP muxes are one bit too as far as I have seen, 25 or
100 MHz.

On the LSP PLL, the boot loader programs it to 0x0004142a and
0x10000000. The clock driver of the vendor kernel does not program the
PLLs, it registers them as fixed rates, the LSP one as 1 GHz. By the
register fields that is a 2 GHz VCO with post dividers 5 and 2. The
100 MHz tap measures 99.9995 MHz with the UART of LSP0 in loopback
against the 25 MHz crystal input of the same mux. The 250, 200, 125 and
20 MHz taps the driver hangs off this PLL have no consumer whose rate I
could measure, so for those I follow the vendor kernel.

About pll-zx.c in the clock driver. The v3 base still registers the PLLs
as fixed factors of the crystal, because the audio and the PON PLL use
the fraction and the CPU, DDR and bus PLLs must never be switched off or
changed. Agustin is working on a read-only mode for pll-zx.c that reads
the rates from the registers, and that needs the fractional read you
offered too. Is it OK for you if v3 goes out with the fixed factors,
and the switch to pll-zx.c comes as a follow-up once that is ready?

I also rebased the base series onto next-20261202, which has your MFD,
reset and DTS patches, with your USB series below it. The only conflicts
were in MAINTAINERS and in the mfd Kconfig and Makefile, where both
series add entries. Both SoCs build together without warnings, and
dtbs_check is clean for both boards. It also boots on my H3600 from
RAM, with both CPUs, CPU1 going offline and online, reboot and all the
clock and reset devices. Your 4/6 does not apply to that next as it is,
because next has a new airoha entry right after your lines in
drivers/phy/Kconfig and Makefile. Only the context differs.

Best regards,
Navid

