Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18AA606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 15:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=07Tpmbfg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UXiC3vUj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s5E40Z684LcT36Hv1qIctfBRr/wWcSvLvNKue215J5Q=; b=07Tpmbfg2wOTOU
	Immcgebmej0PvJ5xACM6hs2NIYJnFaGpJgc/hJEkc9u22wYc58ZMT5lbkGQBCtKMqo/ppdHJU9T3b
	2yhw77d3UYuREPlTToJdoSfI6t9kOUi8SuteBHTobuYRuxC9KR7IU7Mb3onj8o8kti/oOvOVAVhNS
	nUFSw9eKizXstlmb8+/iKGVsfoJD0TguqtD53uVUgopcwp0fuKyPtSeve2+56Md9CykO6Y+99OzYl
	QxDslK7C5I/feTVMLes2BZ9aKWbmCkR6lJyfCNKu1S+8n9V9B4mQLCKeZPoq8AnOsPconQEUhCi8S
	80vktRLcFOkwwxFEiUVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkMC-0000000FK8A-3DwS;
	Thu, 24 Dec 2026 15:03:52 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkLw-0000000FK2Z-3K9W
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 15:03:41 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-1b546061d58so1007395c88.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 07:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124615; x=1798729415; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s5E40Z684LcT36Hv1qIctfBRr/wWcSvLvNKue215J5Q=;
        b=UXiC3vUjxvY1hg18ba98k7Js2LB8Tl+yWREuHeCzKeBlpm8yGNaxlWS7PrEkkGBLgO
         nNZvzqXc3zegYZoV3iIe4NXrAvm5RqENWv0vbyXNjrMJJ/jcGJFpcbV7wm4MXpgOZWP2
         cavySSg22LKbrkcs/UCV7j0G5yZ+/S0vtl1gjc6JD2H6w8kRz4Yg1fGzhBPQl4gi6oln
         v9+l0oyIdAKJNp0UdizUuV4pETCqKPwZKnmVemh7n0qq0PLfLV0foYfY5GdHYqLVsdO5
         TSs08v2ltPCZfBYAntXnl3hnVHsnGv3oe2S3fES/16QdsjxYt4XiSaOZyAme0EPJaxhc
         I3jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124615; x=1798729415;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s5E40Z684LcT36Hv1qIctfBRr/wWcSvLvNKue215J5Q=;
        b=1+SKBPALTptDk5nUsF5Ei89GVcmgVWJEaCNpD/M4ZsaSuhPdVx2vNQC5yQNBLDuUf1
         7XaRcH2jJCjD0oGPuQu/hs8JuulAFa+tChudWkOmjqpz8OxtQkk52eCQWJ2BYlWVlH9z
         Mp6P6gUOMqOY1454mTg+oOIU3ox56UTDaAw/+AEJOiWew8nsFh3X/KvJyaRe8HIMp171
         5tX6L0ZhyThWmdncQclx2EFnhlJxWNOKgtIDuXeiJM7S0skoCu4ZZvqyPwkA3OPgBtBe
         BGKpbRZ4GiG10USGbQC10NCG8q8ygCHtAn0Yyi4n+CevzF2NIvbVYGB7XKmCz20pUOjc
         tMZA==
X-Forwarded-Encrypted: i=1; AL+hErHMg0mY8CwJK/gp6eQ5XXOV1A2ljxjDYzDtyNJ+b/WzU5t9jHO+GRYdqvRFR/8GZFQ07FzUySfpBZjZ6BzvQi73@lists.infradead.org
X-Gm-Message-State: AB4q+uHI4b/vrkPWAFWpGhJ0+8+b3aTCAejhs7TAsBvLsKX2t3TRxGl3
	VvwwgVCz3ZGPpQiRQPKIjn21PlyS3yKQrQEYhiiFlcbemeOM7EgXGwQAckdfoCQ6mWs=
