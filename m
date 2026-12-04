Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D553C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bKLUQyCX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=pyh3nhVp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Appnyqp8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VgeV+mzKD5tq4uIdS69YHzHL/GzDJl0ly47I/OGq690=; b=bKLUQyCXm3cg64
	aEops85MRISMJ3dbeShUcVN1yq+owH/FcRgerKdfhGJCM+4TjtjjHu7++vl1JLSlAX5CbIJMPd4BG
	Vlw6wxMTe+VSu3Zfk25KujiTSE0qcByM2vYaVQAqqDUDR5V54cG2X7Xw0v89s/ISL3DpTAWXkAY88
	zwzZyUCDrmAj5EXdxWNML3pRdDcYmoT2WoazhmqRo2iNkQmsNnSCqR+Ya64v9SOWziAHLv3eBqBzT
	/Qu13hsiij2ad1rAv5Bfqhxd6LzHBXWxZnUQAnT+zo5QYES+XynjnuL4R1SKUSP5tW5fyXaH/xPAX
	dGcrWT+o/Evp3VVGI+jA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXT-0000000HXmM-2JPL;
	Fri, 04 Dec 2026 10:29:15 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXS-0000000HXjd-1w8A
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 10:29:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=VgeV+mzKD5tq4uIdS69YHzHL/GzDJl0ly47I/OGq690=; b=pyh3nhVppH60IpdFDrxEPxpMsF
	PSYoMa2n8wpCOuxiy4mEg9+dh8AybxPtzhmI1HNVNCVaSSqE90fFFHDsF/QfiF7IS/mjUZUKfoprV
	mwv0MBeryYlSL+t0WVKJHD5GVq4/coy5KWqL31sfPjF4Y9J7MG6iNvcaOSrNa1WVrRpURbFK20s1R
	XoUPl3Vnv8UvT8RVTGAKiK597pFBA9J+N7DNO0yVViSwvFsjFw4fNyxwTgrc9PzsQzEo+b6Hp3XJx
	etbVdaRSlmcYYKCZq+DBHWKYJFb3jrwFAiCaADKWXG6AL3lzheloAXxLUsGqJMrJ3p34GZV1beNcm
	qgg2DlCw==;
Received: from mail-ot1-x32a.google.com ([2607:f8b0:4864:20::32a])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXP-0000000EGDS-417x
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:29:13 +0000
Received: by mail-ot1-x32a.google.com with SMTP id 46e09a7af769-8633b750a12so311969a34.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380150; x=1796984950; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VgeV+mzKD5tq4uIdS69YHzHL/GzDJl0ly47I/OGq690=;
        b=Appnyqp8BWnIgFs335jV/INuUQ5S/Ul3boKMKW9lN7MGmK+IgL0XwJ7Rl2flEivY+N
         up3rRbxuw8dxn8ksK/p77/SibGYl2D5yn03jox8e+5xt7lofXt9setz0xLjC4MOiYGle
         He3vYFQ57xvz3ZNPF0vzqg4u2CteK0CMIm5+MGuyLgIZ9m6GIMfpkRQ0J3hBhogU++lY
         FtdQScSXhWcp4HMD6Wsxf+5dOGw/qAw8lo82L3Pta4gwnEBrle9MpFPFen+XK8zzlD5e
         pj2wutS2wNFkC/ZE330VE6n8xjbWHT7rn3NJnbeRdFgb4GQdD09YByLViOaH0rgIpCq8
         /fUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380150; x=1796984950;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VgeV+mzKD5tq4uIdS69YHzHL/GzDJl0ly47I/OGq690=;
        b=pO5rwS+OSZgJirKlpIXZnjNpXX0vXUZROlREb6wfwRp0XfWSo+SJUHrLoyVX4Ivjf6
         0TgHbp2PeRZQe3DwiIPwkUKfHMZFSnv6U8lZaa4tfR7nRD72/qzJW/pJ/gkUDj9e5CfY
         IPVMxKgM/7Dpum1avhA4NixMkwZQ7Y8gY+hBzGD3T++cvnp9ICCZTejtozInxw9xSrsp
         uaOIiaSsJq31UWmCjM5JUgrwpSoyl50X9cRe8Sfvb8C/nghF2SJii+qfCayMABn+mmV7
         81S0G2gbtTE7jhSa4t6q0fEcQE3xNsV+upTruFhZ6PXPyDQQ1VbLYjIoEV+J4VMvAEQx
         x+Tw==
