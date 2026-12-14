Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD947606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tN9rIPlg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FbFRanAt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yxai/9fe/MqKas366O2X7q13J+ej6sl5CPG1CLyv7wE=; b=tN9rIPlgQ0BDBa
	FQ1ugqo9dLIfY5V4V8p2fGTUPW2VcktLU/TMgAe3NnzNc5yErzx5I0r3/ytq/mdMuTUCD5c7JOEMa
	U1LH4lGzzAPNwJyYDL/QBKmUoIXiykf7AhgkgtyZEqEY/IRazopvgONn/X1WuYZWLtK4+Y4zhtUq0
	Yx935oK4kf4TzZoR1dlIhTrxdCIwZWTS6jdE17WsU5tJ8bgLRGx+8hyyMFjwkz1Bjl4TSUEoxKkiT
	12NTwl+tYch26drXmxBV3aSto6emm7GDDqVJqezKXY087Acc5cdPFxpU5pYm1YWOsowpaMUJBEggN
	J5F/hIyL5AwUajsLNsIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1dx-00000006k1t-2D0J;
	Mon, 14 Dec 2026 08:42:49 +0000
Received: from mail-ot1-x336.google.com ([2607:f8b0:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1do-00000006jjz-2UhU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:42:44 +0000
Received: by mail-ot1-x336.google.com with SMTP id 46e09a7af769-843b6f8e2c7so3395341a34.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 00:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237759; x=1797842559; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yxai/9fe/MqKas366O2X7q13J+ej6sl5CPG1CLyv7wE=;
        b=FbFRanAtLPuo3/gKt0s9aDsi9lBQvaPFc+DjojR+zG2t1tJ07EpwkbhIVmC74OnptZ
         qrki0r2Pus9ZIpr1/LwAhYNj87fTRnD/DTqnnzG2fL34Gq9BTutHO+S7xwEdA7MPkQBK
         Rf7KHAWX7idVNG4CJLXXjruYQo5ewcmjrRalaGIomxYN48MSMgTQCULPjGCOWOmjv5AN
         N2Cachq137PcsfSUJ1MeTEgdbAQf0dtAqPf/sLQ3PUuANc9PcU2m1v1TRTuNuXnFjJ0y
         /DsYRZLEbjHYCx6relYbl1DH6Xo5AEM6xvISL+ts39VcMlN5pZwPYuO1i7pTYjSE4boD
         j4iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237759; x=1797842559;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yxai/9fe/MqKas366O2X7q13J+ej6sl5CPG1CLyv7wE=;
        b=al5r64RhdZyIxdiw0pWH2H8aTvdamRkzwJsCCNO50C6X28sTaJPZFP5c863pMpgIaR
         L1pTwVnVSnvNSXFAfLOVEuaHvsaemr3yHPwd/jOAKaaQD/rj2CshzFh2OLT12HSnt5sV
         i+hXF7wYKFOIImRCtDWwAkpVddovRrBR99UD4Qm44smwlyhQWTlkDGeIfDNv4YO1jTuX
         c7G3Jaozm0K6oD+t+0zV9P1fohEqgLJCPx4KNoC8OJZclrZk511Q2cSCXbBZvLpTKpBr
         V38hMG5FEQsSQrQs5DzgsWhWgJRrAzTmnviVlx8TMqGZqUoPqOhUkJzZ1qyykrqgQlV/
         meZA==
X-Forwarded-Encrypted: i=1; AL+hErGP0KWLOFznTPPc7SRuPQYDkdIdGb3G0UNWtXZaX4M2Uwn4kPmEZBZ0yNICP5jO9A6xIll/+lHM9gareN82s0m0@lists.infradead.org
X-Gm-Message-State: APuU4Z8VTdt73jzglrtFafsMIaDR/vS326zG7VW8DGZmkbXPSaMpSrSI
	Un0dtpT8U1pt13nDW7WS5VNaI9Y6vFkGq4NhzejHGNJqvISWpe9Po7STczPnsDet6I4=
X-Gm-Gg: AZFdTZfVj2PG9hIn2iGNuF3M8WMptzFCslMaJDxX1cIdUDT2q95+tx2i5WsHFFlf63b
	MZO93Z5wzdFQt8BAm6jJet7AiWhduNiy9hvOQfMWg1l1AyBQA4Tw1jUUV5w2LSvCk5p8sx3U0cV
	OtzXRotmHcONBL4Y6twT5Q2moTEy26w6WuqcgUXWA/K2hH2uFWgRhY53fv7DJMkrh7mDHiGVZrg
	7tY/mNEPt544kvNNDMBoUC+NNy0IG9m+aPy2ihz+yQ11c9jWm1MCgj+TpFRgl9SRlq0iBWi2jqq
	98iM64oo+uRVSUa5WvuhHAZP2xG3E6tscNhne1lPre2v4Dnbv0ruX3jisHd1Uv3ipbZjFIDiDQQ
	rSMpsyHgHFRG+J/iy9WougCM+lgFgO92zQ+aV2nZIVZCGu6G19XWP0VSw0MBeYlvf/7fmPtR+RK
	Vglp9n8N118jIa0shNLVtS1XnlRvT226tsbNid3lkO/45wK4jNc9DEzhfyl4X1WtP8Ygw+Xoi7D
	5m+9O7DTCCdOZOj1yu3JnQEuor1UyHfMAlv5C2LcCHeirrXL4HF9sxuJjAtTpXhWz38mj6hWvnR
	iBL7f+8M/YQVFzllnJPuDDHTf3JVbD9X19JWbV9bFJAnQ7bgPMoLrQ4vyk5OoADloH2jt91r/lE
	IxwDNzHCnv+f+IhlzNrR4TGckjB1YqMn6yZFeGdQYbwakhGrPFMVXFEFiGk6JtR2ErwSV1JGxJI
	FYBb9B88vN+du8f3tzgKKjF4Nla+HReDizrC7Kj/zow/EYZZ0EpHsz3d+VJasx3zsUD7wZJbYcp
	yVj
X-Received: by 2002:a05:6820:290f:b0:71b:8238:4e19 with SMTP id 006d021491bc7-71c621f19fdmr5813679eaf.5.1797237759580;
        Mon, 14 Dec 2026 00:42:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:27 -0700
Subject: [PATCH v13 12/12] serial: 8250_dw: configure RX trigger thresholds
 for Octeon
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-12-e5ffcdff34d8@gmail.com>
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
X-CRM114-CacheID: sfid-20261214_004240_738683_6E228897 
X-CRM114-Status: GOOD (  15.60  )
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

Octeon uses the DesignWare receive-trigger mapping with a 64-byte FIFO,
giving thresholds of 1, 16, 32 and 62 bytes. Its setup bypasses
dw8250_setup_port(), so it does not install the common trigger callbacks.
PORT_OCTEON also has no static trigger table, so rx_trig_bytes is not
exposed.

Supply the fixed depth from platform data when firmware has not provided
one and initialize the common trigger table before port registration.
This makes rx_trig_bytes available while preserving the Octeon port type
and register accessors.

Firmware can supply a depth for which a trigger would be zero or too
large for the table. Keep accepting such ports as before and skip the
optional trigger controls rather than failing UART registration.

Select DMA before filling in the default depth, as before when the 8250
core supplied that default during registration. Thus the new trigger
setup preserves which ports attach DMA and their existing burst sizes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 4cbcb58cda43..88812607ce0d 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -668,6 +668,28 @@ static int dw8250_setup(struct uart_port *p)
 	return dw8250_setup_dma(p);
 }
 
+static int dw8250_octeon_setup(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	int ret;
+
+	/* Preserve DMA selection before supplying the fixed FIFO depth */
+	ret = dw8250_setup_dma(p);
+	if (ret)
+		return ret;
+
+	p->fifosize = p->fifosize ?: data->pdata->fifo_size;
+
+	/* Keep the port usable even if its firmware depth precludes rx_trig_bytes. */
+	ret = dw8250_setup_rxtrig(p);
+	if (ret == -EINVAL) {
+		dev_warn(p->dev, "Skipping RX triggers for FIFO size %u\n", p->fifosize);
+		return 0;
+	}
+
+	return ret;
+}
+
 static int dw8250_sunxi_setup(struct uart_port *p)
 {
 	struct dw8250_data *data = to_dw8250_data(p->private_data);
@@ -948,8 +970,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
+	.fifo_size = 64,
 	.quirks = DW_UART_QUIRK_OCTEON,
-	.setup = dw8250_setup_dma,
+	.setup = dw8250_octeon_setup,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {

-- 
2.53.0


