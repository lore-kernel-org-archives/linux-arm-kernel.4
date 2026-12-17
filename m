Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1567B606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pzYR54rF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZqDp55E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yU5Lcu7g2WyUtMMauegcB8vgMl18Lu0LqUu/DiBaAnw=; b=pzYR54rFhXo2T8
	DGH2TFrerlg3LRUkMXIUU7Ts+xYm8nH9V23YzZf9rBjeLzuLBqHEh6OHxY8OcfPFKBd/48h5HVEJc
	1g0W+vGpN5V6aj47AB/YeMUlY8DI1XfpQH+YYvUsxvQD+2Hj20hXwD7/jpB918IILYSZ0AAq97pG1
	KUmy0P+3vSGX9V+Bw7rLFnQ14pNI6FoE/Zi7FZ6wwA+fQkctQ3j3RMPFa6L1O0z4iVWon8751j31I
	yD/ZFUZmMA+Cgm1WMgA/ePW//2U9aNFgRc1+2ufr9zjEsyPzzN5DIKVEA6PNmR3KrjhLiu2/2I+V3
	znlCGFtsxFjpxk4hGzCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8J3-0000000GLRj-0IIk;
	Thu, 17 Dec 2026 10:01:49 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Ir-0000000GLMQ-2zGz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:01:41 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so5881985e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 02:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501696; x=1798106496; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yU5Lcu7g2WyUtMMauegcB8vgMl18Lu0LqUu/DiBaAnw=;
        b=KZqDp55EE3UOULEpxianFAtwoWS0kW1tNDtK/ptoEMVNOP8xlrrD5EWt04LQYeeHi0
         y9wYqAus2uEfn+pXo+VYVjNpV9+wGf19Dl0V6FA2uUZ6U0XSWde8GlxWXAxMB9efs8+6
         qNtzc7iLeImTNsGIFlly9FwwcDrsTbHsz2GPWw5lRZxuHw7uaUJxl3J6dLfNDCGEHMwn
         N1xkaaA6fPGPjjqAnRTPr8xfnVYSYjqTqN+ky/kSDw65N4jWAbu5QT7C7W229pxdjc78
         m3gXK+P78VvMWSIrRQ3K0YRAxMoxh1EoMY2vPF97q4lwHq5SrfZByZnQTwUwF+XUmuKT
         kaPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501696; x=1798106496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yU5Lcu7g2WyUtMMauegcB8vgMl18Lu0LqUu/DiBaAnw=;
        b=tpVqxVf4DeoxmsusBCzcjV9xVnwfpbTcvFD0XpyOA+BFIQRcWF+U9awp5QFcayokoU
         HcG1cAQg93afItYIHttKvQg6q0topC6aHQwrB4io6+vfeDrcaViYQ33D20c561uAkuor
         QFjGBz2DpQV1ki9583c3dp2XxhjYh5V0249PxfwKebAD9aS58ayeefpkUkTyN2OJwdcL
         udql0gj+eyRA1ArIhlBGFi/TQzWFVLMvp6L9lPKYSp9czx46h042YA7lESNt2eMzAT/o
         m+3PDOLWwX12lApBB2kvmuuvcaUz/BFDe+IUG8G7y+Ir1KkOSUVvMmmYqnsVT7euonuc
         lPhw==
X-Forwarded-Encrypted: i=1; AL+hErHwl7HEvOcCSzbASLYiDolAKoicClCusg1h0bI9Lmt012/BXKVvBYrUVXlBHSpE8Ps3ga+WoPP1G5dmq1C+3VvK@lists.infradead.org
X-Gm-Message-State: AB4q+uGBTNhIM3ozCrvuV8gadZYYTNpL5DafLzUaqGseg4GtaUPGEoLL
	j3ODjDlgfVIpj0dYgfsZM4OETqj6UO6rLxjWWkpUg791r7S7kIJLM5uj
X-Gm-Gg: AZFdTZd1olErUpIv8n/nIw/f3xKGpVnojAyMNXUp+pafQH62+JmDm1CXu4FJ4okcfgQ
	QMIPeKmwNvNNRpfw/sm9T4M+TIMZ9ko+tWwGTC99DYigxKn/JcsnSvZIHpgnsZ0OOsQJze5L0s2
	RK16AJkV/JEauXPNa6EmI/dwsOtjWzWEnGluYtNy54Ei9YFNHiSOcShpORQtnP/WN4fAX8EA2Db
	g4cAb956Vqqi58A+S5Qc0LH9e8cY0oGuOULoNEyeNZHbwa8fIstGo9cHDEWnP216fUkNo4tsGjH
	PWp4xmTImCMCJukgr92JN/ysKJ3pxDYhqo/kmL9ZbGJ3N2m3ubkmFyq013MdcFqz2M3k0AwWCQz
	XhRuLTJgZAlOcRn0QEH3FM5a4dX7MJrwAZCmKLXcF9zQTCOsOGHWwZi5Tg+dPIQK+c2LjN54wSQ
	DjoNNIeI72ZXWhIcgfUtI/wziCjjFpcNJDpDZzmy9B/0yV9XDFppWqOBdnOBO9QowUTXPbv7Ugw
	u6TEpC20wDDR0EYgyY2Tr/XXrEJ8On5NzkbAeeC5WGyCzfMt1hzOOLpR5J8zd6Tbj6BbrQ22C5q
	/EKDIXu3TmyNMJGp414xSCOJpQjvHDBZextjrEbHWcDAWWP9egq8P1VKCl88KsQh6QcsjO8+NA=
	=
X-Received: by 2002:a05:600c:3515:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bd9e0bb2f6mr24164195e9.18.1797501695627;
        Thu, 17 Dec 2026 02:01:35 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:35 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 1/3] dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
Date: Thu, 17 Dec 2026 11:01:28 +0100
Message-ID: <20261217100130.2445917-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_020139_880656_829CC831 
X-CRM114-Status: UNSURE (   9.30  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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

The UARTs of the Allwinner D1, D1s, T113 and R528 are DesignWare APB
UARTs that do not implement the CPR register. Their FIFO depth differs
between controllers: 64 bytes on UART0, 256 bytes on the others. Each
controller reports its depth in the FIFO Clock Control register, like
on the A523.

Add a compatible for them, with snps,dw-apb-uart as the fallback.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index 7ba89b02fcf51..1e41fb8d359ef 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun20i-d1-uart
               - allwinner,sun50i-h616-uart
               - allwinner,sun55i-a523-uart
               - ambarella,cv75-uart
-- 
2.53.0


