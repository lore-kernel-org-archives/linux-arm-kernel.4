Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB24606A329
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 07:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UgCNN5RP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H37t/TP4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NKzwMS9vMV8EnRTLmC/geSCqjvW95YlMXSOyZq69MC8=; b=UgCNN5RPsetFWTqf1FtNYE+oYk
	wuuT0fB0UVHCEzfahsn5rHJHWShnhQ09lN3V7UZy5wUvZ/g8LZTs84ZW/72qk4Bjs2qLQmPNY5VcS
	hQJOL4RYFNFUJl6PSOQcUA8gpPeuzPnkfssNykcLxgu+HML7IcmLDfxTYPcISGmYKyJAdE1s6d7PY
	3sUgXBuu5kuV0cdk+RcdpC8UrIEt0A+VTBgj3AtJuZZDUWfMQuFEYxNOIGE9ZSfIAsac5q1+GH5bs
	TCK03ygFfPTF/K4oeGd7rQMN5XN3Lr47C2JA1czQoMUuqkNIfqmGA0VL6xYqbp51+HP8IXjLaT01F
	qR4mvPgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHqr-00000006qyd-0fHk;
	Tue, 01 Dec 2026 07:00:33 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHqn-00000006qyA-31cD
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 07:00:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1507A60207;
	Tue,  1 Dec 2026 07:00:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796108428;
	b=lwsFiu+xtSvFLoZBLDtkMQN8xswDUryv4jw9JsFpizSGNPKmF9xbDZ9sfzF4BDiE0+Yl
	 +bPY34JmCvGzu0TvBPnfXe9Xsst7+jO7ndMkU/9S05VTUW4BIzsDEgTxiycs/6btjyZ9c
	 tPUsEV/FhxlAfDxmbc2ub35e0oUwiGw7Ur8KsY4s0g4NihCRg8/p5IQADJ3dGQBZsKi9j
	 5m3H8aquWnwUuZu8g7ra37mNAaePc620H9BVo488kUaB5yK7C3p8Pp2F02zo48Ndxkdql
	 c0MeFePyyz0BcIfgmSzTsUODpAVGkuC8cSrSEVHilT6Ruz3J2NdLh1VRt6PrjkdH9rA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796108428;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NKzwMS9vMV8EnRTLmC/geSCqjvW95YlMXSOyZq69MC8=;
	b=FxCKSAlrj89v/QTmsr+z8u/MCjD9XR2FR4ogmN91su7k7Qh5zUBzQlcFMsVtuMhUXLqs
	 37kNEpY4mbcGZ6xTWjmNfACsVsEdSkSiXQKEBqfbe7mbHF1FnzRGQ2vVCVjo7niFN51a5
	 Djz3VKYXCtWBBivYokQKuG6pm92MP4F/u5VE/RkEFqf2hXbuVUPZ7dpSLkJyeXWFkr8c1
	 ffPP5ApnFZcEjzXE1x5vsvbxmV/wCkpSkI/+FeWrXNcQDOwG3zFCAzucsMlRE9zJQ2by8
	 d1U5ECaKOi1ABdx215Ath69AUbdGlvLEZK0TjydSF3Np2X87RjQwz/QX2eGKa4zAijQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 34DE31F00893;
	Tue,  1 Dec 2026 07:00:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796108428;
	bh=NKzwMS9vMV8EnRTLmC/geSCqjvW95YlMXSOyZq69MC8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H37t/TP4xWlBug0e/frxkSHoUKs5dsq1kil1ObeAz1EJGS2l/mxXwQ8iRAfaQlJq4
	 oHw4Xcr92VQl6jvz80t0f+Bj8Hrwutj21YhnsEObhUzZTOPYiUStAx3AJtBF6cIzpr
	 GqzzYORBt+VHZekxhkV4dIZmFzqV+TqYJAstfLi7wwLZFvHlRkvjjvys0vjRb3AO7/
	 5EXaSWlwDCLNc/w8TVq5KOSF9BsHC6U9SnoluiS1gLAH1ehC6BYdM56PXmpXM+0W+i
	 EfRbAb2t6CMTkJrGQMWXB7QLNErvhw3fDdkmebPkw2WeqKQMJeLYOJZHg0dpCSgXTI
	 GBrHxVj8dx15Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B56264EC14;
	Tue,  1 Dec 2026 07:00:27 +0000 (UTC)
From: Joseph Telaak via B4 Relay <devnull+joseph.telaak.dev@kernel.org>
Date: Tue, 01 Dec 2026 02:00:25 -0500
Subject: [PATCH net-next v2 1/3] dt-bindings: net: ethernet-controller:
 Allow a device-specific nvmem cell
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-sf19a2890-gmac-v2-1-8d2c513db496@telaak.dev>
References: <20261201-sf19a2890-gmac-v2-0-8d2c513db496@telaak.dev>
In-Reply-To: <20261201-sf19a2890-gmac-v2-0-8d2c513db496@telaak.dev>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Richard Cochran <richardcochran@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Jose Abreu <joabreu@synopsys.com>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>
Cc: Chuanhong Guo <gch981213@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, linux-mips@vger.kernel.org, 
 netdev@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796108426; l=1564;
 i=joseph@telaak.dev; s=20261104; h=from:subject:message-id;
 bh=gm0UQsn5c3RU45CmHud5k6AiHLdpX1zxtixaxoc2xy0=;
 b=pAq93ddqUgIvZ/+REgi+ZKLgCRPl2KTOp0Fqb/qzuLcSt4BA2aFymFRGVrzcCZMbdCYsxxXlQ
 tSz8jxoBU2sAQSCakcLt3MmD26s3zj5NFDRuOxE7pJ8UzodkcBIy9rv
X-Developer-Key: i=joseph@telaak.dev; a=ed25519;
 pk=oQI+UfddlZ0wK2ac4WKOGNjUl1ZEN8j9ZVFSqEDoNP0=
X-Endpoint-Received: by B4 Relay for joseph@telaak.dev/20261104 with
 auth_id=1404
X-Original-From: Joseph Telaak <joseph@telaak.dev>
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
Reply-To: joseph@telaak.dev
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joseph Telaak <joseph@telaak.dev>

An Ethernet controller may take more from nvmem than its MAC address,
such as a factory calibration. Every MAC binding includes
ethernet-controller.yaml, which allows only the mac-address cell, so no
binding can add a cell of its own.

Allow a second cell after mac-address, which the device's binding names
and describes. The first user is the Siflower SF19A2890 GMAC, whose
RGMII delay lines are calibrated per unit at the factory.

Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 .../devicetree/bindings/net/ethernet-controller.yaml          | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/ethernet-controller.yaml b/Documentation/devicetree/bindings/net/ethernet-controller.yaml
index 30b2a335116e..da27ff8012eb 100644
--- a/Documentation/devicetree/bindings/net/ethernet-controller.yaml
+++ b/Documentation/devicetree/bindings/net/ethernet-controller.yaml
@@ -22,12 +22,17 @@ properties:
       Specifies maximum speed in Mbit/s supported by the device.
 
   nvmem-cells:
-    maxItems: 1
+    minItems: 1
+    maxItems: 2
     description:
-      Reference to an nvmem node for the MAC address
+      Reference to an nvmem node for the MAC address, then optionally to a
+      cell that the device's own binding describes
 
   nvmem-cell-names:
-    const: mac-address
+    minItems: 1
+    items:
+      - const: mac-address
+      - description: Named by the device's own binding
 
   phy-connection-type:
     description:

-- 
Git-155)



