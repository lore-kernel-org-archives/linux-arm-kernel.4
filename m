Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11AD606A6A2
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 15:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RyDCPrvs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DW6AB2f4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HrkkS+1iBV5dpRkVmrcH6dYRjPHHI/E6R6W7zKci9rg=; b=RyDCPrvsOPxR+PXdNEW2eMvzmQ
	a98HaLynWrVilNCV0NsnIkkxerBX0V6ae9G5d/HJSXTdlSv9WhuBqTztOEPmUwWEJHp99p9S7NLG1
	MJ0NCC03jv14fLsNyfC5fKAq5Nd2RI2ZDQjkuookIt9mdK3cA73ZqEXBOWsw1Na5Ks4yHjTw6cPqe
	AHnf17VN8DozvhWMJivA0qldZpmuP0aujKZb40PnYtvKqt4jMaMtwKEQRVWWNpsFZ5McRGje8vbub
	LmLMcDUF01FwmxYeaA6NXTKXnwo3ky+aEidmCcsDTcpVbO4hcajdRDlg0ya0C4kTsqc/FZn4bysSK
	hIJz+N3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaDxv-00000003hMT-3T6u;
	Sun, 06 Dec 2026 15:15:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaDxt-00000003hM7-3T7J
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 15:15:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8E43A413A8;
	Sun,  6 Dec 2026 15:15:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796570149;
	b=mgpqYUHOMZRUEU2+XG0z3GLsUKVVIO1aScwQjGMg881yVyNua0CXsvj4XKHkhFtvRBqY
	 pQViD8Iy5SUx4VPIOIDuRJPMYgFRomh1qMovrpqXcYcruoaT2s9knOkkvKO2Qmc2ndB3L
	 F9rnfaL1htpgjDFcPLKbb0LQ6jD8eGT6MYTp/38kakKo5YVMBZNe72xylmbr0fsVzLCzp
	 WbG6PUSFF/D7I3uHtAjASMskavatw+tNVpoidIbEmgSqvSvBu2Y2VVFH+ylNjZN/5zJp/
	 OqsG+ik0+/bSSSVGb0GFUx/O1K3X1YCkKOCbn59mqhwrNyx9HouYyJAbSnS96l8qtUg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570149;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HrkkS+1iBV5dpRkVmrcH6dYRjPHHI/E6R6W7zKci9rg=;
	b=kmzUZkhYLI1bgRqS6x1FdqBDGYBtHsRHHR7pf9fW28o/a8NdCMVy/3WGqYV2V2NphAaG
	 dHZ+DLTx59EzCPbPCXV0DTSwCCaWgw1ZdfspGl95uoI241zxauYN49WxdTM1CKxbSQ2J1
	 vkbZY4GDI66ekd97l0Tz4VVhZh+Y+7tWsD/AhVQWmj78R+mFDCyXAN/w3/oIL9+8onitR
	 aizu58EJPEL/rJHexw9z0g2WcqYfAPd+k4iv2T9GeQTZSpGbcTJrzn9e6jJrYmK19xOfD
	 LtmnV6TjWS4s+XnhH7IiwIqRniSSJ/gPTsQS/SIX/D9In3MAgrK+hMMuzCdC0LFpFMA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 812F71F00A11;
	Sun,  6 Dec 2026 15:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796570149;
	bh=HrkkS+1iBV5dpRkVmrcH6dYRjPHHI/E6R6W7zKci9rg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DW6AB2f40LwdRhC76QrAb73d+Pn5OjwZZUvkNJ/5Rp5FXSpwRHzTNwa3igAnoUEmm
	 vBl/ne24mqPc1cHIJuu2IInPbsDlO58kRMvEc6H6vKu/CBPXbbpEDMsgRzS+glZLHd
	 9kL9edYaqswGvth+Y/0IddoGsQqj6Ckj5Cy7voflke/p9O9FOqLoyqYHmrTXyoaF7Q
	 U6Ecd/FZMxW8mUSuCD48NUc0O9hA3XYlq3K9agElxXq/kM7lHriPB5ieuRsCHE7F/D
	 2VuohkV4ielUsB+YeD7NAg9lba0Bw/1leUewJNtJdWNhWjUoSJ1OHFiZUwT4lCWH/b
	 5PdUuWricC4Kg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0B15F507D5;
	Sun,  6 Dec 2026 15:15:48 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 18:15:36 +0300
Subject: [PATCH net-next v10 3/3] MAINTAINERS: Add CS7542 network engine
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-b4-cs7542-ethernet-v10-3-d78a9c49c6e9@gmail.com>
References: <20261206-b4-cs7542-ethernet-v10-0-d78a9c49c6e9@gmail.com>
In-Reply-To: <20261206-b4-cs7542-ethernet-v10-0-d78a9c49c6e9@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796570144; l=837;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=1KzdVs1Yll9MRoVg6D16qVSbPengZL8v7TXQaaXdssw=;
 b=BZFSZVohGVlPpdwMffpT/CX/FUksINJ8x37Q0yMCdWuzFhj3wFOK/3o6qewSFQEaQuLdxqXAc
 jyx/c+finxgAGxFdlOP492gM1orQmuGYNNi6+o1caYUpngMM+rxUwry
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



