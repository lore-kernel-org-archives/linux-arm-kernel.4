Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3884606A696
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 08:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e9HFemh5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w/CNmCUF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=B56tibveVC6phLoI38koAYtZUCeDVAvsuZB9kVE3T0M=; b=e9HFemh5YNT/kAw4dVEUQcw4KQ
	/G3sD3rK0pAhteU65ZAAs3XizlDdz52qHaYfbWiJG+TjBF4DwDN2fzitltxRy+vXLm+VARr+pXRgK
	1kd8rQBoVFY/Tcuvb35mqKnQGy8iurmmvBHnzda5u0XweNpN2h3BA1cdBBL4gAfHF+Blv6QUww/cv
	zpTsZ20kAlC2yBFqeN+TRyAwKSY71j3yDX/8dFlHIF7+lfoyFiIwthH6nWtAG2i5T3WQXSVZFWiGr
	j5j7YQvDPCVefRWTF1jX3U1e64M1NSgllURaaQqP1H3U1Q2qc8YbmE37b3mtzI5BJifK45HjEF3LF
	vFLirwNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe72Q-0000000G5zi-40de;
	Thu, 17 Dec 2026 08:40:34 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe72K-0000000G5vr-0KpT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 08:40:30 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-48e47347279so310339f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 00:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496826; x=1798101626; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B56tibveVC6phLoI38koAYtZUCeDVAvsuZB9kVE3T0M=;
        b=w/CNmCUFlP49LMu8goeEDrEnTdvJe1ogv6jChDTEEmNnkbuBpKWnIOlzBJRWMk/nrw
         bG9CuYlwFX9EPFDHMhhdDHTWUa9qgfUGDkITOjDeDuWaDE4FTsBSX04S2Yld1RMtOezr
         pB7hGicx/GpdD9jlqJqrf/SM5I1wqysCBPL97rMwt49deACS6GI34foHBw7gQ/QWtULN
         jXDr4/CxsN1AZVJe5UfRGayWSfsaE1G2Xb2UgBbvJqftoxvVGe80x9jy0wtKoxNjgkQn
         IdkThLTzsSfZCXcvdqlyij6d1w6Xew3I+ATu3WDP+LXGsOXJIOb1scJSPk5ZPXZG4KIm
         6A1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496826; x=1798101626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B56tibveVC6phLoI38koAYtZUCeDVAvsuZB9kVE3T0M=;
        b=puW0PtESi82yS2NnebdEWJ9WHNMXpmT1+wZSTWRAFtsiLgdsOXv57hujJVOlUpwHac
         afQ1fP/PB+YEoeH6DiH12rub4Ia/YQkeuwO5FEAbA//IOwX0G51J6ereWQSY06XJx6SK
         wdM3RaeZV6YZ4+wS33UZz8tBnW7QUbc6j6hE9q0Ox0WStTOsXo7yNDL90Ga9YRx0HTtx
         H34skz9Ncfwl0ga6+EG77CPxGYLCYBWQYjcozlcPQmcyDhm6bKnbWSnld0VorcW3qght
         vzIp2vJvcGCmaAckECUXYQ0TN5aYdSyVALENEKL57nQTDG1c6ZmP7bjyRi1KLM+BElIQ
         2dvQ==
X-Forwarded-Encrypted: i=1; AL+hErGpUUiG8yuptM5btLFUoTB6wo+me+b1wHjcNkizbFBlS9F0DUW2Q0YzXrY1jIlXMV5D+wB91/R223GMR65Waybk@lists.infradead.org
X-Gm-Message-State: AB4q+uF9PVovAd3MWg60714g4TrqsA/HhCWW1oYGesolb/7WyoMJjFk/
	CoBeT8v9xRqXaTy5+wMbE7jxNxtzMM0APoGVQGJ4N9t3257qEGD/2beP
