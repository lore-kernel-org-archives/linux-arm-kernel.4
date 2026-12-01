Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9189606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 19:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tECZeKyB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DMjjh+fo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i/kH4wizIVHsvDdK12rN9ZJ889ceCkupyBGzpLSIC/g=; b=tECZeKyBAPF3riKSxlMa47I3Ni
	nBCKKSGpJbRjJnn48k/s9RmguhZyCQ10plu9T0FIzOKWbwchpM/ZmxkOv0jMn99pyxN/omDR00yAm
	C2weFdrapvcfoQvtIvtSV5GrQSY1VhdlhoMiDLpEWj7X62ShEOhVpu4ZCVLQJtygLVx3IVIK+h2DM
	qK38cgwwX5y5mHVivi70aIFlKqe0cI5ILKHSkd5PfqIDiujR50M3uNIOQTk9bJUl3JTCBrCDt/05u
	3UV8NTbU83QqMwamM12INXD893gifn3pQjcE+QDiU0G4wRaa1T/uTI/H9BbgN5MMHrJKo2QrqV7ZW
	JHED/yUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTHU-000000099hR-24k1;
	Tue, 01 Dec 2026 19:12:48 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTHP-000000099dX-3wrw
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 19:12:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 65ECD61B78;
	Tue,  1 Dec 2026 19:12:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152362;
	b=h+yXEwSMJ38HTdRsFXwpNYVa/EEKLTLQ4k1tGb6/Q9it2Vt2mPIkqyWIUJfQfYbH5CEG
	 FP7rMesurmgycWPYf8LVi8hx5cdjKQy+dYifCUHL4mXYmKC9T0bqbDb8lezM1RYW9HXiN
	 RTu+5WHHrsBCkKN3A5Yw5jDGu6qrJ7sKkzrLsiPSwuz42fhkhMYe9Mdw61nZPSegNOkzA
	 zrZxoxnWvxjIE2ei+hCFY4Q9tAxlrdEoKRdM2Glkd/UaoWESi/CslRbqsvX66N+G0Bwbh
	 TGBVgjjhjHcvGaxN59x3RuGICd0Z+yqZzvHdUfI/pKZDuOGh+dSj5q5bR8yotNdoN/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152362;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i/kH4wizIVHsvDdK12rN9ZJ889ceCkupyBGzpLSIC/g=;
	b=L2h8TcaDOhMjF8GmKDGuLVf2TyCYyci1N91AvE+QjEV/xeRJYDxVw3mVmILQy7jOpnyg
	 aRoEJlzJxEdce0KtvNrYNoRO6RPCkjnIECN+oY1hg08C/ywM6LlKv21v7y9Balwd/5vzw
	 7cTp+lMZEjYXtcPm/9poZ0/LMhi/dhbp8cbgsJ91ZkM1zejhYKdgwC3Cd0oe4cIP7AlGp
	 yKB8syyA1fGNmnMUchYsuZJJlkS/dYpN19U3UM4JCti6c6rYHjFjgxABj8dbo+7LH28LE
	 96Wb8DVdL+8KCiWyC4f6NNv+C8HzBx0MqkgXVT/LgHhoVY2JwI2kWOJ8bag5VFCKDxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8FA2B1F0092C;
	Tue,  1 Dec 2026 19:12:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152362;
	bh=i/kH4wizIVHsvDdK12rN9ZJ889ceCkupyBGzpLSIC/g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DMjjh+foNqJZrZ/SjpFsAplEFEyip5n2Ne+iIx62vyUDGAQOzvxPn8bQnMxcH+6/w
	 br4KDgiKazkUPr/BNjXc4Mk8M+VuN50Iurqctj1TijszSXBL03SD0c+8PS8NbFENaQ
	 RoeY3kH7yNhxVpGjLye8VH7ikWj8XC3ET5Nei6aWV+507//kwXKXRevHb0xvB16Wwg
	 sJOo9vJVNhuMWKzjxVHzH4n5qFHu9r1jd6p/pR+oNzzJx69+CMEN5+uc4vctbydhvB
	 zqXWVfOCgXAXuthGWhDLCmCSwbrog15XrZz3x3k/a5hnjxljgWMob7FQrTyBz4IT+z
	 bCOvOYra7Ta9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1F7314EF81;
	Tue,  1 Dec 2026 19:12:22 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 22:12:21 +0300
Subject: [PATCH v6 1/3] dt-bindings: rtc: Add Cortina Systems CS7542 RTC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-b4-cs7542-rtc-v6-1-6ada0a6f6e1b@gmail.com>
References: <20261201-b4-cs7542-rtc-v6-0-6ada0a6f6e1b@gmail.com>
In-Reply-To: <20261201-b4-cs7542-rtc-v6-0-6ada0a6f6e1b@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152341; l=1727;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=uefYUgcU8Uk0ZNi1HyTggFmWoFiBq6VGw+H9KW170ro=;
 b=E57PS+gAC0P2YwVamLCwg8XnepASt+LOqB+LRANJCQ5ognGqVkeyxL+UWAKHVxx9VpRJ8j6wU
 hCIPfcxc04SAWTq1Cp4JCSStjgeEHLY5lRiPOvpyawin7Lemy7g0XHX
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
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
Reply-To: filipp.dunsky@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the RTC register block and its optional alarm and periodic
interrupt lines. The initial driver supports the calendar without
requiring those interrupts.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/rtc/cortina,cs7542-rtc.yaml           | 48 ++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/Documentation/devicetree/bindings/rtc/cortina,cs7542-rtc.yaml b/Documentation/devicetree/bindings/rtc/cortina,cs7542-rtc.yaml
new file mode 100644
index 0000000000..8c2cc7ec9f
--- /dev/null
+++ b/Documentation/devicetree/bindings/rtc/cortina,cs7542-rtc.yaml
@@ -0,0 +1,48 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/rtc/cortina,cs7542-rtc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 real-time clock
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+allOf:
+  - $ref: rtc.yaml#
+
+properties:
+  compatible:
+    const: cortina,cs7542-rtc
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    items:
+      - description: Alarm interrupt
+      - description: Periodic interrupt
+
+  interrupt-names:
+    items:
+      - const: alarm
+      - const: periodic
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    rtc@f4920000 {
+        compatible = "cortina,cs7542-rtc";
+        reg = <0xf4920000 0x50>;
+        interrupts = <GIC_SPI 10 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 11 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "alarm", "periodic";
+    };

-- 
2.53.0



