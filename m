Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8082606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2G8HoqME;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSenTMhv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=; b=2G8HoqMEtWuoov
	ILpENZOmzI3RCWJw7kpIFi8KwKriyZtyRl/KR1x1AEipwfpp+GAsAzOsx9o8O3+D7Ufa3kiKdnOcV
	W79kYtD7lPtDBB0v2rVJXF0bbHlKE8w0vkxNsNUkhLANyc2G1IVTuBRSBC2L1o3/QIl3Po6HRkYGK
	goEepqh4Rtou6pSd/B3p3qzDXVaaMAqVKCMOxuReB+u3l6JJdZOQ1RsDvG8zRydn16dTltlmxFsmX
	rKsRyXvda6UEbCAqEb5bkhXUhyyBoxPu8nU05ZcYYx5RGah1Z3fctp7eq/VT+A4E5R5/zE9DygSeD
	pHXdM6ZBbAzeNoX5mqgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc58R-00000001b9G-3QtU;
	Fri, 11 Dec 2026 18:14:23 +0000
Received: from mail-ot1-x32e.google.com ([2607:f8b0:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc589-00000001arx-0aPc
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:14:06 +0000
Received: by mail-ot1-x32e.google.com with SMTP id 46e09a7af769-8629ef8613aso566106a34.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012844; x=1797617644; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
        b=xSenTMhvporUeBtzLHzqQmXtck/5KIJT36DQX1y/uxQnF7fEi/bd+TJHjDZ0f3aMnX
         LAVYHAArJOxaflG9rcT54cWCuIgjUX2z8TrJvLIyK5aLgCtj7iuONlPjizMSW9cn90Gl
         HhbYjywf4JestTLD/E+QpNspi6WBiOUKRNrRbzopSLAs4I2UGSccQ5wbkRsz4e3TbXLA
         u6MKv0d97lzjSs5+BHN3KwMYxYMFinEukosN0qW9k08p+up8ZBQWGNHnZStyOrmUPYzG
         A/FHCb3HH8fZfWzqPM0VFGEL9O2wEydtXhj9c/U5Oo6s4GY9RiWiOmvC8tySXQloFINp
         prBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012844; x=1797617644;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
        b=mF4VL93sc9McZsLOqR7/iGcRCOKC8w7J0ianGSz1PekDyVC7DCCzRQwRa0IoJEpESq
         UUjWq7L4q7BO+EvRONKGZ+zhkQtItZrQzc86sBl4yoMnHzG02quoT8IekwQxIvK8PufW
         xM29QA8FW5eu1ai8Wh/QPRej9ELaITr7lsyfK2Zv3BR0jKJI9QhqOS5pqiDY21WCAi8u
         tAL3N5YceEoSF+hGFb+fLf0lBTvbtG6Hsb7omhwSWq2u2CL5F3T5IrN9m219fvzAKZ/u
         mcyLUacQea7QEvZd81HtU6TmrNYEA9RQ5JSAc79aoUeDoWX6NfTnxshiwyE2mCdWYD+n
         hGTA==
X-Forwarded-Encrypted: i=1; AL+hErG99Qj9rYFrOjdpu8MXYd2uZ1ll4x4Ps06yvaqK0mtGgWAlukLqu75Tu5QiRXo0N3pjMHIkjn52eUJjMbqGe1GT@lists.infradead.org
X-Gm-Message-State: APuU4Z9zYTYPQP9FSrqLPSWLiyHVt6AmbA7tQykqb/Iu82+HgToO+Gaj
	b5KJT5fbHniZoQwWwlx3OR3Sam5vidyaXpD2ib6maOGyWbNgKjJ1sFFo
X-Gm-Gg: AZFdTZcsVd2gYw+pnj5NPnzjv9NrtBXKCMHZn/cBV3Q6zXVzSwRk1mK406FLedRrC9/
	dBkk+NWX/OjtpXel5/5MAyCvj6dtbIYAqpIuxEDesRHSn36tj9kcuEoqRtVXqWNGY2WsBUzznjZ
	0v46fY4jzz95BFJ5OXIGHtaW1g3wM6/KYTF8RNnI+8vivp0MQuGbq2s+7kTVgBlyVJEUBYoONd2
	EnZupo97g4T1M0x2d3BhcpW+IYNvTioqNQHJ+9P7SfvfFKt1dtJgVLEpz1J8hBnD5pFhh3Mr+PN
	ZJ8OTbr5CVOgcqxm51fDH1j1WH+xkU085zk3aG5qyN+2Rnzfrfi33QBPMxhol2zzSakVDCfuT0N
	bpVdiAkXCj+hcLInnp1+S9mhqciYxdYNhl82MRAAGlyS4NEVhJJT18/ph//RFw4zpbHk2rsH0lW
	AXdig2uxHrmApoS6SMJZ4JFUrqnY0PlIlhUM3c+PEEs7fKFta3u7QQXqD6nTkgcjGgwnl2FsJ1y
	1PU3163jiRVCVtL+9wrO9RIFe2rjOSZdDuzu5V1dJrVTLUhvHgttKglr73PNPBdxx0PLk7C2z3f
	5uzYYQUGgOlj7cJbNxVZ8qCFpnL4LpV18bMamXoXbAXXUk2VXKPDR5LJaIL0IbjnzuWqntTRti1
	NpH9325Y4d3UBWtDEWp9+5kv33bgbDCvEQqDpUYNKyMhGD+B6Ez1k3G2l+GdqNKMHw44wj9uIrg
	9wlzIf+hrTT9h4riUyvkU+H2Ee0x+CyCCeLhDikSX1CO8mkEx2v0sX7WNpDsXJcrylY40KlRF3h
	ZM=
X-Received: by 2002:a05:6830:4421:b0:862:bb95:4137 with SMTP id 46e09a7af769-8645bfb3c20mr3682669a34.12.1797012843720;
        Fri, 11 Dec 2026 10:14:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:55 -0700
Subject: [PATCH v12 04/11] serial: 8250: share the RX trigger conversion
 helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-4-baf5da5c300f@gmail.com>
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
X-CRM114-CacheID: sfid-20261211_101405_193755_EDE21646 
X-CRM114-Status: GOOD (  14.38  )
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
 drivers/tty/serial/8250/8250_port.c | 14 ++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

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
index 31d15e52a7a6..cb882a388e02 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2984,16 +2984,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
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
-		if (bytes < conf_type->rxtrig_bytes[i])
+		if (bytes < rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}
@@ -3001,6 +3000,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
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


