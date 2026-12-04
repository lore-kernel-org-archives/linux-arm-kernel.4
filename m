Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3CB760A2619
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 03:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OG+XKK2d;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyCN4WW0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HrkkS+1iBV5dpRkVmrcH6dYRjPHHI/E6R6W7zKci9rg=; b=OG+XKK2dwqQ+S3D0MWR43tmB2V
	ea9BxvoaLnJqObVqamkFD858iJ5cnNf9LgnAFGgfFO3X1n+C9PAH7AKjHiJGwtPnQeVqlUpnJsnG5
	wY4Sx8W5ha9vu9jNtkZnxSu53COOK83s+PPsPBbVYGD5JL79OdiRh8Aa3N4ukmRONvJCV90FzCVgO
	ImzSqF/uQWA8fvrLDjZqCFiERm5Thp831Lk6Fd2GdV0rP5Q/05UNaunwhbu4+AKVQIy8TfhZiaHur
	GtOY1FdaWp8LSM3bemC4p7+b7Di70FDpd98R/ky38U8XUoPDyDohFGOTYBVY5tiuw82hOjrOUJ1Rp
	Ba0eh4fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZKQr-0000000GZUA-3vv3;
	Fri, 04 Dec 2026 03:58:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZKQq-0000000GZTn-3UeC
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 03:58:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4827045495;
	Fri,  4 Dec 2026 03:58:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796356680;
	b=l/qHfgSrSNBczrXjTJwnRIwKCAm6u69g6zkH2nCIbvDZMilRXDt/zgAWU1NGFi8XB+WX
	 bQ2CfU5yUcPahRR34ksfAkyPVJriYtJNanRVYfgb9Z5bo7ttAxqNfhjiIVxY7jpRC8QdV
	 FqizpMoeAB4u2QU4rXDffkEiok6CyzUtF6RC9CHh/++9Scq+Z2ab7G21JTKFXfjN0Wo4X
	 06Kf3cwCUzb+J4WMSIvOjp6lrPUThCLUH+Z72K4P4Uw1BVIwfMSS/mdGO35kY6p3+46Nl
	 Ac46pyHPkGkYKVUzoaaFvGvhr76NWuzg5/dBTRpJOASKSS0mE0rc40k/eyQqbJ8hGcg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796356680;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HrkkS+1iBV5dpRkVmrcH6dYRjPHHI/E6R6W7zKci9rg=;
	b=Ss38dP+vsNt3PTCiI4B1Sk+ycfeRmjYLCP48POPbcEXpaHbL6UDHSXjfKV+Sg79HOSQm
	 pYUFE7ZVxleRwQjQaIEkMPm7vKFU3KyeqIKpvMm+k5ZPnu5OeOHsMJirLwzv7pw05Ss5p
	 9HEUD3tHJiFkbUr5EnS+UItGX9lt7pXik8vsyqzZtxKBYL0rG3VzHarB4oK6ItlyLGFLB
	 DNyVD7RcCwQcBY3hrtheNqG/p1haniGeMkOswufh+ibC/6JR5hMCGLzIhQuSrLsZvAbI9
	 VPua7unumvj5X+ZRlFvbli+BqV+pMR4grUJyXo6hjOJ+u4H4QuLW1wXxOkr3KzRGT4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 211D31F0092C;
	Fri,  4 Dec 2026 03:57:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796356680;
	bh=HrkkS+1iBV5dpRkVmrcH6dYRjPHHI/E6R6W7zKci9rg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jyCN4WW0G5YUxXU66RSZrJiOClbkfvFJILuP7tMpeWf/X8wj20yOC98a71gOlWJqY
	 ZwIyPZCWQ/mYofhy8dKh5YzZStL282zJ2Vl/O+19juTyGuOtr27PM3F7gYnED2tzl0
	 mf8X6i9uu6A6xQAFJFEQlShoCn8yXYIc1Ly95ooNJkTPasnkfs4CKyHYbyXSsySy/Q
	 Gm0ocRRvYrcR6Zy5nmvjmsW7mrBPdodwBSxshKNmfyYk1FOlDOJst6c4RmsAbi3qHg
	 eWpbR50gz/K80y9cshrApYY5LH47Ri7nJSZpYjFrZJLdqEIe2DjLa5tnWgkSM+ZvPT
	 0DxHYVnSiWy2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A0DB04D8EC;
	Fri,  4 Dec 2026 03:57:58 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:57:59 +0300
Subject: [PATCH net-next v8 3/3] MAINTAINERS: Add CS7542 network engine
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-b4-cs7542-ethernet-v8-3-4b625ce9fe82@gmail.com>
References: <20261204-b4-cs7542-ethernet-v8-0-4b625ce9fe82@gmail.com>
In-Reply-To: <20261204-b4-cs7542-ethernet-v8-0-4b625ce9fe82@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, 
 Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
 Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Willem de Bruijn <willemb@google.com>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796356677; l=837;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=1KzdVs1Yll9MRoVg6D16qVSbPengZL8v7TXQaaXdssw=;
 b=jUiYibkSsUuvWGpLPEQoA9vMKAs+aik0xPxivF2Ezr0uq9U9p0KTtYpRhha8+cW72Mwcgf4WY
 ieHEJeRJWdMBN7l5encCau58UCj9C2xlxIwCvYKkqQkqBfjLQHRB+LA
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

Cover the Ethernet binding and network engine datapath. The shared
global reset provider is maintained separately under global control.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 27bfe399c..7268b0796 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7213,6 +7213,13 @@ M:	Jaya Kumar <jayakumar.alsa@gmail.com>
 S:	Maintained
 F:	sound/pci/cs5535audio/
 
+CS7542 CORTINA NETWORK ENGINE
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
+F:	drivers/net/ethernet/cortina/cs752x_*
+
 CTU CAN FD DRIVER
 M:	Pavel Pisa <pisa@cmp.felk.cvut.cz>
 M:	Ondrej Ille <ondrej.ille@gmail.com>

-- 
2.53.0



