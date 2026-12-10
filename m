Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1009160A260C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oVO7SbCV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XAu8+UJy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C/tdVmhp69UQRrsvw0eHHwv5bBB1f+PZL2C1p5tlt5w=; b=oVO7SbCV5Pzb9f3nkeFfeDBnlV
	zUHWlG63zG+pcEoOObTMt13YIqvyQD9RKrp/nYnEArsOT7ohI02kyDt/H0LBKtx+fZyxFmj/t6sei
	CYZMJPOEWWAnTg7gDDZMeAvazyL4rbHZhnfG/ept6+yxmIOcUrmcpjYD9wAE8ci9TJkxOtigm95d/
	gcp1r9InwWTKjOwJOqpf0b/9J8wRTDHQkIzMOheBHQ+iiZktCxT+MVVl60OBsQTqm1aVqS9dvfBDN
	PdMTQvcbiQsGaiG5OWKcZObq6kVEJUoIBv9EXv3EK0jHJz+461QNlVhCmCnV552udQs4W+9+adxPi
	+0NTkvYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbclp-0000000EsMQ-0nYb;
	Thu, 10 Dec 2026 11:57:09 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbclh-0000000EsHp-2UYC
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:57:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 57AE0450CD;
	Thu, 10 Dec 2026 11:57:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796903821;
	b=MxIrbUluazzHN+XcHl8nHkTfSWgE5rj4PqnJA7oEWt+UdnGeDUj5+8cTza5aFIm8N7Gi
	 xSoUZ1VJO1DQ3vJZt5cMFVQASsBwkqVY/AW98emczvxGviVS9lHL/aEXFqUwFpa4wV46F
	 TZnwmdCq4tCfGKy3fHrgaE9qRD5FqniVwrdTK5yg1ZOg4OJGS1/V+EjPQcxh/whOn/EVX
	 gYYrMNZmGkEBr2/2n7slS/DA/lSTts4BZ24e3Kkgmm8CLD87qMMPRCgePDkmQEtgswPMY
	 vcXksDxKYeB5qQH9CrGCXinKoXlxom1Pou9/XYfm070DGw/AnxuxdyNywWTTLaEBlDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903821;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=C/tdVmhp69UQRrsvw0eHHwv5bBB1f+PZL2C1p5tlt5w=;
	b=gykmJUpKQP6gQdI827xJ10vO+zih3Ao0Z2ZbbKzzTFSp6LsXIX0F+MyZ8mjuINM/Nmh4
	 Cr/lViJfT9CEnxyBOAZ5GClXLoe3AiSgB9VAInffGPp0N81Tt6zkHsSLTIuRSdCVtlrB9
	 QHIp3N6dHa4l+iEd6ANOWNtXJRU3h720NCht4+/NJY79aoMYa6eP0bp4V+IKICjkDduop
	 PvVubEeq384O8qC8mO9zA0qe+ejYJ/Qk/ZV6L+qxrzk/S7pBHAt7Bu2d34++Dg0f+zD0c
	 OXs/SYO6eUFV4LMHWkzubOah7wfqRza058fifqmJTew88gCgFAMClakWw0FzDRseNVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E23931F00A2B;
	Thu, 10 Dec 2026 11:56:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903821;
	bh=C/tdVmhp69UQRrsvw0eHHwv5bBB1f+PZL2C1p5tlt5w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XAu8+UJy9iwMYhG/H7MPnZZIrEX7GmOL7Dp6VluJ3LjmIjqg6l/yr/f9L2LRcXOKu
	 MKQgODdRDoUH4kvKQKDx/4XKuyYd5vERQDq1gYEV4mkfQKAvMBL2P+TCQo4xJiivdO
	 iU/NISNt8NSq8HbTobwKxU+44LJuKAZYz4heroLNzQJ2QVG8Gd/Mq704hDOQ0q845f
	 AGWQHfUJQDtPZj27keQ8AYgWUcLGHgFVE3r1g8swS4S+rqP7tA99OGV9jXwDBtPGI2
	 eVM4rvNhpx6xSk54XzeBeCS2Afvia+LCH2NjwtJrK4z4XY5qNfPktZw1Y0zirCskOl
	 LoJsnYR6KfiYA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6FFBB51FD2;
	Thu, 10 Dec 2026 11:56:59 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Date: Thu, 10 Dec 2026 13:56:45 +0200
Subject: [PATCH v2 1/7] dt-bindings: mailbox: Add NXP S32N79 MRU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-b4-s32n79-mru-msi-v2-1-1a6a67d990c8@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796903817; l=3204;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=wdg6eTLQwI1o+ZxVU20/y0Sa0GJbyQNSYKpfcDScPW4=;
 b=BoBbdsK7V+3wZTKbK5hk1ltEC1bTH3dZ6nd3/baueWS6S0chgfgTU/pxFl2nyxpXyC2e/PyPr
 liQktufTA6jAZJV6QneWaYt9JIsgJ9d6L+/CjNt2pH2lKv7j35x/eaZ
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

Add the binding for the Message Receive Unit (MRU) of the NXP S32N79 SoC.

An MRU instance has three channels with six mailboxes each. Other bus
masters write messages to the mailboxes, and a write to an enabled
mailbox raises the interrupt of the channel. The interrupt lines of an
instance are ORed into one interrupt.

An instance is used either as a mailbox controller, which needs the
property #mbox-cells, or as an MSI frame under the MRU MSI controller
node. The interrupt is optional, because an instance that is only written
to does not raise it. The register interface clock is required in every
node.

Co-developed-by: Georgiana Ortila <georgiana.ortila@nxp.com>
Signed-off-by: Georgiana Ortila <georgiana.ortila@nxp.com>
Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
---
 .../bindings/mailbox/nxp,s32n79-mru.yaml           | 70 ++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/Documentation/devicetree/bindings/mailbox/nxp,s32n79-mru.yaml b/Documentation/devicetree/bindings/mailbox/nxp,s32n79-mru.yaml
new file mode 100644
index 000000000000..8ab3c912ec4d
--- /dev/null
+++ b/Documentation/devicetree/bindings/mailbox/nxp,s32n79-mru.yaml
@@ -0,0 +1,70 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mailbox/nxp,s32n79-mru.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: NXP S32N79 Message Receive Unit (MRU)
+
+maintainers:
+  - Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
+
+description: |
+  The Message Receive Unit (MRU) receives messages that other bus masters
+  write to its mailboxes. An MRU instance has three channels with six
+  mailboxes each. A write to an enabled mailbox sets its status bit and
+  raises the interrupt of the channel. The interrupt lines of an instance
+  are ORed into one interrupt.
+
+  The register space starts with a 64 KiB page that holds the channel
+  controls, followed by one 64 KiB page per channel with the mailboxes of
+  that channel.
+
+  An MRU instance is used either as a mailbox controller or, as a child of
+  an nxp,s32n79-mru-msi node, as an MSI frame.
+
+properties:
+  compatible:
+    const: nxp,s32n79-mru
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  clock-names:
+    const: ipg
+
+  "#mbox-cells":
+    const: 3
+    description: |
+      Present when the MRU is used as a mailbox controller.
+        - cell 0: channel (0-2)
+        - cell 1: mailbox within the channel (0-5)
+        - cell 2: direction, 0 to write to the mailbox, 1 to receive the
+          messages written to it
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    mailbox@40b00000 {
+        compatible = "nxp,s32n79-mru";
+        reg = <0x40b00000 0x40000>;
+        interrupts = <GIC_SPI 708 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&clks 0x10a>;
+        clock-names = "ipg";
+        #mbox-cells = <3>;
+    };

-- 
2.43.0



