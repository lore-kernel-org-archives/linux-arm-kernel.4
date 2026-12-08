Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0317C606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 02:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RcnmR+EH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVwwyVxf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oZhl8XY44DSYiVxQ2SnlPGTWoBanodLo6jGa/NNVs8M=; b=RcnmR+EH9B/LXQETmsPb/tBybx
	AghG7P0H+blIfIOXNbzvnWm7u0fpgtvNrQwf9UUhhoCey8Q2Wu+Q8XVv+ggBiF0GInMPI0jBtLP6z
	WXRuvkV8QYHaNv13yMgNZ6s5ChOxLVlyGIkcUAbyv8v/VKeBj4J96VJteHG5XH8AZARw4oiYj3w81
	E6nUyqXZgXznmC2HATPh5aDcp08iZWY0+n9ktaDmG/6UZyqe0O3rZQWDXfTElxuqq9jkcqiXA3QeT
	fyzbyTL8W8+s1IjfH9iuKQGOX32X/9/2A0pqcytc86QDL+Zo5xcBS4NHBmfFVs+Fc45qEVMe8aZkW
	H4Lpyfew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaknt-00000007xp5-0fsf;
	Tue, 08 Dec 2026 02:19:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaknr-00000007xob-0Mem
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 02:19:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 567C64356B;
	Tue,  8 Dec 2026 02:19:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796696378;
	b=wtN75U9o3HvXiwIiHOy0vnqBof301rHLZr8LOxCFkmPavIbkoZDCaZDy/zLO69x9+nFI
	 TE0WqHgE4JLYcy23KKnBn8e+xxMeEaGEJC9Z9jJzlBUJktSWOl9Y4uI3Da2JauG2owS2z
	 bbXZzEOXwwSog+sUT4w9bLMazOF6hEWgZbqigh2g5h+pMR9PEXsYQ8Ta/oXhknYmc/gwf
	 bPjOLJS7FyDjkH0j6qVp3322LXqDxn/547ruRhri5xZyCT/+i7QAFROTzJinwN0Q4mPNc
	 DFon2viWXQzw/u2VvjVXqUAniHH04EB6NFpeCZMV3HUbHcLUsw0CoxIn2Dd3kL50xYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796696378;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oZhl8XY44DSYiVxQ2SnlPGTWoBanodLo6jGa/NNVs8M=;
	b=Ky+GSRmwOAD3Pyj+oi3c2RfLfjKWygzgjiP9Weg5Dq8iUc+ZwiXlNxUhuIZ0dffJMYha
	 wpUPx1LPthdtEjYTQlVUPvQ69z6xfLSsZ5KFC7vtx6g108CnkuY72zpV53RzEUqkEoG7T
	 +PmNjeR6ekmW7eVt/fgDDUzjt06A7KuUWS9k9SdATWjCNhMiGIdvr6UDAWDEvm0v4pmFO
	 7iZ0R9FIF6YV0qh7iphaqWstH8NOEzq/ulU5ZE5M/YKZyTKcjkn4d1nxbWFw7VKrQe4I1
	 mvOwxOxZNKmr2b7bYVTl7sv5syG40a68dGaJEUMGzxGG22luXdWeICfsnqkgAHMHUrw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 926761F00A04;
	Tue,  8 Dec 2026 02:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696378;
	bh=oZhl8XY44DSYiVxQ2SnlPGTWoBanodLo6jGa/NNVs8M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VVwwyVxfw0xj5V1TlV7Pqf7Zi+y2hyCTeZ57btmQ68Qmin51sYJvbS6kh+NijlPh2
	 H9L6brFpJ2dVBXz+MQtQyyEtDgjnCmJQtyE+jhOuNADLH1Cv5eGz3OAaHQlIfIyGKw
	 u9K/zEqf1iw9VWN3ty9GINGnJ6QRC2+gT4fGiG81+6lVNR01XCco6gS2kzOU/wu9Qt
	 n2ZnHmIrsUdzqFQasJhBVXAkt9QVfXjjodXdLzXQGnMtpiIgd+WMsT9Djc74S88v4g
	 LyyuzYEKj5NOV7SKgNYrACcSiVvPL47DSYbLqqNGtzro9igx5U7adzqOK2nMX/zygT
	 Mm1XhJwqNl4Gw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1EFEC510BB;
	Tue,  8 Dec 2026 02:19:37 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 20:19:36 -0600
Subject: [PATCH v3 1/4] dt-bindings: vendor-prefixes: Add KickPi
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-k5c-dt-v1-v3-1-e133fc771748@gmail.com>
References: <20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com>
In-Reply-To: <20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paul Kocialkowski <paulk@sys-base.io>, 
 Rajan Yadav <rajanyadav0307@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796696376; l=1366;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=CCvlFMWtK4eB9/beyRJrMWd3DGFPFfUh1eDaYoyRres=;
 b=tdZWOk+3BzZqxFDk0txiGZLTPcVcWRPNsumhIaRBZ20w/ykzIojR0tGX5sYpaLm7vuQsoKL5g
 to0m1AVeqzfAP1qV4ZdxccBDsuwd+uGNkB5hlBCZxMo+aFro3Em7DKi
X-Developer-Key: i=rajanyadav0307@gmail.com; a=ed25519;
 pk=4ZPeiP5qrv2b44q/Obxi2koUS70Q6npbttJnpUoTlgg=
X-Endpoint-Received: by B4 Relay for rajanyadav0307@gmail.com/20261103 with
 auth_id=1391
X-Original-From: Rajan Yadav <rajanyadav0307@gmail.com>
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
Reply-To: rajanyadav0307@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Rajan Yadav <rajanyadav0307@gmail.com>

KickPi K5C with Allwinner A133 SoC is made by
Shenzhen Kickpi Digital Technology Co., Ltd.
Add a vendor prefix for them.

Link: https://www.kickpi.com/
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
---
Changes in v2:
- rebased on next-20261127
- moved AI note from commit message below "---" line
- the trademark sentence dropped
- the subject shortened

Anthropic's Claude Code (Opus 5.5) added the 2 YAML lines in v1.
For v2 it rebased the patch onto next-20261127 and ran checkpatch,
dt_binding_check and dtbs_check.
I reviewed the code line by line, ensuring correctness and purpose
of change.
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..a67f9c1c8967 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -919,6 +919,8 @@ patternProperties:
     description: Keymile GmbH
   "^khadas,.*":
     description: Khadas
+  "^kickpi,.*":
+    description: Shenzhen Kickpi Digital Technology Co., Ltd.
   "^kiebackpeter,.*":
     description: Kieback & Peter GmbH
   "^kinetic,.*":

-- 
2.34.1



