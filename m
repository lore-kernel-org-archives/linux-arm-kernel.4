Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56252606A69A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V7QJi2fX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ln0Y64gZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Yt8Na9+z8jwKaa+A7aNyuD0z/GBSvjQyIs4pNMs8Ug0=; b=V7QJi2fXJUuDr9
	kL6ihRwKOwloSGEMhlcoOh08k8nciwEr9mhy6zmF5nUPuRhvNG4sQDybYuKtSecPsnNwEp8uJNl/t
	l5zMDsJzH+nBswIV6WKrJhClJUCYQcXj/H6Ao9mz/hL4I7+EQdCThU615mEDedkOpoSl3iVufEyKG
	20XClS0zAWYhtzBSppndXGaCwzO8QRe9ywzLnPSwm46wZwyTKZ8eLxqhkOYwy4CbdjbZjVbNFWDhm
	W19+xsUStE3hCQZFMwqmfXebMBtnTE4X81Le4J7nm6lU7gdHwSBA7FvTlro1dgDnDfC8VnxxiatW6
	J9HHCnLa3wcG4RIoWrWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaNY-0000000EJns-2SpE;
	Thu, 10 Dec 2026 09:23:56 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaNV-0000000EJkC-3dk6
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:23:55 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-864199c81d2so953267a34.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 01:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894633; x=1797499433; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yt8Na9+z8jwKaa+A7aNyuD0z/GBSvjQyIs4pNMs8Ug0=;
        b=ln0Y64gZCpownoiyEkRx9dVyU37H/8s622quyNK2DLK4Qpxo6XyeTAHw03nDVU7e45
         dLZYSFHoh+WHMh8OiSOys31gsLRZii/3U9XPH/kRfEGlG/QAJ6jb22gO0w3jz19CxgXy
         jQo1SyrhzpqO6+G8b9wIPuZPw/rlMiO0CP30H5JaBzZ4OB27ipkXg0HO9D7KfLLRmJ5L
         UklpCKDrhLulNOQGvu+vypoU5Bp6pbQcC1RswcNjHXaCdA1DdsT7jOjwmNlIQKjHjpvm
         G4QJ+aG+yUVwzfNqLSftBj47b9s2nQ0ZnMoQZ66GozgJFXF87PTalcvzqxilBcffaRxW
         hMJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894633; x=1797499433;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yt8Na9+z8jwKaa+A7aNyuD0z/GBSvjQyIs4pNMs8Ug0=;
        b=xlnnzKLg7wbGqjJWybGj0yVljEwWrpmdiQHjbUtTFp1QgMOQt1FEkuqqTth2TKQ+40
         QkO6fJAkHZ3MWzXJPX/5FtCa73Mi3Gj3D/msSpA+7aKqJ1a7ZA+xDu0C5s4dSBuN0P8k
         RV/25J7aaVZxlTAsSPuSUB6gGsly3rSFUOQZppuz8iRwFxfug6XqFyJYg7YX+szggzXE
         OEKreZ2EZG4t4fwaEuwbD2OvlOgO7+lDrNKT7qd8+82MyWTRN8n8DBGWCxwjxdqrvD/U
         s1v5wxod6hFpPwqldgDslWoey0WFk8x7Eq9s1WKs88kPdjve37WeHiXo74G10cM12vMG
         6vOQ==
X-Forwarded-Encrypted: i=1; AL+hErHx+rYswj6IOIIXbkOaIFtzUOIQpjH5duQuq4J1Ha5cP4wTs4GkwzMLT8ggnvNkht8ERKFeKTNn3ePXM1eNrAzF@lists.infradead.org
X-Gm-Message-State: APuU4Z8mLMJHbAhcLFC4zljzjAtGW+3RGa19bweVCjrZvv2QFGBeTowB
	ZG9uhT8w+FNb9sRSU05deUqM2d+HEZnir4oAwFAWT4LFGkuG89HJq+TU
