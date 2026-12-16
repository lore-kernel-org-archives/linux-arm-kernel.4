Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10326606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HTDlQxG4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VTUVtCzv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ECjmxlE9Ar95gxib0tLXdF8AlHXSCsDT87wB0r09olM=; b=HTDlQxG4EcZmNT
	JfuqTVYU92BDDqpM0l/iI1ZMg6v3KAhaUTYgCF+rpK5teEDseyCWkiust+f+T2sSZTUHEukFv6+TT
	JxA9lSoY9FFfn4TI7iayV4/MFKTjM011dhuq5s00IWLs4nfdgMBL3biqvgJLrDAUOIZARnopGTU4P
	0p/4SCQbg0PKdRBpE6NSlnyUQi758HoS0xXhO7TXa837ns9evtZ3SlhIJB12mInYZtzywDaGlCN1+
	xpQGUEYo/Gdn/YQzaBZG2BhsDhm8LjcHGldvHx/nTr/Gf2iNxOVpOFKbRpNyhYXkCuEVUX1kFTPa7
	IYuopqRqCdmD7aHze25w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhl-0000000CGEz-29qA;
	Wed, 16 Dec 2026 03:29:25 +0000
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfha-0000000CG4h-2tPo
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 03:29:16 +0000
Received: by mail-ot1-x32f.google.com with SMTP id 46e09a7af769-8643d4fae53so622780a34.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 19:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391754; x=1797996554; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ECjmxlE9Ar95gxib0tLXdF8AlHXSCsDT87wB0r09olM=;
        b=VTUVtCzveZ4MLpETtD+QZAqWCLmbfokNzn8eJbaqZAYTvcuD/rSMM8K5PBplPj/z2T
         HOh4tsrXhq+cAnY+T6YMQYuOukW9fHCuOclQbXXntKZOxpA/RdRwWLxprhb0PAoEs1kC
         qGMD9PjZSnqUbw6ELyORbRrFul0A00+GdZsDmFvPQANbM0v1rWWHI9xGSSRa1oCFgFxY
         J/5ZUJgbbK8A4Pn/CKgVEOuGiYL2+1Qsx7UOAOEui4X9cEr75mLI7YQOnL0IG+f+35xv
         kBcc1RcLlmqFXIXu0129rG6Pi7/oRPP2xr5sr2E2v7/NVsqh9tKgVRXTBGyE5y3Uj+bk
         C12Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391754; x=1797996554;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ECjmxlE9Ar95gxib0tLXdF8AlHXSCsDT87wB0r09olM=;
        b=DzsNdm7Y8sl/4//rJbQRVQcvLUva7tsoRnH2hwBxGNBon55vDqQCBwig34p0UzmMXz
         xW225isxR/MqYdKohu9SgKq+2BBuVvk75OjGbxC4YHPGApgU/NTmj1tpZ0ObNBtWiDQj
         xbVtJkJbdP6I3BaSPzQ1HHfNJovFF/ka8qwgxoUigAbKBxvbLfs9ugP6wneEZKiDyc11
         UIoeJucV22jTCPiHIm9gnvTe/OykZsukOkVDk0NTQcEnE9YzIBgecdr2LT7UqPVzJw4G
         KlxrBhxtSf/583X1XOc24NfPpJSBAm+mBcSRCw+CDOvCI4478b3zL8Ri5j0w3/NjYWCc
         DPyw==
X-Forwarded-Encrypted: i=1; AL+hErFoikZRm8v9MPavVhW9iAdbqVDbrdfBP2MUiDJ8EflPKkbqCK56gJsoX7C5j6V/kVCxnxupgDpZ+OgoXx9smSKP@lists.infradead.org
X-Gm-Message-State: AB4q+uG22PCDKFA09w8/y8p9o1VReQ74y27qakw6/wz2NiWXREuwyPis
	xwkDB4uH8f4UtevVDAGQ8ECZm1Ag2FGYwaHvViSjbjF7f/NXTjyi/nnU
