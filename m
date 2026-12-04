Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C59606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 00:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VOefibtW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uQYe6+xr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jCvfM6nPYuU4Q28fIRg0sTmV/szyS3vJZwAuo4DMT7M=; b=VOefibtWBYzI4+
	CJPnGMoLMTbtWk6KSipN66KGlcN8za80MMqU/nu4RvVuGhTlSVRA2Hm48b6c/t8cmNOpX0fIT8Sv9
	wZ+MAKxfD+9rhFf7t9l5/jHIt0mKni/GndL/QmdJk/c4g3CBoZXaL6NI85/c6eEiAz7WYI3tE+ISF
	uTeFYeG6XZH2eSLDMHNOSVpTku8zhBelaYJajWJBVYR3/ajanYCnr4iDR8p6OCvtCLFbBJgdgwExW
	wZngmOZG/9wkMYuAeq4sOrNNeCE/cXWB/Wmd20q5BJo0eKLye4fTDfbCyjUKZm9iLQE54e5XpZCZi
	1UTxH395ZfJn93xka9SA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHeP-0000000GIAg-1W2g;
	Fri, 04 Dec 2026 00:59:49 +0000
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHeM-0000000GI9T-0vXs
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 00:59:47 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-cdebab6fdb3so210917a12.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 16:59:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345985; x=1796950785; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jCvfM6nPYuU4Q28fIRg0sTmV/szyS3vJZwAuo4DMT7M=;
        b=uQYe6+xr0LGo9beTd5KiXagpmLk5pjd/BcLVRhqXsLSmUzo2ZoaMW41DUZOkTRmuDQ
         LX95rebu1GLZ29t6Oqb2HsilQ7NKxc4qRywtXrtVWWKpCvFGLIhTmI3RtBCYas9xUiPt
         AvMQEPguzAoWZvS95bSXUwap/qi214ZHjQHY0Thk4vC7UD3yCeHZKYuUS5OcLVSxmvdg
         y7LGbIh/jTrnYiRoYvGtu+Ot5Q3srDn5L9JE1CESOHWyiF1g3fsqeC8Q6SncuAvF57sh
         uqYtpDdB2aZTr8WtVloQ7gC7ZnVX9A+DNVsxbnrY1gwNWjZStJz5iUL2GDjWz9bJqvqi
         sB4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345985; x=1796950785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jCvfM6nPYuU4Q28fIRg0sTmV/szyS3vJZwAuo4DMT7M=;
        b=nFnSwUxdmkHWAembBhIABKbw2UqQgOB+jGO9YTMwbsv9TAGtJ1CCNtniEHkbAWB90A
         W7mhCWSLP/R/+MjUA849H44rNHuZTI1cLAnBPZs3YONRH1fhZE7SPKCVN7exQVLtqoN2
         YX1BoTQKQ2BFQRl3awDkHBlKPMjXwVYA1+tzlMqeXTN1EFtoA8s14wCdHXx4GHLKrBXI
         ESGA4mQpvoo5NHGsUK+rY5HYjYK13JCgDgVoCUlCz1d5PsxwgOO6ZWPF4LjGmf8CLvAp
         eeZ/mjHnAP8rjOHZYTY/IspF8QJRd8Ni5JpKW79cKJkzwXqJOClCvlR1W5afOEqiA5e/
         oTQQ==
X-Forwarded-Encrypted: i=1; AL+hErGJk611aJXZBbukZ6undMyTRzU7X6OdImyMwm7QceccKTHcHkQNnN2JBNMEq/2mzvxAKOg1xsKhrcLkBnJGIa+z@lists.infradead.org
X-Gm-Message-State: APuU4Z+utcL4f3NJIW4n2s2v1e+XFXR35JkEG3A1OTPL1Mn7pRJ8HNs2
	+pE6A5YLzJt5kTqJU5WH/w3KglrM5J4PjnsedgSgUZuOHxXzZsgiwUh8
X-Gm-Gg: AZFdTZclSGhbG79FAm60K4T6cEkAC5l6ZCShDIpJljGKY5sOZgfREoJSUFUYQzJN0x/
	vOfbAvE1qv0zatIIoABFSjGfkMN1Ly0HPOJBpF1DCtOeDlkw/LQ+1m9hkCm3aOdrxzZVDruyd82
	z7/6dVClk1EQry3fmlqP8JuJ6Z7TciA9wEkGwP8I43Mm8bFSI2GUYJTc12gdGIBUr8XccWCYol1
	oX7noO6mCO3hJngjgQOHavAgInpKfbaQ9EGlxaagszk+S6qiaqZ1/PcKqXAiodTOKRM7XYqA7S4
	3WyZONz0XBqgV3Rsy+v3hQloTuuoIs/1G+7Wt6Dr/18I19RHAKqLZMuH8cbTuVH5VFruHXsbAzG
	UXaYx2YLSkdhU9MCdO4tl32WrYDi4apFCGGU7n9c9D2ZOSvyD9DiWkoJaXM+JUa2qJmbCEDHBjU
	CwCOs47U7RKYw5LM3QfQGQCQpkgTRlc5f/rG1HWRY8/LM/AtNyCb6bA9A/mw1AygR06UaEV46H4
	1j2i0DGeXyP7mLr/diC+XTAlA5JqVM9udIoeuU0TXleqq1CUxJCF6WJW5rN9YmmqsWOcjM2LuUR
	cL6r1OxpwQO15LKbbjkhBUUn4MrZ9dwK8mwzxA==
X-Received: by 2002:a17:903:2a8b:b0:2f1:9d4e:15ec with SMTP id d9443c01a7336-2f1ba139cddmr2751035ad.41.1796345985381;
        Thu, 03 Dec 2026 16:59:45 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:44 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v3 4/9] dt-bindings: arm: add Phytium PE2204 platforms
Date: Fri,  4 Dec 2026 08:59:00 +0800
Message-ID: <20261204005905.29740-5-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_165946_261253_2AB85882 
X-CRM114-Status: GOOD (  12.27  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the top-level board and SoC compatible strings for Phytium
PE2204 platforms, starting with the Phytium Pi V2.1 (4 GiB) single-board
computer.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 .../devicetree/bindings/arm/phytium.yaml      | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml

diff --git a/Documentation/devicetree/bindings/arm/phytium.yaml b/Documentation/devicetree/bindings/arm/phytium.yaml
new file mode 100644
index 0000000000..a66b9b52c5
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/phytium.yaml
@@ -0,0 +1,24 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/phytium.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Phytium Platforms
+
+maintainers:
+  - Harry Bit <idleassetsd@gmail.com>
+
+properties:
+  $nodename:
+    const: "/"
+  compatible:
+    oneOf:
+      - description: Phytium PE2204 based boards
+        items:
+          - enum:
+              - phytium,pe2204-phytiumpi-v2
+          - const: phytium,pe2204
+
+additionalProperties: true
+...
-- 
2.47.3


