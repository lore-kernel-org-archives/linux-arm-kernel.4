Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DD7606A336
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MU4oNAWz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5mWExVA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vZc16wKS7WV5aDm+9dsIG2Ew9ZUUhLQAoGjUw6RpXZ4=; b=MU4oNAWzrJ0LDoHube/ntWkpxC
	Y+qzr50VmYAp8R2Tb3c07xuRVHkJplafJsWTfTDLmPqtfi+Okcv1vWaupv9NH8/DoCtD2WZWt39sT
	eoHDWsO/3Spg4bTXM8SNmfvWuOArU1xnvYhipXCV/MkQM6GdZsi2eEWgiWP6vK8iTPduq3iGtc8uA
	/7d0bc0JXutbf+6mYN2kg2s3j6PYY3ovPCi/wlSB6Ut9dNeQ02TL8QeJvwK8fklG+TyQAJtEnA6Uj
	UwUUUdu40xk2ZHYA/bjQXnx7RwPdS6Yc0I0qOV0kwsvErZBTpcp1E6Ali/B0e7PzabCxW2UZYtpsN
	TnampycA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXvw-00000005deL-069C;
	Mon, 07 Dec 2026 12:35:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXvu-00000005dcb-0mqw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:35:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6272E62067;
	Mon,  7 Dec 2026 12:35:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796646905;
	b=yHblmBM+5AsNDrvgx7FPq8k+NZrxIDjwEPzA3bv0AsHWAXf5MQTJHrWTeqkMEv226vfH
	 8IP9ZPqE8bKvSVtIb/e5fSr1BpV1RNIyLcr/HShiAW0OYnAC9Tp/EHGsrsb6KqvfTtasU
	 N6OAZ4LOv7gBsms6jHb2QLvafY/L/wBdl6CQSQty2qtEV6HXXbNtkH7eqduZp4rWfd0Ge
	 O1kixdKJaw7mvZTFKk2i67mLFJiPZysiVrXsckcg0p4tzYiuzXU7Q7cTBzJ2O9eXrIpV7
	 3jA3KFt7mGEXWym9YahMKSeRNaO/mN/w9pZLov2auwLBlPfUTYmMgkcI/n+8uYvhM0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796646905;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vZc16wKS7WV5aDm+9dsIG2Ew9ZUUhLQAoGjUw6RpXZ4=;
	b=xUM32jTzwig9Rrxf3yHFQxSNm01vX458/IwJ1mUzicb6lfxqKrFifVX6Mw49QAAw6Z55
	 KqDaC0OSiyK9FYs5780Eoan5NQuB0Qtg9l7qpOX0o6m/4PG8WEafZ1Pl/d+nq4X+UGFgH
	 3UXZ7+eog0Z7AWg/N0MgUpIqMYjhirxaZqYikh5Zi10iv1AxjhThTk+sZsvDN87LW06RD
	 VVIhANbCuBrWJ0UZfCKxk75Sd0Q/MmMXB2O7lx6ZkbaYwvnydOsvpgzfOuQ636zjKN9za
	 XiyzfSRuGh5Lv6sW2mVpXIQcaeJ1746CaFdgIZc1psRMq6UFdXX5wv2yKfZqS0GKssA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E141D1F00A1F;
	Mon,  7 Dec 2026 12:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646905;
	bh=vZc16wKS7WV5aDm+9dsIG2Ew9ZUUhLQAoGjUw6RpXZ4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=c5mWExVA374viyLLYzFqea5aWsZ4ljTFnEjbVLhWQrWdRLpPCqV0kqBK44Md4s0EJ
	 mtXqOJF0iro4DRLrw1ttkV5bVy91KkfD1Seyp0VseEaXmIr2ehORy+yHOHLQKuW7Uc
	 ug1GZ22OXtrzJ/O56jb+1LVfM8DDKkSNecErBimfgbl4S/34wlDW26U12QVbLlfi4n
	 wrWrvM6bTOelWTfFFQv6UGwWv9uIReKoZ40hQxEMgKwn4Yn9xUHM3M9wJSDOcMROOo
	 591eQx0tZ2HAWNUAnhUp8g3Jp96KtTiOuanf+IG2qBRab2LwaefFfgTEZRQ19efNnn
	 ZvOb4NO6m2/SA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6FAE850CC7;
	Mon,  7 Dec 2026 12:35:00 +0000 (UTC)
