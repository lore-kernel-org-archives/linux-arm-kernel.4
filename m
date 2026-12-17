Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F719606A6AB
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hIwSgpg9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1CE/99S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=i6K3aSxkXy7SgKGN+2lKz5LJgHKmIrqHicw3Nm4krWo=; b=hIwSgpg9TO+Idb
	/T1Bi4bFfZmdCI4ySnA4ITI85tJthWQ79nY8iuoti4/D4X+hhnv75nhzcQ/RTe0eNDVhcROcJvYDI
	SzsCP/HDrf4dh7d0ah/Vng++DHTwX9mRzkg1DJCmY8AFV668/dHkq1RiEUJ2QtHN//2c3963I6AC5
	XJj7EtjMHKRt/jFDa9X0coth2sqZ4TJDuiKVaUrdnQt+TDt6eF6+xryhlDL3wjTGA0bDGstoWuQwx
	b/s/CvATxblSrhgvj+2VyVdX9dboRsL56BQ4BGYB/y/0sSNGsNkJ3tMaRzZfbxXX1UIVem1fy2Zwp
	qf4ts9mSThdyNnzYOitg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGgw-00000000Btx-03NO;
	Thu, 17 Dec 2026 18:59:02 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGge-00000000BmY-2zPG
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:58:46 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-86621a2b50bso661634a34.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:58:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533923; x=1798138723; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i6K3aSxkXy7SgKGN+2lKz5LJgHKmIrqHicw3Nm4krWo=;
        b=j1CE/99SF3IaqNOXtfq1Dc7MsEGJHzQ1huHm24WyfnGsVhzHyr60Ex3YndKFqaOJlR
         Wbv2Er85YCaOUj8hq7QnmWJ/QhBzUJRUv+BlH0bLvGwIZO9oxmhtX9du+rdg4rlw8xlV
         VCId1af09gIWd7nTtTA76bppZNpgZycyMmuwtJYUREAL6ZXvv9hKNI6abr0m6XLvxZIH
         5OBZe2uEbNRurn8ThLtlbZ/w0zDm00hg8HbydC+xKEjSRrodhpBKJw7X9WNLlSJTbcEy
         3sM8R65mbN6+KZmO80TXIog44N15z3S131+GzQpvYjI4Q9jbsfi9xq9jWo29DeveoH6w
         E/iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533923; x=1798138723;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i6K3aSxkXy7SgKGN+2lKz5LJgHKmIrqHicw3Nm4krWo=;
        b=gIZBpnmnzeyGLlkiAJAkmSIr+AF28CED2dLCiOqF0Q/KvFSKqdALw1JVYEXEUNhEpS
         SYermk84NKmHU51IfNn4sb4QOeU5IepWqQKuuInXeCqBbGgRZsrWP7Jwsq2Wqb0bnElM
         nx0KW3YcejQxTihK2VenJvZMPu3GEIKo66BgeMnHbdEoCLpS0H98uPWP/d6qR6bwkOyZ
         PmoVrU6FaW1sTlHmudaESqxWlk+fPbOOyvTd7AIGnJch6D1y4g/+T2PGQTdbzfTyavX1
         6JPhuE5mP6/WpMiKt5g4Vhmax7x/h0ecPENbB3c19MsL6rDnwLB2v6mUG90O3ecEUKU4
         rwzQ==
X-Forwarded-Encrypted: i=1; AL+hErF8DqktRkfEP4urlGhy2wz9gRHUrdpLkj3wpdsLoh8WAMCD2p7izRvUmW2cFYqN3OPDL0rd/s3KuHGSFrJhG7c5@lists.infradead.org
X-Gm-Message-State: AB4q+uFf0isqveNEuqaVdBqdRX0D5mn/JulLsAwDzHtzzX06hnGiy0wE
	tVoh8vbSeSNID85FOXwJyzREbTXv6GMTSFp1QqsHOX8wSe4TEYv1Nt0s
X-Gm-Gg: AZFdTZfpIA5svdckhgjBrZUynJngfSde8FyUL4wYsI0QuoOMAmz2Xa+SdUg7q25PfHl
	a/GgHQkqvgClXY/D0Am7evOb+gnukqNzAumj8nh0CaYhF8l+ir0C7hAaESdnRkAZvzepadlT3Gs
	TcScdE3pZD3AyOfzj1aSTKtJ742on2Wgkd7yeC8+79t3bA2zdbnyw9ApPgEkGfe3fvXPIQtpP2c
	zTPctDg2ZQTRA+uD4ciHdo34HDorh3vdzg4UJKWBozb6bCVNCiXXDTK59SyCImwmPOnofE5zP+8
	uVhln2QkWoDR1jADiIuAvUBh4E+b8+aRZhooC0qDh5WT24+wp/JMZM3XrUTxrLbnYNcVKcL2rpl
	yXgm8P38iyvNqc/0qQ9/TUGoIlXxHae2R0D6aZYAJRxqLogclUSIGASdLrEXWmij5/Q9D6f3S03
	UsneJuIx3mEK6UonRd+AyPo4MP9NmbeNjyaEFU4ECzst9un3+BML8PdhgxhkPOcY5TNtXlQCgoM
	GqTbBnxdB5fG6eGfNR8PRun27fheADKjYyS9CJ/vuBUciz63OcjcDl7+SPUT0qwL7I0S3XLK3z5
	9F28apll0RRxB/cyiPe23xBYY7cdOYu3RXqg1LiRgsaP/hbhub+yaW9H3mkAsev45q7XrP8r2jj
	JwyVwHAL9uUt7ij/o+PdOe+jElWD1Ro4xvLV13LHiNEnmuat7Z8r8C+dsE2Sm+hSrDtz2VzLeDm
	e+9HnsDjqiRTXZER7cI5/LZAL2hm9K7Uf8H/EyCpfkcmNf/EwEoBYUd2YezEs9WWF4yxsm+BudN
	FM=
X-Received: by 2002:a05:6830:4408:b0:866:14ff:2603 with SMTP id 46e09a7af769-866304b6025mr2420982a34.22.1797533923629;
        Thu, 17 Dec 2026 10:58:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:34 -0700
Subject: [PATCH v15 03/12] serial: 8250: share the RX trigger conversion
 helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-3-61903c94db4a@gmail.com>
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
X-CRM114-CacheID: sfid-20261217_105844_777519_5715E1A3 
X-CRM114-Status: GOOD (  13.92  )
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
index 1f4f66321d41..c3fef712d42a 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -73,6 +73,8 @@ struct serial8250_config {
 	unsigned int	flags;
 };
 
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes);
+
 enum uart_port_type {
 	/* Internal 8250 only */
 	UART_PORT_AIROHA		= 124,
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 92710e1ae7b2..791100b3001c 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3000,17 +3000,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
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
@@ -3018,6 +3016,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 	return UART_FCR_R_TRIG_11;
 }
 
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+{
+	const struct serial8250_config *conf_type = &uart_config[up->port.type];
+
+	return serial8250_bytes_to_fcr(conf_type->rxtrig_bytes, bytes);
+}
+
 static int do_serial8250_get_rxtrig(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);

-- 
2.53.0


