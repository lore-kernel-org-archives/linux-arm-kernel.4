Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A94CE606A331
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vkiojs05;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLjk8h63
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pBgiRByqTwpNhrMIlMsvasf6ZzlnJhO5uL8Xb4PQ+/4=; b=Vkiojs05f5DmUm
	Wj8FxOV1f0SuvVGMktch9L3TnnovnK+H3L5xQd49BmpcZS5mFW5ksVWYZTea6QzW0BcK9+WYRadfM
	eltjwWhH6iC5wkLuCps23U1Ky81TmPj5LNHG+sRoxPqck8li85Le3YNMXO3kvhMFWRL+tHtzU0wHx
	iA07skmBGK8qQBxi+q6sxqTcGcN6hzBo6BqtMicPW9/78jf3Qi7fdf+rf2VAHuIf5OEQ+UL1GEpCs
	vcxfdvlgff5QfvhNp9GFyhDFvJRt2TLTCMGpm3JYxNzjwYB/BcA6Bwdnar4hS79tvBUQ0SlcQegN8
	oId8VQLbXzAikuS5J1aQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGgv-00000000Bth-3iR5;
	Thu, 17 Dec 2026 18:59:01 +0000
Received: from mail-ot1-x329.google.com ([2607:f8b0:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGgf-00000000Bmy-2K1k
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:58:48 +0000
Received: by mail-ot1-x329.google.com with SMTP id 46e09a7af769-8479f46ecd8so431279a34.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533925; x=1798138725; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pBgiRByqTwpNhrMIlMsvasf6ZzlnJhO5uL8Xb4PQ+/4=;
        b=RLjk8h631+MHyFFoheCf8oO4oUKJLck33Iy3WmjGDHsMj/oHmShioTzWwY2et4ESCb
         Vfe4OkttlUdvpA/oUB+2cbyxJJRhjLX8rlER9+qWS8Ak9iRsFKAnYF0IPC4UpFPm2LDm
         Kq3H87OBEcOcmrtxTtIRiT6e3t+SDilowY5qichssI2Fis3fslQSeQPSrSi7ypgp5D3c
         tTB2zX5uRs/9HWNZcWG58fghRArM2t8T7FtkfW+cml0Wkv/h7lh8G3paxTqPn2fGg2Iz
         uEyehy4a1pBdMpiy0ws0PVHmEf+LjgZlDbXiZYzAWKXpT0fehPg5ukfHzfMduP66KMBT
         ZeDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533925; x=1798138725;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pBgiRByqTwpNhrMIlMsvasf6ZzlnJhO5uL8Xb4PQ+/4=;
        b=evZE0o3Cn/Nr8KhR0lo/6UrS4ALXsPyGrs00ME9j0G3dmuEQznzYHKS+0gjphmufJu
         4Ab4JXAmw/177wbvAve6cXdIJAaGSfB/j5rTGfHbf5t9e8gHq9OWjf8LZ+WFTnDxQAiy
         gcS3EA2nVkTfKFDbITmc1LEHOKqJFB3Vqs5S18Yv9YQB4GQFgga8tmm1ApnwFotAxQGk
         iHmodjVywLwJjA1IxCI3rGRTC8VAqC8RnVjbYK2nwWqoXFJhHSgjvOWybS5B+v3NRPG7
         jPvb0hQ5QmbhDp+j3ssjfrQPb+CkxUg/va7tzn1neySwMi9tTqkGO1hay7R7wGylpJP/
         H7oQ==
X-Forwarded-Encrypted: i=1; AL+hErFjyyAanxPXSN8AW9kc806oXealhblwwH8jXy0nn6wJG56ltaXhu9VnUTblo+XSflZ9LUKd3JW1o4blD40UGTMb@lists.infradead.org
X-Gm-Message-State: AB4q+uE9rW2auNs1LxRQ47z6CEOhiJGaB96rk3PI+AaP3+iFAqa0f1eX
	/RSD/z1DsFsp7MYdnVpQ74EdMkdO87omhuP9A914kZtRMYLQu4A2zrrf
X-Gm-Gg: AZFdTZdQuiMPh32ewLt3vBh3evNLr1nC11sb9Z6Nl90DURSnJ26gKGO3qTcgzm3hYKg
	+oAwYXSCHIuB3tX7eKfC/4w2bbfqYHAJUVw985qv5fio6zNysKxoWyrxF90ni8OKWALHGA0eBtc
	NJ9quApQDvmMh9RbJVkToT7TtEr56Q+SP6IM2xMoTLUW4cMLtf6FZkEfEwVyLFMkDfHwCLa07kl
	Ty3YY13XHycXzMRcuIwwkNI0UD43hpDjrMDw6+6cWz02vJjzhN+G9Rgue0vSW/AfgA0fxBKmZxB
	uc8Jyoj0nmHGkqrUHXZHed07Ge4Ga6Zh/NAOq1PgBvgRo2IzSQ53zw4O4evkibnnt3P9UDxDyfo
	C3qi2xz3ZQDJpt5H1yIs8dMqjbymG5ZYV4aFAaIsUoopJWdkuGj+gFmgv1jiUjr6mmg9J3UbRA9
	MsWntnufuWmYFbiMjUBIvpDmnMIbdT0Cp3PkW8FaxJxsEahpxza/ZzlVoSyBWxe4Zfz4u+WJfVp
	EIb+4nEMLaSN1s9rn9VXcuCvVnGJTv4ySHTf8FuoJK0kZPygPv/bEZY2Kbsb69ahWZrDGAHSnif
	Rm5cUKzHggLevzPDC4gtmSO5q2W1vk8W6bp47uBIB9j07RNgAzA18kLnE00I9uNJQ+GZ2zma4Ol
	eaVp7Hhjmjjc/DQSjGbUfpa2vjLNVHkaV8RVWmoD3hNGZO4jmyb2wq6iAdm2B1NqJ5//KmETjtw
	By5eADh5hrTm+lIc62rfT14lF97EICT1v+P2KuLA4LN2eckopOROZoRd5Ps2TQKIxXjQETs2i6/
	P0KBBq2hzunL7/tcubgjlTe
X-Received: by 2002:a05:6830:44a6:b0:865:c53f:2d1e with SMTP id 46e09a7af769-866304ab077mr2150345a34.26.1797533924667;
        Thu, 17 Dec 2026 10:58:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:35 -0700
Subject: [PATCH v15 04/12] serial: 8250: expose RX trigger controls for
 custom callbacks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-4-61903c94db4a@gmail.com>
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
X-CRM114-CacheID: sfid-20261217_105845_976516_4CC71131 
X-CRM114-Status: GOOD (  15.86  )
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

The rx_trig_bytes attribute dispatches to a port's get_rxtrig and
set_rxtrig callbacks when present, but the attribute group is registered
only when the port type has a static receive-trigger table.

Allow a port that supplies both callbacks to expose the attribute without
a static table. This lets integrations such as Octeon provide their
FIFO-relative thresholds through callbacks while retaining their existing
port type. Require both callbacks because the attribute is read/write;
ports with a static table continue to use the existing fallback handlers.

Only select the group after identifying the port. The serial core can
still register a tty for an unknown port after the driver releases its
resources. Clear the group when reusing a slot or restoring an ISA port
so a skipped or failed probe cannot inherit the previous port's group.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c | 2 ++
 drivers/tty/serial/8250/8250_port.c | 6 ++++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 2b221cfed8e0..f2a400e9ede3 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -835,6 +835,7 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	uart->port.set_divisor = up->port.set_divisor;
 	uart->port.get_rxtrig = up->port.get_rxtrig;
 	uart->port.set_rxtrig = up->port.set_rxtrig;
+	uart->port.attr_group = NULL;
 	if (up->port.startup)
 		uart->port.startup = up->port.startup;
 	if (up->port.shutdown)
@@ -961,6 +962,7 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 	/* The fallback port must use the generic RX trigger handlers. */
 	uart->port.get_rxtrig = NULL;
 	uart->port.set_rxtrig = NULL;
+	uart->port.attr_group = NULL;
 	if (serial8250_isa_devs) {
 		uart->port.flags &= ~UPF_BOOT_AUTOCONF;
 		uart->port.type = PORT_UNKNOWN;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 791100b3001c..5647ea54d585 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3120,7 +3120,8 @@ static void register_dev_spec_attr_grp(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 
-	if (conf_type->rxtrig_bytes[0])
+	if (conf_type->rxtrig_bytes[0] ||
+	    (up->port.get_rxtrig && up->port.set_rxtrig))
 		up->port.attr_group = &serial8250_dev_attr_group;
 }
 
@@ -3152,8 +3153,9 @@ static void serial8250_config_port(struct uart_port *port, int flags)
 
 	if (port->type == PORT_UNKNOWN)
 		serial8250_release_std_resource(up);
+	else
+		register_dev_spec_attr_grp(up);
 
-	register_dev_spec_attr_grp(up);
 	up->fcr = uart_config[up->port.type].fcr;
 }
 

-- 
2.53.0


