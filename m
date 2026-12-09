Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E0E606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 19:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZlIRT1Qr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uxHUvFuA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:
	Subject:Date:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fPdXSsZPu2GJyKGW5Oulsi1SFPtWXt7r0XX9ZALhdss=; b=ZlIRT1QrwVypmoLr5Zl4HvBz++
	JmaydkGGrXrqqy4YwOYGnA3PEiv876s8qPEvb4n0EPYtpNhoQFGZIt+gKxVngtw4r+RgxC1zjZ7BV
	Go/6eu8EVDqc+Xe8nSV1crPRWqmzSa3TCuIKrrx3YokQR2wjcQMg/XG6v/rVgaS7O/+3k6mx9RZY4
	G1wEpLAgq6+11gyaUnSIEPnoqAg5CoA3fhu0QJDCljOLP5i8YhwiDT9nniR3XTtmmCkZrfEU4hekE
	dl6vqgzbnk8KF1xxk29zEQbkV1S9tYVoxHunk1roldJSiOOd+ZWTIUfPgMri8F8m7GwYtXpbnIMUw
	w+uiahwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBy-0000000D3zQ-0i6O;
	Wed, 09 Dec 2026 19:19:06 +0000
Received: from mail-lf1-x12c.google.com ([2a00:1450:4864:20::12c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBt-0000000D3rx-1SmE
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 19:19:03 +0000
Received: by mail-lf1-x12c.google.com with SMTP id 2adb3069b0e04-5c39f9b64c2so242769e87.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 11:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843939; x=1797448739; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fPdXSsZPu2GJyKGW5Oulsi1SFPtWXt7r0XX9ZALhdss=;
        b=uxHUvFuALcS3W7CA1n+yWSnZetQ5n2Q958tw5TXXD+15GhbEULvLj+h68U99WY1xIN
         kSiykftrlVHHSgH9ocousHnaQANOWE0jr7noZpinGbOthGd7/YwKoiRrgxRfuA4ITsPE
         tABvYNsBbRL7/4haOnKoitnb7VtRWRison2H0d6CH7gPt12gtDWHea8/XvoR90A2zOd3
         Dajth72TpjP/hC8KqaRUABMGzN7Db/BhMFNN5Tvz4bJORPmPvkwKTM1zfqWg6wrC40Td
         atXHzqcLiVSyE57JPvHJUt9zKqsD3vsFQItwLvlbvYgF14ITKvr2p6tOP3mZfGJzgs5m
         f+hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843939; x=1797448739;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fPdXSsZPu2GJyKGW5Oulsi1SFPtWXt7r0XX9ZALhdss=;
        b=CjgHY3k5RtIR92b5i7m24Wcr9TpfZjiZqz7MstgQcLmUypqrOeKeRzEO7uDmdkz0Fk
         1e/bPtS7IybAukc4rdGdfU8zIwL+DqixidMumfcQ1a1Re1pkvdq4FHZbWG8jTL5+zolV
         +xDJlO1Nx2vHBlTt9L4M7ZlhMxUkd1GsD0u3xE0nHtD/sJMWugjRLmhIDnsbUUvTX6x/
         41aDJL2rb4livI5qujiBD8x2Tzu1ZoSDlHGAk5LOREc6fqczwpAd4vUFwUKF9zm06OzJ
         i4n3N4UxBE2uFUO29b8hOvNp0lb4K6ZxOgoGE+Do8GSBO1eoJ9tUh7zvspd6aBLcgjwX
         njaQ==
X-Forwarded-Encrypted: i=1; AL+hErFJXzjErQcm+qqVwiAOTmDIfNc02k3uHHpscJG5tcozuKQWgHVJU4At82FOLqo08nn57bralMfVi5LOFbupZfS5@lists.infradead.org
X-Gm-Message-State: AB4q+uE7vyZJJVkJmxHwT/riyyRkiCDTOMRW+aTShf9VNTE8kvSRiKux
	xxNpJnNOMS15pLM5t1Em2qeovu4BJXBE4mvXSbiUj8UXyevOuAowTcGo
X-Gm-Gg: AZFdTZf3LQNfEvhUIVDELcwuQ798E3BqzhB162FTmxyHltxTZVUx7CCikSgLSBOQAKe
	rsgyD5g1iSHc+UO/p+Kh1UxrMPUbt81lo0cI3a5E2KoyB1d+urKqRr/N+vHylfROlk8C0Vh70hh
	7A+uyRMvw8Ud5yEpGvsLHGg8yrgpRb1HZSwv4ecjKhjwqMFadS2UfJmuXhye5os6dXRDzON5O/G
	umIcC8aLPCPpWjoVNQLfzyP6LqiGfhcbhWeD7aocSwQz38g40eDkxGBbriEg+WI0OxJy6Spd1ve
	O7jNmB+DU0PH8k7xJNd5Vn6Iy5lSqIV9W2FQqvPZVHuh4T5MVCwPquuLYu1/x/hy2LOOXku9eHc
	3Pj8V7//cL7kh1O51TknrGcWY02uB9s7LLPJcb6j+7FyVCNaijKJzCB9uuY5iA0gxoJ38nQPiSF
	1KD73F4Q6CKvXgoigUT0PUFJBKE9DtuwLZlV0x5nRT8mpyyfOxU+jV1TFBhHB1SOf3WLp2Azllw
	Ytlh8Qnp1LwAsH+XVj4iAMN5G4Il8jI3Ga9d4UxBhINX/AmEoaecsXFbM3u05tpXxWIoTMwNYKu
	AgpgPj6J1cE0IkbyQPgEPVc5efrtzbc/eaQreZs6g8erXleml5fWKSE=
X-Received: by 2002:a05:6512:2526:b0:5c3:a5d9:de6b with SMTP id 2adb3069b0e04-5c4218d25f5mr83671e87.10.1796843939132;
        Wed, 09 Dec 2026 11:18:59 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b46192f9sm734435e87.65.2026.12.09.11.18.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:58 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Olivia Mackall <olivia@selenic.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-crypto@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 22:16:11 +0300
Subject: [PATCH v3 1/3] dt-bindings: rng: Add Cortina Systems CS7542 TRNG
Message-ID: <20261209-cs75xx-trng-v3-1-e53888ee6ed0@gmail.com>
In-Reply-To: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
References: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_111901_436924_DC361E12 
X-CRM114-Status: GOOD (  12.24  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the Elliptic TRNG register block and its reference to the
shared global control syscon.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../bindings/rng/cortina,cs7542-trng.yaml     | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/rng/cortina,cs7542-trng.yaml

diff --git a/Documentation/devicetree/bindings/rng/cortina,cs7542-trng.yaml b/Documentation/devicetree/bindings/rng/cortina,cs7542-trng.yaml
new file mode 100644
index 000000000000..2a3890650eab
--- /dev/null
+++ b/Documentation/devicetree/bindings/rng/cortina,cs7542-trng.yaml
@@ -0,0 +1,43 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/rng/cortina,cs7542-trng.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 true random number generator
+
+description: |
+  The CS7542 A0 revision is affected by reseeding erratum 28891.
+  Hardware entropy reseeding requires the CS7542 A1 revision.
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+properties:
+  compatible:
+    const: cortina,cs7542-trng
+
+  reg:
+    maxItems: 1
+
+  cortina,syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Global control syscon containing the SoC identification register at
+      offset 0x00 and the scratch register at offset 0xc0.
+      Bit 5 is set before initializing the random number generator.
+
+required:
+  - compatible
+  - reg
+  - cortina,syscon
+
+additionalProperties: false
+
+examples:
+  - |
+    rng@f0600000 {
+        compatible = "cortina,cs7542-trng";
+        reg = <0xf0600000 0x20>;
+        cortina,syscon = <&global_control>;
+    };

