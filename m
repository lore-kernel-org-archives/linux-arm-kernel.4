Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12335606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FNl2DrvJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=WKsC/knL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LlKtUUNG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wQd2y5d3c9Xle1BZoXd9DRgnl2+Av/870a5uei8ZYeo=; b=FNl2DrvJTTJu+j
	WcU6sdkRFXS9yXF9mo+paqHCTGp4ENzux8AJ9f+mRZCpaoTCK3mqycwbSKARUMhCdlFXtnuEO9Trh
	u3fnJhZt/9AtYr3QHn825RJ6tvnUtjoQQBVd1vFXC1KTQ+wT3OnwbMy2vPx+EDqj7++pPv6Icqjzq
	c8USSOM8jwzc6BaUHFY3bQKGH9TBqAE736haLXppjTQzbCJTSocbw0R2GdsA/b0ONvCCLuKrPpJ4h
	EbV6N+GTVcgXpuGBFF8qHD+l+nwWweeYxy4M3qoerr1d7z+R60tH4G7OzLTkE9cvxXRie6+Q/Je1W
	c319lIH5Vt4r0u1zRquQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXY-0000000HXrm-3R6R;
	Fri, 04 Dec 2026 10:29:20 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXT-0000000HXly-3vrC
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 10:29:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=wQd2y5d3c9Xle1BZoXd9DRgnl2+Av/870a5uei8ZYeo=; b=WKsC/knLdDWegsK0z+Str2A1FM
	2qzx90C0S9HYj262CUtfjrjBTxeLPyg3l6hwYyAtSqoPS5D0x5wuB27l+qXQGv9Ve/EyysIr7Qaz4
	3Chx+kLsd7PdqmqqaUUxc/4exQ11uF0UYiCRr2wpGMhmsMQm/IQbkvo2/roJTz134L0FBv73VwMqQ
	X5OZHsP2csWB++ePcWm7e8wxJuFL6tMZGMqqs+Rzdn+E6bEh5bIVWx5oipKVfCgtpdtXuG8scFZav
	Rz7vlZWIpBnCCGN+PxfKuqdREMFR9cgjuHb0mIfNoOqkiG7yLW/vYGbGgK5MfqjKGd5A4Rkf4PowG
	v2DKzgQQ==;
Received: from mail-ot1-x32d.google.com ([2607:f8b0:4864:20::32d])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXR-0000000EGE1-1Zk0
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:29:14 +0000
Received: by mail-ot1-x32d.google.com with SMTP id 46e09a7af769-8479f46ecd8so378935a34.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380151; x=1796984951; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wQd2y5d3c9Xle1BZoXd9DRgnl2+Av/870a5uei8ZYeo=;
        b=LlKtUUNGKYRnlS5abEhkToeqWDqyDR82289xYCvzj32bu7L0XCOcTuHIgd+LMTuaz1
         WbuTuu+myGlPzRMydTD8VoQjB9YA7vett9tn79JAFOiOrZ207riUAevLzkhjR4vjJaF2
         BFnTXDB9v87jP0giCT6+xGo4JRmudAVCtIaGc3rxxepNKNmVj/gYpIXyFvh0RceS4FEF
         WostK8XdkbO9DF1PLJJ8WHmMcAjWC3ouZzMOzj8vwk3Rr3S6EnKJaa+BNVo98wUs+LMt
         bnHxYPe/JzvV0KSfptGHXHZMtCDonWk2bfsEFBs2/JqYjIyrD3TFEFNhC1MnBkXWxR+A
         w8Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380151; x=1796984951;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wQd2y5d3c9Xle1BZoXd9DRgnl2+Av/870a5uei8ZYeo=;
        b=pXZfGpDbKwZiAiMTT8Oa1DuR0sJxLPlo//0QtrWTQST+gi/f21pnMflkF8U444XHOf
         6zUw8GQdrglsEagWyQI91A7lIaOhd4iT2XqaDSFG6T1HLVv7DPNql+TQlWNUu39ozEae
         W8yojXCr/aDnrds+SnvM/E2XlshfAJWGlvjo35lY+85OaoQg3l8EXQXk3DzdIcUHe1YN
         qkSvBaCILfjMHdhzZxlN9HEWL+cev+UFQRVujcNnIo4P3DAzt5tcWMZQLkvVrNokyd4+
         DcCNPnZrFn2/BYkDO/ek0sfmD7EKi5vIZeGOlFX4CfinTX1KpplnIzA1VvCznTPb5Jgr
         OO3Q==
