Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6248F606A680
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 15:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oYEhmrXL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q49srKAW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7JEdkCxyc3zomNz36rcMJyw9UoUjsDZ0PSkwYCcMKLs=; b=oYEhmrXLs4SNkz
	q7wPdqNaYklThprVO8ESQ/P6QNxOViMPqcRA7klyd/Z2XWfD/dlzvHCwQIv2n8LkxzFPFEpyk7Jxh
	vRP5vMZA6pEf/pAzd+nqr5ZZ8Aki2RQ1F2CLI9oY+q/uRML7ilUAa5cUieuZqVJbuUFG2CW3ceOdq
	3T4swS7IvegHCt7cwnR0I7RhpTHMWXvAoOF1JSjUUtKsRUSs2+dev8Om8VvxIbuX1qUVp3ia7kt3R
	aQZbMNHGT/PZXNtYKLl0/CUZfdlihWDmTYIt3LCaATN6WgaViufpTscLm0xSrJojXsW3bq529AR4t
	PBx67bx/3S5UMXc1/oOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewlg-000000054DE-00Js;
	Sat, 19 Dec 2026 15:54:44 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewlW-0000000549t-0fa3
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 15:54:37 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-cd69954c755so2200818a12.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 07:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695673; x=1798300473; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7JEdkCxyc3zomNz36rcMJyw9UoUjsDZ0PSkwYCcMKLs=;
        b=q49srKAWuKRHYLx+3RgpPyPLWjAYibvziXw3Rrvr6zj51QwHey1q9H3ZRvY/QDYRNy
         Zh79lcVs/bDRcsAiwJm3HgxxlpbfTkBG70W5ThVgvlqE+Kacl/VzxJm6/UPto08Gkrgb
         o2mq15iiO1iG3kHg9r6KNPoRL5P6zqwEfWaOz9dm7PWJbG7N0XBOPskGxZ8BD+v19F93
         6jBWDMgLrVnNBv+lnjwFidvUxPSUe06rEqy8fBXJT0CDQEcEIoC2wDYuw+J33u4xI7/v
         G4543CnAkcBaV5VdCr4lLkZFa/n+WMYiUQz0WuxvOi3IJW42wWiIybFnD0aun+0HII67
         uOfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695673; x=1798300473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7JEdkCxyc3zomNz36rcMJyw9UoUjsDZ0PSkwYCcMKLs=;
        b=rZRIXDZUBF5eT/BfTKOZo+FFEJ0752OxcBz+g7LqlqbXYFLuwMEG7X7sYrKQqWO803
         Yz97yYLBJdz5V8bEWtTs6W2e82PZzMS56YXIXcE4chI2nvake5jDZkUhZaeeDDjoMAcm
         HVKHM47Gtxm3MDhDD3bxTRs4klOhNzolm1E0cfiv3WDuMw2oeS/2atHIbqtorRABwwoZ
         2FKHAW7mcPG8jZAq79w0hAK9i5nOhZJ+55VYCPFNR5EXb3fCcWTPq6S5GEmKwWS0WEBU
         5lzbIu1SrPjI1dOMnEfepEIMGSr/fsuIgbqswWhKmV+sKPkPC4p4UjLxnDENRXQzTBsS
         uPZA==
X-Forwarded-Encrypted: i=1; AL+hErHpf+Pb0vVr8p5OyQOeJ03lrzlHEMlywBoeuMi7sj1Oy3lIDEEPZmQyr7eaFf8cqxqBrFhnhuqQwwpqtknf8kvG@lists.infradead.org
X-Gm-Message-State: AB4q+uHbkd6JoGB/auX+t+G+NXYGHxUXYFP/tdrEzyMlx83agBW49yB0
	UYvI20Kx5A2tv+W4jGgHMc9UW+S0polU8aPlZN/ROy0u3SP9MA03DKhS
X-Gm-Gg: AZFdTZe13aVkh7t/89adaj+ocJ1qn56KTV8vndU7KsfGvOHVfyEHqMbs1W+64ZEcIeH
	WUkkYwqlDCUTy5w9g/4Iu01ca4HE6H8YpssfUC2g/rZt1dUydsYWEmnTxGQkfomc/Mg8pM1fWh4
	PaNOboNBdaLr9ICOpkHDS0azsSvVgiqmB37KdcaxC/i5E5qVDiUzaBp8NF52tSTtF6xcDq757Cj
	E+X93KRbFze07JA2QxjGcwMD0k7y0NO2JTREkx7h0OWNA9a0zlD6GSYPLga4crb+rma+dog04sK
	3YOOUWmhD5PGyx9wa4ryz2KujOzNTXv7eU/IB85HLv0RWSVmtKw4KgfHWj3jLtgtRsbeYTgynD6
	5UBKRWpyjVVkZVfA+F1FylAH3uSWSYWBvMyxZ7gD3s2un98Sesi24QMAVB8fz2RSQK/EuiTt+f0
	F2IvtUq2TIRfdsfc1rIsV4UxTKDNkV+fCYR7EnzuAImtGf/6mLuQbwyrmahBJDw29bR6/tPNwlG
	MF6v7PFGfpe+IfB6uzEjIhccvrY3H3mIOJ0GbcjKzyDbbTQPCJ/zLR+WWVNeMHCOFquNDM0S/bu
	tZuFA8+ozY0MQVdmPLBPH0SaYjMt3idOFtBONKn44pIotRTQhIpHSdu/Nk8=
X-Received: by 2002:a17:90b:510c:b0:3b9:b5cf:2ce0 with SMTP id 98e67ed59e1d1-3b9b690ee01mr1696259a91.36.1797695673189;
        Sat, 19 Dec 2026 07:54:33 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:32 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	soc@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/7] dt-bindings: vendor-prefixes: add phytium
Date: Sat, 19 Dec 2026 23:53:59 +0800
Message-ID: <20261219155405.37268-2-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219155405.37268-1-idleassetsd@gmail.com>
References: <20261219155405.37268-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_075434_240177_C005FF53 
X-CRM114-Status: UNSURE (   9.91  )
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

Add the vendor prefix for Phytium Technology Co., Ltd.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..374568acb2c7 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1331,6 +1331,8 @@ patternProperties:
     description: Phontech
   "^phytec,.*":
     description: PHYTEC Messtechnik GmbH
+  "^phytium,.*":
+    description: Phytium Technology Co., Ltd.
   "^picochip,.*":
     description: Picochip Ltd
   "^pine64,.*":
-- 
2.54.0 (Apple Git-157)


