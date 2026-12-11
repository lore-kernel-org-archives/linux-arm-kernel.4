Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA0C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3C1BmByQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fA4LKqCO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZSjXZcDnEFN3K1fFNx+nn4GUHDWnnbZ7dn9QfDpKbjM=; b=3C1BmByQ5hDtH6
	2J0+bZvIyW717caetKiKMPoYBsrqycAe5TgLelHQhIls5Xw/fTqxPIO3gy7Bkuz2aW6qRkDJMEexN
	j8MPDxvKSarfPA39Pcmjs4kWMSMysHE+uiKutwYn9Oj0UNWfVnC/61p+HX5b+OA54GY7NqmYBVY1F
	ulJki3mDSztfEwxRrGj76J8IbUWu9sYmucQoaBvxLGwH/krmLLgbaJkSVz2C6XIDufX24/0z1QTPn
	vOvmJDQKO5nbWHK9V72ECF36LiOcd6JYe0Zfmm+6WiLvMToXfEry4b6IHt6QK6ql3EGZj7m/t+Rqy
	PMj6kt0cRd/U13bznieg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2Iu-000000017Ve-3lkY;
	Fri, 11 Dec 2026 15:13:00 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2Ip-000000017TD-1qWy
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:12:56 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bc309cb7afso886165e9.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 07:12:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001973; x=1797606773; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZSjXZcDnEFN3K1fFNx+nn4GUHDWnnbZ7dn9QfDpKbjM=;
        b=fA4LKqCOIJ7RH6H9F3Ds170jE1c2XymTDnkmtlc0sRVVEUrOBZ44m1JEkjgw9hNpdz
         xSqOBuKle4skgr6Kd/6dvwTOuSruqf0+o/2XJNhTh6uKX0zE12JcjFTB+1RYcuJud+zC
         IQYBWxd7Yhu6qaoaY/izARoRKFeTbQeDFOV1ypU8VIw8Do6NMXwgZ/S/xRCxyFiY/ZjL
         Mv41XTDCOvyi0HkQERPQtK2W1gRi067OZhX0YpHyIfnlYdt1ET/TYZVmSuG66jIThcZy
         YQJ+eFdShX1L3/xxKjqURu+hVgQUUV6IJPCb8/lPrqywtHW/ZoF29bvP4wG0zYv3YPzC
         Ji+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001973; x=1797606773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZSjXZcDnEFN3K1fFNx+nn4GUHDWnnbZ7dn9QfDpKbjM=;
        b=j5bhV2FX533bsYwf6JYEpenEut51vY6lb0XODDZQL5wlgCDCnmO9/rmBN4WtyFVQdX
         FuTBONCRY/qbY9Q4BwrJHKgykVh/0jMh/CSKMXS/YKu9EEvfrHkPRIM0HcGGjboWD61H
         5rlXdw94NvNUSMvZxRt8qEssF4n9iEHxOc4N33QnrO7LyDzHRjd/nrjD0zfYvc3Tt2l5
         FJdrOpCJZay8B1iwRU64XVIc3Sby8VnpEIndgSnbt+ICAcmYAcwLgPaSrDLPQM883f+2
         ok+cOmmWR4rPRcOxk97C+D879EYGRKGovqFRqhPnNSD7zg67LUfREQ2lJKdfvMtSRNzR
         omCA==
X-Forwarded-Encrypted: i=1; AL+hErEEDCG9PX10OBRcZtYLklz1SUgSUrpLFf3w8eKLrM2a9aaTO6SDR2Nq8kNBkEWYf4lTRhI1ttUBi9Lhg/OVUEdd@lists.infradead.org
X-Gm-Message-State: APuU4Z9DgvYWNgqUy8KDt/LX7XkKEYzEdieKGi+JrlKCNsjy4PVjmzNg
	hZgwWAl9wVN5mmgyMM0rBS1CGuCXSdxDJZ9sjVbHhFPDXCxvr6fLsT2f
X-Gm-Gg: AZFdTZe1ZotPfsK1qcgVWHjpETE/Hh8gHrBHzxr1uCTAXHEvoBxLL03qTXiniQFlBCr
	Eeoms4tHwgsDpZPcZGD8+0sQvB1RXBEQP8MiCCrUyzvVKjsvciJW2HBTo6/2VabVwIgLBpnhyYt
	qBw6x1o29NvsfVoklHwKmTwZ7ZDMOIwlsMjgj0/C54n/P0/msuXCu8TD8SK3KborinSNSbmKhGI
	FEelxj55EPKPg+PLT2inWPNnQvEjzcHRxrRmAolyrhgrwmSw26PGvIhBvQWfn2D+RJsZrBze/7u
	bvQLjWvjAZIx8r3tk5hwLB5ILdBEHHHXT1Q9AYGmGO7Or55GTuVuXsu1eNMsR6P7JHzFpEVlybm
	pDXK+1ga4fw5Y3a4l6GA0M6iyDXPFhX9DHxjHxgzZfqoyAgIgQqMEbktTnhxhhbAsOIsQ2BcgJ4
	v7QK+z9r3Jec48C2aVoZK7Xve2eA+XmLPW0CmM+9RZY48tkjTqpArBbGpVtp+3Eo/YJq6gVsfHK
	3IDIKSuqjIrhJ0eU/tnB+3StxiSOFCJJpHbYQfYd6DGPkpdhV8DXwC1Xj9hJqjoJhFSN3PgTEo+
	GsaxGJpxx79qiy2Y3NeMaDdrH8F7fq2TyAyFPGFcH2gdmwR7CTM=
