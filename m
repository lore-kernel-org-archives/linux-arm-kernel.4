Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23094606A324
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 08:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2JyDCkQj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYdpEHPF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NJCmYyCFYf1XQptj6Q1Sqjz5RX/2WyDA5Tb+Lt/UYWo=; b=2JyDCkQjA4vGEJ
	RPNbgry2mXZqcI4R/mj+QcQ3QMupRCo2Ib7GQyyhT1v6L2d5RhTSsa3wr0C3R/yO9xv0QQKO25Wq1
	iB4zEM78xYxEr19VJkXlAodk8O5s/eDHtLZlot/rw0ShegT0qC1QBPW7kM9AGtWja7H2GzNY400Us
	XBwK3AKli03ajImrth5i6OYe4QDu2acaKQjIRr6jALoSBm63a6y71Z/skKmPYknJaukPRc1CujYmo
	3VOByeraZ7+yPTXl7D4grCJtfmZYYMsdOg+4ui7aeey4eK++h31T/eczOQ/s+5xj8xuNGuABCxUZs
	iObpoFhpR0n+ZGP411lQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNga-00000009sTQ-3PDl;
	Tue, 15 Dec 2026 08:15:00 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNgX-00000009sSk-1lgK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 08:14:59 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6c7f70dd51aso536949a12.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 00:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322495; x=1797927295; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NJCmYyCFYf1XQptj6Q1Sqjz5RX/2WyDA5Tb+Lt/UYWo=;
        b=NYdpEHPF8i8bwqd92HHpQUeY2xE3pWlvvVby5q3b4vErjlScC9XwgQe0PBgQ6Edk/W
         xI6K9jMrrKaZgodqxouXMcEdNWIT9FKfJzeduDGL/6NS0bHsDPN+2KrHMhlxfM+PswuP
         S1lJM7PFLpvFzxXXdWFEvWqxuBt5YZDks5QYqLbIXBhMH/yEqIlN9/Aa+cTO4aJ7rC68
         rUMQhB0BhtOE6g/JUSyGrBOtwXr/XnO6wtS0xG8H3ZhepR5QFF6OBFhH+w3csHiIi/3r
         ETFHIHBlmo58Ygl6EqVtxDp9IS1cItBx1b1vunAtzKa6EGyKTGmBvSha4B6z0EJN+C1b
         8wWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322495; x=1797927295;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NJCmYyCFYf1XQptj6Q1Sqjz5RX/2WyDA5Tb+Lt/UYWo=;
        b=Zdimex2Ax+mlwv7gHIHesJwaGrMLt7cTk8eY1kdOcnQdkgEq/HD6/Ffeb8zv+P6+lJ
         hlZzspPRoogXm3rAnnZHFjtuCkK0c3hTfPWM1L0kggcj+alTkx3tLyZ3BGsyirDhjd12
         Xg7D6Lq96x0eErGVCYn3hAUMikH0pI+jpszcG+MQuor21YjZ0xvRwWTi3louulKO9+3v
         g4i4q4LasjCSsnccevPh688TGgIfYZ9QKpZJX6GRgmllEnc0UHp8yPlCXyRkubBF57Eg
         yyMJsToXfqG4RjCltfQ/zhCmh+b2YXVF+9xKVABZBHxGgFEXxUW8RiWlbTRzvMAGoHnI
         L71w==
X-Gm-Message-State: AB4q+uGJDuRcUFZ2qniL7onmO93cEHvPreruE9kAFy8RzCYuR1cuMYrO
	o4BO8qYArWONJNVeO89K1NDZCx6ZIXLK6gfBeivgrIrgwrCXzqh65a8G3BJ5dFhd61I=