X-Gm-Gg: AZFdTZdMRiuT9558M+HXGlMNHmOcCbGdopjj3eeN7AtFSObzrjHF7vCHHxK8+Eli9m/
	0Tn5mH5cMd2PgMnQqIbr9NLZYX/U5/62YjwZCkwrVvNoKuMqejku0gdqZ27Qh8x0LT11Rf3IOkv
	90FS771FIigEJ8K9M6P69EpvnFS0SVuZrUT9LhpzsLYvPjRh9+ZEhfhtspgR5I/BIwYgEZKE1Li
	MBuHiiKlZtggT/1x7HM4YGXLdw5O4le8BYAcZwgKTS3W3HdfSHf/98oVo76/k2dDlSlkJ71eIBl
	eO8CE08+cM4CpOgOCjhRElesjzS/A103d2j3t2U7ZUJjyIhg7X8QaLKzaJZsBk6PKENBehGKfKl
	PVWHD20QoDrI5fUJNev1c1czimkuniYUyinyH54jMJFPzqr3KE/Cmyxy77k535HDW4M3QETwgPb
	h37yXXro07ifkhBWgHvSlBihePbA5aMv5jCF/gzGXrul7QizYECWwGoGVS+5+TUT3uibXnHUxR3
	+hnxLuHI3w9jJJr6S2rw0fyWSXTR/RfsW+ZUZNynL2PGZS2lLtBNXTeJKPT0DpAEc1ErV4RJKiS
	19UmZlxeu1j/uAEHIGOjxHUNgyrQ+kZD7Yfe4Vh391ULyALjc7mJe/Spo4wFn9Dp1d8cOjTFe6a
	9XBOSrkvbVc16MBUnM7xRhfU0rJpHFnFicX+K0TAlxrszAqUL9mRgxGxBOusviW5Oau1W/SPlUe
	HIF45dja5TwzrwIH/1/qbwqfy5JioiN3hT6FZlotBay53H6ca2hnD8NUo6D5nBVxlzxkotas6Gz
	BA=
X-Received: by 2002:a05:6830:34a9:b0:862:cae6:db3d with SMTP id 46e09a7af769-8643c3f137bmr4930431a34.11.1796894633055;
        Thu, 10 Dec 2026 01:23:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:52 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:02 -0700
Subject: [PATCH v11 03/11] serial: 8250: widen RX trigger byte counts to 16
 bits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-3-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_012353_971123_5514C451 
X-CRM114-Status: GOOD (  17.13  )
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
selection. TIOCSSERIAL can change the configured FIFO size, so check
the Moxa trigger against both that size and its physical 128-byte FIFO
before writing the byte-wide register or updating its cached value.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h        |  2 +-
 drivers/tty/serial/8250/8250_mxpcie.c |  5 +++--
 drivers/tty/serial/8250/8250_port.c   | 12 ++++++------
 include/linux/serial_core.h           |  2 +-
 4 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 6225027ed7b4..1f4f66321d41 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -69,7 +69,7 @@ struct serial8250_config {
 	unsigned short	fifo_size;
 	unsigned short	tx_loadsz;
 	unsigned char	fcr;
-	unsigned char	rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
+	u16		rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
 	unsigned int	flags;
 };
 
diff --git a/drivers/tty/serial/8250/8250_mxpcie.c b/drivers/tty/serial/8250/8250_mxpcie.c
index 0a3fb63991c1..3b2c3e7b034e 100644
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
@@ -257,11 +258,11 @@ static int mxpcie8250_get_rxtrig(struct uart_port *port)
 	return serial_port_in(port, MOXA_PUART_RTL);
 }
 
-static int mxpcie8250_set_rxtrig(struct uart_port *port, unsigned char bytes)
+static int mxpcie8250_set_rxtrig(struct uart_port *port, u16 bytes)
 {
 	struct mxpcie8250 *priv = dev_get_drvdata(port->dev);
 
-	if (bytes > port->fifosize)
+	if (bytes > MOXA_PUART_FIFO_SIZE || bytes > port->fifosize)
 		return -EINVAL;
 
 	serial_port_out(port, MOXA_PUART_RTL, bytes);
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..31d15e52a7a6 100644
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
@@ -3042,7 +3042,7 @@ static ssize_t rx_trig_bytes_show(struct device *dev,
 	return sysfs_emit(buf, "%d\n", rxtrig_bytes);
 }
 
-static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
@@ -3063,7 +3063,7 @@ static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
 	return 0;
 }
 
-static int do_serial8250_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_serial8250_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	int ret;
 
@@ -3080,13 +3080,13 @@ static ssize_t rx_trig_bytes_store(struct device *dev,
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
index ca8d009e5c36..e2cebb9e9bfa 100644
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


