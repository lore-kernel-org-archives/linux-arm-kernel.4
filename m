Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD6260A6F5A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 20:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pbj1TLj3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jf0PU/tJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q4pQ7luy5bKxBldDm3RroHsAJWPgM/zCqViBRPzBpBs=; b=pbj1TLj3b3uxhdUOeuN1juzvQT
	kXXntbmeWX2y9iKvO4KHGK07elosuei3i5UUe7/8QKQ1vbCEb4zCwnUoWt37PzIKrfTCLS5lrZr+k
	9ndEWYtPvGHPZ1l/bbYlVY9/YScziKQPJtQvPdNc2jLQw9BqOwZQoPskcMP1tXjfJ+KkRmQ8Lv64l
	2Er0Lni/KoiRus1Yrk6mLRJKK7bwC++0lFe+00Ic86PW0pJa/INktDOOh66ZwxhdkUekjnSMgwZmR
	JA4dN08XvCctOmVLm+Rbuy7/LZH86WYDX1+1A8ixFp0MLPDdQaP2dtzkCZXDJnSb/lz70ZkRcxHg7
	jPeExoHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc743-00000001tBu-1Cok;
	Fri, 11 Dec 2026 20:17:59 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc73x-00000001t8z-3sXZ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 20:17:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5FB8B60EEB;
	Fri, 11 Dec 2026 20:17:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797020273;
	b=UbAPkmN+U5EUZUAtAzWpTgN5gcmlMF3PWLpB313ZcY2UzfkYkaCnIU1LOWm4ox3zH8sy
	 uTC2uUKEuyxrQ8zyPuahFgp/wV1O1DP0q4EKRHUgGenxxZ9IBvdA57zlfqIb4bxRofCov
	 tCpP1b7IAGpt7H075AeH8AOvmkZmbbTTUgT4M9qHi92+KXW/UavvoKoj43z5BiswZMdeX
	 Jp0oKZyB6tBCQPIuRDB5NHQvNqnZi5AsQJnJlGkopHQRn/wl9xF24Cog1WZFQ/FxSfd79
	 EKFEARi2gLhKnbmMgCtDUfr3Wi/euY3ErtUzGBa6MfWUiOqZb9Ig9RRXZ0vJVtykMiQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797020273;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q4pQ7luy5bKxBldDm3RroHsAJWPgM/zCqViBRPzBpBs=;
	b=3iYP4hY0tg7QrGZ67W/tATpNsuPgCY+LOPivSmOpVaOWqDgzecmCUq4Xir2Lhm37kRDA
	 VVb6JRyhwHVE3NNqDsYD9ZPx0OzWmRxHh3RGw09x8bn7jsN3FCm27hE4pHPDgTNE98ebZ
	 jmdxU/1lkcePnIm/3ekVUsTGO0Ochd8txS60KKl2iv1HZx10nEH/XKMZQqqjTDPK04Wb2
	 wa/qCCZU0MprP39O6W2xIhl2GjT3lKvSlIpwVoHMgAcS8qgaqKX7afip5iMkkYfifQgQ9
	 rGQPevVNQt8YK5qlhdrp7hb4p3+szHUeruiPcu2DwDNJZ1WCH0QffQ27XDc7nUe1LRw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D487D1F01807;
	Fri, 11 Dec 2026 20:17:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797020273;
	bh=Q4pQ7luy5bKxBldDm3RroHsAJWPgM/zCqViBRPzBpBs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Jf0PU/tJpoOFDj+9KQJVN0F6a8NthuyVk/pajYxq8ZljeT5lXbnLyHd3thgqJSWTt
	 EkTEVK2q/TurgLZ1j6qBf+5bpnftvkpqYDP/yXk5+HuYqblfJeNdmx69jLD/d3zI4i
	 42Q1PX+WphFwu8HFBYpjsUb6l2kHFKYbbKZ5wCgiXftu2NcAGAQMGx1kSHD/8xBsa0
	 GssOxQR5RKjdwx5p6wLvILaRAttleGyfT4N6+mYwsSmgERhIoSwO1EeC1OxkkvC/hp
	 ymv6rfXFMusHsLQcgIiJvEEgWITeDzmuNpwRxwzpbd0ETzIORPIT+u9EUsRK9YYm4y
	 7zr2B6AeR1Zdw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C60D552A18;
	Fri, 11 Dec 2026 20:17:48 +0000 (UTC)
