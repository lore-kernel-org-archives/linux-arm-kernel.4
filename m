Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5727460A2608
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=odKBw4UM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CXos0hjB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2oyXcbCkzNXY05IVOfvsHhF9kXKDc2Hx3JTUGS+NTNc=; b=odKBw4UMJ9uKNr
	4APg0oLzXRE/XKbVqlzmyvw2fGsE5G3LFh9Ofy8WFhaIdndd5tCS56v84eTqyGvVqerKO/ZFnb16D
	v40gRFNkVKnEatxt/1BW5/Af12739eu9D9Eg3cWW/PqXwbi6pQCD0L1GAsXisnzZWdH7A+ZTiK4F8
	TfVnjdIc1xCp6XUVt2qpocvxibVSa31KvBvgXgRUsWhR4KSBPHkmSEU3AJCzabA0R0R5FyI69pIck
	I5UjL3zhAddPSxyn5NmXVe2kzHo6StNdMijfDLJ12Vs5tr8/vqhz7YdjnYCwkwkpfz15ynXnw6VLr
	ouMTGcBPgg2ZMxrlJ7Mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGgv-00000000BtR-3Ctb;
	Thu, 17 Dec 2026 18:59:01 +0000
Received: from mail-ot1-x329.google.com ([2607:f8b0:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGgd-00000000BmD-321l
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:58:44 +0000
Received: by mail-ot1-x329.google.com with SMTP id 46e09a7af769-86473d9d91eso510218a34.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:58:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533922; x=1798138722; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2oyXcbCkzNXY05IVOfvsHhF9kXKDc2Hx3JTUGS+NTNc=;
        b=CXos0hjB4huMwroNCOfdWBto9SxXQiCuuhSspVxbIl+/Z8wY23cgjtUhuKz483iOqh
         mmMaA5jBEDAxw6fv6GqUuK2FriClIzgdCXHtYl0qGdsgprE9+nRdsCDHwjXoFKs+jyj7
         HdNQp5xnB6j68lqUXqaUGsTK5UVL+sXqAOvO92thHuyW3+9OefsitKaakWsi+9ppBx0f
         YcWtUa8apSrGpGMMnC8w5zT9tOHhi+DeEFz3LQtIh3JFJrwwg1i0cuSA+quiokxx3Pgg
         f/fIsQQOdQsAvNovbruKwirPB1kGHyNb2o+MXDZLU2O7gIQNELsmFAyg9EWvlVz1242z
         5Yqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533922; x=1798138722;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2oyXcbCkzNXY05IVOfvsHhF9kXKDc2Hx3JTUGS+NTNc=;
        b=CAdumq1EtM5KOwrCnBPZ6MiOEsCP2rCey7bqK8PuPExlFKuC8mUROlgEsd5KYP3nR+
         toPRDA3oqJJFrsr31/MsPKuNIp0k02s/JkqLMNWOVj7f1uJkENvmZ6/Okkay4rDwTIUe
         xue/L9v8sGYsCxID5iHnn7Dmt9idbLUT6SkYHPs9+OQu+S5AP0n/LGNt6gAQNLbrLb9S
         0cN9Ncg0in6SMWX8aDmiYE24JCNvPlaq2bJoOLGWcLV/agm01JsUcdw1nS5I91E7KiKP
         wdakq6b12IG5ZzPO1VHfz5QGyKUo0kYNBi+Cw4XyhIXgRWsyqrtWRCNgmrjQcnpNzdjO
         1NnA==
X-Forwarded-Encrypted: i=1; AL+hErEBDjB3+B9stmHCp1Vq/WC0uN+JZfVMrtkFY1W5o7yCuGPFi8y4QCSYoMZ20jgF/GaBhIhjgao7/5JSndZhyH9l@lists.infradead.org
X-Gm-Message-State: AB4q+uFFMV6C5tvQSMQNhkA4zNu8kXRYTrychm5P1dWs9QIGoldznDUl
	ao2SMFaJdNJ4qKoEyYAh+8Mp8589oJUPtcZv2ew7QKXI4hOhrCvDhX8+P0AMjUrtlx4=
X-Gm-Gg: AZFdTZcnReaiIUGdooCkQrL6A86eEe9kGkgwQKCF9FvYlZRS6nqYydbdBOs3ViKWGWN
	Leagi4i2d2s9xdkJ9lwRq6EOY+UzwopaXXXHLF8K2PXV4m5EKW8Bs3ITPe0bo2SPTo5QpmoWE3n
	jrzOfr50pv1jRwnfERzqsxl6I0Ibm68z/h5YbTCOzANoPobvtdxWuAQ1ZKhGfO0izKt9ePCATPf
	5wGRfsQpKQv39R39yeOn2S+a6LepyLg2XoGBRCfJ27vFWujvnBtEuBpyAamjgjJFFlyP2dLCHs9
	CxbzJ8dVjhHrC3xxd9ktkJQvdW/MJSuaV+an0N1j/gRhB8O0/0kpUJp4mCuzFLSzl6FLIVFg7Mx
	1mLE4SrpnyG84y8EK1WlaO8Ore0AXAvGIgRmxJo98r+B5pU+CSIl9AWZn3baAPNChE3Cd0S8yRI
	Q7jQg/NQp5QdNGeXpisf6gOWdReOksz6dq5JOKne0O0h2hC4faoj/bPz61yCgGlG+wGIX/YcoI2
	tdL4vPBajP/qRMF3SK+lqpubfKO9S51VK2pWXgu1qMWEWMVvDFuKP0LtQCEh8Yj1rgsI+THZetj
	p7h9mQBX/0AQXdkEHfaZUi9EStNO28ikJotICALH/1XpHklvMgep+gKmIPpqeaEheMhjqh73RKY
	VPUkUlCSm0EZ+kHthzbMwClm04n4sRSS9XcmS2F1w6Y2ofvhn7arN8+oLplmiW/6KXuitfvs3tV
	m2w24KYDHBqKb6rGWXke95U3RjiqdU2w9zHyMQG/H78efwn5MzjP7ZSB9bdPqLfmZIHKCevazrE
	Fw=
X-Received: by 2002:a05:6830:681c:b0:861:5b84:4fab with SMTP id 46e09a7af769-866304ac26fmr2046813a34.27.1797533922521;
        Thu, 17 Dec 2026 10:58:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:33 -0700
Subject: [PATCH v15 02/12] serial: 8250: widen RX trigger byte counts to 16
 bits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-2-61903c94db4a@gmail.com>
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
X-CRM114-CacheID: sfid-20261217_105843_776802_71895904 
X-CRM114-Status: GOOD (  14.50  )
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
 drivers/tty/serial/8250/8250_port.c   | 10 +++++-----
 include/linux/serial_core.h           |  2 +-
 4 files changed, 8 insertions(+), 8 deletions(-)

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
index 3bb4cbfef3f9..92710e1ae7b2 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2993,14 +2993,14 @@ static int serial8250_request_port(struct uart_port *port)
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
@@ -3050,7 +3050,7 @@ static ssize_t rx_trig_bytes_show(struct device *dev,
 	return sysfs_emit(buf, "%d\n", rxtrig_bytes);
 }
 
-static int do_serial8250_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_serial8250_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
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