X-Received: by 2002:a05:600c:3ba3:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bc27a20152mr66544875e9.19.1797001973370;
        Fri, 11 Dec 2026 07:12:53 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm43403975e9.3.2026.12.11.07.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:12:52 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Daniel Palmer <daniel@0x0f.com>,
	Romain Perier <romain.perier@gmail.com>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 2/2] serial: 8250_dw: Add MStar MSC313 quirk
Date: Fri, 11 Dec 2026 16:12:47 +0100
Message-ID: <20261211151247.1591079-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211151247.1591079-1-angelo.compagnucci@gmail.com>
References: <20261211151247.1591079-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_071255_507080_327F9BA4 
X-CRM114-Status: GOOD (  19.76  )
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

From: Daniel Palmer <daniel@0x0f.com>

The MStar MSC313 and the later MStar and SigmaStar SoCs use a version
of the DesignWare APB UART with these differences:

- The USR register is at index 7, not 0x1f.
- The CPR, UCV and DLF registers do not exist, but the CPR offset does
  not read 0. Skip the port setup that probes them, and set the port
  type and the 32 byte FIFO directly.
- Gating the baud clock while the port is in use hangs the bus. Do not
  change the clock rate in set_termios(), like for the StarFive JH7100,
  because it gates the clock to do that.

Add a platform data entry for the "mstar,msc313-uart" compatible.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Co-developed-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---

Notes:
    Changes in v2:
    - Rebase on the platform data rework, as asked [Andy Shevchenko]: a
      dw8250_platform_data entry with usr_reg and a quirk bit, instead of
      of_device_is_compatible() in dw8250_quirks().
    - Set the port type and the 32 byte FIFO directly.
    - Do not change the baud clock rate in set_termios().
    - Rewrite the commit message.
    
    Supersedes v1: https://lore.kernel.org/r/20220324124402.3631379-1-daniel@0x0f.com/

 drivers/tty/serial/8250/8250_dw.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e459593..5f90a3b4edf6e 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -34,6 +34,8 @@
 
 #define OCTEON_UART_USR	0x27 /* UART Status Register */
 
+#define MSC313_UART_USR	0x07 /* UART Status Register */
+
 #define RZN1_UART_TDMACR 0x10c /* DMA Control Register Transmit Mode */
 #define RZN1_UART_RDMACR 0x110 /* DMA Control Register Receive Mode */
 
@@ -53,6 +55,7 @@
 #define DW_UART_QUIRK_CPR_VALUE		BIT(5)
 #define DW_UART_QUIRK_IER_KICK		BIT(6)
 #define DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ	BIT(7)
+#define DW_UART_QUIRK_MSTAR_MSC313	BIT(8)
 
 /*
  * Number of consecutive IIR_NO_INT interrupts required to trigger interrupt
@@ -601,6 +604,13 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 
 	if (quirks & DW_UART_QUIRK_ARMADA_38X)
 		p->serial_out = dw8250_serial_out38x;
+	if (quirks & DW_UART_QUIRK_MSTAR_MSC313) {
+		/* No CPR, UCV and DLF registers to probe */
+		p->type = PORT_16550A;
+		p->flags |= UPF_FIXED_TYPE;
+		p->fifosize = 32;
+		data->skip_autocfg = true;
+	}
 	if (quirks & DW_UART_QUIRK_SKIP_SET_RATE)
 		p->set_termios = dw8250_do_set_termios;
 	if (quirks & DW_UART_QUIRK_IS_DMA_FC) {
@@ -864,6 +874,12 @@ static const struct dw8250_platform_data dw8250_armada_38x_data = {
 	.quirks = DW_UART_QUIRK_ARMADA_38X,
 };
 
+/* Gating the baud clock while the port is in use hangs the bus */
+static const struct dw8250_platform_data dw8250_mstar_msc313_data = {
+	.usr_reg = MSC313_UART_USR,
+	.quirks = DW_UART_QUIRK_MSTAR_MSC313 | DW_UART_QUIRK_SKIP_SET_RATE,
+};
+
 static const struct dw8250_platform_data dw8250_renesas_rzn1_data = {
 	.usr_reg = DW_UART_USR,
 	.cpr_value = FIELD_PREP_CONST(DW_UART_CPR_ABP_DATA_WIDTH, 2) |
@@ -906,6 +922,7 @@ static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
+	{ .compatible = "mstar,msc313-uart", .data = &dw8250_mstar_msc313_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },
 	{ .compatible = "sophgo,sg2044-uart", .data = &dw8250_skip_set_rate_data },
 	{ .compatible = "starfive,jh7100-uart", .data = &dw8250_skip_set_rate_data },
-- 
2.53.0


