Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D429606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 19:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1M+dCA7r;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AsYzUXJb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rGu4JiOljJs1MVT33Ah9c4HUTE9aTAMPQlhJhUUS+1k=; b=1M+dCA7rcMc0wF
	9J9ueczV5kN8qDWRHtOAZAgP/cuICFoi4abn8M9CLCn7OtZcDG2Tcoa2SNnx2hTeyriEZAp6TB1Sg
	cNT7hCT66nIfm1YgDjyr0Bh+cQONEpGLkzxqg2LEYHrAEYZyUgVHFNMoJFAy7lYhMqKhNq9P0pke+
	U8dvAqKLMIem1uti2C2ko1H7DzL5DkszsdR4eKTWf6hBJAx/eT5OqCSGPI3Oycfq9dF53faYh+52x
	uXwdiTu0B7aXWr3C2eOZVzeqqmCDRnw4fAV/A0KHNyL1PyOWg2k1wbf04MKCONEJ3AKhweaZ+u7cv
	yxbATQFns3fmr5W4QW1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGgy-00000000By8-0DnF;
	Thu, 17 Dec 2026 18:59:04 +0000
Received: from mail-oo1-xc31.google.com ([2607:f8b0:4864:20::c31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGgn-00000000BqI-2mL1
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:58:54 +0000
Received: by mail-oo1-xc31.google.com with SMTP id 006d021491bc7-720bbdbdbd2so535393eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533932; x=1798138732; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGu4JiOljJs1MVT33Ah9c4HUTE9aTAMPQlhJhUUS+1k=;
        b=AsYzUXJbQIbdhyT7Mm0jWXiomH44aHKFB/xGnWc4S0NqtbsrGEnB0H3a4J97JM2Iih
         SGGlf7nZ0Ju6ghWPxh9ATsp5jjivYsZkWUUyREyuHVzQ8eN+rJwMf4wFR3b8Thb6KPJV
         44gIPx6PSc2zjGCeIdnR6G+rzHkfzkKXKXckR75HXTKY3ApUybcp5pZDbXC7sGe4Uhvh
         BoNPTby5x+VZYeZDk2Y1hKyY8QwSKJUz/VMKBhuEbBgwywUrjUCjOFKdcuD80C8PiOMp
         z3RYP0MYn5EVRA6Gr4uDu/g5kHSFMMDELgQxuTXtMx4wMeqIVFzJb03BLbphi9PVTvcm
         cwdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533932; x=1798138732;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rGu4JiOljJs1MVT33Ah9c4HUTE9aTAMPQlhJhUUS+1k=;
        b=lunSkl51ZFn7S3k+E4Ih7yqex4mkqRm6EwItix40imYIFOzOM9K0D9/YrnkBrTd+Eu
         MpVSWPL51rX0qI6diXJFAi3vapWnHIndgbWqWIpSZL9S9viDA3Zo4BTdZZ6Klzv9HyF5
         n5+Hlqz+YGL4RFzewMuqAEtY8D4AHM9LT4DpRneKcBv1q/j76mWeJwnRhkUgdBrIAG4Q
         oEyhfdDXHu7dAsqJaV3nW79N8omh8qa5TAig87IGAsXPfornrsO/gNAwy/9taU9pSdOU
         XGKXVwsKZd2H+ynjlN7w0bXsH7ZWqE7EKo29kLV9Lh70/fnER/8dPosquex+sV/PTfgq
         RREw==
X-Forwarded-Encrypted: i=1; AL+hErE94Wk39zmwH2wwtJQxu4B57KTyLfT4a98GCwxz58unqHvaO5JdV3wKdZ367fQd5JOjIktoCVCyICpqVIPvHAG/@lists.infradead.org
X-Gm-Message-State: AB4q+uGamVT9ARFzuhrfQ3aoDt7gdEIQdMWoIDEI+lhKIl25BiNMvmci
	MiOpN/9SqFJioNxXm9pG63BYuJnXnaDny6nrullXT1tFquvEV1B1Zhkf
X-Gm-Gg: AZFdTZf8roXqMXAYDrFFwfP2lzwie+09yC8UuE4y2bbftcNZu0eOTjLd9JcWzOkDKu/
	S+G/NClKn+zICs23a6SFtuXqpg089ewrTI7nhuSMfH7BubuRlL/vpP0LEJi5VyfDu/y52TPwzDS
	U7xFlVrtldvWO5I78c5nyRIs2aJzXGlIeE+hIUiXFMY5KQhkuzIkl+EL2Avwt6yKqnWSfQqFh/v
	vvVFwpV8mmytjRs6ShF1vwKXprTzKT3CSJug9WLUXzK6gCtczSsOWNB1gKhiY3Bt3Ij2ltFsp6+
	RodwnkDiKQJaYXBW0VepYZEdb7LwgCvLgqadrNMOWY6H4QXA/UjPdobmUjemUD16ilsjiKk6B7i
	fJBUZQGMYpaSfk5dB6CV6o+OfS1X74oyxvBZ1kt06+57Opg8f7w3007irDoion2ao2gVEvLfrJZ
	1WTQlyznees2vhZN/B0QX0RZvbmpbp7he4LIvszyeyyo3VDffy/G8OyLIf72Ut2RXp7N/ZFFI4r
	CAc6MG9iA2xl1AUl8v2Gfir7k84ayjd04UzwXUsk2IpwPFFDwpZ8sTzG5EOouQ6T8ts+HqMtrJP
	MTgr5h726h6AcSjlKjxZnq9BadmNWEBtjUhJ93LSTI8ck5umltHz3uTkNsWZf8pJ1ZFHw5EXZCJ
	Y2NJFIekxlnYN6Nzz/m2f21A1oY/SmLkC2K3GbxiKeu2W61sqRQGI+sUwB8RSfMiOZZqBOVDvNL
	IK2iUtjiQ5eWClitNk7wuUAt0b4JlU6B3irOqhgv2dPlfCcY0J1fZB2bMVVoSOTsdbDjVxfAlOr
	os=
X-Received: by 2002:a05:6820:604:b0:71b:845a:3383 with SMTP id 006d021491bc7-725da69cf2amr2013220eaf.52.1797533932199;
        Thu, 17 Dec 2026 10:58:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:42 -0700
Subject: [PATCH v15 11/12] serial: 8250_dw: configure the Allwinner D1
 UARTs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-11-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_105853_712037_0628B4F4 
X-CRM114-Status: GOOD (  12.26  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DesignWare component parameter register does not report the FIFO
depth on D1. Generic 16550A probing leaves all six ports configured
for 16-byte FIFOs.

Use the same sunxi match data as A523 to read the depth from the
FIFO Clock Control register of each UART. Angelo Compagnucci confirmed
on T113-S3 that UART0 reports 64 bytes and UART1 through UART5 report
256 bytes. The corresponding receive thresholds are 1, 16, 32 and 62
bytes on UART0 and 1, 64, 128 and 254 bytes on the other ports.

The generic DesignWare RS485 probe writes to offset 0xb4, which is
the debug divisor latch high register on D1. Use the sunxi PIO setup
with BUSY-safe integer divisor programming and software RS485 handling.

Keep the UART clock gate enabled during termios changes with SKIP_SET_RATE.
The per-port gates share the APB1 source, so baud changes use the UART
divisor.

Suggested-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index b29a78fe7cc3..ac93e47f152c 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -1044,6 +1044,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun20i-d1-uart", .data = &dw8250_sunxi_fcc_data },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_sunxi_fcc_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },

-- 
2.53.0


