Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E73D606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kar2hdmm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ssBqbkCE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YDpc5ddaZBq7hvUSPQynKoWN7xvPaM4UqFEnOjGoyXs=; b=Kar2hdmmeG3b1V
	NYu34DcKDa1Wt4Ab6j/8ESCmE3UAX2jstdcH7SvWVeKcyblJco+TupLLJwazeWg2tCthJyGRq2t/e
	Cts1Zv+OrnLDaWv2I4KrIthruZ4IYMYUboZSh+S308g3xKBqIsTSMTv6BigTISg6oEmHCTCJJAunM
	yPopOM5lldPVBDEJREg2K3Rwb6+jGPI0ZVRCk9bnx6kUEfb1On/tGdCVIoj1i89zVRmWR1PniDwM5
	qnIKbFAQr/J5qncVo/4j6eWB3dFE7j+K1V6KWxgsM8DmRMha4njJa2gzYCtdJzgc3FccgfpfjaBwQ
	cnh/53G3wAJ8Hu7K8I6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhk-0000000CGDO-2qN5;
	Wed, 16 Dec 2026 03:29:24 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhW-0000000CG0k-1GMq
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 03:29:11 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-8661bde0190so185326a34.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 19:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391749; x=1797996549; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YDpc5ddaZBq7hvUSPQynKoWN7xvPaM4UqFEnOjGoyXs=;
        b=ssBqbkCE4hUyzOpl9R5MmoAYb1nrLh3NLh7eU4yje9hee6y173fhtcRZBI65A+rf5a
         Sm/RWQpgYh/3zHwLvCDTuPk1GEeotkaPoCteO2xIUd8ZT9+q9XB7G8YewkNI3Dsw1mQT
         3/lA1n0iFLipc1X0vLsLlQkarJSw+py4H8Uu7IhdV9Wbrm6eXqK8DiHmy/rdiGmytbrw
         jCQDESs5Aw+PFFkK4fFUT0t/ltVB9BU2XX4bFwAtbwwfaNNYcpFD2JNKE7w+R7l9/zda
         eabVeEFcHHbC32kG47n5aMoN5GBxQhEoeh2x1FciFTASKzKE9tOKuWiMfUMotNzLN7pE
         aiKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391749; x=1797996549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YDpc5ddaZBq7hvUSPQynKoWN7xvPaM4UqFEnOjGoyXs=;
        b=eHHWY1XKX30OI/40WR6UYQYvstCDGjQhDPv9E4ALC0u0Y5OLt/CrachT3R22LBRFSO
         DAiQ+RKWEMyvQMJnD9iZL/aU4uq8k7+y1yaH2LPIdy+1E4LddIjmOZlJp0HAzEWzBLmN
         Yz1SGEWMCVkjOG8x2l53sbxyOWZ+mUWtKk5GFR2rXkXgtr0ZQ0sdObfldWoTTLK4qIUw
         KdqI3gB+up5Y73L7oLPxAJsBXOjmK/VgHVj6M4wZN3aeq2mi0T7o8f3OLIZ/ixkFJx1M
         VYk21qn7HWtxlKK1pGVQoy002PSQaMn167pwl1qSJzxQ7iK16Yz592SrEF+tpitZ9Xe5
         lpqQ==
X-Forwarded-Encrypted: i=1; AL+hErH5uqjnhQvOcDQjHvpmNybwyZ7b7+P8pjmi9A9lD9IIgMDSM4c9npAP4Lndm+MnB40Awy++Z2aNnTF4GEGOC3+Q@lists.infradead.org
X-Gm-Message-State: AB4q+uEuEYfjVuBDcdhmlVkdHHX7mnuNWGKgTk065eVbc6Y13YFuv0vO
	WnfK2fWGV8pKU3BNb+Swt1yhLXkAF6GtjkiCbd3Fun4ELuix5tqSxrZl
