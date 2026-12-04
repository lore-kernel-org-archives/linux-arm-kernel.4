Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19695606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 13:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XU5MKmVk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQhZij42
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NwltqamaQvp5bZXfnBQefQ4+Y2B+E8X9zZpt7n1YeJo=; b=XU5MKmVk6sFtxYS5//2Wck6lXI
	lIFgTWLxRhIT+zeGn+kq1SRovslWK1qCJCoRMQEP3kBPfwMXoQw/W3Iywv9PXcho4bwtbGw/oWOWE
	+R8yCtdgDlZOmnmkvRLRmVaaMhLJ867NR+Oh30/S93p91M8+JwGu/p+afOJDHDDrIYnQcxFEvl2Q4
	Bn8xj20aMvLNY1i5JNoaThPCUFwpIx4p7063gF8tXgdJ8DPZBxC27Y1YMgc/KGTWeoSqHj9uNC5zT
	a9Eq7WNz6o7DZ7s3QFf6VVLPM5ONIxANSrJQI8We9qTGFK3ENLBZEdyABO6H5M9LtNfLr+iES8MC6
	Cd6oLOyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSrA-00000000L9t-3NyZ;
	Fri, 04 Dec 2026 12:57:44 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSr8-00000000L8D-0cK1
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 12:57:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8C9AE63372;
	Fri,  4 Dec 2026 12:57:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796389061;
	b=NDnQZ564NIgNDjYetodX2GA1sjaRttpd1cHUgRwk0xJhmraoSRBRhpNYKCofjTv2e+00
	 oGShnBl+Fluj5hvorBia1Rbi60dSm8lrIHgaeL5exzPfFjFhDkUWCveEuqX+keCsk4PFx
	 A5F8NKVl5TffchXjJcRxa0r8CjsTfxIwoBbGIeSjLLqFAty7MSe7161yB4N6WMuDkHkUD
	 rLB2ErfB9Zq01NX6SExvfUCk99OwWCjvnXNd3Uy7YweCh1TwE2HNy0iFyYddEhtGxw7ej
	 imlArjuYhD1xrd060vHAgUANPw2owBmvLfE6tfCnSGUVAJxcJawSRE9aOGt0JxS2ylA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389061;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NwltqamaQvp5bZXfnBQefQ4+Y2B+E8X9zZpt7n1YeJo=;
	b=rau1r5eJq/DfvjrSB0O9ygR3EkOnkIHNtNymLwaRM9h8tZK9JVYUwhHZTwdtamwtMQXH
	 uoa/afCg56Uaqmqv2UuYRC+jQCZgIwbXG7MkIyV41+WsuUc4VxLYv5BXibHRUePxPYdyG
	 OTkM1Ly/qzTU7mt21GIDaunF84dDbF5WPaUcbLCmWVOA1H/03yOh3ow07LdJFoLMmDWpB
	 tN/TIl+XW5iDmtr5zPVxlMfX4+Va6SX2+Yuww6vOSWFJBuQF4vGpsQL5QhTK401R4OD+z
	 j3THpCGUDir+G8Z87w+8wsZEh0eH5xIRg/2R26VqKIzIlD9E5y5OBksUFgupYEFy/QQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4015B1F00A07;
	Fri,  4 Dec 2026 12:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389061;
	bh=NwltqamaQvp5bZXfnBQefQ4+Y2B+E8X9zZpt7n1YeJo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EQhZij42qOpbSoJAfdFLGQktC85hlhsY+IDdT2pMGIoUSAAST6GgsvbFjTHuQusQ6
	 BFJZK7WlCwXtY83szWrs8tz/sqqbQXFr1EgYH1x5thc35s56qrU1RszwZuPo5qgQIl
	 IOunUOHBqI8m0P8EEs8ow+HborkHHLK90MWNzeG7n6hlqSh7wMeK57K6uTJ0MqpKeo
	 sP2T/tcJt6aHHt0b4zfypt/l+hCIxS4I6RX+spWvTHDmTbV8s4ePdcwhvFG8iPcOUr
	 OU/dsutvt+Z/SYECn1/7KahS2XCEKsav3RG6SvQUjVpuDasOn+ZktoL95/zqMGgBNo
	 C30cd+RAlDRvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C2AEB4DABA;
	Fri,  4 Dec 2026 12:57:30 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Date: Fri, 04 Dec 2026 14:56:46 +0200
Subject: [PATCH 1/6] dt-bindings: interrupt-controller: Add NXP S32N79 MRU
 MSI controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-b4-s32n79-mru-msi-v1-1-e66f9b0dfa79@oss.nxp.com>
