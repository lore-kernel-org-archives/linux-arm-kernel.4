Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 149F1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:42:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zwA+aFNO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9AMwdxg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=imDDNXzHm9hAOAdAbxL55w8qwssCeb4aXQz3Mds8Ieg=; b=zwA+aFNOidBCKt
	WMsOzki/gwKzok+TlYhnijAOTBU7KtN4EwFuFWnGCSH3p9vIlI39xXng6v4rSeb+rhI2n/5bsMKO4
	FlWtGtaXsJaceo5u0hdVzt73M8r42vImK2EODf/D/AeE0WC8Nj0U9Uad0hDnLb+jSJa0lWvJmX99p
	taag82u5Bo/XUEBz40zkUDzkugBHyx+3mNZxT5Bn+FLWhpNMxENVsheBc97MJceE7hKkrjM+G4YxE
	It1gFpSdUl8xvPo3Fs9nEpu6UvU2kbxiDzoIVDdq9ywVXJ5C9I1Xw6WblnJu/pXYOksDEfETp2tlH
	1ncTTA7JpQTo0dz8DUPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1dh-00000006jYX-1PrM;
	Mon, 14 Dec 2026 08:42:33 +0000
Received: from mail-oo1-xc2d.google.com ([2607:f8b0:4864:20::c2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1dd-00000006jUB-1cb6
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:42:30 +0000
Received: by mail-oo1-xc2d.google.com with SMTP id 006d021491bc7-71ac798b8bbso1922828eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 00:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237748; x=1797842548; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=imDDNXzHm9hAOAdAbxL55w8qwssCeb4aXQz3Mds8Ieg=;
        b=U9AMwdxg3eogyTE6mx9tMmPesI0putI3t/+377D4XoboNY23MhmkGYgmWFgMcGS1/M
         1FhquI7P26ZRJ68S1ekqbeWOmuKvrY9aE63rQk0QsIeFTeSK+u6AmtiPmaSbNbaMiUQp
         ecbHNp7b76WRTt07l0aZUxHvEdJ7iA4QfvuNFytukH+FQcBNwf3g+fG1a905i0EnghY0
         vpmHQdb+YYp3WOkfAEGOyIiFdrxdo0SS4kNafsck1rfm40+WztRzBtjbzSpoomehgooz
         laOtzF+qB9Rjg6OV/BQSb8qtiVvdRYG+orCoWv1EGctPD4d1KTCoXTGKQWdmunbyeSAP
         Zh9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237748; x=1797842548;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=imDDNXzHm9hAOAdAbxL55w8qwssCeb4aXQz3Mds8Ieg=;
        b=vRBAXU/2wmwKqY3yNUHmQLxODGMj6OlflCfa7HNdMpl+bOYisN6q4eZtyrEA+cCY9l
         2USPogjUnDoIJ0CUsvr2DeGI8f2F+wFOuLyycSWwwmPGmQ7QB5uJ2q+mdlOTG6eU03yD
         2lwl93ll9YDALE0KN/1VAioL3nKi871dnIGFRsfAnD9Iv+lqfY/9kqBYtSpIFrcvqv00
         XGTe14KCCXx/wEaCC5gZt7kOr92C3IEJKujKeFcyM+ZQ2424elIodGsL45tdAXfuiaYS
         h6MMtO/9lyZqduTDP9zirTy0MFACFpT9vR1geLuQ00T1nuMTsCs4gqwM0Bug/VHIZWAc
         SqFQ==
X-Forwarded-Encrypted: i=1; AL+hErFpi2HBq66oz59rv0Ec9NWyCGuAJYtQzMHlO4tzXrsS6P9RAqxdrvaCsx8lZgHi17vc4pnQEPZ8NrOP/e9pOBjw@lists.infradead.org
X-Gm-Message-State: APuU4Z/RkzdxTpLnktcgJe7Fmj0SmOtLRYht/6bOYy1v4W9UTH1SRf4c
	rGaZ54v4SV3qkvzeHCBUeT1eFsxEWDxz+wPzSJDmPn8ZFQGyUIeBVMGw
X-Gm-Gg: AZFdTZcpxXVYqf+WUrqwiHwxcRWfYoQnmp3ZFVQ4KA56gdW7r0sBmrZFCn5D8yADNgX
	iDxIKwDeLxV1/q5Alibnw1YUh4lvt8gwH/Y3RTiMEgFNy+te1YqbAHuCdFP1Lv4go39QywfJSbc
	ZPj20BLaGAOUeKkQUVDpOB84YsrQOfAVK7t5GOvXP4LPvzTgAecVdxLCNaPMdER50eAYUXjEVfg
	RDi0H15TB/rpxc3+lD1OiQtkzJWIrSc3aFTY+Fx4zSgbNc8uZh++Q+T+PBI/Pme6TCRJmwaKDP3
	6TIkhrQa3VdyRiqYZ63MWb8k2o1E2oBQYeOffb0TB8lHbR1iIL+BcQ91zyr+BZYSLhlW8ALJZ8D
	8juzDNLy5IGRE+YA9DrT8B1a/0QiSxezNHXUX5nsnZkYTrDOeWp5Fh0pFuFLLL5GW1D1RENyUiv
	I6R7TSKgW39tQxge7MdqawjnHCXPMViSo9Rhkl4nl+TKgNi3TR4EB7X1kFUp89hdlXqOEiF9fzP
	S0s4FXVwXS6pfIP+U2C8BVwHknXM95uvchqyRdhjz14ij8TFkqR1rJcNqEn4bG/dsmxfWOy4DoO
	I2RXQ/OE26j+5kJ9Kg91lNSNABMohhDUUwYuF/yv/hNHgss3LGQ98Q7z9V9/wQPP9pfH+qDDdC2
	tK4KuF/aHMOjaBrVzj5saEIqPHtWlELFQPCdogThSGne/v45CX3DV3pqucsK0eycQ1LtSGNXWbZ
	Xm2WPXHgbLcf952H25RHeNhCKZ2xC6KNMtw9O4c+6SY3dbwiRfR1tY/NxsJTEQCQVx6I6diEUFm
	vqTsg==
X-Received: by 2002:a05:6820:820:b0:71b:d053:164f with SMTP id 006d021491bc7-71c624fd714mr6155360eaf.64.1797237748405;
        Mon, 14 Dec 2026 00:42:28 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:19 -0700
Subject: [PATCH v13 04/12] serial: 8250: widen RX trigger byte counts to 16
 bits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-4-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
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
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_004229_444333_4FAA21BF 
X-CRM114-Status: GOOD (  17.05  )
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