From: Sai Sree Kartheek Adivi via B4 Relay <devnull+s-adivi.ti.com@kernel.org>
Date: Sat, 12 Dec 2026 01:47:44 +0530
Subject: [PATCH v14 11/20] dmaengine: ti: k3-udma: move inclusion of
 k3-udma-private.c to k3-udma-common.c
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-dma-upstream-v13-v14-11-016c68ce1fba@ti.com>
References: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
In-Reply-To: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
To: Vignesh Raghavendra <vigneshr@ti.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Nishanth Menon <nm@ti.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Sebin Francis <sebin.francis@ti.com>, 
 Sai Sree Kartheek Adivi <s-adivi@ti.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797020263; l=1366;
 i=s-adivi@ti.com; s=20261124; h=from:subject:message-id;
 bh=UCqjKK7rc0DzbtVhEYMmSEuFqzU/BVroeJWc5GEa+xo=;
 b=+nBKDTHUdr18dHrmpRGcYgSvT6qf66eNUaW0Y1UtTPO0FEh1C/3oZAtrjCwnDOPdeS1y5CsHW
 uT/ouGu/mYABWMvviFolYIGp028OY4ZtFB4yQ0jS8PXw/mL/ajLbiI+
X-Developer-Key: i=s-adivi@ti.com; a=ed25519;
 pk=EtOwVxmXDuYMgw3DqFtPDBpf8ZvbO89w1fJm4w5yPI8=
X-Endpoint-Received: by B4 Relay for s-adivi@ti.com/20261124 with
 auth_id=1627
X-Original-From: Sai Sree Kartheek Adivi <s-adivi@ti.com>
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
Reply-To: s-adivi@ti.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sai Sree Kartheek Adivi <s-adivi@ti.com>

Relocate the #include directive for k3-udma-private.c from k3-udma.c to
k3-udma-common.c so that the code can be shared between other UDMA
variants (like k3-udma-v2). This change improves modularity and
prepares for variant-specific implementations.

No functional changes intended.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Sai Sree Kartheek Adivi <s-adivi@ti.com>
---
 drivers/dma/ti/k3-udma-common.c | 3 +++
 drivers/dma/ti/k3-udma.c        | 2 --
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/ti/k3-udma-common.c b/drivers/dma/ti/k3-udma-common.c
index 5ef111b7b2cdf..7db2680d8c2d1 100644
--- a/drivers/dma/ti/k3-udma-common.c
+++ b/drivers/dma/ti/k3-udma-common.c
@@ -2539,3 +2539,6 @@ EXPORT_SYMBOL_GPL(k3_udma_setup_resources);
 
 MODULE_DESCRIPTION("Texas Instruments K3 UDMA Common Library");
 MODULE_LICENSE("GPL v2");
+
+/* Private interfaces to UDMA */
+#include "k3-udma-private.c"
diff --git a/drivers/dma/ti/k3-udma.c b/drivers/dma/ti/k3-udma.c
index c5de54d2a24a6..8a8e2b5e0f473 100644
--- a/drivers/dma/ti/k3-udma.c
+++ b/drivers/dma/ti/k3-udma.c
@@ -2850,5 +2850,3 @@ module_platform_driver(udma_driver);
 MODULE_DESCRIPTION("Texas Instruments UDMA support");
 MODULE_LICENSE("GPL v2");
 
-/* Private interfaces to UDMA */
-#include "k3-udma-private.c"

-- 
2.56.1



