Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DC7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VrS4PZHh;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ogxstncm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cuhpVQeuiUzHm8sIS9eZYiL0zQ2v7tUcxa7iCGkM7pA=; b=VrS4PZHhu3sjr5
	QFwW6Kx8lOlIQMt1nNYET03AF76WWyF/CGkXrA7Sj4AFlbGKibGYsiOMaDrg8bE4Rgfqto/ylfaN7
	1SkoTTmV0jMg/xSWJ/K4lbBIsHwjyCI43TIjIiKbJLpaDbkwLdNsmoKXYYT+tPY7BwtfLzKzX6UZY
	bFh/bijsDgrKLKDMEKvWaD+AZt/WLb5mfpaMaZB6z4Sy1yxH4m5DjEXwUo4ZxyktQXiHB7UHprLf1
	WLC/lSf+6CA9Yvfp68lhUljuBJGn1PBay0IHI9mSg7KQBrJyaeMaEBJOZARj3Zh/H8EgmX0BBeUO/
	Iu6lCtRtaZzcAmsmwPmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUZ0-000000051Ld-2ypg;
	Mon, 07 Dec 2026 08:59:14 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUYw-000000051KA-0Zzc
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 08:59:11 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so21850135e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 00:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1796633948; x=1797238748; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cuhpVQeuiUzHm8sIS9eZYiL0zQ2v7tUcxa7iCGkM7pA=;
        b=ogxstncmOUisb3SOEBe1UlN9WQGUmTYgqTDtjYj/LxbwTdFaPZf3NhUFJUkIrAMVQk
         I3sHa7xRx4DZnU+6QRkD9w6cKAqNa4JsUfQ4f6rBFwqvxcbshPabK2wFh0WQNQ6XIZj3
         1w7LwO0s3CjteNleTE1T43mk9HPxqAJz2jDGz3b91XOf4vZRv6ftk0NIbTmE26VUBZlk
         MKmlsencJ0kfLJU0M/Kl5nkXF4vzwYU6rDBUEYXuK1NILhccoZawPhW1gHqfQsgyo34M
         0MUNYFUfIIZJEVWYo+7wzdzgwaAQ++W+1+HQ8hZc1FUR+YiCZ28ruR+1BqnHcwXzMgl7
         Ti7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633948; x=1797238748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cuhpVQeuiUzHm8sIS9eZYiL0zQ2v7tUcxa7iCGkM7pA=;
        b=GpaO3mgCvvyNP9tFu8nTKVd33LxhgCobpm8vLBhAWSh5pdrERsxx93+2C0GetTL7Ru
         ZGjz7EUXHoOS3twpwYQju9fju0+AG8f3wmVVvSMQJoRnBB3tLDpL3tSwuaN9J4D+nbHl
         xeBT2uTFvvR6ioFS+jICgBJ75UwYNRwiCKTJbYJZWTLznjC7JURUhrolI6Lf6WjItJs9
         vdgAGpGVBDXrDO8KeI7ztrklQ/UWbmXaPVIVGQGobaWrUi/YcdiSS4/kVKnLLSWr0fPb
         FL5syDLBL/7KrPTrPOcRFnWy3jC+RXX69dktpjkB7eEkguE/JRHKw6OoznPIpIDoStrV
         Ww7A==
X-Forwarded-Encrypted: i=1; AL+hErEoPX+kBaSd3oFJkBMsKRHdYAcZmvd8L58dc2fJKtQnOiWjGmCJxjsJVwYEfDDVq60eABEWR2dMGrRCjEQP+44K@lists.infradead.org
X-Gm-Message-State: APuU4Z/4zBACCuifZvmLcXhPiBndJ1bxCiHhwv70PwiodqV1QVSkgBx/
	9bkZWamEhmp1Ka3WdcFJ9gDe2wA8790NhFp+3w59i3/d+OXGUcUIcBl5/19OaKl/c+b8OWVjkIB
	/oGH/SpM=
X-Gm-Gg: AZFdTZf1BG/M6wyTk7FXPOKiZyI7f/I8lBiBi8viUQiP8YRm9RXND4N2tmH+pWtRfMx
	onfrhFEa6yAKx3evxs8Tkvu18hcIdksZLHls72x52/uImKeeFwilfDAL3CfePCj7U21GLPY40/2
	ZqCLNo/BHrZXc8kWtQiJTJCNElYbO82EC36kbznN8Vtu+FIS7Zeq4a3Hwd5ajx5ud5OfhmzEEs4
	wbUJPpcGNMhce5KfRJeXDFiiB0k4jV6THt9j/9e4hwdsUVOgCQQ28I6qTpAioRo+F/e/00S/io4
	SUKGBxtMV4fSP7voLa28bqC1yR4yOXt/b810aLyjSZKpuo/jgq5XpfdvgVkdwmRcjO8wAr98D9A
	xTtBi+/+XA0GlmxrfAc+2fOs+rJKptIL9wFj4bxnN4ef9xatjmaAktc04KOcVsminN8mY04XBgg
	XJwE1urAm6iCxyMQwPpcDVafBN+KKM7aorJyBaQG56pqgaVfd4A5NfZ6Yo+1Q5QEsSXjV/OIslb
	LG+u0anGL7SaNZsQj8IEYDg7kYw92nF5e6M+aVxOpP9xLe8Cn09IT7xsaB51bD0LultXOYBmNfH
	u5ckuZSN5hTWhSuQwS/rCe66grGJYR4B2mOnrRao9npP5EaE0xXmSSY+SINr
X-Received: by 2002:a05:600c:3e17:b0:4bb:679a:86ee with SMTP id 5b1f17b1804b1-4bbeb8ecbf2mr186850935e9.29.1796633948359;
        Mon, 07 Dec 2026 00:59:08 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm22505161f8f.54.2026.12.07.00.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:07 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	soc@kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Andrew Gaylard <ag@ffroot.co.za>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v6 1/6] dt-bindings: vendor-prefixes: Add Tibbo
Date: Mon,  7 Dec 2026 10:58:43 +0200
Message-ID: <20261207085848.397481-2-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207085848.397481-1-ag@ffroot.co.za>
References: <20261207085848.397481-1-ag@ffroot.co.za>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_005910_202186_5BA7A730 
X-CRM114-Status: UNSURE (   9.53  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the vendor prefix for Tibbo Technology, the LTPP3G2 board manufacturer.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index a75a0130c4c7..26bad6a49701 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1774,6 +1774,8 @@ patternProperties:
     description: Texas Instruments
   "^tianma,.*":
     description: Tianma Micro-electronics Co., Ltd.
+  "^tibbo,.*":
+    description: Tibbo Technology Inc.
   "^tlm,.*":
     description: Trusted Logic Mobility
   "^tmt,.*":
-- 
2.53.0


