Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3FF5606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JgkFrDIO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=etbPGGSn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fo4Z5tM/VeDG0+Y32Z0KZDwyZ4M1Gl9aTxQ4CHk886Q=; b=JgkFrDIOWYj+S6
	41G3GtaVXridNUXM3RrfPuKT+wgkc6kfGcJhm4TyVxOfNEUtRcL7BcY3mvaLr9wTVdOvX9Uo91yBP
	ZccTASgyR4PgQnMakqbT/KW2fx2ftKoqKO+4G/uokJp9cONQqzEz7OwRztm/+GIPcxpsbShLO8P/Z
	jqYlvY2XcpLxjVgxyFMMeg1fOMTxXgkzuL0cWRrwQ01M8vTPaO+avAiGlBqqJYEwejRIkEErRHap6
	Gs8xGW6NGO5G+8sxalhId+QrczfBXs+tHVfd15q3GZqzmsTa5oKKXv4NF3Mpn0DCooWQl27yrV2Ea
	G1ldScYRflXSICL9UuIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Iv-0000000GLOr-478d;
	Thu, 17 Dec 2026 10:01:41 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8It-0000000GLMu-1Ho3
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:01:41 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so4065275e9.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 02:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501698; x=1798106498; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fo4Z5tM/VeDG0+Y32Z0KZDwyZ4M1Gl9aTxQ4CHk886Q=;
        b=etbPGGSnRW6tLtyvMWt8VwnFMzvts0EyJq076VeMJsmqc7RRxf4QRejD/YhJIvMwaw
         zptW9o9qSZeRoeJv83EUcVSmJ3FX/hO3s2vckk0G44EUaYW/Bv7nIsuHnOPrujH3vik8
         BRrGGmXgTMw3xmTel8rJh8hC5pkbAforqUVoxmyPPJhu3K5+gWYwu14hjhOgPnF5xrco
         lITAoOCtiDeWWYYwSV0G5wBsi6FIPwFCkx4fB7fpg9tpNxjjrsEnwHObl8JmzSzBb9Iy
         AQgkgUcmc45BYPcU5Yrk3Nud72FTRmJY+fqHF+UXVP74ad4xUnCKY8v1UHF/UF6p8RjV
         DKAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501698; x=1798106498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fo4Z5tM/VeDG0+Y32Z0KZDwyZ4M1Gl9aTxQ4CHk886Q=;
        b=WX4hm1g4KkuBunw90YgXoPk217L2MZyO0UuJER7jhuM0EWnIOHG9DwsprHyg09d0TU
         i6eJy8qDwzC531/8tWGCclgAg0EjOujgzuDqx5GKU+x8b7TP5fuAEXGtVHPwqMG9aR9j
         xro6NBMtndFx656BNqVni6hICvN4tNr2Kw62ejcPGHsggzJ1cPyZ7ALgOYF/38S/UYJ2
         ZoBCv96x8gio4cC5sNzLddxu+6DRvRnraKrkYErFySFFZwkfuvWay3XiQ8danwyEHDZj
         3BbzSINwoTeT46z/fL5e0d0zRtuqDjVm7phfOJW3t3Frn1zdBzjqt77XbVwAND/5gLzS
         4q9Q==
X-Forwarded-Encrypted: i=1; AL+hErFpw1EWjPtRCFNtqFMhGARZq8c0M7aTbbWJWhnSwgyjIzPRDRs0KgDzF1c92jmSUWlR7XfzH78wKu7Uu1ODD/QT@lists.infradead.org
X-Gm-Message-State: AB4q+uFfsAJlwUgvLSFJ0G0Gmco2GagRzrKk6qGW/bBiHCABDSwAeuhe
	cHYIssMM1APIgEZ0RS1qd4lw9lnsKRwN6eN+TOKDkmyjIjylQgYAG2Kn
X-Gm-Gg: AZFdTZcLkUV6BgOYMyjRDFiOAz31qGu5HGeOhlBrdnq4b84VeK+CG5Z3JPbLaLQ8Hfk
	SA/f0hINksIgDHd1gY34o89jGPEsavPRZziaPFlk1eVqdnYa1VOCs9HZLbiTsh2JGC17SK6mLfJ
	eFZPDQjaIXx9nsN2TCiTdZ1NlrQR+tpD9KtVLnZO5dGnLHWI/2nn947rh1H4rIbjq2bV7sKGrWv
	KFcaJJqdC5UrwmpQrmNTxQubNNsmQQJrrHp6yE4i5rlAR3z5jnwF4triQdsOgw2qYYPpm7sRWYg
	Fc+cg7JJ4wjRlmfulW34svStGdqDYIjRsuYCBR/J3M0BTPs8hJ/GjE60AqDdz4ck5IOg4jl/n/m
	UKMHKptDWnyJlvkepl+He+YBJO4fBhGJFEfCHEbrGzB0bsIz4gEZ5tsDCIWllw1H8E5ZxMgvuW6
	g+GasNV3+cxSSO+pk/kJwkpb4cLu1nOimpgt9rQ5g9g4iKwfRJq0ItlmfcMOALf7b3LVESauFwh
	17KXpOP4ocC7d0cK+KfxC5WR+9qsoR3KZJPWVXrUveYcFHpSBT/OIxqEnfZZNsKwU7ZRGfizHOR
	TeRsURE1imYhGjXnI0fDGXNMAxvc1gxEdeWVqUEPSkJCEHLJb1OlvMddjJdXvXErTleN6NMW
X-Received: by 2002:a05:600c:4e13:b0:4bd:a1a5:d500 with SMTP id 5b1f17b1804b1-4bda1a5d669mr6088465e9.21.1797501697625;
        Thu, 17 Dec 2026 02:01:37 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:37 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 2/3] serial: 8250_dw: add the Allwinner D1 UART
Date: Thu, 17 Dec 2026 11:01:29 +0100
Message-ID: <20261217100130.2445917-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_020139_873474_26545772 
X-CRM114-Status: GOOD (  13.45  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The UARTs of the Allwinner D1, D1s, T113 and R528 do not implement the
CPR register: it reads 0. The port type is then not fixed, so
autoconfig() runs and detects a 16550A with a 16 byte FIFO.

Like on the A523, each UART reports its FIFO depth in bits 31:8 of the
FIFO Clock Control register at 0xf0. On a T113-S3 it reads 64 on UART0
and 256 on UART1 to UART5. This matches the T113-S3 manual, and the
TX FIFO level reached when filling the FIFO in loopback mode.

Use the A523 setup for the D1 compatible. The ports get their real
FIFO depth and the RX trigger thresholds that go with it. Like on the
H616 and A523, they stay in PIO: v1 turned on DMA, which hits open
issues in the sun6i DMA driver.

Tested on a T113-S3 board only.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 1c953b7520aa0..61661dc3f4e86 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -1102,6 +1102,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun20i-d1-uart", .data = &dw8250_a523_data },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
-- 
2.53.0


