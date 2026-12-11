Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBAEC606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yoZgZ50i;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tBVj3uIP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DOoA1laA3VUT/r1a/H7v4lAfpWhhBY3ApyG+RELDgkc=; b=yoZgZ50ixqP1WpvKNZFZQBG/Ev
	VMxV5ymdy17zYygaIaAvM9Sm64WEPI33u88eQp5NbkV+dNhlsP23XTyzVzrAfqjjWI21DnsFnV/Af
	MMKqxG8Uakhw60sCD8Q9Q4R0Vxi0vjxy06zyXJIdmdnWQiL0y1B4LMZbvAUYTkgIpX4wBazVQ8CSG
	Hv1rVnurCiwHCHle0J7QW5GeR9FI0ZOgvObnC+QaxybExBSqXmGb991rgCaWMh2aPiVVY6wbNto+1
	XCgvQT6i777tbUcgJFQxtCKuM1Zefnu0OgK/gSdr7R9JW3qfMGbAQ6FSViZBQ4438x1H+YFjETDUt
	NFIc48Cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2Ip-000000017U1-2wz8;
	Fri, 11 Dec 2026 15:12:55 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2In-000000017SJ-3e1d
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:12:55 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so6314785e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 07:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001972; x=1797606772; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DOoA1laA3VUT/r1a/H7v4lAfpWhhBY3ApyG+RELDgkc=;
        b=tBVj3uIP2DVqGIYQMkpoNA1Sr8o5PjYF1FTFV+BZAMdX9VB3oKzNRmqWfiYHJUvwNF
         /Dx+bh/2EDFSRfyVBUKsE0pI78+GNQW5vOooR4Cn0PijPOBkmR4YB6SeJDvUvrOhqBHx
         MTfsNQMCIE/YLq4oWJo8eumWbaVaBYqNPIQb9phlaw/MRcDf5ObPwJb38pB308uK4M/K
         eJQmxUCkPl21Zf9TUo+w0SNLebmWH//OLZE+P6JIDr9q65hYKTiWxE7Jt5rzY7hlxKTH
         Uxl0VrvKjx+JuFSxmX7F/VFm+e4FGvZTkCDy05msM83tPGhIW+1aTPJZ+lroA6qgBWBg
         6jKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001972; x=1797606772;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DOoA1laA3VUT/r1a/H7v4lAfpWhhBY3ApyG+RELDgkc=;
        b=THlENOb8Zc+1JwnrJSrguQThgPfMVrbKGsP+FSVHQFIE4WeuR0FZqLDAeqyN9AXGSK
         ko6MTEixvaHoNoFzcUuC+Hpa8f8RmL/bWciutSTZESK1dGoJXwzniwK7y6g36d2B2k0c
         T60UcYt+swdgeYVJGKrWRUOTDgD0jdb9UFLrgwq17fC+jgocRr0shJgRNeOP9CwYjeRQ
         KFol0xYjfV/1RIdd6ime+tY0pFOaCA6ky5N45TMhGEt9+bUIgRtRVPzGN9jU60bMm75h
         MRRK0FHnz0CFW3xfuSCW1dcPcNO0TC3cAFmvImOWh86ffLU914Qp+gQW5qXFs1lKwMkS
         +TKQ==
X-Forwarded-Encrypted: i=1; AL+hErH2dAjrW19kpqIVnmgH33PDqTX9UuQsjDEKWyKX7KfOMOOBAAZUmnb9jeJv/vZ4zr9NN4EhwlltGCa1aHayW2rd@lists.infradead.org
X-Gm-Message-State: APuU4Z/BN12E+ZK64WAe0mVt4MYSDH/hAMQv+AaoS0xRwLtqSFSvbX97
	EUuzLERjBCxTuXMXmZvnqFV0gWFqlHWcXdYSC1D0hRwd2SnA0/pS8Mpu
X-Gm-Gg: AZFdTZdRktiKl/PG3HB+3kBM4zWdcjzt8qYWtqkOBqiNU1SLfJ5Vmc5BbHSp27+iTUa
	tj1UagkTlue/D5n84ACsvjt1P1bQCPQVEoWjGE7aXQ3E0ne+9+V5Z5ED+t1kgs22a/z6zbJg6t1
	5p+028XA1KS7vPghVXPl+cGZmGRC4PAUaDGBQbztSWDp8urqy8SKnY1JFxt8jVt6byEhLV662SH
	4pF34+/OmabnhMu1/YALUkF7zurb02yCDAu1JHokLWEADcYzvp0O2s6y5VD0NPWETHQrdPW59MI
	WGXOayRJnGnEuxdhgGkJQ4bKMvCqrwIBMQlQ4HE2gPXykQU21Hb9kj1ie/t20KAmLByQXpq2iqD
	ljrkHVs+vuOAa489YAUiSOwLK2D4g+WtYgIsWd3nxOzF6eYzX5g9UUwjrWyZtFo/23lATJD+p6u
	+VAUzjgWWHYvNQRYLuLCmRXnC0UJdp1wnwwE53FNI08dSo4LK6w8d7MfvZVw+SY71hPxdnPE86s
	QpirwEqewlvJLvjtEiNYEE2JELUjCJ4rw9sj1y/4FClj5fsP96JYebdAXFBFElAqO9SnJ2dvUZR
	fCr/kc/RlrlO3KSvOnob8K6wtqTHY7CWqzBHAUzeyMgGJIjYJQU=
X-Received: by 2002:a05:600c:19d4:b0:4bc:25d4:b8d7 with SMTP id 5b1f17b1804b1-4bc27be0f8emr56898765e9.29.1797001971760;
        Fri, 11 Dec 2026 07:12:51 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm43403975e9.3.2026.12.11.07.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:12:50 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Daniel Palmer <daniel@0x0f.com>,
	Romain Perier <romain.perier@gmail.com>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 1/2] dt-bindings: serial: snps-dw-apb-uart: Add MStar MSC313
Date: Fri, 11 Dec 2026 16:12:46 +0100
Message-ID: <20261211151247.1591079-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_071253_946915_D3FF6854 
X-CRM114-Status: GOOD (  11.40  )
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

From: Daniel Palmer <daniel@0x0f.com>

Add compatible for the MStar MSC313 uarts.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Acked-by: Rob Herring <robh@kernel.org>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---

Notes:
    Changes in v2:
    - Add the compatible to the existing enum of SoC UARTs that fall back
      to snps,dw-apb-uart, instead of its own items list. Same schema, so
      I kept Rob's Acked-by.
    - The dts patches of v1 (3/4, 4/4) are left out. They go to the soc
      tree once the binding is applied.
    
    Supersedes v1: https://lore.kernel.org/r/20220324124402.3631379-1-daniel@0x0f.com/

 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba8..c24225a02d08f 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -64,6 +64,7 @@ properties:
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart
               - google,lga-uart
+              - mstar,msc313-uart
               - rockchip,px30-uart
               - rockchip,rk1808-uart
               - rockchip,rk3036-uart

base-commit: 0fc23d8d9db8e31249755a7954546703ae22b870
-- 
2.53.0


