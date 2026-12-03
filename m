Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6666606A334
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 16:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NSl5Qyyw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aYgNw2Gf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zpqxs/FhvnPqTddpfWJduuC1QmSSIvdT4ZzWcB32FdE=; b=NSl5QyywcNbXD3
	tVDcEk+kuegrI9wUkOh5BTRQ/7HmjTl9wgYt4ELQh/56CMWrdr6fEUn94yN4u1tYyXpbqbUbQVvjN
	AQ9ZYLcsh7QBP4B3zMdcOtGZ73GT2siUOK7ZrsucI3rTeDJ/j81dhMelwyM5jxNkTh9uPWAxjS5jw
	MGGmaFMpWi0cdqlVNEoeGoWyIHUPPkoEnec2BpioPPP5GAfZnZJbHlWxt04J6xFxiJmH5XHHs95Fv
	D/tRizhpcXXD8v670QUn06gJF0AXKtMprROD/2WA72q5nFWTJE/V+HI9TFdThQZZ3J9ik02w5ZraN
	rbjD3fsyNzQE99RjSX+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9cJ-0000000FGhh-2CzO;
	Thu, 03 Dec 2026 16:25:07 +0000
Received: from mail-vk1-xa2b.google.com ([2607:f8b0:4864:20::a2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9cH-0000000FGgI-0ydf
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 16:25:06 +0000
Received: by mail-vk1-xa2b.google.com with SMTP id 71dfb90a1353d-5edf97136aaso8528983e0c.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 08:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315101; x=1796919901; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zpqxs/FhvnPqTddpfWJduuC1QmSSIvdT4ZzWcB32FdE=;
        b=aYgNw2GffOPmeul34BHSC/SqtKgWgJXQOsKxKKvH73cvypgTsKfl1PV+2kJMZbl7Oc
         6HgGgNANspS5O3HhBrMStksDwHqnu8a7YiAPZyDp4rYhXzmfRT36mCrHbHHOVEODVc/c
         24a//9Q3JfSCoYfKyPmS6dfgOWN53fgWdoXaDdXGUZXfPf1oM2XO3fxouT1wF7cVmTVk
         zJCexc/Z1ZoTomi/CQt5wXfLffubqVNlf9Ycb/pF7UkdW6a3h44igSvvlryHgxdWLDO+
         DqDdUGZpw9TT9wuGm+Gf6Rvelcj+5TXWz+q4sSZ8753VwZDr1qtiIpZ7H2kKwyrvvRTm
         L+mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315101; x=1796919901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zpqxs/FhvnPqTddpfWJduuC1QmSSIvdT4ZzWcB32FdE=;
        b=Us54bnGwkgUkS7tsDKEmdK/wV4ivnxAiqPIZ/TpGgBFay+T1tjAHpYi6VXyl2QQoNF
         zLzglDLb+BIwHZO0kBIQ+8rsrMj8GiWxJJg2g11Jh9olagoBf3kLLZGmBhVEM6exfQJ0
         hKgmM6+TDeQfx0Bs/adiHU8NUmPyik7nmptxK8diWO+z6mC7KwjaMWcmqlsAHcGySg0W
         0x7ppw7GOkiXcEEif+bKN4zwV1wMNz76VEJ8HzzmzaGvnHzQ4/ZHAbSYQFHbHTkiean2
         1AQ7CxkHRDWDIhYvKXHg3iuwwWOitx7P7GPQtvPUwmhfMW839CpEi4QGKL4SztJp5Ce8
         tGRA==
X-Forwarded-Encrypted: i=1; AL+hErGQCU6R9vF0uZvgJoRgOK52wNYcmQvPiH8H5D+MDHGeQLF+5Mx2zEbt1q5TQLiX6AhS153aNytx/nSOTom89qug@lists.infradead.org
X-Gm-Message-State: APuU4Z+XgUhcFeWvgBfUECtm4I3j3qJig3oj5CvTZ9ayRjJ60WkuTOjO
	w3Atwn4lOyIC1DaULrpFFBdlRvUAkFWqq9kW2b10TBbTuwUGOaQAhVRTz/14mg==
X-Gm-Gg: AZFdTZcttsDjlFipYIJid9gZsNRGKxAxzxDYHezabZ73PGJq4wfwArjLn2dOX8vQmtV
	iBAZuPKpGZl9KKdAi8Tn02PfGrshVv/lyysnwExF36TWSU6aekIDXWLCVh6nCyyw9J3QfLCOlRR
	R8tXMUSOPFp9c/dcroihzJV5PTUKMky0NHs2nLx+2YkxGTQEX17Tx+MHJtxX4X01HplUEY9+5H3
	NOrk2I4v3KIQFCkbPC6um7/BezrEyq9GA71stNcP3QwNnes7rsErrXvpclbDo+oDMvAYWngwMR0
	U37KfmweLsJ3wwzjGHcnvo6ZWNyKVv2ISa6Qe/rhalwuEaIg8aX6y5N3vb1xbG2wD9/HUUjaCrx
	98tdoaYmj2LXmEbjwYIzx2Wu+HY959hMk3mm5i8L8d1QnxrnSl305PxiQQez0cI8RHxn+J3qHt4
	PORkKBBKTLfLlxvvc5MxSI/0RqI4ZvC52Q441TrB+YHlFrpGRzjYm/nGmR6yWC5xcym32iwPc5f
	IiiIZyMRJNNBRuFqhLyjANFIme/maiNaDKTYJVCGQ43rUd2l5MuFpQeC7/5Rsid7DULCAdt2Paq
	3IDQuX25pPk4LRSrw5Cz9vjTKPL1nSaNpU/01EtFZAo2LNdKvdULdXpORNZOZIw9pWaN/eI0+oe
	Ixx2M
X-Received: by 2002:a05:6122:d9e:b0:5f0:1733:a93e with SMTP id 71dfb90a1353d-5f01733b1d3mr1046910e0c.23.1796315101372;
        Thu, 03 Dec 2026 08:25:01 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5eff2c9b4c5sm10287193e0c.10.2026.12.03.08.24.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:25:01 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Daniel Golle <daniel@makrotopia.org>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v7 1/5] dt-bindings: arm: sunxi: document Radxa Cubie A7A, A7S and A7Z
Date: Thu,  3 Dec 2026 11:24:58 -0500
Message-ID: <20261203-a733-cubie-a7s-dt-v7-1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_082505_281109_507B9FEA 
X-CRM114-Status: GOOD (  10.31  )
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

The Radxa Cubie A7A, A7S and A7Z are single board computers based on
the Allwinner A733 SoC.

Add their board compatibles to the Allwinner platform binding.

Link: https://lore.kernel.org/r/20261111134919.90264-2-vinicius.eduardo.pedrosa@gmail.com
Co-developed-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
Signed-off-by: Enzo Adriano <enzo.adriano.code@gmail.com>
---
Changes in v7:
- Use one items list with an enum for the three boards, as requested.
- Rewrite the commit message without the vendor link and add Andre's
  Reviewed-by, which was conditional on that.

 Documentation/devicetree/bindings/arm/sunxi.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documentation/devicetree/bindings/arm/sunxi.yaml
index 7da84e2de748..cd97a0886dee 100644
--- a/Documentation/devicetree/bindings/arm/sunxi.yaml
+++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
@@ -857,6 +857,14 @@ properties:
           - const: radxa,cubie-a5e
           - const: allwinner,sun55i-a527
 
+      - description: Radxa Cubie A7A, A7S and A7Z
+        items:
+          - enum:
+              - radxa,cubie-a7a
+              - radxa,cubie-a7s
+              - radxa,cubie-a7z
+          - const: allwinner,sun60i-a733
+
       - description: Remix Mini PC
         items:
           - const: jide,remix-mini-pc
-- 
2.53.0