X-Forwarded-Encrypted: i=1; AL+hErGI/xi34bWwQGKJJgAIOG+h0FW6hk7lF7kWembcveKAxwv9Sr8r4sxDnGZknplxF1FxdsnOyVAA0SQT5nRAyjON@lists.infradead.org
X-Gm-Message-State: APuU4Z8AmHTB5ifHhPJcSS5TN7noGY/TwgzgBl9aKyGlM+iKky1RvoHF
	e0Pn+k0+7RQ6ZMku+OJaK9GFylf/DYrfPYxdm+27ESTOoEuuR7w5Gnau
X-Gm-Gg: AZFdTZe3+7kaLBcvYnd41hGBG6RE1w3L4jSffXUPK+LHwxPq8JbhbvIQ4/kvcHudncq
	Y8kkqp/NfBsanNoIbHmWhmOMexUmuGhzaE4giC8V+ysAdIU/wL8w5AuQNhImaHQd9sMkiXoIkJW
	S4+kBi7oDbZpsBZBNKO7Kb2/1/lpdm4zhVt6bzW+CkbP2IwiPaWvA7WghW6tC/jFLbBmEX/q8JZ
	yU+onfEliX6qiJc7SgFSK2I6eQG+Wm1lLRdELR75ZQkC5LeqMB8Fj65edcUEwGGhOnEkN2k89KR
	/n5DuSJ735E5L8DMkZmpFqxhCtr5GQHIspBpDi52tszk1ZvJmcQJLGD0z1y+6WiYPgZZwTFBLch
	3cxYhMBCfa9hR0LS7DdjCR2eMnP1ei3LOo/m4TbZkPb/+X87EOR5SfiAPArnH+/X7XCxZZS6cH6
	vDUOhKHw1+ggFHIW2V7Hme+fPWMlLHF+rfwut62uixyW22qp7RXBp1VpqHOgMs8qfn9bjIva+pW
	Y+7fPdXsUIDOpGCc0gFdFbcXj6dcBsrND1DWXO9NrLGVJePNYpAd0HVjdDeRtSiySRoq/r2spbn
	1zUKj0Hd8FUjbEXW0ZKb/0h3weWIvyYUDvAOT9q4osPFtxFvoPjwBQyP9rigk+fvTdthNpaZ2tD
	rDMZLg1AXiSgB5ZxiZ3USyd3OxdP7Uzf4D2ex1rJ+cwrVBX1tOx06U+peCnBD+YGR8YynGtskMP
	RT31H51uPzZ1R9+oA4NHBC9ZgwlKhW8WDBGKXDxC4fnNxueVnG+pCalQ==
X-Received: by 2002:a05:6830:918:b0:829:8a9b:de79 with SMTP id 46e09a7af769-863f8911452mr1858017a34.4.1796380151213;
        Fri, 04 Dec 2026 02:29:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:49 -0700
Subject: [PATCH v10 04/11] serial: 8250: share the RX trigger conversion
 helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-4-1a9fb4f79635@gmail.com>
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
X-CRM114-CacheID: sfid-20261204_102913_308627_738C9B18 
X-CRM114-Status: GOOD (  15.71  )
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
index 939b7d4209f1..8729619160ea 100644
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
index 452851815ffc..73bc9e7ab703 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3015,16 +3015,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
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
@@ -3032,6 +3031,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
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