References: <20261204-b4-s32n79-mru-msi-v1-0-e66f9b0dfa79@oss.nxp.com>
In-Reply-To: <20261204-b4-s32n79-mru-msi-v1-0-e66f9b0dfa79@oss.nxp.com>
To: Thomas Gleixner <tglx@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Sascha Hauer <s.hauer@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Conor Dooley <conor+dt@kernel.org>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>, imx@lists.linux.dev, 
 devicetree@vger.kernel.org, NXP S32 Linux Team <s32@nxp.com>, 
 linux-kernel@vger.kernel.org, Fabio Estevam <festevam@gmail.com>, 
 Radu Rendec <radu@rendec.net>, linux-arm-kernel@lists.infradead.org, 
 echanude@redhat.com, clizzi@redhat.com, aruizrui@redhat.com, 
 ghennadi.procopciuc@oss.nxp.com, eballetb@redhat.com
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796389049; l=4832;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=GrsihyKHe1fgtYPdWoHsihR1t8l4kpAbJXtR+xdLcPo=;
 b=PJKn9cDYBpmeFVDZFBXMGzFg+H86jre8yn8xF3pkr2w+bLUHO+9wdqCOwOwvTi4FC8sBvcRXu
 yZKOc0XkjCTC5rpjiBCIp7DBSVAZFOW1jyJR3sgroV9nuaypcBBAW6x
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

An MRU instance has a 64 KiB page with the channel controls, followed by
one 64 KiB mailbox page per channel. A write to the first mailbox of a
channel raises the channel interrupt, and the channel interrupts of an
instance are ORed into one GIC SPI. Each reg entry covers the control page
and the mailbox pages, because the mailboxes are the MSI targets.

The node groups up to 32 MRU instances into a single MSI controller, with
one register region and one SPI per instance. One node per instance with
a list of msi-parent entries does not work: the vectors of a PCI function
come from a single MSI parent domain, and that domain has to span all the
instances so that consecutive vectors land on different SPIs.
marvell,odmi-controller.yaml describes its frames the same way.

The other MRU instances of the SoC are mailboxes of other subsystems,
such as the FSS and the other cohorts, and are not part of the node.

The MSI specifier is empty, because the MRU does not use the requester ID
of the device, so #msi-cells is required and must be 0.

Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
---
 .../interrupt-controller/nxp,s32n79-mru-msi.yaml   | 86 ++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/nxp,s32n79-mru-msi.yaml b/Documentation/devicetree/bindings/interrupt-controller/nxp,s32n79-mru-msi.yaml
new file mode 100644
index 000000000000..a24dbe1bbd93
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/nxp,s32n79-mru-msi.yaml
@@ -0,0 +1,86 @@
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
+  The Message Receive Unit (MRU) has a set of channels, each with its own
+  mailbox page. A write to the first mailbox of a channel raises the
+  interrupt of that channel. On S32N79, the channel interrupts of an MRU
+  instance are ORed into a single GIC SPI.
+
+  This binding groups the MRU instances reserved for this use into one MSI
+  controller, so that PCIe endpoints can target the mailboxes with MSI and
+  MSI-X writes. The S32N79 integrated NETC endpoints need it, because a
+  hardware erratum keeps their MSI writes from being translated by the GIC
+  ITS.
+
+  All the instances are described in a single node, with one reg and one
+  interrupts entry per instance, so that the vectors of one PCI function
+  can be spread over the instances and therefore over different SPIs.
+
+allOf:
+  - $ref: /schemas/interrupt-controller/msi-controller.yaml#
+
+properties:
+  compatible:
+    const: nxp,s32n79-mru-msi
+
+  reg:
+    minItems: 1
+    maxItems: 32
+    description:
+      Register space of each MRU instance, covering the channel control page
+      and the mailbox pages.
+
+  interrupts:
+    minItems: 1
+    maxItems: 32
+    description:
+      SPI of each MRU instance, in the same order as the reg entries.
+
+  msi-controller: true
+
+  "#msi-cells":
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - msi-controller
+  - "#msi-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    msi-controller@40a40000 {
+        compatible = "nxp,s32n79-mru-msi";
+        msi-controller;
+        #msi-cells = <0>;
+        reg = <0x40a40000 0x40000>,
+              <0x40a80000 0x40000>,
+              <0x40ac0000 0x40000>,
+              <0x40b00000 0x40000>,
+              <0x41a40000 0x40000>,
+              <0x41a80000 0x40000>,
+              <0x41ac0000 0x40000>,
+              <0x41b00000 0x40000>;
+        interrupts = <GIC_SPI 705 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 706 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 707 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 708 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 735 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 736 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 737 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 738 IRQ_TYPE_LEVEL_HIGH>;
+    };

-- 
2.43.0