From: Michael Reeves via B4 Relay <devnull+michael.reeves077.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 12:34:59 +0000
Subject: [PATCH v6 3/8] dt-bindings: input: apple: Add DockChannel HID
 transport
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-b4-apple-mtp-keyboard-v6-3-5981a5a9700d@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796646898; l=4146;
 i=michael.reeves077@gmail.com; s=20261107; h=from:subject:message-id;
 bh=VyzcIS0RWZQt8Ji32Zn0W2/M6bl2un9nGJAhBf7WpcM=;
 b=uD/EJ8tbznnB6tcB0B31NKMYcNQxvUvcvBcz7zZJ7Xk/Ypqpob2E41JwRoh1DmkE/tGYxCTS8
 b6lKgAZmK57AuFU3vvilM7t6CZeXT38dYAaFg3yveB7brkiRGmTQDOx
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

Apple internal keyboards and trackpads behind MTP are exposed through a
DockChannel HID transport.

Describe the transport's mailboxes, DART, and input properties, and
reference the common HID schema for hid-country-code. An optional
apple,has-stm property indicates shared device identifiers and serial
numbers are detectable via the attached trackpad hardware.

Reviewed-by: Neal Gompa <neal@gompa.dev>
Signed-off-by: Michael Reeves <michael.reeves077@gmail.com>
---
 .../input/apple,t8112-dockchannel-hid.yaml         | 90 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 91 insertions(+)

diff --git a/Documentation/devicetree/bindings/input/apple,t8112-dockchannel-hid.yaml b/Documentation/devicetree/bindings/input/apple,t8112-dockchannel-hid.yaml
new file mode 100644
index 000000000000..bc8a8d0b8c4f
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/apple,t8112-dockchannel-hid.yaml
@@ -0,0 +1,90 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/apple,t8112-dockchannel-hid.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple DockChannel HID Transport
+
+maintainers:
+  - Michael Reeves <michael.reeves077@gmail.com>
+
+description:
+  HID transport for keyboard and trackpad devices connected via the
+  DockChannel FIFO mailbox on Apple Silicon SoCs. The endpoint includes a
+  small RTKit coprocessor called MTP which must be booted before the HID
+  transport becomes available.
+
+allOf:
+  - $ref: hid.yaml#
+
+properties:
+  compatible:
+    oneOf:
+      - const: apple,t8112-dockchannel-hid
+      - items:
+          - enum:
+              - apple,t6020-dockchannel-hid
+              - apple,t6030-dockchannel-hid
+              - apple,t6031-dockchannel-hid
+              - apple,t8122-dockchannel-hid
+          - const: apple,t8112-dockchannel-hid
+
+  reg:
+    items:
+      - description: Coprocessor ASC registers
+      - description: Coprocessor SRAM/mailbox registers
+
+  reg-names:
+    items:
+      - const: asc
+      - const: sram
+
+  mboxes:
+    items:
+      - description: ASC mailbox used for RTKit control
+      - description: DockChannel FIFO mailbox used for HID packets
+
+  mbox-names:
+    items:
+      - const: asc
+      - const: dockchannel
+
+  iommus:
+    maxItems: 1
+
+  apple,has-stm:
+    type: boolean
+    description:
+      Specifies that the attached trackpad hardware provides STM device and
+      serial number query endpoints via MTP that must be ready before
+      registering HID devices. STM presence depends on the trackpad hardware
+      rather than the SoC or MTP coprocessor itself.
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - mboxes
+  - mbox-names
+  - iommus
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        hid@24e400000 {
+            compatible = "apple,t8112-dockchannel-hid";
+            reg = <0x2 0x4e400000 0x0 0x4000>,
+                  <0x2 0x4ec00000 0x0 0x100000>;
+            reg-names = "asc", "sram";
+            mboxes = <&mtp_mbox>, <&mtp_dockchannel>;
+            mbox-names = "asc", "dockchannel";
+            iommus = <&mtp_dart 1>;
+            apple,has-stm;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 0460fa60b458..cc44fbe5be9e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2713,6 +2713,7 @@ F:	Documentation/devicetree/bindings/gpio/apple,smc-gpio.yaml
 F:	Documentation/devicetree/bindings/gpu/apple,agx.yaml
 F:	Documentation/devicetree/bindings/hwmon/apple,smc-hwmon.yaml
 F:	Documentation/devicetree/bindings/i2c/apple,i2c.yaml
+F:	Documentation/devicetree/bindings/input/apple,t8112-dockchannel-hid.yaml
 F:	Documentation/devicetree/bindings/input/touchscreen/apple,z2-multitouch.yaml
 F:	Documentation/devicetree/bindings/interrupt-controller/apple,*
 F:	Documentation/devicetree/bindings/iommu/apple,dart.yaml

-- 
2.56.0



