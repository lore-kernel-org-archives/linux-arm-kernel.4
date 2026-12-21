Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E594606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 12:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K1Y7/gOI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/9VFXrY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qPpoSFLV1XaZuXzXUEVAGDrhDiZTEVQkAvgqcnQ5ie4=; b=K1Y7/gOI/uw/YZRIT8f2YCI1Lr
	epP5hlnte+8xFbCZeHFg/IrpChuUl0/z43jYJS+giMkLD9RQp72o8XCgDK7W6K5InO+nVnQZRM7sP
	cpKtqvplQ06JMzZyI+f38ZISKI/KLIIFb36DEKHNiI7HtUBc2B5V6oL0H0FAfJ0/PHyHMUTtCzTLS
	2xm1OlPvn3SC0u7hxKTryXNROmNd1wyjmgCffI4MNeBu5H8PXZTwJ2LEqK23gkYjknjugVqD0Rvyu
	UWW/Z/heZJv+nA+smkG8NGfToSysfNuoHw2U61E/P4pNXXis6PhjUgKPP3t429PtZfDPWG8g7M/c/
	xBRsWwqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc8J-00000007wJ1-1cmq;
	Mon, 21 Dec 2026 12:04:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc8A-00000007wHJ-1HVr;
	Mon, 21 Dec 2026 12:04:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BA16340DF3;
	Mon, 21 Dec 2026 12:04:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797854681;
	b=B0ThLA7+SIayWPpzmYQg2Onbo+ye+bwjC7lGjvZaNodDM3zru+hBVc340H8Sfdx4WyW4
	 /Kq5X1N8hYvHTxOl8EVWORXefZWboaKGXCpdXyECeqe38yRdJFLVTjZMqRVL3L0w9CHLl
	 Vxg8l3UNt6PG7E4zTJdRdHMo471gzs4/+zxozq2kqJ+towDPPlKsoDywbIrQ25JEsTB4j
	 Fd63wAW1ovVwiXB6/B2bqnfAcZx4dfxtOGLxYB1e3lJa6HtLU+HKZq8maP/6a7GF4FDA8
	 XUi1ROI+sJBGtS5ImWdF3y3eIzTYjFUpnJNcNtl11TE5YxTuBnq1CaMW/pGI/JmKM+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797854681;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qPpoSFLV1XaZuXzXUEVAGDrhDiZTEVQkAvgqcnQ5ie4=;
	b=oSgprfSxnMyxvUi3/5DOLVN+qJl3KKtzb91gu3SPKt1xBIPL4taDu9Go+uUctIZHKJv/
	 F5XuFus+HXH5VV7z9U/oR6xndY4jZyh5aKehQYE4Tm2jQW9CusMMia4wFipv8OxxjoPuR
	 DCasZFa3/OEypC7RLpgPyrJMA6z8JjaoOl8sTpFrhX1FHKycnsEPYKIon8MhwRdMFB249
	 kMemtRTjrqTgW/XGJljqUbt6DauTlkqmwFUj6Lkjoj58XS4V+sq61bXHGrYS1Ss1miWLo
	 +NCo5JMjWNreqAM6jG1nTYf8fMFUeGW4EIx+EBUxFrEE6GdFuRxvMtTjVj6jU/1nsQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 266B91F000D9;
	Mon, 21 Dec 2026 12:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797854681;
	bh=qPpoSFLV1XaZuXzXUEVAGDrhDiZTEVQkAvgqcnQ5ie4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=l/9VFXrY0HOxD2wGD1RKjdRsMtAPATSoK5PqcrF7zI+YyObn4g9ZFct8y9/6inNkw
	 0ZbMJj3VcflJaiBitn5j646NXCsrv+QmjymjwgaTj/I6JZATgc5sOvsD3kItpEZTnn
	 WHsx1lqcnnkCssJa0htsRbzrjxWEUCfNvghM0VDpDFTForQHqjpetr68PwtX6ep3wg
	 Ansi1+knD4P8s90i5qRzpWgO694wSFlXNR6N5rYIoEAgY4sdchTBG23KLP7qpIiawg
	 YlfKU1z3ZT7ijhG3WP4HNMfEzKPkyj4E5HqDZo5RmiJNEYZSsXd6UNG7Q29L9h+Aa4
	 vUn7K95oRqiVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7B36C56212;
	Mon, 21 Dec 2026 12:04:40 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 12:04:38 +0000
Subject: [PATCH] dt-bindings: rng: amlogic,meson-rng: Add Amlogic SC2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-sc2-rng-v1-1-e62de520b593@gmail.com>
X-B4-Tracking: v=1; b=H4sIANUVKWsC/yWMSw7CMAwFr1J5jSVi2vK5CmKRGKc1i4DigipVv
 TtJu5ynebOASVYxuDULZPmp6TsVcIcGePRpENRnYaAj9Y7IoTFhTgN2IV5O3HHs+QrF/mSJOm+
 l+2Nn+4aX8FTv1QjeBEP2icc61VBoMck84V53Z1jXPyebx06SAAAA
X-Change-ID: 20261221-sc2-rng-5bf83c5cf6c9
To: Olivia Mackall <olivia@selenic.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-crypto@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854679; l=1881;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=oV90oJNvxBad3POKILgWrYdDrLEgL0mMCedNl3VcRUQ=;
 b=asz1pxPM3H5q80m2qR+jnxZ7/Z1c1z0xIpEG9J98yHIsWEqx11Ymi7qYAJ0G35dWP5/yjDDZl
 fLysQJk+XDdDTLcH3A2aQMbEPNkspzQ/P0+gCE0fW4/4ok9f9pnSIXW
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: msingh2127@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mayank Raut <msingh2127@gmail.com>

The Amlogic SC2 (S905X4) hardware RNG works with the S4 driver's
status polling and data read sequence. Document amlogic,sc2-rng with
amlogic,meson-s4-rng as the fallback to select that implementation.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
The Amlogic SC2 (S905X4) is a sibling of the S4 (S905Y4/S805X2) with the
same peripheral register map for most blocks. Mainline has no SC2
support yet; this is part of a set of small series adding it, ending
with the SC2 SoC and Jio JMSC200A board device trees.

Testing: Built on next-20261217 with the combined SC2 series.
The revised device tree has not yet been booted on the board.
With the earlier SC2 compatible spelling and the same S4 fallback,
a 64-byte read from /dev/hwrng succeeded on a Jio JMSC200A.

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
builds, hardware tests and drafting these notes.
---
 Documentation/devicetree/bindings/rng/amlogic,meson-rng.yaml | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/rng/amlogic,meson-rng.yaml b/Documentation/devicetree/bindings/rng/amlogic,meson-rng.yaml
index f03b87e1b01c..63634074e78f 100644
--- a/Documentation/devicetree/bindings/rng/amlogic,meson-rng.yaml
+++ b/Documentation/devicetree/bindings/rng/amlogic,meson-rng.yaml
@@ -12,9 +12,13 @@ maintainers:
 
 properties:
   compatible:
-    enum:
-      - amlogic,meson-rng
-      - amlogic,meson-s4-rng
+    oneOf:
+      - enum:
+          - amlogic,meson-rng
+          - amlogic,meson-s4-rng
+      - items:
+          - const: amlogic,sc2-rng
+          - const: amlogic,meson-s4-rng
 
   reg:
     maxItems: 1

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261221-sc2-rng-5bf83c5cf6c9

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>



