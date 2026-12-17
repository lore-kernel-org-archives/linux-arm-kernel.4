Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C5E606A6AA
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 08:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jnDTFcA/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gFEXH1ye
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Lx1v1hl0kDdo6i8Zgxh58x1t/OGa9GH7avaueM6anjM=; b=jnDTFcA/caH+fm
	Hv+G3OMoBtSJUWV7tFGmMHlciIQImiRuAiD75IqJJERDtHSxPGdjYU9wiVxebGKKdw3GKh3LvUFU6
	vSuBJABhWTHkC6guAtWFpiA53DedmLl/6CJ8nKsM6oI54AU47OOibNtt9ckuD0L1qDMMwqm38M0/U
	iXUA1mLmaZKPOtrsEglXObQGIXbtAX8f1jTsXxS3dIfVqUpZVry5iWF/2Q5sONze3QvFrM4LBw7Gy
	3veo84zt5rn2kO4kCXPGfJvnNS4Kx9gHVhVTnWWCNSBKpLR445W3IWu7raQqLVRYIMDlLTxUpIZyx
	6EkQvFHXQLyEY8IsJBpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe72Z-0000000G63j-1joh;
	Thu, 17 Dec 2026 08:40:43 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe72O-0000000G5xl-1aL5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 08:40:34 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bd81927addso3879165e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 00:40:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496830; x=1798101630; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lx1v1hl0kDdo6i8Zgxh58x1t/OGa9GH7avaueM6anjM=;
        b=gFEXH1yeIwBPgXET+jhqc6JKRPzHvQkE5PO91INUyVT4Do/L9GClHENeGsiXILweRt
         +XxYWPL3p4KAr6jxf+R7fsoB8qCuShTK5G4Sey2I3Rug076WHibBTxdEEYjBfIBeDonn
         WAkRfo/6XuIwoeyBbgSog5o1rqVs4UZZPUduMLC4zKqkby1Uz69LYLO+c/xAMzZVf+jz
         czaVQ1MhdYg6gJRAoQLjAEkruMZbuPqGUZpjcjPMueBfDXMQN3bBpsDZtT7ChLHXUnl2
         i85PjaUogy1FlYa8hTjO1sGFQ0AhzqdViKLUDi3HT3+MsD4JLUKGN+fyWRCBXx9mQEqp
         eYYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496830; x=1798101630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lx1v1hl0kDdo6i8Zgxh58x1t/OGa9GH7avaueM6anjM=;
        b=BLQC4ZrAXVJIWteiZV5P64JXP+9WDvYK3A3tp3YE2nVrZGrY/SUPRAt/P4iF7dnfUc
         9ykPVCJ9Ae2R0PdB+Lr2HFHTnRUFEAuhCuLLowUYqiNuQy0AW9qxqheex0EAs2HQ0TGw
         KfoI/Cy/cnllU4622RmPaABIp0eL1Nt9llt0DKKNQViRmNwF5jt2RM17HCeJpl9XS/SN
         5ISZZap7p6KD4UXXLWNH2d5TSc1RYPyizbAN0W3u5G17bnWRi+dBolKh32CWord4IfYI
         ZocKdtRVlvX1wCsOnKmrRqGdNBTebWMRt8KleeGGur8dFypi2k93MUHMgwsxBJ8fr5IF
         yhyg==
X-Forwarded-Encrypted: i=1; AL+hErGmiWHFrWoFggi/qAcpRSBHSEUxPUxVp7Qw8ffFDUu1k/33yGLXpymAnFqA8ujtUHc0qq109fxCPb9E/jF/NplT@lists.infradead.org
X-Gm-Message-State: AB4q+uHHevBHP5Kaq7XXQkxQbiMITu1ZmyvSSaRgFmJMI7ZelaFM5rNI
	Nn+msmepttMC2qDdkejEbM9+NNqsDMqr2l3DyCqSWG+jCA40slxdKYgQ