X-Gm-Gg: AZFdTZcKMC3/KcoVpJKWyHEAD3YRfhyWlHKbBIGhAj4x6v7cWxSq16xdrZR+yFZeDSc
	hmnsXZO8Iy5hXBZCLhpJzpS8egw+0UMaa0hM1bR8/iemb6UdCom5weCoiiREUKTYmOjFD9BJz7g
	vS+62RJpvbTUMgkaZtlGp4tBW519Sve6kecCH1BshUj9ykmH2qgCN28T6NP47/krCV3r6ylvHeL
	z147ViuxHuu0vaRYkp5oWYv7oSi5SdaU7mH9KBCchqIH7TpnZlMT2yAg6AH0q4Sv6IzDNDREqhb
	VDMl0j7dOeLHPaUBcsTTE+YIIWS0iNpOn/OvTRzBGx6znzDkS94aQ53C8/EMMTS++3OWQrVrStD
	H5ytpsxJlGPaBmKLtbTkvhJ56wkM9EA48FlhFvSGGE0Q/SbgpR7Vfi5YBdzeUAhVC1VyzIZzuMY
	vAi03OnSoEMNO7oibnFMRJlkx80+rGg4EX+KLajMQ2P7ZL/32t0JoPYkou4wPXIhcZ1eh4Qt9a/
	rZr5KElFTHs4Q3Yv8KVOjW8ggbs9Jt2ySiNgRjNyblp/ebWX64JqHfdhrZciAAPXBjiK4l5KVhv
	n+9Vu7Ttf26ASjjS59m1pVIg8B/2hncSX2FKsXr9ELwKDWYL9A+65/t8nRWtHQw4trrdiM62UQb
	SqM47raWYekIffIM3xDtJRRgZ5kkQ/vbvx1ltXNJnRcWp/Mewf1+sRwcnitCreZ3FmnMP4Qzvrb
	PIM+JomdbsS8n5pfxRDIr/qeyg85S0qkaK/2J0dcjywrcZcfQzlF5HlnPseWfI8h6yJ+BLiYu1t
	60=
X-Received: by 2002:a05:6830:640d:b0:824:e29:e00e with SMTP id 46e09a7af769-8661cc8ee3fmr651927a34.20.1797391749234;
        Tue, 15 Dec 2026 19:29:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:28:59 -0700
Subject: [PATCH v14 02/13] serial: 8250_mxpcie: bound the RX trigger by the
 hardware FIFO size
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-2-5236b215cfdb@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_192910_419195_A3B12159 
X-CRM114-Status: GOOD (  13.04  )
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

If TIOCSSERIAL raises the configured FIFO size above 128 bytes, a
write to rx_trig_bytes can select a threshold the MUEx50 receive FIFO
can never reach.

The driver checks only port->fifosize, which uart_set_info() can replace
with the user-supplied xmit_fifo_size. Check the physical FIFO depth as
well as the configured size before writing RTL or updating the cached
trigger.

Fixes: 4412f9d0df9d ("serial: 8250_mxpcie: implement rx_trig_bytes callbacks via MUEx50 RTL")
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_mxpcie.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_mxpcie.c b/drivers/tty/serial/8250/8250_mxpcie.c
index 0a3fb63991c1..3be75d2da1e0 100644
--- a/drivers/tty/serial/8250/8250_mxpcie.c
+++ b/drivers/tty/serial/8250/8250_mxpcie.c
@@ -48,6 +48,7 @@
 /* UART */
 #define MOXA_PUART_BASE_BAUD		921600
 #define MOXA_PUART_OFFSET		0x200
+#define MOXA_PUART_FIFO_SIZE		128
 #define MOXA_PUART_TX_TRIG_DEFAULT	0
 #define MOXA_PUART_RX_TRIG_DEFAULT	96
 #define MOXA_PUART_RX_FLOW_LOW_DEFAULT	16
@@ -261,7 +262,7 @@ static int mxpcie8250_set_rxtrig(struct uart_port *port, unsigned char bytes)
 {
 	struct mxpcie8250 *priv = dev_get_drvdata(port->dev);
 
-	if (bytes > port->fifosize)
+	if (bytes > MOXA_PUART_FIFO_SIZE || bytes > port->fifosize)
 		return -EINVAL;
 
 	serial_port_out(port, MOXA_PUART_RTL, bytes);

-- 
2.53.0


