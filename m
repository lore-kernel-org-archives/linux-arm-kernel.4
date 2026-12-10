Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 131CB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tu2hhm1P;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o+2HbbSm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=; b=tu2hhm1P7kRzLG
	F3BKRhfv4/UOXc992JTByoQW+WnJjhe4K6sHa3BzTg21f4ODiEavTGuwzY5HKwOtvl5Ah0oSR7a9R
	qQyrnKYfAu5CRcuSCGu/jXMCWJ35/KzgvQ1xQm28INvM6UKQ8Ve2FfqtlrfQ6CMu6pElaqrUi0pn2
	jmFZ9q0IE7pR7ZX28OO7pu/J2f+gMbde1c25xEK+ug3AF8ay7oVz7ECL3mZhqwMAk3a73yURXqaOg
	YJuACdJGf1dsrmo4S8NmBD0t0Vq/tW4kKnyAnf4oNkGXuoqNnG0jk1POS3aZykZKI05RdS+ANOIZL
	3aYltmw7k3xB7gITlGaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaNt-0000000EKCx-283w;
	Thu, 10 Dec 2026 09:24:18 +0000
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaNh-0000000EJz6-0BdA
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:24:06 +0000
Received: by mail-ot1-x32f.google.com with SMTP id 46e09a7af769-8643e92736eso1017423a34.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 01:24:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894644; x=1797499444; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
        b=o+2HbbSmcdxPVc06RtBvuPCbqZtG9pomxLSshUSTuaY0dsWye70kwbvJCNX6MMA/cG
         LCLASon0GDLKPRPQek8eP9JCj7JjjxdUcOvdhLfncVWDAjDRjeF/f9BXe5kHTo0xVwvt
         Gvf56YgJzzqZVXa4ZB5ozbT8V9BDcEcvhiL0YXS5sS8S9Bn55LaA2A3DYBkitd1eOLQ3
         koiAdNv+Fx9RmliLPBcXipTsNxwLK8nJTn/AuGYqg99sAI+xZ++1j51yCvwQ5/nI3guz
         PDJxVHP8MJRrxmh9Y92HDFjCIB5Rhim3EvyRuUDViGgMG8Nbe1uh50q6MBsNouvXcJxW
         kCfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894644; x=1797499444;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
        b=ZSYyLqCPXut+wUEEgWZmXfnej7qhOEKiSjMCFlJG+BIZj0m/LHP4Sujyk6H75Xu3HY
         Fdd6HU8hVzLmt6cvz7VmCsIQg7XDkxcLTrwHz6ydiwSyt6nwWEpeZ1HoLsoeaajeBIMe
         iF4NSDs+NZjIWnaFyyWmCmZJe+nRNgqwed+PVMkyba08Cx4V06wtE3Imkdfhakz9aaGe
         Kw/onGj3+gpPlQt5V27Jm0lr7OqIvvD4qD9KrNu9wOmXpYPY5yfmsKJkMhPwJiZwGwn/
         ppvvp/OB2vYaqSfdAczBEWER4EZeg/Ye87GJ2ng7EuSz7CwG/XpTObmMbKi4ls6mo/lc
         1drA==
X-Forwarded-Encrypted: i=1; AL+hErG1Zeb4dvUxh7bQ2hA/vUIVP5foaqFs/AXi64rmaT6IF5ETEvsBn1sBz/B0qQYeF5gu3xzBYG49Piz7gbcdD/t3@lists.infradead.org
X-Gm-Message-State: APuU4Z+8+vLmlCT5h5kvUMOKgbi5cTFKQG2wGo/rqkAmH40IurSjOYMw
	L3y40xJhP9T5VokzBaYYCofWcbMz7ijaVTWMqDNUUUL7QklVZFDes6Y1
X-Gm-Gg: AZFdTZc+p4iMiws8vtfPADwLuKU89iNxocgA8WXiIGWtqqTVD7iTuPzg4igWmvtsziO
	3/2xTeyyBrC0hvJx8QxQJL9xFtWnAxL3trnmeNF83hFeDjqehAAahl7vgtR3Ss52wwDvJwLjwtU
	z0dZo9l43ZfkOJWoOOlGhlzdgprK9hcM0AhElNrDQFtwKvZ8QPE/yIvNDwXeFRSOrBF+z8YY1IH
	UYojqVVkLtXB+aYMemanU5hdGq8hMCuuIzX7KGDZzALF3v5kYLSRrbWJoD2bBuHfC7NpWOyT+Pd
	+J2TrjVGvCV4URw1Cz73R0owRm35Okux0ZuRaIAN/Ps40TrrcQVyGopz6eaVHcOoQ2bYNKEvgB2
	29nz+j1nSeZYybs8EIb6vWejvg2MI3wK8YReEvkc1fGaR5l3o6JC7Ih00CxP1iy3jsinQnjerXX
	yq5/Sd6fIriJfY3vRILgamBuyrX5C/MxXMG4mgpbJ2qyYzSKhtrMQUARmVhct1UtiPdR8rGn4rO
	XqGJjXfK/WxMCvsE3+tl1gPVIrU7qKOAbxp35uf+RC23hOEoUQKPIxfm9CkjZHe93tSSCb/FlJa
	XGoPaR6IR3VYEsPm4O5ah6LGKlpn4NkMIVZaJalFKAjqYbFrtpM7CxlZmUHW7snwqdd7H1ufeKv
	C0riPYWV41oquwJonxfV56ZFuXqYc7T9eeewPGpjOZy66Lsv4h3RzXx1o+mvNgX+2N6YDRt7bEm
	u6A2oya5wLNbdJeehuH4Z1BK01W92qPM4jbImnlUC2d+DFmzeRIy4sICv/KswEJUoF6J0RPkmAi
	tw=
X-Received: by 2002:a05:6830:4492:b0:85c:4897:f2ff with SMTP id 46e09a7af769-8643c3bd64dmr4566989a34.25.1796894644220;
        Thu, 10 Dec 2026 01:24:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.24.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:24:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:10 -0700
Subject: [PATCH v11 11/11] serial: 8250_dw: configure RX trigger thresholds
 for Octeon
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-11-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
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
X-CRM114-CacheID: sfid-20261210_012405_285334_E10E7083 
X-CRM114-Status: GOOD (  14.33  )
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

Select DMA before filling in the default depth, as before when the 8250
core supplied that default during registration. Thus the new trigger
setup preserves which ports attach DMA and their existing burst sizes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index cbaf712afab8..ed1471da648a 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -663,6 +663,21 @@ static int dw8250_setup(struct uart_port *p)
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
+	return dw8250_setup_rxtrig(p);
+}
+
 static int dw8250_sunxi_setup(struct uart_port *p)
 {
 	struct dw8250_data *data = to_dw8250_data(p->private_data);
@@ -936,8 +951,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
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


