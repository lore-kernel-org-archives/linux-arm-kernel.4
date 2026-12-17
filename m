Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A94606A6A9
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 08:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FZG3/ep7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vrcbnrF6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uZLB88nlSmAuK9n4lAP2c+CPWQhHnh4A1ql/w0yJIO0=; b=FZG3/ep7AAgunT
	uTs3wOTfdhsJIfJcKr7ZpwamUjKuWlZm+zqzKIjl7BnwBt2j0qH5hFvLp3FghM7USNEmS24PA8xPR
	rx7wsG3+miLpIqdBD/Qw9HA6hK9OunsPiW8wLjmDHIbaVK1FFwcHzfbTOTnGvAV/WmHeS/KF9xdcR
	9ytkTbIItmBTeG9AR6cNMXnGDAIfs8vxbfoBndnyCMtkiFdHnBFQS95wUhLBVw4aILxKPznFuTla8
	GP2NSVySTO3ftWgnpYbP9tIyp+FqwzCyJwZsKYFqcGuGNTG0vRFrwW2SVHsEp/3ipuEbeFIk9e+px
	jbEZCi9JS0m4i93A89WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe72R-0000000G609-1U3R;
	Thu, 17 Dec 2026 08:40:35 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe72M-0000000G5wk-1gY1
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 08:40:33 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so5137405e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 00:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496828; x=1798101628; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uZLB88nlSmAuK9n4lAP2c+CPWQhHnh4A1ql/w0yJIO0=;
        b=vrcbnrF6bE3rpFkK9DsoYVgxHpg/F/hV9Hq5Bqq0udnCN/PpCWi5459DOvLUTxRUhd
         UxnHriom+/r156SKIf/RwQ7GbVt6C8yKOnftt17aYYNy75CHcmCKeM1+hZOzZquZ4/6H
         nmTTqTXxcoju/hj/TzQf7RlPf650TtbBGUSL2rcCRmr12pTblZqokvDAK6jPUJgNYaQr
         fVJ1C5vi8ro2OWmeUW2IYKAE0Uj+hyhAmL8bdsSIkzqhuJ6yeZYHZGqskbZLGBgdwYyg
         WUwTc1/0Pt3AMgtUEY/BvoA5NwRPvxCYPTNH/okF4bXnYEXqh09UIX2mSRaeBIu56kdf
         FwDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496828; x=1798101628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uZLB88nlSmAuK9n4lAP2c+CPWQhHnh4A1ql/w0yJIO0=;
        b=14MmYwpNX+UG+6f4YnGUajbhu0t5NYAUNjz53jMw/Z5TQ37HXN1GRpy2vw7+nKkVd2
         oZkgIROoaD661fmpyxpy8w5DPE9FgROjvjl6PLH6klgBHd6FEDgzVw2FwVMuL4LLCL67
         4bLrH6te3k4syNj9mJdu+lkGh+oTFAJ1+vaBgboDAbRw/tk38aAYYk9SYi9nfTNbxviL
         1U9zHFHvGvmaraUT3n1ccqGvu80EumhliwHMKtvOjfyJiXPfJJYgekZ9+h8i2tETphIF
         sQ7Bk5qAHb3PhIMwu5GPUsL7+OqP6yD7WKMK0SwjU/0F9t6Vcnn6STL5fkkuA+ERcFdi
         nHDA==
X-Forwarded-Encrypted: i=1; AL+hErE3KA5QYHQ0pbvqy34qYxwH9ke9qAhBBG1OHZd5TxWy9hW4WeGJXhX2qJE8EUW6z/2FAHROuDSphPcbK4rAV6Yo@lists.infradead.org
X-Gm-Message-State: AB4q+uGqGcUVXu5mysKOXwQBFcYLQB39yl04hWj2AhYe0ddAtGd2IuxV
	M4VxTIvGCFm/5zXJlsYDDzcHGZpj9WBn8enVahgn64MY8WkB+uygWCE+
X-Gm-Gg: AZFdTZe0BoibE6VMtRVeVkvMMft59zZKiPo6eempb0o4Hf9UWP9bnCQungqGfbYDcBj
	RMMiZClwFzDMs5QKHUoxmfTvyV+/PV+9ZFT1Dj68BXw115buVIgHsJsbme0yZWxoc7cEpjeNO4f
	CV2S4cMEaDkaO4iJZWOn2ubrvRHqzltbl4oKI+LFp+G0V+BoNDHT3kE8zswUy55YXYBP1fsiOm8
	TxNqUzQTUISsBRC9sMRycjYsisjXMgFE4JmHkAQFuPoLzdk90ZsHB/Mn3AkyR7U+oM/IdMR4qRG
	QdcKPn19avSaUcDyto1awcIWBXqIIXVrkopyKI/eLcK/ho6Z2AYA6b2BARiRSUch/DJYyFm2ZPD
	YkBb4oqyeh/7noAbpL64dO3hqd578FM9wEfw9rUBFnVNFADs5HWNWq6kSa/r2HHYGDNXuLEckfR
	EOHxCIrE7OMWkSPJi4iCb6jA/FChvxg0wYW29SyndnC48RbMjo1BDEYOj9MilUVcJt2e7HXtXGz
	35NPbN77Pv/ACXn2H7g1mybyAmvglkCClcBYg+Oa9j+f7bRbugB/L4MMP5rm+mMacK9cY6/J4Bq
	9rsDer0w/APL3vr7fQ6fZvzOGZl39au6mOSGLn47Gw9JZ5PLFcuQTYAgyLF4T+NxNM/HWpSJrQ=
	=
X-Received: by 2002:a05:600c:628c:b0:4bd:88e5:58aa with SMTP id 5b1f17b1804b1-4bd9e0badd5mr20249415e9.15.1797496828245;
        Thu, 17 Dec 2026 00:40:28 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:27 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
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
Subject: [PATCH 1/3] dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
Date: Thu, 17 Dec 2026 09:40:21 +0100
Message-ID: <20261217084023.1714215-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_004030_652732_3EB8A891 
X-CRM114-Status: GOOD (  10.75  )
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
UARTs that do not implement the CPR register: it reads 0. The driver
can't find the FIFO size and the features of these UARTs.

Add a compatible for them, so the driver can use fixed values. Keep
"snps,dw-apb-uart" as the fallback.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index f380cb0237a96..417f55bc0ecab 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun20i-d1-uart
               - ambarella,cv75-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
-- 
2.53.0


