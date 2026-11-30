Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D890606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 22:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pXAsfML1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MD6Si2Wv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hVQZUeaOFBv2OQm20I6mmuwPIV1JZ6C3Xo4OIxrE3BQ=; b=pXAsfML1ZrswhH2X6+mnBfNVrX
	NoOL5RoGjhDjJ03xeEY0Jhu9kp0gdVimZeTHJq6LErbwF6VdJDjoNS8EK5vUlvqHHfXlwp4ypEQK1
	0Ywpdxhmow5SXP8QkyBR2Tk+FEsKkG7u55TAm6SNLKLCIWCzky+h1tV4j4PeYYLiPT00YixiDNE0s
	qFEYgA5sLRd4IrSakhIOEO/cCudo10Cm0vOuiDlmgIAgFIj9hBgiL3pgZSCVzVdUnOe8sUBIyLplr
	zxyVENM1molU47TPcFhrnDxyz6089Kp/CY7BEJ7GVczjrhJn8cxvSa89OuVAoZeadIw1P+wd6IWZR
	hjhZDFgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9X5-00000005x14-161N;
	Mon, 30 Nov 2026 22:07:35 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9Ww-00000005wzn-1QQw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 22:07:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EA61D42471;
	Mon, 30 Nov 2026 22:07:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796076445;
	b=URIf/TmqZWiyXRITLmdjrVU8p+n4mSBgYlQoyMqYp2y3sQv2G7drIi8KAgGC/ORwReyF
	 hMX1xaxOydECG2XgVNVyvncjGvzLI+yNBMVm1IFcwBVPT7nwRqBroijeUpGWtlZV4OLH5
	 R/03sauxjsDC6vwdgMO004NQ3mnvcnI1YTGt+jjZyf8p51abMffoiPsPdZxo4JJTOQt+D
	 082psEB8SV3Lwp8I3eRC62yadBxQN53vkYnt6HzwtpXD9LX2nTqjPx66l4xRnijMjcVVE
	 K37kkPDpm3ktwvONsSdbsd9vNWwUxY8aHMORPRO5c24upBAo83FPBMyQFtadC+v9KwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796076445;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hVQZUeaOFBv2OQm20I6mmuwPIV1JZ6C3Xo4OIxrE3BQ=;
	b=pRAwCIXxHOeVAjUWSUmvmUcrTRUX063IUeIuj2c2Ujj6CloKYl38bhu1177Dfb48MDlo
	 Te71Cq1UUXYI8W5LboiObb88/34wPi7puTHWVmoR6ok+tKQqxbEQ90drP5PKrMxDXKz6H
	 9JqZFt9HOYwmHo7PCjohiSj4WXhFsIZ9qCMmr3JPBv7GtdUB0yzS9I5lBJ47L7c4kxkVp
	 Q0rUW4uDV2fA0u4BhdVJWXv1yzJxWenFwJTavan9FT1PWwTbHcDOQP0t+pj4rsjvFGn4Q
	 euUi0iWGx+pK3Cfu2U4eJSg7d8mxtlGFnNPmG429B0o1yYafIQ/3S4DmdObrr6GR80Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9FD911F000C1;
	Mon, 30 Nov 2026 22:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796076445;
	bh=hVQZUeaOFBv2OQm20I6mmuwPIV1JZ6C3Xo4OIxrE3BQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MD6Si2Wv9L3n0Vr/ZQxTSz4e3d9tXtxWGpK2s6cnUKaleXyhq0JuVWwNsV1FSjJ8b
	 1scqzRANxK25UO+tTK1gyxX4m4vfkiZTxqMLNfZpFyza9KEA9+JHxOacQq1D9WyZVv
	 qEKzqMyOnEo2YeMPmJsKvlwImp6YjS76bY2Lov0Ep1lWTqCeUjVFWIqq7qxtJRiPfe
	 ChAj02LQe/7JOO1D8xH8vZWpVCcLbs/4pyyuf0xHUhsSeXxwL0kFVkphT9tk59A+ar
	 QYMcSiDgIrKKpDu5zYbgZC+Y+svYyFQqtNE/qPUvSgtfGq6A/aRcZBS0Qo83kXYI+u
	 OY3CsoK2obgGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C47B4EA64;
	Mon, 30 Nov 2026 22:07:17 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 01:07:10 +0300
Subject: [PATCH net-next v5 3/3] MAINTAINERS: Add CS7542 network engine
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-b4-cs7542-ethernet-v5-3-0c079f9c8b1b@gmail.com>
References: <20261201-b4-cs7542-ethernet-v5-0-0c079f9c8b1b@gmail.com>
In-Reply-To: <20261201-b4-cs7542-ethernet-v5-0-0c079f9c8b1b@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>, 
 Linus Walleij <linusw@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, 
 Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
 Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796076435; l=937;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=DBRJjVV3hiiIbRTZ8foq3X1SNngfkVeImNSp0P0VJEI=;
 b=Iyb5su0Yi3VcdXDXrXW005xzRPth/CIYfAq61hW7Lfu0+x1C0VRMw3EF0cUKQ5oMYN1uebnqv
 XvOx5hDGzE0DpaTKsTzRcRol3SGsjAYzIw9ybIhQKgO/nOq7R+1DLGH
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 703e95e83..53d482457 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2961,6 +2961,13 @@ F:	drivers/reset/reset-cs7542.c
 F:	include/dt-bindings/clock/cortina,cs7542-clock.h
 F:	include/dt-bindings/reset/cortina,cs7542-reset.h
 
+ARM/CORTINA SYSTEMS CS7542 NETWORK ENGINE
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
+F:	drivers/net/ethernet/cortina/cs752x_*
+
 ARM/CORTINA SYSTEMS GEMINI ARM ARCHITECTURE
 M:	Hans Ulli Kroll <ulli.kroll@googlemail.com>
 M:	Linus Walleij <linusw@kernel.org>

-- 
2.53.0