X-Gm-Gg: AZFdTZfYbrkhj+T+9Pp/YKu/m2HyAnePaF99Eh8Ibe07daVUhqaE8MOG2bq2PEA1mNL
	Nu/RUdMQlEoGnAFMNJgA0mhEKoc13VaNv309w9ZRrUL97cWCPNwIRkcvzHp/gZ6gBp6YbbZAUGH
	TkLYZYKf0rzjHHy97lL5qF54Evtt8taBJI0CwSVxVrDQ1a8t3Hp46v4eAvxAdhJAveFaThsvU19
	Ud5qqJFxNpPg7odNOzaPrey9x1T6BD9aA6IDJw86D4iIrUJYEew2kGs7nb+tWBpEv8vC/eLHo5l
	6JIrLxNDFjYVzVbdZXdm4HeOJQYhCmitlgcr6iD4tiujFCfzT5jL1YZTFlF6C8osSYD7NWXJgYt
	sn1LlV121aC2yGuoCaz2k9NnixDSdo6PUeGCMdw1iptbFFRRsQ7b4WmYnwYJwB1dc5+DqEcquBy
	TTTGb8YE/s3R6tg8tkhFmL6qclvSFJvnR0ds/9irTf+apVk3W0twNclmzSH/MWYuhuoJQ1ansAj
	O2Z3EVBxXsnXSg6cjN1SShPPIh0WFoQQFynYydeuLIcSY2oCK/OOhcxZnPifDR1rd7XJe7EHs1l
	EuvgGHpTn1lGOiQhoEzPWYz30hdXXrkzFWBsW28vNK/PlWgXkR++78PO6+7Ba2Wv+Ut7R/wyOw=
	=
X-Received: by 2002:a05:600c:4f0f:b0:4bd:92fa:2589 with SMTP id 5b1f17b1804b1-4bd9df4daa8mr20584175e9.3.1797496830221;
        Thu, 17 Dec 2026 00:40:30 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:29 -0800 (PST)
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
Subject: [PATCH 2/3] serial: 8250_dw: add Allwinner D1 CPR value
Date: Thu, 17 Dec 2026 09:40:22 +0100
Message-ID: <20261217084023.1714215-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_004033_088558_064082A1 
X-CRM114-Status: GOOD (  19.42  )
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

Give a fixed CPR value for these UARTs. From the T113-S3 manual and
from register reads on a T113-S3:

- UART0 has a 64 byte FIFO, UART1 to UART5 have 256 bytes. One value
  covers all of them, so use 64.
- The AFCE and SIRE bits of MCR and the PTIME bit of IER are writable.
- USR, TFL and RFL are there.
- There are no shadow registers.

The FIFO sizes were read from TFL, with the TX FIFO filled in loopback
mode at a low baud rate, on all UARTs but UART3.

Only UART1, UART2 and UART3 have RTS/CTS pins and auto flow control.
The other UARTs have no flow control pins, so the AFCE bit is unused
there.

The port is now a 16550A with a 64 byte FIFO, auto flow control and
IrDA SIR, and autoconfig() no longer runs for it at boot. So the port
also keeps UART_CAP_NOTEMT, which autoconfig() used to clear: RS485
with a GPIO DE line now drops DE at the end of a frame. The generic
fix for that is in [1].

With the FIFO size known at probe, the driver also sets up DMA for
these UARTs, as their nodes have the dmas property. The burst is 16.
The console still doesn't use DMA.

Measured and tested on a T113-S3 board only.

Link: https://lore.kernel.org/r/20261216200927.3603489-1-angelo.compagnucci@gmail.com [1]
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 38130521534fb..5795ff0cfaf9b 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -894,6 +894,22 @@ static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.quirks = DW_UART_QUIRK_OCTEON,
 };
 
+/*
+ * CPR is not implemented. UART0 has a 64 byte FIFO, the other UARTs
+ * 256 bytes: use 64 for all of them.
+ */
+static const struct dw8250_platform_data dw8250_allwinner_d1_data = {
+	.usr_reg = DW_UART_USR,
+	.cpr_value = FIELD_PREP_CONST(DW_UART_CPR_ABP_DATA_WIDTH, 2) |
+		     DW_UART_CPR_AFCE_MODE |
+		     DW_UART_CPR_THRE_MODE |
+		     DW_UART_CPR_SIR_MODE |
+		     DW_UART_CPR_ADDITIONAL_FEATURES |
+		     DW_UART_CPR_FIFO_STAT |
+		     DW_UART_CPR_FIFO_MODE_FROM_SIZE(64),
+	.quirks = DW_UART_QUIRK_CPR_VALUE,
+};
+
 static const struct dw8250_platform_data dw8250_armada_38x_data = {
 	.usr_reg = DW_UART_USR,
 	.quirks = DW_UART_QUIRK_ARMADA_38X,
@@ -951,6 +967,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun20i-d1-uart", .data = &dw8250_allwinner_d1_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
-- 
2.53.0


