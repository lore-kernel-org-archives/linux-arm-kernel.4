Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E3E606A689
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Toc3OnQg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZaBYWrY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4qAG93fjQbPFuEvTtfJ6q2BDCMupWVu0aZwdl2hb8nA=; b=Toc3OnQgisFGoxhYoVarzLwtUN
	HmjY5k0p88h9ZsXd6m2m4U2iyhBsNzbafoQDOhudzC/KoNeMQrHVIVvtX7a1VIXYYH/gkneof/p+Q
	7biN8kDxmFnmdNIwHlVWBiRb/H50S3/LUgTI+xGVHOyY8gkuQ+LyA5QlJkLxe3LHH816CQ8Yx6RR7
	lN0kgtSHAU33BIqLoN6lIrkqrRX5rnQ2y/AJx28piFm3nIC/LAoGz4DQWuTUBYX9xGD6DnDHbRNCf
	XUgfdt12um1AU/flfRYxT9IB9L+Z74SFSO4chfqxGb+8D4AFZ6ghPaqveaw9i0Ld5ylFBnsVC3fV8
	0i1PKBiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbclp-0000000EsMg-1KF9;
	Thu, 10 Dec 2026 11:57:09 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcli-0000000EsIQ-1otN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:57:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D9238627AE;
	Thu, 10 Dec 2026 11:57:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796903821;
	b=skPGxEMA6XmgdqBzVRtsof/eKnGn+ADz4oRg2NZeuivKpzIL+7uAD60/w+JFhKi1RjjQ
	 89HzaXuXxyrqzt/2i+Dfm7OXscF4TohO7zdVYMcbi4eF1qVSnl4qqMxjkT+954U69sm3s
	 wxFCKZBwUV5FRLTyuvJ6IemjW+EfdGqLS6CC2cgYBOQanfHxzMBsertblVUm0pwYRnVnC
	 YeqvZAau2q3igL+YTjv2KZFITvYvhZ99khtbSyYFzuejLC/6v2jnocWBbG740zEq/eId1
	 Fd0R49rc8KGlznligM19rpN+XdteQRCgOaz8Qu3DZLbinD/tc9yXVnDMTuidxQRucGw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903821;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4qAG93fjQbPFuEvTtfJ6q2BDCMupWVu0aZwdl2hb8nA=;
	b=iNfWp8iwGmwUVy7dupaw/jw6zltc2ptGDHeOLRWnj24kZ60uYyM/oQlxAs8rCHbTCWP/
	 NGPKh40Wpi9FgXb6UTnGxWzdLpBfoM91ota/rGJwAzldjQY482X5SYXvQUdVPxEN7ueXc
	 wjL0EKkzXtTvY76FFkn0hv6OXm4+xewfXrQM3R1w2ZBuGwtWIIi6rryxDps3f532abg7P
	 D+OWPXZk9uapy/Ej1A8S34EvN2Ie3nJZumOI5nFZD2w176XApLFk7ql9vJyUi+uQO1B6Z
	 TaMJcXno1Wu8grMick17PwvugRa4VQcUx/QMSWO+RJF6U7sktZw8ZFFIPqu0AdbgGnw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2037F1F00A24;
	Thu, 10 Dec 2026 11:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903821;
	bh=4qAG93fjQbPFuEvTtfJ6q2BDCMupWVu0aZwdl2hb8nA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oZaBYWrYL91zaxpwDO+z85j2nk8TKv0+AAb5dDPfgaqSoJrpVXCqCbYniKAiCgN4g
	 GgBiYa2RcI68HYDdahjnzVQ9h06qk2MugkNWLj46sy0yhBlBeSqc4HkO56b1JmIztc
	 +KcDsI5ZldqhYSEwQ/7zrRnGKRekD+bVM36i7E6KO6kFlW5t1wErdIjHLIHxmEfp3X
	 38w4XvWZpK4Tx+taXTxLiWd227C4/kqzrp7uhYXlKM6IPPNbXMXn+UY+/9p/8JVden
	 Hn085WlBnnwTdUAhEG0eefkV7a8pkEGW4JbDTzkw5vYysNJvxfUsF48v9tsLC+kwa3
	 fz2KlMrgm/C0g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A1ABE51FD5;
	Thu, 10 Dec 2026 11:56:59 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Date: Thu, 10 Dec 2026 13:56:46 +0200
Subject: [PATCH v2 2/7] dt-bindings: interrupt-controller: Add NXP S32N79
 MRU MSI controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-b4-s32n79-mru-msi-v2-2-1a6a67d990c8@oss.nxp.com>
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
To: Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
 Rob Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: echanude@redhat.com, aruizrui@redhat.com, Radu Rendec <radu@rendec.net>, 
 ghennadi.procopciuc@oss.nxp.com, clizzi@redhat.com, 
 NXP S32 Linux Team <s32@nxp.com>, linux-kernel@vger.kernel.org, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, linux-arm-kernel@lists.infradead.org, 
 eballetb@redhat.com, devicetree@vger.kernel.org, imx@lists.linux.dev
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796903817; l=4452;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=j4iHUClSyLzdRvZQ+NPx5onJ7XF9/kHbxpi1VY6zOIM=;
 b=/gtkPRLadYVuZhrEW0EWd9+YreCan3Ri7Ajj0nB1K+lQQJNrFraorbImIxbabGEOTo3ptqiV8
 BhU99BJ/9cmCtvkVv96thcT1UcXLX/0cImyjJGTP0TC3aooR5mjqIGV