X-Gm-Gg: AZFdTZc99SJlB3jFTvZAyhtS0qhHhR/flWewyhECaEBTB6TaYT0y6sgZqvUYXFaFBhw
	uf0dACRA1hZA/eWY80lGnl1NvsAa3UqvmJ86iWRazJXcGmFE9R5HNuILCYsZ0HTdqT4lC5vzUeX
	Nvn4x47RI17BTKzZ5f5rvMVUKMGPNNgekffeWJMOKNbfac5Zi0NUBwvMopY+5A+OCfPo3I3/b11
	ZNzJususccBvOgERgB26YGJLGappN7K1MhqRa39L7iDiClBJ8Dxpk7OCNyqUQexg/3NEA3Z106R
	mNQ8MqCfEIOwGFWXfjxDD0F3xj/bh6haATS/mKxG6Kzhu4t+obJWXbhaCs9/Bki9rHl0D8AHlEL
	ieVj0ykpm7YnoIIqxeC1LIZ4aIiCzYDTutsJlyvyqLvwBLqxi/kOlIizt0IO00dNz2lC7JFAuOP
	CzzoIqiceUF5ipaQQyHpKKP6vn37BU6A7L0X15hsbZepT61We8S0W31XK4QHSrveBSbMLMkq4wk
	o6Z3i8QgTrikVqDWqhSko4BHAR62T1TBgcx2CQN07fuS09QrlZ7OSSP/TdUwqFvSauA04rFQ2xt
	wZVYpUlD8tin+OtuIeIDn9Hl6SyeTAsQnGcGYHhtfJAWg3v5UGoowEVv6Ae7Zkwp4jdoH0yK
X-Received: by 2002:a05:600c:3f16:b0:4bc:c059:a34b with SMTP id 5b1f17b1804b1-4bd9e0b4054mr17848495e9.7.1797496826057;
        Thu, 17 Dec 2026 00:40:26 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:25 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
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
Subject: [PATCH 0/3] serial: 8250_dw: add the Allwinner D1 CPR value
Date: Thu, 17 Dec 2026 09:40:20 +0100
Message-ID: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_004028_157824_BFC60295 
X-CRM114-Status: GOOD (  12.14  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The UARTs of the Allwinner D1, D1s, T113 and R528 are DesignWare APB
UARTs that do not implement the CPR register. 8250_dw then can't fix
the port type, so autoconfig() runs and finds a 16550A with a 16 byte
FIFO.

This series adds a compatible for these UARTs and a fixed CPR value in
8250_dw. On the T113-S3, UART0 has a 64 byte FIFO and UART1 to UART5
have 256 bytes: the manual says so, and TFL agrees. The value uses 64,
which fits all of them.

With a fixed type, autoconfig() no longer runs at boot, so these ports
also keep UART_CAP_NOTEMT. This fixes RS485 with a GPIO DE line on
these SoCs. The generic fix is in:
https://lore.kernel.org/r/20261216200927.3603489-1-angelo.compagnucci@gmail.com

With the FIFO size known at probe, 8250_dw also sets up DMA for these
UARTs, as their nodes have the dmas property.

Measured and tested on a T113-S3 board only.

Patches 1 and 2 are for the tty tree, patch 3 for the sunxi tree.
Patch 3 needs the binding of patch 1, or dtbs_check warns.

Angelo Compagnucci (3):
  dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
  serial: 8250_dw: add Allwinner D1 CPR value
  riscv: dts: allwinner: d1s-t113: Add UART compatible

 .../bindings/serial/snps-dw-apb-uart.yaml       |  1 +
 .../boot/dts/allwinner/sunxi-d1s-t113.dtsi      | 12 ++++++------
 drivers/tty/serial/8250/8250_dw.c               | 17 +++++++++++++++++
 3 files changed, 24 insertions(+), 6 deletions(-)


base-commit: c9d71c8cb21b7b227b736b28cb318867e0474f79
-- 
2.53.0


