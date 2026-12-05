Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD2E606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 14:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0hUXsR0/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXscXrKo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HrkkS+1iBV5dpRkVmrcH6dYRjPHHI/E6R6W7zKci9rg=; b=0hUXsR0/lA6HGp20ZiUJkr3T12
	hqE28m4aS/R9Jlp3XXRMnd3AHZpzXBtg4GmpiCvId+QrIn1zFenWvtNs7De1OL/L2DWI4TzBw4n1S
	pMwYNtZcz/L2mWFS4ZHnpllwI455xTrwrMROfByeeKMgD00ff3YBoazPhVIghMN0EDpkBWC18Z8yD
	kUhmhdLPP76g7Dge5vueqUnqyoP6GSj7J4PEhyB9CTq0OPbn7zBezLuRbij9OaniJwzQ86n8bRj//
	sE/Q98Ss4xtxpwssG/WGRX8Xqnh1ql6y5j3dvwcfBWT2IT4YsqeB8N0pJgkPGYsgfaaG1/y3qKAJ2
	BjcNvMKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZqNf-00000002Vla-40nF;
	Sat, 05 Dec 2026 14:04:51 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZqNb-00000002Vjl-0PYK
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 14:04:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 299DF61179;
	Sat,  5 Dec 2026 14:04:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796479485;
	b=N8KdBya+VpoED+A0X9JjqYJlFWFhQYfuv4hC49fKqjlhf6svzcVrlksB4MGCyrPbdUBQ
	 K9R9Gy6eBcGyFIWBmpHZmGdLlx1LOfdeMVL0plpSQf6sP13GaFChoTo+CwPzOP27bjc2U
	 eTa0NoXCNB2z11ccLxtNP8sw4UPMzr5ks47WA1+E9WT1+1nCqv+Dsechd2leEBTzogBkM
	 e6FxD4E/EmCPLYZDN93kut6uxKHTmRM0zlix7RrbnajQOYmC5f62oPNMNnhAzFYDIh5qk
	 KaH1DWvQevJpVHLtHqMhUgLmS2QGjepcBmBdHWlCmjP5XlxWsPvKrfhjVv6uZ/tMrzA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796479485;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HrkkS+1iBV5dpRkVmrcH6dYRjPHHI/E6R6W7zKci9rg=;
	b=S8rlDigcxvjVsCsk1I+UIO5iekJTtyE5oOEqgRA867h+Apln6gVGF7sLcxP6AzRn2t9d
	 NFz16mqOeSR2H44yysHme3UP9zTV/kGqb+AM8YVl0U7to66VE3A7amNWlTxJn1VHj9h6t
	 xhzh3X9qtbQHdGEh77lp2fcdLx2NhdPtllVlXZAjpf7RjtY3e2I4/Tm5ADKqZNUSM0w+W
	 jppcUO+w0MQKywhOspUnpOCxL4Vxrs+3nUQAfEAQQhw5kktXDDoTW2TJ91lTUOcxkBwwA
	 EcEbKYRdDiSUOXLa+J6zQ3WqjfTjAovmDkmoGbUsVZVA0z3/y6u9nNVNIQ00uODJKZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DA6621F00A11;
	Sat,  5 Dec 2026 14:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796479485;
	bh=HrkkS+1iBV5dpRkVmrcH6dYRjPHHI/E6R6W7zKci9rg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YXscXrKovoHkC9G5lkNDqBES2y1hMjFafjpC8DtSAftzj3idR72LHTSN1LM9NOkoT
	 JO8DKSrEfCcKBFG/WHQVzwMqXu7XV9lSnapF0hhzhTxGtNwa8g8EAtO2oFBVxNS7+H
	 ISfYCePJNTdiibOo/57Bdwf8gmP3bxZxZJGZAWS+SOAQdXYFpmcWnrC3xNeeCf+GyU
	 eu+i80V8pLyBsV6GYBid2yY7bZcdd6Yf8GqMO8i3Sfdr52t4E24JDqyuWPzafN1+Y1
	 0tLKc8WKFGgLZp9sVCRy8zhCezZ+BNh91WhJ89YqAoAVzDt/nOQbOtslEqJVxY7QHS
	 OtHfZxmfV0P/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 652C55035F;
	Sat,  5 Dec 2026 14:04:44 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 17:04:45 +0300
Subject: [PATCH net-next v9 3/3] MAINTAINERS: Add CS7542 network engine
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-b4-cs7542-ethernet-v9-3-8fbf7e3314a5@gmail.com>
References: <20261205-b4-cs7542-ethernet-v9-0-8fbf7e3314a5@gmail.com>
In-Reply-To: <20261205-b4-cs7542-ethernet-v9-0-8fbf7e3314a5@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796479482; l=837;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=1KzdVs1Yll9MRoVg6D16qVSbPengZL8v7TXQaaXdssw=;
 b=5lz58/4cak/HyarYi2ST1+iQrwYZpEzrlE/++0dxE/E9gyvFhvIMcgoe12rhzPb/Pee+7tXHR
 IMtukokERrsC7aFQfWkMT/8jnXPED+eUZCq0zzOmDWyNemLdRkIP0ta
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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



