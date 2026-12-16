Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A69606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rScOV8I5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uj2AgQM0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GcLuYeZiuxSQWMOR/omD+YFzdgqbeLDOQFN1OX1KvTg=; b=rScOV8I5Q+IFh4
	AJH+HiHvyR6TUA/7fZ+BxRnV86rB2ySPwP0JPxZc/U+jJAV+wGYp09Ycbycl0Guwj7QPyvrNiG9bn
	cwRIUxBia6tOSPHutYNRg2V6HXftg33mOQl4qdDrA2vwPk58rO6XB2Zjv7Lk788s3Sc+84IgfrlII
	qy8mZ9HgML13UZigIwebb+pLBHGbK+hI/VxDkI1H6Qc+Udz7X1qTJS3EPRuuEmI19TavxlC2PWgHq
	hoebeLI2CxoJBSdSuVZUXmk4RNSnJGDNTgJUxhZO2F1GSmiEayQGwHvFWICUcV+mr59WhWMPSdWLf
	B7nRlhHyeXnOM21JZtXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhl-0000000CGFZ-2xqY;
	Wed, 16 Dec 2026 03:29:25 +0000
Received: from mail-ot1-x336.google.com ([2607:f8b0:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhb-0000000CG5O-2zsC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 03:29:17 +0000
Received: by mail-ot1-x336.google.com with SMTP id 46e09a7af769-86621a2b50bso17071a34.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 19:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391755; x=1797996555; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GcLuYeZiuxSQWMOR/omD+YFzdgqbeLDOQFN1OX1KvTg=;
        b=uj2AgQM0OnGbmnOza7a/q/Wbm7zkX+bH1jLk/60xiHMHn+rAhnsALAkCzK/4AZTbri
         tojnuG7/6cGj20J3n+bwdZ1ovpk30YcUz0u1NvzS/X+zfOKndvLW5i25piOSMUMIVW9R
         O2eyXlYMsYUho8vfsfWQ0nHfNx7VkDpbPU2i+iaE5MIuGzwffIQpvcE46gzVPKtOn6Bi
         RwiIb4r4yCxogiJwckdsRbau8ppHhJhS8iyvyj+V6yU3Ew300y5+eUsAV5ip665pMzHp
         0Ul13rOkRwFQcEqq0oX8i8cQKwkQyStzlySTNCOpI4BQRGbWetrLcxSVKsToCbs5zAY4
         wJMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391755; x=1797996555;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GcLuYeZiuxSQWMOR/omD+YFzdgqbeLDOQFN1OX1KvTg=;
        b=ThAx+lCa5Tsb4rO5kcuNbwhvXQQHCcrBev4gZxluPrPjYpOrVy+FBWAUJyouNZPwne
         XffNjjRiuEuq6znkfRMFZNILDUl+Y1mrW2RPZNrzJS7/fmSahtG1dTbgRRJdnVu41bOA
         GCwE1urGVcxjFBhZABBa5X1ax1m0jOMB/QhcnsccdMJfLAGkStYWBvocV0S4M4c4/rno
         dVQxB5qAtpd0wlvQj3tiGFYbyOPloIaAfAfFmDvgp73xAP+f9qLbYh3uRCGFqqXwENov
         1WUPVnWHiJb648yJeuf1pQhWQHFJ8cIAjzjkk0I0DCmfbNFniTJ5xc/3Jvmw6mseDctX
         HjRg==
X-Forwarded-Encrypted: i=1; AL+hErHap3pFh5HoFuoPSWCJ3LcuZtIT3Y69F13foyeDpj7sndPuZpaF49ZHLUXA8sS7GIskq0LHMev8DBIcl+h0JHpg@lists.infradead.org
X-Gm-Message-State: AB4q+uGWUuTTsIKeTFcdbZ16HYohNDoxD+FsxUJhNvwZaySwDdJs7OZj
	CDDJClrYR49oPd45XWra8V0yZXb8iKSWQQDbxiDBqjExtM1Zq9a/6wwp
X-Gm-Gg: AZFdTZc8dKPrjd5/0hJLFY4XQKe/ppfhJOCbroNsUynd/aqmYX9xlwPwjZGBQ1BVD3W
	U2IgP+V4J2oFs/7paNBavNTOaS8q1J9jw84kkdwBJv+R+doDRAuga7Aj4FEpRdorvf/NF849PUE
	bb7vpZ9uMCRfNoKifGi9Whiy+r8tkJv/T86zqVu1/Xh0BUIEEc+n68y7FUgx73rli7hiGe6AIyj
	eyq60tOsuzVywgNNSDfLFVLmqurwgt0bnHH6Khd0DynAajQf5EIJWf31tFxowtiu9I0FzRX7mzU
	8d7laa/aOG2fq7v0BqUzj7q5uOZf3a89lmjPefWdJ9oY6pJQiWq+aMh1/GGxfreUaG8geTpy0nS
	EWMH5ypdCu3EcRqAAhyiqnxZlun9pLntRyduvUwvcsJIFG/VeErw3rXEPhNCn10j8hIVG7EGjJB
	MQModmZTG2WZwLzrIcanyEOwwdXTRfkF81wBkPTkb7WAq8YMwxenU+56XXBljQZ1fx/C84NueEJ
	mZfvUSp7X+MTnAoc3XKYNffgLeSHouAH9VFCo4NfmnzjWg2S1w0ZlIWcP5Ma+WtHtesOMmQzFFJ
	ZNgG1Vjfpinc01DJ4BU5vK5EYppJd3iyZno3s0DY4tQ0wefIUjk68EmKwcxL1WfKnLw2M/8mOds
	7l3X2OcDmBMTGxBfz+yscR7zcZb8Cz0RBbdvh74MagdgomP6yKfayQ9km/ENAdXpGeLb/4AGpYL
	TFRrZUBqEkYfaLe9D3qzWur38ffLQs2MAB1SefuroQALIW0Ok/PKC8Hpge3UdpXiOJCdOHdhY4P
	zA=
X-Received: by 2002:a05:6830:2b24:b0:864:50df:c3f2 with SMTP id 46e09a7af769-8661c7c71cbmr870226a34.0.1797391754931;
        Tue, 15 Dec 2026 19:29:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:04 -0700
Subject: [PATCH v14 07/13] serial: 8250: expose RX trigger controls for
 custom callbacks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-7-5236b215cfdb@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_192915_871617_AB1BB331 
X-CRM114-Status: GOOD (  16.75  )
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
index 9aefdd227251..dc50ad3cf816 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3121,7 +3121,8 @@ static void register_dev_spec_attr_grp(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 
-	if (conf_type->rxtrig_bytes[0])
+	if (conf_type->rxtrig_bytes[0] ||
+	    (up->port.get_rxtrig && up->port.set_rxtrig))
 		up->port.attr_group = &serial8250_dev_attr_group;
 }
 
@@ -3153,8 +3154,9 @@ static void serial8250_config_port(struct uart_port *port, int flags)
 
 	if (port->type == PORT_UNKNOWN)
 		serial8250_release_std_resource(up);
+	else
+		register_dev_spec_attr_grp(up);
 
-	register_dev_spec_attr_grp(up);
 	up->fcr = uart_config[up->port.type].fcr;
 }
 

-- 
2.53.0


