Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C88606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G47Cu880;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOHKw5Nc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=N+kL1vWd/p86Ad5UbTl6R2Bd8s574ydwH5vNPNkTPIA=; b=G47Cu8801zSZ9M
	ygYE7xdCxExuOP1r5hYtBkgNT7bewQYsUxMPVtvZf7jZOjUihf767vE3TwSTHQdtTlqtMgRkJaWCW
	UidZPeCS3/KRJj0KJTpc2K3Ev6TEEsf6K1vjU8O6hYo6eA4ssRQuXqcusIVg9boHI7EnnHejj9eSk
	XHD0h+Z6jVv7ACb1cHRcLzcY+lipWY2/BgQQlGRag0TFwv4HO/hytWXebq7+weJ+kfRmezenP4LzX
	O1dAF2H5pJ/LvMO7Sse1KP6GVLkSACJ4Zlhho7w5DOFq4GajKSACVd7j0JqoYqCC8eewOez8pccom
	BgojoZXuDdcVM3yygXGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhl-0000000CGEd-1bgm;
	Wed, 16 Dec 2026 03:29:25 +0000
Received: from mail-ot1-x331.google.com ([2607:f8b0:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfha-0000000CG44-091M
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 03:29:15 +0000
Received: by mail-ot1-x331.google.com with SMTP id 46e09a7af769-86621a2b50bso17055a34.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 19:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391753; x=1797996553; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N+kL1vWd/p86Ad5UbTl6R2Bd8s574ydwH5vNPNkTPIA=;
        b=zOHKw5NceQcALN2KvexLe1ODzgyts2WxK7IbEvIWcu0IknluREhM2CsLpfIdaKAxo0
         N0AImpp/8iOBl8RvM+SNnue/M0TSc8zAdSlFQCVKOqpCWriWr5ucrNEXKDrJmssY4IJ2
         /rA1pweZDLjpKf+AgQ0ko5YQ/yp1HiRkM5yLF/ZMWlNtdga+FwLeKZc6OBgToPA0XObc
         GN8eJ8D65e5RTo0IcnNSD/WKP8e3RpQIIRH8wTi9tGgrqwAf5KCj3odEGUFYVZ4ZB7c/
         nEGBIPXM0/MvCm4LXXV+F1jShTvnXQ8buaGHM43uFKkO/Pm/uaCCBpJ88aknl4eg5V8v
         iFtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391753; x=1797996553;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N+kL1vWd/p86Ad5UbTl6R2Bd8s574ydwH5vNPNkTPIA=;
        b=fIAAHh9c8fiTmK1JCGjbAS3oGDLke+dmqCY78pp3dq33NYA6NkvbBfuAXMUibn+1IX
         kqIUiS6KcnbXN7L9zzGmter7iABTUf4neZE9FGNNmIgvJqAHtdRZT++lPX1sDOLCmLY3
         X+aCdjlrfBiBLJv70gy9p+INEmFBVmn2s78naSiare0BXKjD63hvkbL6o78bePYDTb3U
         U11s8MNcIQj+TpIpd4tE2UUJcZB5x/XGhMIapNtuaBmfFLbleST4L82YRPHh/mg9EA/0
         e05DvymeC7yYp/79KDcK7xH5CcpF4GqSq9MDdqioLr91pkbEnGuC2pcwBz3j/NJ8j9op
         pTUA==
X-Forwarded-Encrypted: i=1; AL+hErHfcADMpuSi03pbogxR9MOl/6mbQj7u3zfX5vJU/FqxJNLzdf+udfh6TwxR/JPkZdlDVE7MuSSYO+BlDHKG5l7b@lists.infradead.org
X-Gm-Message-State: AB4q+uE5V9l8X91vh0DiSer/sqd12vc0FmJX2f43vmD0tOmZOwVOuGcn
	4Lvuv1xoQnJwtZwS0gIygaWTPlkzVXb30PD9CVAzdM6kH5UxrFJSLqWz
X-Gm-Gg: AZFdTZffmzigjfTB5l5iVjQqQAeRd7UV4+P3ml07/EmTGYfQcYfQUAE1Zz8USWY1pv8
	vwq3dYSTQy5Gttx9MoIpJuveSRjneenT+tOVnaJTd+c3hfp3pN41MbQlsjemBX4AP8eQTq2P73h
	FvSq87zvdMGmLyNkC5rZWtfMAv/7XGTWhjqmNBmQkpm/u3+ZyyJdr1u6FkV8gS5e2md+QNCY8OA
	1SDuUa5iGk8gNIoY+dI0WvPkcZV7XskIrpK76X82wqJhDJiElpXNn6BRiCjNAhuSJjAe46jgtrB
	Dz0ix3NWthkHt2RIsWG94ftje3qXZ10OGh9jCwkzSgwucIeUyU3R+TNrcuTF53hNH1EoVbQz81Q
	AY92znv0XkwcoDPFf7Ix8uo7Irt9cxxDghUTrWAeotjQe/2PqHheXb6xk+Ddr3eh1K8Jk+z3siO
	n4GO9WG+ZQ0N25ZdQYgDW4KBiaDGc3NC2eSkwj1eaqECc4kgRVD/TVJuPNYemkeNrAbbO6mwyBe
	5NhlhaR5mVuzOqVhnJULDRKcGZGdxZnidrRsT9RwwSgIaML+ngCBSmdMXrsUMxCqqTfqtBb1g2h
	+CvrCu2cr5kBDg+7IfHtvDjAEThAZ089wDn1Dx/CTUa5k5iz3nJB5XArtBdKx2IypZyB/XfWjF1
	Gr5Hqal14xNzK/tAqM9QdSPr8TBQJiOakdW+jTf3c97GCL1fVETaTj3B3FcQFp6CZ2m0l1DbPNZ
	ZdmLZ0O0bNbB6qyxsjZhwImkcLaTqC9dsTHyEPf5j2XxW0DVHlTto9w5DE1sX7anAP55aOZkC2C
	oQ=
X-Received: by 2002:a05:6830:438c:b0:862:c6cb:2e1d with SMTP id 46e09a7af769-8661cf25445mr701455a34.18.1797391752921;
        Tue, 15 Dec 2026 19:29:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:02 -0700
Subject: [PATCH v14 05/13] serial: 8250: widen RX trigger byte counts to 16
 bits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-5-5236b215cfdb@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_192914_093321_AD913D0D 
X-CRM114-Status: GOOD (  15.85  )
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

DesignWare UARTs can have 2048-byte FIFOs, with receive thresholds as
large as 2046 bytes. The byte-sized threshold tables, setter argument and
sysfs parser cannot represent these values.

Use u16 for the threshold tables and byte counts throughout the 8250
conversion and sysfs paths, including the uart_port callback interface.
Keep the FCR encoding byte-sized and preserve the existing threshold
selection.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h        |  2 +-
 drivers/tty/serial/8250/8250_mxpcie.c |  2 +-
 drivers/tty/serial/8250/8250_port.c   | 12 ++++++------
 include/linux/serial_core.h           |  2 +-
 4 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 7c337a03ef4b..1da89dece800 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -70,7 +70,7 @@ struct serial8250_config {
 	unsigned short	fifo_size;
 	unsigned short	tx_loadsz;
 	unsigned char	fcr;
-	unsigned char	rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
+	u16		rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
 	unsigned int	flags;
 };
 
diff --git a/drivers/tty/serial/8250/8250_mxpcie.c b/drivers/tty/serial/8250/8250_mxpcie.c
index 3be75d2da1e0..3b2c3e7b034e 100644
--- a/drivers/tty/serial/8250/8250_mxpcie.c
+++ b/drivers/tty/serial/8250/8250_mxpcie.c
@@ -258,7 +258,7 @@ static int mxpcie8250_get_rxtrig(struct uart_port *port)
 	return serial_port_in(port, MOXA_PUART_RTL);
 }
 
-static int mxpcie8250_set_rxtrig(struct uart_port *port, unsigned char bytes)
+static int mxpcie8250_set_rxtrig(struct uart_port *port, u16 bytes)
 {
 	struct mxpcie8250 *priv = dev_get_drvdata(port->dev);
 
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 0d7ffdedf339..39e86b3d6eb2 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2977,14 +2977,14 @@ static int serial8250_request_port(struct uart_port *port)
 static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
-	unsigned char bytes;
+	u16 bytes;
 
 	bytes = conf_type->rxtrig_bytes[UART_FCR_R_TRIG_BITS(up->fcr)];
 
 	return bytes ? bytes : -EOPNOTSUPP;
 }
 
-static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, unsigned char bytes)
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 	int i;
@@ -3043,7 +3043,7 @@ static ssize_t rx_trig_bytes_show(struct device *dev,
 	return sysfs_emit(buf, "%d\n", rxtrig_bytes);
 }
 
-static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
@@ -3064,7 +3064,7 @@ static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
 	return 0;
 }
 
-static int do_serial8250_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_serial8250_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	int ret;
 
@@ -3081,13 +3081,13 @@ static ssize_t rx_trig_bytes_store(struct device *dev,
 	struct tty_port *port = dev_get_drvdata(dev);
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
-	unsigned char bytes;
+	u16 bytes;
 	int ret;
 
 	if (!count)
 		return -EINVAL;
 
-	ret = kstrtou8(buf, 10, &bytes);
+	ret = kstrtou16(buf, 10, &bytes);
 	if (ret < 0)
 		return ret;
 
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index 59e008a4406b..f2bce9591125 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -460,7 +460,7 @@ struct uart_port {
 					       unsigned int quot,
 					       unsigned int quot_frac);
 	int			(*get_rxtrig)(struct uart_port *port);
-	int			(*set_rxtrig)(struct uart_port *port, unsigned char bytes);
+	int			(*set_rxtrig)(struct uart_port *port, u16 bytes);
 	int			(*startup)(struct uart_port *port);
 	void			(*shutdown)(struct uart_port *port);
 	void			(*throttle)(struct uart_port *port);

-- 
2.53.0


