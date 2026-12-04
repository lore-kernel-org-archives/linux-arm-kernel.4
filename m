Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12687606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kD/Ko9Y7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JUDd9962
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Gm/NUiGfuUjNLTgJ02mZua6F7RnfxUj6Ga6r8OmuU4Q=; b=kD/Ko9Y76RfPjwemur8a6hdIG7
	O60GFwnbrIu5+3Copoh2UNAQ74VjFUZ3Ro+9WcSe7bDe8sQlXJSQwRDPn6/C0CdC98Z4XN9xwruXs
	JbR7Aijkl37FDbziD/QdEdgWnonpm8fAxt4FmcouUcnH3Laubc7TRg+akgv0qTaYtGvc+dHB8S7oQ
	0iYNOdKLYvc9DarWbWst3CKqyLsXvYvrY89MgK2qwwRVrY7+gkYYsSnSi/U36bKtA3ZW4rLbCZbS1
	ZQ4zqqNocCVM6dHr+8Wrihohep6AILEJlATIpDRzL5quTKBeIRaDU9UNn73naDRgVrDyc7gU8w5Uw
	tVkwmX+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTtw-00000000WcQ-1nnA;
	Fri, 04 Dec 2026 14:04:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTta-00000000WVK-1gf4
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 14:04:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0534F41716;
	Fri,  4 Dec 2026 14:04:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796393057;
	b=Ey0geST/b8SMbfJuHnl9cRxvMrlyFaK6XkpqS/v3Q7SXLYguNKiC8/OtBmNI1Cpb9x+r
	 smWIdZKq9S8x76WnkFDf+cUX3XE6/Rh+2cXKS7zC+N8R10sVF1gd7okkdcziFCIGfFxMr
	 OQB2evmsFvYFHCBUeVRcct32QZBaXStUOU6QNYZsjxYrq2h/6K8ALQLE4ecBVWuXlEvMk
	 Y2xk5uab2wiSq7eqQxw0KEoWuALmyUQvNafPi65m1xsUho7RQ+m+OppDWc5X0I5bm2E93
	 2N4sm9lMe4Aff6qC7ugbe4f1uHnAmv+JueGfXdos7CPvpuaqI2bQm/IxBV5MmlO6J3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796393057;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Gm/NUiGfuUjNLTgJ02mZua6F7RnfxUj6Ga6r8OmuU4Q=;
	b=qwRNbBTrg0uuCF2NnnqJQ3+oXV8R9ycQhyoIDsIrxjIHCi6QhiRswKEk1ZgRqIFLpKuQ
	 XyHXF6+Coos5pV4Z9mVPnOaj9YKcmFqcXuPdohVtNrx8sVyHpjjxJ60+4fhjqV48dZ5fY
	 g33eS7NcsGf8GN/pqpI4Iv/pp2p/x9U4w+efVWnqlUDYXUow+UZ7+tFEm9gwQc1IvCHIo
	 PMta3zqn3HXU3J48BnUX/bwf7f5bHC4WNZ4z2X1eWQFEWgZLt3UazDraTtRMaMohWms+O
	 yzMCoHz46Qh9+C9dFnCwa0P5qgwPYouHMvdczFuw/bs9XdcMnf6fvr6S+jjTD3QqnSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B00F01F00A0E;
	Fri,  4 Dec 2026 14:04:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393057;
	bh=Gm/NUiGfuUjNLTgJ02mZua6F7RnfxUj6Ga6r8OmuU4Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JUDd9962MGpj9KHO0YYXaCt57MMOfCzeAgOJHpX8oFTqjBYe05QXhm0S+p84WssCN
	 HjzTaVyMZy7a9WHqjkwY6+ka4q9L2BH8or9oqibiD/+Zx/4m4IyuK8L4wb5pMzC0zj
	 W0/gKjFx8xgEVReLjtQAM5XhJupQvPw6Q9cH6RmgENgqEFZ0cAqTGO4m8DvhXJQwdQ
	 VJzC5L6gPy7NB8rJ3i36e1LxHWYxpFdmXDnR2qeWB6Ky3rYFv2ndbw/m2/1GYaR73z
	 HX98MGpe4yRz7V6QHJizx6+m4OLtcWOM/vGYhNwEeiVLQ3co5cSHuowbmVbxubniKL
	 t4LX4nC92Jumw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 89F184DB40;
	Fri,  4 Dec 2026 14:03:58 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 17:03:59 +0300
Subject: [PATCH v7 3/3] MAINTAINERS: Add Cortina Systems CS7542 RTC support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-b4-cs7542-rtc-v7-3-21a0bd289ab8@gmail.com>
References: <20261204-b4-cs7542-rtc-v7-0-21a0bd289ab8@gmail.com>
In-Reply-To: <20261204-b4-cs7542-rtc-v7-0-21a0bd289ab8@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796393036; l=866;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=I7qIYAh4s+zkg3kLOSP9Nag13EmnEMz0ZLmVGnNes8s=;
 b=r8UQVYGX79+aUMp8c95dTImJy9HycduwzoxD9oeYYCwRyWXIP0iwJfmdcOJBczLHJbcLQD8DB
 7190Gtx5smmB0YREANfTw19gc+z6JnMglFYV6qyY7Bjl2XAoEEBrMIh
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Route changes to the CS7542 calendar clock driver and binding
to their subsystem mailing list and the platform maintainer.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb2..e7f97fb962 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2949,6 +2949,13 @@ F:	tools/perf/tests/shell/coresight/*
 F:	tools/perf/util/cs-etm-decoder/*
 F:	tools/perf/util/cs-etm.*
 
+ARM/CORTINA SYSTEMS CS7542 RTC
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-rtc@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/rtc/cortina,cs7542-rtc.yaml
+F:	drivers/rtc/rtc-cs75xx.c
+
 ARM/CORTINA SYSTEMS GEMINI ARM ARCHITECTURE
 M:	Hans Ulli Kroll <ulli.kroll@googlemail.com>
 M:	Linus Walleij <linusw@kernel.org>

-- 
2.53.0