X-Gm-Gg: AZFdTZf0e02VZUB7lP1LmrBik3A9YomP9NsCrLdSY8Ph3JbMmMiHw79hlSiTg2dmWmo
	rE70FtzaaNzamdyW1MI0zgC6jAx7SMDYKMbZ82k9BfDcQ+zjHguCoR7RPP/EEfat/5Dm2Djnqqx
	XsZ7I8udoS8E/onOMErJaU+B6fnSsJ1sSHEitx7iHNyok2X9yJw31duuak2a0BBG7xsbeo0rtyx
	x9XOomPG/DKeqEw3+ZUSW/ijkexiGyKikXVOk41YNCyyWIx93nFeUuuIA0XplkJKVFLShI7Rm/o
	e+HcshtI1L1HQde3q7s7ufLxqDI5t346VAlxEyNjiKptM/aYDMyMIjyQoPwaXVfSmD+Dck+mXB5
	qGUpzx+QFqBSg+ESasgIjfnkWODH6zkedDZlxUVKlMGlQAXK5aum8OlWerw1khDU61FgHBOhaL2
	OUcziMV82EyDnJJkquu/EkDdhpqjyeeWsI2o/IsHdlWk/JS9qz6NeYS398xMzo5JiI3HvIX33d0
	QNrUCAuQLUu9RC/1GFX2+jYh/gCHOn01CuEqY/WpNNioP75HZUj5L2vhlnO9aO16Ah7Rb25Ex/o
	eRjWG4TX+B1uxgvekB/0/dqxRUBFC0o4cLj+0i3ZWB9CaZk4lNSpRcw23CH9k8ahAlkpoqjzdBq
	07Y/9vOXaooEtaQV0A9oFUkcr64YbAInPzBCyrteLnNsZjRp8BcyEIwRUbfJ89QCRXBwRzWoT0I
	wcHoWkjdPsWMphX16J
X-Received: by 2002:a05:6402:ce49:20b0:6c7:18ee:18ad with SMTP id 4fb4d7f45d1cf-6c7fa4b858cmr480843a12.25.1797322494481;
        Tue, 15 Dec 2026 00:14:54 -0800 (PST)
Received: from navid-pc ([2a01:4b00:a856:6220::a10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29592asm2720951f8f.52.2026.12.15.00.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:14:54 -0800 (PST)
From: Navid Ghahremani <ghahramani.navid@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	krzk@kernel.org,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 04/24] dt-bindings: clock: Add ZTE ZX279128S CRM clock bindings
Date: Tue, 15 Dec 2026 08:14:50 +0000
Message-ID: <20261215081450.828949-1-ghahramani.navid@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <nSura5MsSLGCgD7f9h5mUA@gmail.com>
References: <20261014072109.1759502-1-ghahramani.navid@gmail.com> <P2sItgLkRqGZa4OOeZAnJw@gmail.com> <20261214074654.1277033-1-ghahramani.navid@gmail.com> <nSura5MsSLGCgD7f9h5mUA@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_001457_500951_17529582 
X-CRM114-Status: GOOD (  18.61  )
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

I repeated the timer2 tests today with the same v7.4-rc1 console-only
RAM image and added bit 0.

Stefan Dösinger wrote:
> For clarity: What happens when you set bit 3 again? Does it stay at
> 0/0xffffffff, or does it show the 0x22 and 0x12345678 values again?

It stays at the cleared values. After bit 3 was set again, control
read 0 and load 0xffffffff. While bit 3 was low, all timer2 registers
read 0 and a write to load was dropped.

> I guess you mean when you set bit 4 it started counting down from
> 0xffffffff? Rather than revert to the pre-reset value?

Yes. While bit 4 was low the counter read 0xffffffff. About 16 ms
after bit 4 was set again it read 0xfff9f9da and kept counting down at
25 MHz. The last sample before the reset was 0xfe71d3d8, so it did not
go back to that value. Control, load and enable kept their values.

> What does bit 0 do?

It looks like the register clock. With bits 0 and 1 low, the timer2
registers read 0 and a write to load was dropped. After bit 0 was set
again, control and load still had their values from before (0x22 and
0x12345678), so bit 0 does not reset anything. With bit 1 low and bit
0 set, the registers can be read but the counter stops. The boot value
of the word is 0x218, so timer2 starts with both clocks off.

One warning. Clearing bit 0 while bit 1 was still set locked up the
board, twice: once with the timer running and once with it stopped.
The console on the same LSP bus stopped too, and only a power cycle
helped. Clearing bit 1 first and then bit 0 was fine. I do not know if
the zx297520v3 does the same, but a driver that can turn off the
register clock while the work clock is still on could run into it.

> In my reset bindings and driver I expose only one reset. The driver
> then clears / sets both bits when that reset is asserted / deasserted.

That makes sense to me, and it keeps the bindings in line with yours.
I will do the same for the zx279128s LSP blocks: one reset per device,
and the driver sets and clears both bits.

Best regards,
Navid

