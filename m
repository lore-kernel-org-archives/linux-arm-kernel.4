Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A16B606A6AA
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K7372rwR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tuRCjTs7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Yt8Na9+z8jwKaa+A7aNyuD0z/GBSvjQyIs4pNMs8Ug0=; b=K7372rwRTQWhRK
	EJ2lJOtWFJrv/cQrBd/pr1PLQIDHdNnA5G666HVcxVuwMrDJgIs1Nktcyte7FISvDjjTyf1Ff1vSh
	NK9iENfhWS3cTQFVbD4HbG/MV32bUua7G4+BlpFVar4gJzwzvRuSXjcajNWQu9s2JV1H/Uc9VfnpV
	uWHoMfOtIlQiLOHiikaTpX05Po76wnEzsnxupjNuemsjFKWHXKFX1WFGS8Y0bxN3EjfT6gq9jqU/l
	4tJvR1Dmuvi97O+M5h4HKrzfT7xJyBI2EFyN3ESmkIHixrfqhjLhCYfSEt3N27lQsPk592wvQcNcD
	QvIlwJynLI+r6wb6sjkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc58A-00000001auX-1lEo;
	Fri, 11 Dec 2026 18:14:06 +0000
Received: from mail-ot1-x331.google.com ([2607:f8b0:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc587-00000001arY-2ocK
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:14:04 +0000
Received: by mail-ot1-x331.google.com with SMTP id 46e09a7af769-843b6f8e2c7so1333340a34.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:14:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012842; x=1797617642; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yt8Na9+z8jwKaa+A7aNyuD0z/GBSvjQyIs4pNMs8Ug0=;
        b=tuRCjTs7n0zqJraNh9u/UWQzqZCxEnnco+yLnKoV1y4ZJbQ3w+D1fa2wmBkpBT93wz
         eClxVmWxkxiugcDkprulE8l6SDMY6coYESlQVeRmyF1kf/2yiYvcWArlu68kB9SGVtxG
         JeY8BWHTiUEn0ta85ScT/GlkMhQgCzcxXjLmaUiTCErS22a/2UKdOQq7zEA4By6BEvr2
         61ajA5ix1cLRrWrvJY0mbbi4zBPuU7/a9Acel/KDMGtfXIApyNlqWEyrYwOuzbC3C0lv
         WdsqD/KfidmaySk4oVKkVQaKTyttR9Pq45xjZUXyy/O/qKJSU45gQI8xW04PUtiDgsrd
         Ahyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012842; x=1797617642;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yt8Na9+z8jwKaa+A7aNyuD0z/GBSvjQyIs4pNMs8Ug0=;
        b=SU824APQA85Aj7Gz9AX1YNTOE6ltjy8Itb1FmFRq8ZU8dOwHjt5PNgWFduhZfl3wX0
         pthtrapRj0EfR83ZiMF/ARlZb2zZHirN0u4picVuK2IsS6rB/AdBcLIQZ8y+dssDmy/z
         CaFC+lKQQa2B8yOLNlJT4uIRDHrzp5xuqLWSrWqgeXVZ7x9x8Z2H3d85TxTWmehDUzSv
         mjiNpVEt61XlsGGxIyt2m/P7KF22bLOBhW1H+hI5RY0QStr6WSWhZnnAmpskwoV7dEqQ
         TrPtZon0kpK/t+77DCTs1wsWa50CHyjhCcLyRxKVbhXDBe72z6oGTOhc1ruw+KG7fnUm
         9+xQ==
X-Forwarded-Encrypted: i=1; AL+hErGGUX/zY0kHfNZbevCpL/Sf1LTJt7U5opK0Jx5SvWWtrKzxBq5NAZ58sEa031vPD0na/bLTVoZ+62fiI+pAHFcS@lists.infradead.org
X-Gm-Message-State: APuU4Z/6xupzh+UrP7HA0dIel/97BiX/2262+nvX67g98qP5S3DdDiJF
	EN13oBUW5LkqWiYc0C1tANYiSi8wgE6jKVeyFxaaR4hRQRU/EvEj7W5R
X-Gm-Gg: AZFdTZcEzy73Ubherud3ht7nZreGG2hPT7nNxdVCRU6BErYoKUceGxz+zVbOyvRg28I
	L5xd/d1uNHWMwahEVaSirCcIlt9h+ZdOrHa/fTewfci1Y0cJ1tKTxPgBFbnZQxfeIX67CMjESVy
	FOip0HvROX44ZiSVkqTsL8STNYmUD7wSMagAo1IwbpG2CjYpnrMpVzEessWIhZYRez2IqZPv5C/
	pIp8k7t3bRIvwYwwam8z0L4THIXUSKCW2xwYjYuKByP1Y62vTPLoWtGNnHdzD2heiSyuYpTJlrF
	ieLKWslmdkvteRP4CZsSCH3uf6zxFs2SB0ElLu6fU3++7Q1c5cTrFCT5YhcM28BTPgMefsjlcZu
	KjJavy8u+hwHSXDH2DW7Fe0wk3tNqjD1DpXsbz/kGojVMOaPoP6B+DDu2+/MxS/cEx58Nzpz7iq
	4PaFgmq1k2KQAU+giu9W9cl08QUaXL6YIb+Ia+kEcMS/V1/eDY0N2xgsodcJjm5K+IQcyHT9n4l
	J6q4hfh0AxU10xsEr4+gr15AnmLn/laApst3DCSNl/dGd4FyQK7+FIY5k1orGTjGjKGRAXZNVTZ
	ebDkaIdJgz8NNhoA9mNzyw+W3ijof1V7JSrUIHS0ttY8x2o3BBEQ0txr6kIcCNdgeWeY+ET+oRW
	FzsVqoGF3TXXvtWlTFEg8AGNvmZqr2rlRhQaAas6rbBgO4gZI+1jA0sVJmbyhO7C0RM7sqieGxR
	PcIGHVDJCV8OcBVR/uMBf0Z8EHwH+gbj6vvLH4JXP9OuzddymQbdC7WVSWmywx12lHxEm/87Bpp
	fs=
X-Received: by 2002:a05:6830:264b:b0:862:cc8d:abc5 with SMTP id 46e09a7af769-8645bf52c8dmr3866901a34.12.1797012842623;
        Fri, 11 Dec 2026 10:14:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:54 -0700
Subject: [PATCH v12 03/11] serial: 8250: widen RX trigger byte counts to 16
 bits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-3-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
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
X-CRM114-CacheID: sfid-20261211_101403_731556_049D1E98 
X-CRM114-Status: GOOD (  16.92  )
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


