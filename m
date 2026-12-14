Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36270606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bsOK8bus;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxoFxrmR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+0w8CHjt+JEipzgs5QyPS4QthP6PJkW7iWvsi1O7Y70=; b=bsOK8busegtHKa
	ZzO8UQM5Oy0lrG1NzT5PsKZ0UdMAa6GgwdNS1+5iFzl8IsN725YIGiVTMfYSCVrMIgDufw2AQo7Fj
	uYCWpMQvU6jBCC3lwKjQgKQthrPSTM6MNlN1LUsBYS7/PLIqqrNHcEQCx7lIcvGoEpeQRT77+8YuG
	zNS91kfcO8lNxRtu5PAExtiDI/UdMHItjcFIZTBn3ImHxPHaWw5hD0zdfKHKjcYQqYeu1gP6zMIgg
	OeVrlSHMntXetywjRfbPCMVpTzv5I3gIjdc2Q3itNlHKcbjl34DnumV4+NgyFGp3WqS8fGpCg5z6W
	8xkjLOgeVyk4HiBPLozA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1dh-00000006jYw-26tr;
	Mon, 14 Dec 2026 08:42:33 +0000
Received: from mail-oa1-x31.google.com ([2001:4860:4864:20::31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1de-00000006jVK-45fl
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:42:32 +0000
Received: by mail-oa1-x31.google.com with SMTP id 586e51a60fabf-4adae3eb4d3so1036670fac.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 00:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237750; x=1797842550; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+0w8CHjt+JEipzgs5QyPS4QthP6PJkW7iWvsi1O7Y70=;
        b=mxoFxrmRqZgGvPty1AruAS/DP397qKCHwfsHRgcj4hJdo3CJSXwj6Dmara6KzUHsND
         5D/sRS7alU5LJtDu6A1yYXIAVsNRblywfuw702dC0jOPA6qS5CHp4i4uWwuX9KIszEVK
         EcvuGCXHYfZ58zeObGHWfizQ//M7tNAHMJYGvztSF4nP4kkc7ZxCMNcKM7eYN9ysCszJ
         IkpK1PJNbFQcpHxu1KAVepowgmw9zHo86Rf4r5uOrxp1F7/uqJ0IWJ3gsJYISRi+BqfV
         4x98E161MLdD/IpsCFjmNZvqHgGwxH0Z4TSnZn+SLcgvHJ+jZRhO+yWe6Z7vx7M1LgUG
         6/XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237750; x=1797842550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0w8CHjt+JEipzgs5QyPS4QthP6PJkW7iWvsi1O7Y70=;
        b=CVirbRhfCeF7PAOj7GhRYpUKib+W7cjeYA89GSmbnossqAuhoYDNQp+GTYPs4PW+e+
         iHGohrZ0++NK3e3tDO2nA+gjmdy76PYI1EZQskNLEQGKoLHHb5XcfkZpXQFcj3jGQMJ0
         5+IgSvg92Bzn3+k9ThsKWhA+Am+SQsmKMG01oFlGTWpgH29Lk+DEb/iTtmdCKjrVIaXi
         PV3oBn7A+vkmbVmedAHBwVlb3hcUG29Q/M3K3UcbQ2dmjHuSAZE6jkarnjeHkv29EJQd
         3qFncafbpXoNn0rfYdJK9Y6tteSfjmyjmQP90AbMjGmxFadUu61O4Wm/nMttw5hlwYkP
         GhJQ==
X-Forwarded-Encrypted: i=1; AL+hErH73JtTM1Fj5NIzZAVf4A/ni32lAxBj7oDyo2tP4HexWev2kFNnTXn0k81PeJiWYqiBBJ25hidEUC5PuASF43o6@lists.infradead.org
X-Gm-Message-State: APuU4Z/qecfwT1SrL7iXkbVt9peX4F8w4Kl29mSkVAhG8tffcdBOeo4Q
	kLrzO8QBw3+3m6NSj1gjQPnYTdKY9Vkq7/E5t2pJprgbpTpIxG5jXz/0
X-Gm-Gg: AZFdTZd5ChkanSHpBaAF9gTPoYLfNImDtYB4tvajG2U3061UuqdGBoKhgqCu1pbnisH
	aKcl07ajEiABKyX7HaIcRj+RBJFAY7rcILy4c6j4bK6Bhdj7O18tIXa//queEWjboUPAH/Fv46s
	dPO2sS303zH7/1cwzo08pmSHHHoJ0Mu8ppfQuQoixA32rfMGQVRu0IqlRDwlOFrqwVg7fUFjTeP
	zDFSSqr1FDSsfttQheByDXoO8wvXdSv/8EFag5ZgUVpEV0BQxkYXL9KaiYvmU+h7CiSi6j/3JbE
	BZgulgsoU5nqHsz/dgwW84LffQGjf2LDNJGI41g7nue02P79J5+xua1kJlRXwwL6svlxn3ZUJYj
	c84VTiwrQeV4FucmLzhn4xTGmcdkcVXZICYnF3gFL6cXxJFJ7MBEAvyIuB78O59XH4pU+eHTjPe
	X+xYo5fZpMxnJ2BUNbxpSEWhC34ey+g6ukv3rEY/Z3Jxg3swVDKeixqMfU4tsdGpklqKNIwtmbd
	U6Jk4KPobYQAH3G8ZfnMVXcj26imwgZ5k9utzpDTjyRJDKmE/PXNMgOKK8oC1wy2a9TVy06PYTt
	JEOT5xL1rpl9c8XzteGCma4pMySdID/hWoYV6YwRvthUm4kHxBpJf06g1wMQsI21CuihjwJDXRN
	kATyJthk54ImGI17A09BzTXWH5yLe8ZE6GfpVYgrvJEll+iReygBRV852cLZ8DAI2FPkzhLVMJl
	VGvnhBNs35GmtDKbuuRajsppj7SR+mTc4O2Q6iQ8LYty4oHHp/oS06Kia4uSrLvFWcmoLXNTZ7W
	NaP
X-Received: by 2002:a05:6820:290f:b0:71b:817f:63cd with SMTP id 006d021491bc7-71c623f1cd9mr6125976eaf.56.1797237749953;
        Mon, 14 Dec 2026 00:42:29 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:20 -0700
Subject: [PATCH v13 05/12] serial: 8250: share the RX trigger conversion
 helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-5-e5ffcdff34d8@gmail.com>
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
X-CRM114-CacheID: sfid-20261214_004231_032654_DAEEAAAA 
X-CRM114-Status: GOOD (  14.46  )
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


