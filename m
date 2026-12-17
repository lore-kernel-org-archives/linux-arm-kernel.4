Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE3A606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lchWADes;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qyNwKHVB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9AODR6t8emcVvBXRz3084EtuxN0Y5FH4q2Wnq5gj1UY=; b=lchWADesorAJS/
	EEao+Ee7RlnZhC0efAfqhjb97X4UKB4PSkrtEeP4fWITzXUkBqk0/nPcgLWg9bCxs12bXL3dZzL7F
	Su7aEu9oB6IR7Ei0cSDVfFoQOg1KGIwAdQIIaYIurJGUBoZmDNHIV0JhWquJ8Ai6mXxBtDXG2Hpkg
	R/MkZ99T4gvE79xU8n3jwu+drjSDKATHzMEoCqTQzXR+088OaY/YTOGRDHuKcIpRFF1QbZfyuOZpr
	Q20wTwPEhUtKyUOYszCGi5LnIxOxciv7YDKr5PYj43usvrJ889w4XuxqpOdms8cHlFSegpGgLf6n9
	T2hUhzVnFu4JT8uCnUgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7jY-0000000GCTh-36JK;
	Thu, 17 Dec 2026 09:25:08 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7jW-0000000GCSJ-1bOe
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 09:25:08 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso400106f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 01:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499503; x=1798104303; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9AODR6t8emcVvBXRz3084EtuxN0Y5FH4q2Wnq5gj1UY=;
        b=qyNwKHVB+cFbSaIgLavSYJ/gfgdd/UCOm2zk0//bRCKx+I/rDVqlh6gEIkbs7PzwMJ
         brJbMq9e/fpr+4fzvj7oc+5VeUg6GqCsukVQEwH1dNkXOS0rYC3md461hlOlNBFDXUje
         55iqtyf4h5Td3N/nN/ENwfl9M+tGiE6P2Sl83L6oj4bpSjhcp2H9+NR/A7WAHbclcyez
         UTafYxpdJM9Lc1L6GsowV5UryouX3OUc6/eaF9eKq5Swo5BzqZPt+8BTD2s/gd94nKpX
         y7+2bt8vN3BP2JMDyj1OWm8hVsavlNOtFyxhHOI0cGjMgEuMogxsC6XcCutiJ2jgNrDR
         CfpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499503; x=1798104303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9AODR6t8emcVvBXRz3084EtuxN0Y5FH4q2Wnq5gj1UY=;
        b=IMfzsxTPsP/ddE4UjmZXd7CIJnq2WTGFXYUGe+W3nO6RiqO7lcors+7n5Jkee6YDOO
         GwyH9KSsND7H5NBfrtUDcoO7//i+PgxzYBuVtoUjp5qAkC7Fqp0rslVpFcGAF3nFI8SB
         sIo5ygh1pcoNbCiObZcRaHyeBUjyJlJ4Ki6a/onKl8BkJopBIMOvVKUjxiPfVA+7ueYh
         hfh5AhCqEGnT61P23pkEsr44qDqI1Sm71291s29j1ebzZ0q6TrPVpkouwbWra8MaCVIO
         rNwEAQhibmfFNyD2eiVfxC0yE4gy8NvXKkWhADuvpmj8mXRyIswOFrM699B9GaluELEb
         xKNw==
X-Forwarded-Encrypted: i=1; AL+hErFYJTjQ2vCnEZ0LCh9EmU9/BBh8OhH48PiBVUZh6uW1hrsaxJEYmPrRNfj66NDzOl24WCwWDhXfejoyw7SQ4BNL@lists.infradead.org
X-Gm-Message-State: AB4q+uG+oete8aKIirdtk5/2SbW4Mw/M86QcNXDMot13uqiNCtQvogu1
	TQKl5N7C0i5POcnnsfLwBXBucOPpbiT8sSniQtRp4cSW5sycZWnsUaky
X-Gm-Gg: AZFdTZd6ZDN0CFTxKLTI36JoctBH5jfyi4VtmaMJIF3OIQB9eFyiv0iLVDD85WbZZCH
	Er/a1/i2UfmldqR0IAXqSU1QNivCymS93yOILFF+nKLnTlQC25AsBeCOvF4E+e3iowCC2s+hl9Z
	/Gxz72TkZy9c+MWy4xyI9fQe2TY7YD5WsO6RB1kHJk0oytIBnCOEHHL9iElSdTYi5fQ+yrZXJ3c
	BbMgn3Jjn49xiUaZ69T6TV+hjIJN0kzDrphWEJSqWqis8NAybxT5ZiDW8Mte86DSNdeBaFHcMTM
	Y5rARw8wsr7WXAyr3FM1RFGUrb03wAOM08fK3ZsY9WRwYWhOcGcnMdGMkbaFEf38AnhxC0urG7o
	DYJMZGrn6kGMmzPCjFKtLYA5oTfM2aVtA76GzdUMAM3Aio99UsOwKemf3VKUxJtukLTWEfWOAR9
	HqSaLO88i9qwrt+LDcFpH7RT2KO1s7NZUcewhzP2psxJxMX7ongRzmk88Qk9v9xQgqiwNObfiy2
	Hw/DeFwJRNH7ZRf6mQZkk0ZznGgtIFL/MHUmemtUlJTGNSK8AcCuBy5JXDw3qNoS+Z619tZEKnG
	ycX4jk+yNuGBrmVjBh7vVKGChfoktBg0GbAu+WuIBYMHd2dVhPnJgI6EUb68F+1AIGwP3V8BME7
	x3+M=
X-Received: by 2002:a05:600c:3f0e:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bd9e0a5c9dmr18608625e9.11.1797499503403;
        Thu, 17 Dec 2026 01:25:03 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93490ebdsm80713335e9.3.2026.12.17.01.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:25:02 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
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
Subject: Re: [PATCH 2/3] serial: 8250_dw: add Allwinner D1 CPR value
Date: Thu, 17 Dec 2026 10:25:00 +0100
Message-ID: <20261217092500.2199605-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAGb2v67iXTR3JJNi0qBo8ExWo1s+keTP4=fVi0T0qpC+xDot+w@mail.gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com> <20261217084023.1714215-3-angelo.compagnucci@gmail.com> <CAGb2v67iXTR3JJNi0qBo8ExWo1s+keTP4=fVi0T0qpC+xDot+w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_012506_428491_A926358C 
X-CRM114-Status: GOOD (  10.68  )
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

On Thu, Dec 17, 2026 at 4:51 PM Chen-Yu Tsai <wens@kernel.org> wrote:
> Won't this affect FIFO trigger threshold calculation?

Yes. The port stays a 16550A, so rx_trig_bytes uses the 16550A table,
1, 4, 8 and 14 bytes, which does not match a 64 byte FIFO.

> I think this is one case where we do want the "fifo-size" property
> in the DT.

The T113 UARTs have a FIFO Clock Control register at 0xf0, like the
A523. Bits 31:8 hold the FIFO depth. On a T113-S3, with the bus clock
on, it reads 64 on UART0 and 256 on UART1 to UART5: the same values I
measured with TFL.

James' series [1] reads this register on the A523 and derives the RX
trigger thresholds from the depth. Would adding the D1 compatible to
that path, instead of a fixed CPR value or a fifo-size property, be the
right approach?

[1] https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com/

