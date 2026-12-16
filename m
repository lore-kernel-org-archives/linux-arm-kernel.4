Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36C5606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2HrNTKTb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N1Co1eze
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZoZtJkMv1DmJcRBmwY6XQxUeOt5KbybuSK1gSxMk3Mo=; b=2HrNTKTb2TY4iB
	TsuJjbGX8195UvahHGWHfxA1SJCJogPZJSPPKmuJUafKb6BoyctCfCCElzIFrwdhO6Clvn+RiyemX
	lTim79+uiwdHuhgB77P3+5UtKee8vj4mDB1ray7b2LO6MmBfcOASc9inkCnPFpLNv9qeUsw/qQo3i
	yi1IQ1lXTLmyBHaFgdJreFl2tRbe/vPH7wsWo0Xd+pLSpm5vl6guJANvQrBwz6+IZuy9dmJv9X+Co
	lgZznA+5oVMdZDzsJOsMkgU98v1gAwBnLlA0pzI2AgtOUhBaaGrALwJIC/BR+kzqvNRUEA2f4bN1f
	XUhz4HsJVgT970BffHnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfim-0000000CH6m-3cYO;
	Wed, 16 Dec 2026 03:30:28 +0000
Received: from mail-ot1-x334.google.com ([2607:f8b0:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhi-0000000CGBW-3dig
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 03:29:24 +0000
Received: by mail-ot1-x334.google.com with SMTP id 46e09a7af769-86288992de5so926476a34.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 19:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391762; x=1797996562; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZoZtJkMv1DmJcRBmwY6XQxUeOt5KbybuSK1gSxMk3Mo=;
        b=N1Co1eze3dQV64V7fahxRUKP6etZYTrfWgU+gVLHdON3bGrOXf9gd7MR8VPTtcjQ7g
         mfLYi8/SYBCSxtv6SfMm0SfM6+OuNPQ+BIKXLvuYUPy+NE1HdXPdL0ySmmg1uiiM4VfN
         BLRJ6fqsVmoRSlBTC0t5YCIuetCZFBvzF+FNll9tojiz/PZ6mD+8Ak/+jJPN32Ra1IO2
         heJRaHNecr/yk0D+D3/WhR5UT1SmxZF8JFjKWQefOIOK5vwhVRm+qk+CglZrhBLmDWEM
         TggZlXlxdKOd7uyohr2UDt/zRY0EWF6QC+7L//WEoK5sCmFG5fS13eCJ1ybgFwZhTAbg
         hsXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391762; x=1797996562;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZoZtJkMv1DmJcRBmwY6XQxUeOt5KbybuSK1gSxMk3Mo=;
        b=m5t6MLijTLx/rau++TzQmZuvNyrYxrzB7taB+Hh3iAIg4Q/hd7hwRV7pJn8EmxKgB0
         yAQn8ZRprzttpVOSr6R2HCSjPGNHhlZqsozf5Qu6U9AAChhChGdRx+N5Chn02ZQOFqvX
         WFoaDvDtUsCLHj9ltE7QhDkb8AKdV6YVkx/C1V3LJ3KRuagS62khbaYsNcDSs8ndcT3i
         4I/J2xI1aGB4e9XEetoMnIWSGFk1e5ssMgfxZsbpW8Wtzeoha5qUx9t82QsDRwq9mDp8
         S7MU5pI5MHFSnxN5tkm0jJemXkezgQYLXG0EOt7Z5CZ0XUehVANoJXldydcSlkTYJ2Fl
         ysiQ==
X-Forwarded-Encrypted: i=1; AL+hErHVDlAVGrewThkJSlqCsMsbXUtl5xiCgk/uF3FzGH6dq0bYqU6LjnCP4JaEz/FkJk/AHo5X32Un5CRxZxIfypq8@lists.infradead.org
X-Gm-Message-State: AB4q+uGG94kWbdGYFlh6BbijA3aEboxhIqTxJ4fBVc0ywpuutpGECiMQ
	gIAsbBm7zPY3Cmav+83YuTcZ35rKyVzf3N7uHHg801i5dZsoZDdzpdtR
X-Gm-Gg: AZFdTZf9fzvb8lfREAIukruEoE7lKWdYOYwQT4d0mPLusNWp0Wg962HKGPTRgfe5bLA
	tGYVofmGmsLUwLDlg5lmDocyUjqI4u9uk+s8X6DfT5KjfaUjR/v8YtUTnzp5DQCknt0mmtIGYeh
	4Zyaxgc2OVCTKXTfBLWwLVIsbUmu0J1QZOST4/hvR/dfO06UsZjLwv20z7jIX2X/ulbiZ+SppKC
	3Wbra3G+Og7JXjt8ZHGHWrRC6H1NATl2ihW5m8Iaod//lYZmFQbLTv884wYt6t3hbagL+Jd0HfJ
	hfWxWBll20saI3NXkrEsvqUn2JqmZrliI3e9WRho0OggbrE1hVQU2YBJZuxGWyKFKRWEVgtLyHO
	fxHbrR6/lzpwLfzyfCW2wwc0SIezY0peDtMMGWlxl74LfBWAEgQJnHU3FlQJjUHnp8LvRvziQc3
	1Z/O8rq1WHk+kTXGHlvw3e0s/1I+BAG2TM1Ot91vQJV6U3ucSpMrppd3xp1kBFfG5BBS2iQXSZ4
	/qYx0qv39ou6r1LiHrJLv+A0rxxeTPkkimrl5Ulqs/VAo2x+i9aJjNcfUktXyusFuyVtFKuZnQZ
	kG8DtZtKFQQtJZqxc++of2EX5OWUp1kdsR1ZQ8MYfu8z1Isyxwd+qihrb2EhDKzdKogyf0Fn6Yf
	xCvTvCARpp8Pi1YYQwwGl8yr1DPPgtuYSPnXer6wWih0zfooM0DHixWWM8rZns4JnhDDZQJutdp
	jxbtCTUV68ZcVslRNqaBBZDNGAc367rPbkv6hMLI0YBZ0Lj1mvy2D1sMUQf2UoXKJFISH4Nlonu
	z4=
X-Received: by 2002:a05:6830:a8b:b0:866:14ff:2619 with SMTP id 46e09a7af769-8661d618b97mr465283a34.17.1797391761834;
        Tue, 15 Dec 2026 19:29:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:10 -0700
Subject: [PATCH v14 13/13] serial: 8250_dw: configure RX trigger thresholds
 for Octeon
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-13-5236b215cfdb@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_192923_196620_7CDFCF8E 
X-CRM114-Status: GOOD (  15.93  )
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
index 4937b87683cd..1c953b7520aa 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -737,6 +737,28 @@ static int dw8250_setup(struct uart_port *p)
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
@@ -1017,8 +1039,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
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