X-Gm-Gg: AZFdTZdRmFkjdqu0RFbfTXIPMQJ9WID7n2yG8/UDGMhgjRBGchHF3WzqEcwLGsewWAc
	PJQmJ0LRm9YUBm2mAgJZYHxsfw+K+zp+zdncM/mEMZ59+TXKM3CvWXOhZ8MwB4oqozGb3cNJA9a
	pWG2h40I+QPKm/alG0FUU5i3XHm0zdJcyCjSx+MtMcAU7cTjB2RLUGKH4MPa5v493978Ldw0fVz
	2tXvRAQoQcWbOFRSivFtJyTTyLKPlJaEDaF6cjc5Tldgqs5Vu7lLuYc1TFUfRR8GyaZ7T+wJghv
	GiDUpNS1mrhd+UJed7rIaMcqLxlpBtDJtVV/rAZOQvnbvahjNwwKGK4CfkziY7OBQ3T5Hfxw3qF
	gMC/Hc0fEJaZhLVCt/jE+dCtuzL0dM1bL6Fb2rRqNo3Dko7sDiLBMwW3FIM2VPfX/k+cx21GDld
	QoJ65Lpul64KanRFXqpqEmwN44qAaIi8GWpy1ktPSicMXvyh6tmiej5D1E/MUNfm2aIxzjdYIO1
	TBj+UU23Hm+ciXwUA0h1fr+nuK9ezbOcqGMKrlyARIyHK68iQbrsdwlYGBPAmxZN0s9r55zzFzj
	7Tfifb1Y0pJqqV57T3p18Mn6ixmD+vhGyb22n7X+yPTMVW6rvPsCl0/KrBAGoLACN6cNDnsQNUZ
	qVhkzw5Ws23ZZ4WPvPfkWdQqfdX4k1FfiMvaJoyzYzogOivmfBdvAoVU1T1aMYKcaiyVGOZVngM
	I=
X-Received: by 2002:a05:7300:8196:b0:38a:5525:9f9b with SMTP id 5a478bee46e88-38b278cf02cmr12987116eec.20.1798124615460;
        Thu, 24 Dec 2026 07:03:35 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm3430251eec.22.2026.12.24.07.03.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:03:34 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-gpio@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
Date: Thu, 24 Dec 2026 12:03:29 -0300
Message-ID: <20261224150329.30461-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <20261221131357.2904549-1-wens@kernel.org>
References: <20261221131357.2904549-1-wens@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_070336_839744_28D0FD87 
X-CRM114-Status: GOOD (  12.40  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 21:13:56 +0800, Chen-Yu Tsai wrote:
> Write 0xaaaaaaaa (0b10 per bank) instead of 0x55555555 for
> BIAS_VOLTAGE_PIO_POW_AUTO. Hardware-tested on Radxa Cubie A7A (A733).

Thank you for this fix. It also cures the SPI-NOR on the 1.8 V bank PC
of my Radxa Cubie A7A (V1.10).

I compared two kernels that differ only by this patch, alternating them
over warm boots. Both are v7.4 + sunxi/for-next (c9700803) + Jerome's
A733 DMA/SPI v1 and other A733 series, with the same config and DTB.
Each boot reads the whole 8 MiB flash 6 times.

- spi-max-frequency lowered to 24 MHz, 10 boots each: without the patch
  the flash is never detected ("unrecognized JEDEC id bytes: ff f0 1f 80
  00 00"); with it, it is detected every time and all 60 reads are
  identical.
- 40 MHz, as in the SPI series, 2 boots each: without the patch 11 of 12
  reads are corrupted; with it all 12 are identical. This one is
  intermittent: I have also had clean boots at 40 MHz without the patch.

With the patch, the 3.3 V banks still work: SD card reads have no
errors, and Gigabit Ethernet runs at 938-939 Mbit/s in both directions.

Not tested: eMMC (none fitted), writes to the flash, and I did not read
the register back.

Tested-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com> # Radxa Cubie A7A, SPI-NOR