X-Forwarded-Encrypted: i=1; AL+hErHRdP5wmzfCzCWBvQEsq93kEJ693dyungC87NxFnM7jzpnb5dLrVv5AX/YJOG4nGg5tQnJJ/PtWNyVEhftjpNjn@lists.infradead.org
X-Gm-Message-State: APuU4Z/49nbNJ3uPlnBfXa4Uy7sLusFxJKrVNmExPvsHQ3sDBZUfZ5N9
	bq7BaXw/4tqiX9ilIKKK86VBQ1Vu+fR8hfLliv2zwhtIEg3pTCutkprqeiWJfYV/hAw=
X-Gm-Gg: AZFdTZddey2jBMvmqSs9oHRjBh+E98Zgvv6tepZLZUyOwlfvrrETggPOcWhbpHAFZyR
	ES/+FqSjt/qje5FOyL4lwtTGEJ7ZJLz3ZKrABFdC0gxQar4jVCiIm71uK/jXOynAIN5Qy5MpHwB
	NG0qRZpvHhxktb4Y7Rg2mf6C1sT+J4D8BhJZ0z3zUp426N2vVFG6lIF8+uIS75NM9zQ4WIK3q6K
	AYSZu29JGpTt88fYkTEkJVZY7ko1arH2ZDAONkPq0sX8pIO8EtIJ06efoSH9+J47coQNP4pPcLr
	MxSg11IPXIi0HDV1ZxQK1ghzdsITksv7lgYPXZOhWqVNSAVKyeg+tIW5GPYHeJCoNx2SE9GWAUb
	jBpSNiMpn0sm9oxAQ7Mi5XEpZISCMlMQKN5j9iQ+BdrD+C/Mvtge8DgRfFwegZTTcDWcAcPkE4R
	XMbmLXf95DJolmAv6vPMhixrdM71TbVyzVnLYVzNe7ciCPqd5VRg/WApnqMUNIH93QLr4ufx8mA
	kxGaK2JZzv001bm5aTmkmrtXwXLHuIjyG0WS3gx7v+mXfgtpXOC3GBBW3Ztx1Lysjd09RhbnrDH
	mTI0KISRvNnE+P5mdaCrFN/UYCYdGkcmaF4X3QusRQeVR9/+cSkaQh0hl4TLmKcCfC2dRAH6vqK
	W9STQ3A2M8a1Z/OKk2e9xkjoRQwPKNWJno0DTPbEvsSLHaGcPL4rpFhk3ZIO52DNK/KJVIToe0r
	91Yn4yzAwNDcPmoF9t9bBONzrG9yRG7mRE7+wZOR9ozp2t0CgbCklLuA==
X-Received: by 2002:a05:6830:4407:b0:862:a0ce:f558 with SMTP id 46e09a7af769-863f89ca776mr1436879a34.22.1796380149671;
        Fri, 04 Dec 2026 02:29:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:48 -0700
Subject: [PATCH v10 03/11] serial: 8250: widen RX trigger byte counts to 16
 bits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-3-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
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
X-CRM114-CacheID: sfid-20261204_102911_890843_2015F1DB 
X-CRM114-Status: GOOD (  15.98  )
X-Spam-Score: 0.1 (/)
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
selection. The Moxa setter continues to validate against its 128-byte
FIFO before writing the byte-sized trigger register.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h        |  2 +-
 drivers/tty/serial/8250/8250_mxpcie.c |  2 +-
 drivers/tty/serial/8250/8250_port.c   | 12 ++++++------
 include/linux/serial_core.h           |  2 +-
 4 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 21ed9c41b751..939b7d4209f1 100644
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
index 0a3fb63991c1..eff164339611 100644
--- a/drivers/tty/serial/8250/8250_mxpcie.c
+++ b/drivers/tty/serial/8250/8250_mxpcie.c
@@ -257,7 +257,7 @@ static int mxpcie8250_get_rxtrig(struct uart_port *port)
 	return serial_port_in(port, MOXA_PUART_RTL);
 }
 
-static int mxpcie8250_set_rxtrig(struct uart_port *port, unsigned char bytes)
+static int mxpcie8250_set_rxtrig(struct uart_port *port, u16 bytes)
 {
 	struct mxpcie8250 *priv = dev_get_drvdata(port->dev);
 
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 36b2b0a2c05c..452851815ffc 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3008,14 +3008,14 @@ static int serial8250_request_port(struct uart_port *port)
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
@@ -3073,7 +3073,7 @@ static ssize_t rx_trig_bytes_show(struct device *dev,
 	return sysfs_emit(buf, "%d\n", rxtrig_bytes);
 }
 
-static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
@@ -3094,7 +3094,7 @@ static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
 	return 0;
 }
 
-static int do_serial8250_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_serial8250_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	int ret;
 
@@ -3111,13 +3111,13 @@ static ssize_t rx_trig_bytes_store(struct device *dev,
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
index 4eeb8253752a..97301ef66af0 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -461,7 +461,7 @@ struct uart_port {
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