X-Gm-Gg: AZFdTZfygu+5qJGyS1xnlo9B+ZbHWnnYmVd59iyd1idDFGD+1mp0C8IkSNHL1U0TGeW
	kcnBR2FlzhZLxLYhEqJZcL86I7NRtFK9mvFATVlmNghjzSagVHngzrwfz95fzqXsBaxljrYhAja
	Cf8hOx3jtNakITquQvsfL4g+F/WvGtziUpax2H7Qeyokvlnni+Dtw1BJ5vparF7oXFDj9y3PDJG
	6z7CJe7RgW7YeUyy0qgeRuD2Mzlplbdzhnkr17ydfMfY92XJQXh87DnIs7iGNgz8kg5JtVguPg5
	Fz63Qc7fepvfbzesCMyA3FI3W8xXPvwXr8bu1U5OX7W2ZMMIFlcYTajqzsXPz2pERFMzvd57gd5
	aVpRBf9lNClWXUa5iioXJbh1ecmwt0i5puK1fxl8mdOxJxbWKPc4b3qchAFDaVo0EBmKsLwlNih
	2v+Z4KaJJLgeSrm3UxPMoFE445fDZBgh8RuiJE7U7effTTdzXSDRyka9U2/Yfg9KtahvUtwIQXL
	PyD3IZ4RXFnPo2BeAD1nRNAd5Tm9AvbOJQIVKPUWQTgEb8Ojme+mA5qyVwAPF8qRJInRbidvEP3
	CerRk0vmFXbCqxSZrHYeTUflM0FDI9WHuDdmnUrNQndZj67W0USsjnEwLq3izcSGZQ4YDf+zFqz
	617FCD/GorvOoHDzBLclRic6B7HgNwb55rB2Aml6M0Q0SYS4BFJ9fIao0xH/t9BU1D5TdqAqaMo
	mB+j9dNCRp+FwxtBRFMTXoRGmFvoCY77yGWrE/bcaHAF5vjPdVUSvGNyUFbR6AAlArchXbAyWwJ
	K0=
X-Received: by 2002:a05:6820:4a14:b0:71d:ffa0:b7da with SMTP id 006d021491bc7-71ff1e307f5mr585245eaf.30.1797391753926;
        Tue, 15 Dec 2026 19:29:13 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:03 -0700
Subject: [PATCH v14 06/13] serial: 8250: share the RX trigger conversion
 helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-6-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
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
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_192914_744743_D790A4AB 
X-CRM114-Status: GOOD (  14.80  )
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

Drivers can supply receive-trigger thresholds through the RX trigger
callbacks without adding a legacy port type to uart_config[]. Extract the
threshold search into serial8250_bytes_to_fcr() so those drivers can use
the same conversion as the generic 8250 implementation.

Keep the implementation in 8250_port.c and share it within 8250_base.
Include the unsupported-table check and preserve the existing nearest-lower
selection and highest-encoding fallback.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  2 ++
 drivers/tty/serial/8250/8250_port.c | 15 ++++++++++-----
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 1da89dece800..a546c2c09807 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -74,6 +74,8 @@ struct serial8250_config {
 	unsigned int	flags;
 };
 
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes);
+
 enum uart_port_type {
 	/* Internal 8250 only */
 	UART_PORT_AIROHA		= 124,
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 39e86b3d6eb2..9aefdd227251 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2984,17 +2984,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
 	return bytes ? bytes : -EOPNOTSUPP;
 }
 
-static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes)
 {
-	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 	int i;
 
-	if (!conf_type->rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
+	if (!rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
 		return -EOPNOTSUPP;
 
 	for (i = 1; i < UART_FCR_R_TRIG_MAX_STATE; i++) {
-		if (!conf_type->rxtrig_bytes[i] ||
-		    bytes < conf_type->rxtrig_bytes[i])
+		if (!rxtrig_bytes[i] || bytes < rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}
@@ -3002,6 +3000,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 	return UART_FCR_R_TRIG_11;
 }
 
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+{
+	const struct serial8250_config *conf_type = &uart_config[up->port.type];
+
+	return serial8250_bytes_to_fcr(conf_type->rxtrig_bytes, bytes);
+}
+
 static int do_get_rxtrig(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);

-- 
2.53.0