X-Developer-Key: i=ghennadi.procopciuc@oss.nxp.com; a=ed25519;
 pk=hNLk4ZpONFOVJg3NdDWRU2LtaL+HBg4W2I1KU0+XBmo=
X-Endpoint-Received: by B4 Relay for
 ghennadi.procopciuc@oss.nxp.com/20261113 with auth_id=1509
X-Original-From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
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
Reply-To: ghennadi.procopciuc@oss.nxp.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

Add the binding for the Message Receive Unit (MRU) MSI controller found on
the NXP S32N79 SoC.

On S32N79, a hardware erratum prevents the MSI writes of the integrated
NETC endpoints from being translated by the GIC ITS. The MSIs of these
endpoints are therefore targeted at the mailboxes of MRU instances, and
the MRUs raise GIC SPIs on their behalf.

The node holds the MRU instances used for this, one child node per
instance. A child uses the nxp,s32n79-mru compatible with its own
register space, interrupt and clock, and the parent node defines its use
as an MSI frame. The children are not mailbox controllers, so they
must not have the #mbox-cells property.

All the frames form one MSI controller. The vectors of a PCI function
come from a single MSI parent domain, and that domain has to span all the
instances so that consecutive vectors land on different SPIs.

The MSI specifier is empty, because the MRU does not use the requester ID
of the device, so #msi-cells is required and must be 0.

Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
---
 .../interrupt-controller/nxp,s32n79-mru-msi.yaml   | 103 +++++++++++++++++++++
 1 file changed, 103 insertions(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/nxp,s32n79-mru-msi.yaml b/Documentation/devicetree/bindings/interrupt-controller/nxp,s32n79-mru-msi.yaml
new file mode 100644
index 000000000000..59b71d1f7a93
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/nxp,s32n79-mru-msi.yaml
@@ -0,0 +1,103 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interrupt-controller/nxp,s32n79-mru-msi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: NXP S32N79 Message Receive Unit (MRU) MSI controller
+
+maintainers:
+  - Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
+
+description: |
+  A set of Message Receive Unit (MRU) instances used as one MSI controller.
+  PCIe endpoints target the mailboxes of the instances with their MSI and
+  MSI-X writes. The S32N79 integrated NETC endpoints need it, because a
+  hardware erratum keeps their MSI writes from being translated by the GIC
+  ITS.
+
+  Each child node is an MRU instance used as an MSI frame. All the frames
+  form one MSI controller, so that the vectors of one PCI function can be
+  spread over the instances and therefore over different interrupts.
+
+allOf:
+  - $ref: /schemas/interrupt-controller/msi-controller.yaml#
+
+properties:
+  compatible:
+    const: nxp,s32n79-mru-msi
+
+  ranges: true
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+  msi-controller: true
+
+  "#msi-cells":
+    const: 0
+
+patternProperties:
+  "^mailbox@[0-9a-f]+$":
+    type: object
+    description:
+      An MRU instance used as an MSI frame. The first mailbox of each
+      channel is an MSI vector.
+    $ref: /schemas/mailbox/nxp,s32n79-mru.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      "#mbox-cells": false
+
+    required:
+      - interrupts
+
+required:
+  - compatible
+  - ranges
+  - "#address-cells"
+  - "#size-cells"
+  - msi-controller
+  - "#msi-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    msi-controller@40a40000 {
+        compatible = "nxp,s32n79-mru-msi";
+        ranges = <0x0 0x40a40000 0x1100000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        msi-controller;
+        #msi-cells = <0>;
+
+        mailbox@0 {
+            compatible = "nxp,s32n79-mru";
+            reg = <0x0 0x40000>;
+            interrupts = <GIC_SPI 705 IRQ_TYPE_LEVEL_HIGH>;
+            clocks = <&clks 0x10a>;
+            clock-names = "ipg";
+        };
+
+        mailbox@40000 {
+            compatible = "nxp,s32n79-mru";
+            reg = <0x40000 0x40000>;
+            interrupts = <GIC_SPI 706 IRQ_TYPE_LEVEL_HIGH>;
+            clocks = <&clks 0x10a>;
+            clock-names = "ipg";
+        };
+
+        mailbox@1000000 {
+            compatible = "nxp,s32n79-mru";
+            reg = <0x1000000 0x40000>;
+            interrupts = <GIC_SPI 735 IRQ_TYPE_LEVEL_HIGH>;
+            clocks = <&clks 0x12e>;
+            clock-names = "ipg";
+        };
+    };

-- 
2.43.0



