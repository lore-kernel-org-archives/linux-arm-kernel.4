Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 781B060A2620
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rEA283in;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAUP6Nh+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=349uNc2Gje5AYMWtPHcOek3Z3gTwvUm3m74nB+KCe3Y=; b=rEA283in8WhHhI2XG3lbj42cBv
	1rQnCWD6lI7nJNGUIDzXj8Av4A2IqHwzTjwE8Ftl4YoOrrWFZx5fL3N2/vYz1Bb33Qjes2ukdOpsv
	EsJWXBwLTBOJ0Th56i2SGyf/OPB3oj6WcBJ11IuEbX+wR2rvPigi/uZzSaF7OVmUnDvZ4ElCVT2DS
	16QIHBg3/Ysg/V/syPXb9RF6uu2L5enFW4UBanzpuNSCRGsNQZfH7mL40meh84lg0l+kOFGjSaSO7
	oltqRtVpNPRMcEX/gsTq5FBI5EGsurOX5623wi0LBLD+u6tDpPOeMfgpCxPt9YWn0ywxrxpb9RNf9
	hrZwNhdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXvv-00000005ddl-2Pd3;
	Mon, 07 Dec 2026 12:35:07 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXvt-00000005dcK-3CCR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:35:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1B8F862064;
	Mon,  7 Dec 2026 12:35:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796646903;
	b=UphGPtAAOd9Pc4uOHCLvf4Mve0B95kPWu8q5wLmrm5vm3/O08uvAX9dO+GQNK7Jxw25V
	 hhNyWUGveieShSmfo3IoHpLQRLxXHL7OGa6dmOMeiZUCQtTHGJhEKyB4VtvA8Swx0zGfb
	 CfUbhMBVtItBMyuYwqnzALKC/c+lomD4pjYWA6I2qQ+yUIpuRQnVbxUvxpeMFwwgXP8mr
	 V5TFM4lQFPMcY2hxv9GEZR0bIQzcadHBxQlITjCNL2xc8GEm/UqnIdYf8bsQbWW7DXaw5
	 1gfXCJZ2LVA2wvNDOtsCTe3ud+k4dZnPhR0Z4ekPugocEWJ/qDn2Q00jN7FoYWjl6EQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796646903;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=349uNc2Gje5AYMWtPHcOek3Z3gTwvUm3m74nB+KCe3Y=;
	b=3Z604lV3TG1rOM+5yF0OoC4Hc0dFQofcQq082r3IMrGDRY+mGlCh8OV0WOvnH0KZ86e2
	 jKsO36gfoVUB+eNe1umHl1fGw1CAvuyV0A4REISV+dI8XhYWSeHdOwWPMzrcbIDBgJmrg
	 Ph+vTm8b9rklo1GNzFiSrveKWQuYp81qmb9VLDUcUZGnbjJyjxO96XVksC2/b8jiNJGCs
	 Je+r4JTVgwYhPEUMnUiQbdrkCfLqnY+bidUAKUgGQXKDYt97WPXeB411HFFWOAQ5sx9t1
	 J7RIXOif/rW1FlZLkvWJjoLA/4nRnTN1FZ4Z15iP2K3K5YIJeIe3RMDEwhTeUTV03kw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B5DA71F0093B;
	Mon,  7 Dec 2026 12:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646903;
	bh=349uNc2Gje5AYMWtPHcOek3Z3gTwvUm3m74nB+KCe3Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RAUP6Nh+bXkN0dM4k/cmUNaWqAGLeu+yBd2SmGRYmRrtlr/KjcdWBaGOYv9WyRq0j
	 R7HXLiPbP1rXJMcQuy0A5ebOZCilTkCyfPpObx+HxUwaskGDj7eydpGc58RescM4XQ
	 GEkUXpMrKV6s4HdCpxaIj6X8kdCC5cTpAAVRGt8hWjGcxYJMZMG2hZtHvcCgwJ8z6l
	 lVk33jnqv6C+Aovri4s2zBKfcX0AXEGBHGFPYxHvXSKGftw/ZlbV96k7hFlUyZXakP
	 V4XdbYMj9B1bv0R3AizBVky4nPYUKLn4BAzgE86+ZbBrCxM1yRtXqxxgHkWai14gpa
	 SLUkjKtTKglLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 42A9250CC3;
	Mon,  7 Dec 2026 12:35:00 +0000 (UTC)
From: Michael Reeves via B4 Relay <devnull+michael.reeves077.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 12:34:58 +0000
Subject: [PATCH v6 2/8] dt-bindings: input: Add common HID properties
 schema
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-b4-apple-mtp-keyboard-v6-2-5981a5a9700d@gmail.com>
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
In-Reply-To: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Neal Gompa <neal@gompa.dev>, Jassi Brar <jassisinghbrar@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
 Benjamin Tissoires <bentiss@kernel.org>, 
 Michael Reeves <michael.reeves077@gmail.com>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-input@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796646898; l=1236;
 i=michael.reeves077@gmail.com; s=20261107; h=from:subject:message-id;
 bh=t7EN1ZkYNdmIydhLSTbmDbmk4Hyh/Oh8fykuEQ0DL4U=;
 b=SnRyuTB3t6zBmJr/F/OkKdncQDfJTZAsnKPe6LXHOkD4RpjmTUSiHi3P6JKcmg1/zi3wPFUeB
 9rBeuCZ/ApuBA0PpnDm4CQQrxj+ffnj/hqa9+4w9OQkazIflDajNCLk
X-Developer-Key: i=michael.reeves077@gmail.com; a=ed25519;
 pk=ykwkLcuByJYb/cdLc2UuoYP03pIzwrscEZg30+4tJL8=
X-Endpoint-Received: by B4 Relay for michael.reeves077@gmail.com/20261107
 with auth_id=1442
X-Original-From: Michael Reeves <michael.reeves077@gmail.com>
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
Reply-To: michael.reeves077@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michael Reeves <michael.reeves077@gmail.com>

Add a shared schema for generic HID device properties, defining
hid-country-code to represent the USB HID bCountryCode value for
localized keyboard layouts.

Signed-off-by: Michael Reeves <michael.reeves077@gmail.com>
---
 Documentation/devicetree/bindings/input/hid.yaml | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/Documentation/devicetree/bindings/input/hid.yaml b/Documentation/devicetree/bindings/input/hid.yaml
new file mode 100644
index 000000000000..38a59e99e3cc
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/hid.yaml
@@ -0,0 +1,21 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/hid.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HID Devices Common Properties
+
+maintainers:
+  - Michael Reeves <michael.reeves077@gmail.com>
+
+properties:
+  hid-country-code:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    default: 0
+    maximum: 255
+    description:
+      USB HID country code (bCountryCode) for the keyboard layout variant.
+      The default value of 0 indicates a non-localized layout.
+
+additionalProperties: true

-- 
2.56.0



