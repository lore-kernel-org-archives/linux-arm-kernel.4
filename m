Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9591B606A6A8
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 17:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uCcJZUex;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfvSe2pv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Eiy250lWAMcb46uNTOpE9yrwtJ7YKyM+2V+QvtveDDM=; b=uCcJZUex7IhOnHrxXuiOfNfR7T
	2d2AT48+3UW5YiXIZ6650pBKNtV4VmI0iCftwyoNrZGT/Tjbi+0t7ZVApFk1OPdZh4dxY8/thwqKP
	nmUARn9SqUMddc6hup0TRTUpOtYIXkHMLTZVHMIvtp83kaqMUwzjFTOfv/pa4+1LLJhczWX5AuXLv
	QwUa2gjkAlBvUgEwSMc1jSnonQdaLAp4nwtePJB61dNeWgPBmfqmv0Cb43jw/DV37MNSWHqFKILAp
	WK7DLdzmSs8h2PGEKxCTP6/A+GruIXbpiZ90CjLLOl/Fgh+5/C/r5G9oomMDkUi5nQfZPiAwznMsv
	21ylBkjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnjw-00000005Tor-285u;
	Sun, 13 Dec 2026 17:52:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnju-00000005ToB-36Kt
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 17:52:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1D15145069;
	Sun, 13 Dec 2026 17:52:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797184322;
	b=QasOVi2flkMen7bPXZOt5NsOGoCjXokxTA++3xHxlCX+gYiRqgFLoHyLYHLDXk4smeEu
	 fPazcklF5UoI6tnHVr+w3VSzbUwb/34AxPhlY6k6/usSS1opfnsvZGze+tEXhDHmPTArV
	 RkSdar4DrnbYIwa/zQvzPWgP0pAdNpi58TAQskmzGAZS7naat0fjTO3uCFbcjbXFCSs/E
	 qKrunyZ9B/lvSovlNDyLoV0oy7Yr84jKPQRoQobDdJ26U2W+6I2GA2XpxvrQk8POWoSip
	 AT2LO7fTNVEKJXs1SCxAN4vpG/OOTeebpPHrCzjGxs1So0TNXuC0D2T0tEngp24Axzw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797184322;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Eiy250lWAMcb46uNTOpE9yrwtJ7YKyM+2V+QvtveDDM=;
	b=s7K6a5fOUxoCNqjQ6twJehgygehih9dxglxfzTzeV0cqFsXJ2Fp7UqLpMLx+dTtcEXO+
	 d16IwfjNQzeFHz6kGNlA3AnJP1ym4SzY2gp4UyVuroKhQexsFyk4rT++3jzwF195nvzcv
	 /67HMZbxHkXD17jHhJkPPGESHUJrwCOdaIPg+3A2O8nExPZlPLpfR+RICE2QxoFm5HsjX
	 DNfkKIiU6hu3kDbi5GWhvc1NvGd4vg1twU/YWNBOI2bL8/xq1x9psBSyKCQp2mJ/01lvV
	 7WJ2t4bDm6Mff5NBjIpEReGoxnYPr4KbY+LHX2RMwVYcanquQZCpG41YYRCeitbhbzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 55F161F0156F;
	Sun, 13 Dec 2026 17:52:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184321;
	bh=Eiy250lWAMcb46uNTOpE9yrwtJ7YKyM+2V+QvtveDDM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=PfvSe2pv+FVuW+sSMGAq3RSnc5sgbydXtqW7zT2QRQEuuRnHBIfv0IV6HTkEMTbpK
	 plIttLSjaLHpE9opg22siD74Yt0AoED2DDd7I4pg600Iz80cTiQNs9Cixke+HgQ0FP
	 QbX/dFFjwS6CoJHKpg6sPMjCoLdlEMj8uyyWhCtsu+k/s87zzzMKdHM52SP80NXTIC
	 1zwd8LaPNq7nTI/lcWoHXVm4T3fVCH/qLRzgHrzb2sOnDeKaiPakNT18lncINUicn1
	 +BVUFYINAAqg5SRMCye8ZkfMR2CCa9v/pPq66fIjBPoZOYs1Dx96Hw9LcJ2UWd6unt
	 J5S0g7BNVstsg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D9E7353611;
	Sun, 13 Dec 2026 17:52:00 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH net-next v16 0/3] Add Cortina Systems CS7542 network engine
 support
Date: Sun, 13 Dec 2026 20:51:59 +0300
Message-Id: <20261213-b4-cs7542-ethernet-v16-0-0cf059deb94b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33TS27bMBAG4KsYWlcFh+8xiqD3KLogh8NYRWw3k
 mIkCHz3UmqKshLRpfj4OOT8eu8mHgeeuuPhvRv5NkzD9VI+wH46dHQKl0fuh1QGOimkBZCqj7q
 nyRkte55PPF547g0SmBTJseOubPw5ch5eV/Vbtyy48Ovcff89M73EH0zzYn6sHfn5pRw8f2yIY
 eKerufzMB8PwajISRhwUepApDShkFqzB7LOZAw5WGHsQp15msJa8PHwZa1XCv+n2Oltouulv7l
 e9KgjqWi8Reu/Pp7D8PS5nPewVngapvk6vq0PcoO1oP9d/QbFyyka9iSTEZW3cjdZE6ZJyEIkw
 UGR5aic2RKqJmyTUIUoHTBJOckQ05bQNeGahC4EB508JcsZdhcxfwkpoEmYQggSDjOSjxC3hK0
 J2SRsIYInQGE4B8xbwtVEuyNufQsMNmcXCe2W8DWhm4QvhI5WGmLM7OWWwJpoNxUL4XPMjpUCH
 XZNBVEb7a6CWJLhfEDSWMKBOwRqpN1XWBJKgbPnFDQGtUNkjWAbWTKqfMm4RC1BwA6pQlrm28i
 SUiFNzBlt+aP3iK6RdsZgyalEI5VXJala7JA6qNBOGSxJRRdy8iJnGf95k/v9/guDNhxuFwUAA
 A==
X-Change-ID: 20261123-b4-cs7542-ethernet-59c15dbc7e7e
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797184319; l=5048;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=IgiV1Y/B1ZMMXTDsbuE3uMPrneVaE309bYqHbwbqDy0=;
 b=O65koX+xgvmz2j71nmtJ7nlgf2xwn3++BdLaZxqiCIJ/sPBUdFq3Hh6Hfl+5bykV04TXSS/lq
 FhJAoRZdOG7BKzWXIhJlyEN9SfNkQz6OvZC2idOWs9Tzvu4PeWFwABD
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the three GMACs in the Cortina CS7542
network engine. It depends on the reset IDs and provider in CS7542
global-controls v7.

On Almond+ I got 128 out of 128 TCP replies over LAN1 at 1 Gbit/s
before unbinding the switch and network engine and another 128 out
of 128 after rebinding both. The sampled TX pointers matched and the
queue manager reported an empty address FIFO and no pending flush.
The test did not cover a stuck DMA engine. Both fixed links reported
RX pause and the MAC settings agreed. I did not inject pause frames.

Changes in v16:
- Describe all 14 interrupts and retain the three-interrupt layout.
  Limit port numbers to 0 through 2 and clarify the shared reset.
- Preserve GMAC drive strength and wait for FE memory initialization.
- Disable TX skb sharing, clear RX pages before their first mapping
  and give each RX pool lock its own cache line.
- Wait once per RX producer snapshot and keep the same boundary
  across NAPI polls so later arrivals cannot shorten the wait.
- Drain TX before stopping the last MAC. Check the queues and queue
  manager before reset. Retain mappings if shutdown fails.
- Let phylink resolve RX pause on full-duplex fixed links with an
  asymmetric-only partner. Keep TX pause disabled.
- Reviews:
  https://lore.kernel.org/netdev/sashiko-outbox-266875@kernel.org/
  https://lore.kernel.org/netdev/179717527748.3136.17904285689990900818@kernel.org/
  https://lore.kernel.org/netdev/179717527587.3136.4918588885641847150@kernel.org/
- Link to v15: https://patch.msgid.link/20261212-b4-cs7542-ethernet-v15-0-97afd80ff2b3@gmail.com

Changes in v15:
- Use one lock per RX pool to claim buffers and hand them back to
  the queue manager. Keep a shared lock for the FIFO and refill lists.
- Defer RX tail and ownership retries with a per-port timer. Preserve
  the settling time for DMA and report the actual NAPI work done.
- Add MODULE_AUTHOR() and keep review links in the cover letter.
- Review: https://lore.kernel.org/netdev/sashiko-outbox-265579@kernel.org/
- Link to v14: https://patch.msgid.link/20261211-b4-cs7542-ethernet-v14-0-2952383cd640@gmail.com

Changes in v14:
- Drop the RESET_CONTROLLER Kconfig dependency following Philipp
  Zabel's review. Probe continues to require the seven exclusive reset
  controls. The ARM module also builds with reset support disabled.
- Follow DT property order in the binding and example, and separate
  the fixed-link node from the preceding property.
- Expedite an already pending RX refill when the batch budget is
  exhausted. Keep the existing retry when the hardware FIFO is full.
- Preserve the DDR tail settle delay and limit it to once per NAPI
  poll. Repoll before waiting on a second tail.
- Link to v13: https://patch.msgid.link/20261210-b4-cs7542-ethernet-v13-0-025bff965171@gmail.com

Changes in v13:
- Refer to global-controls v7 in the binding and describe hardware.
- Gate the driver on CS7542 or COMPILE_TEST.
- Verify RX buffer ownership before claiming an RX descriptor and
  require rebinding if ownership cannot be established.
- Let phylink handle carrier and fixed-link GPIO. Apply RX-only PAUSE
  to full-duplex asymmetric fixed links in the MAC.
- Preserve the unused QM MTU field and document the XRAM and VOQ setup.
- Recheck the XRAM tail before completing NAPI, batch QM FIFO refills
  and keep RX interrupt coalescing disabled.

Series dependencies: https://patch.msgid.link/20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com
Review: https://lore.kernel.org/netdev/c6ff9d655a384d2d8d0a1932fbf45306656f4f8f.camel@pengutronix.de/

---
Fil Dunsky (3):
      dt-bindings: net: Add Cortina CS7542 network engine
      net: cortina: Add CS7542 CPU network datapath
      MAINTAINERS: Add CS7542 network engine support

 .../bindings/net/cortina,cs7542-ethernet.yaml      |  212 ++
 MAINTAINERS                                        |    7 +
 drivers/net/ethernet/cortina/Kconfig               |   14 +
 drivers/net/ethernet/cortina/Makefile              |    3 +
 drivers/net/ethernet/cortina/cs752x_fe.c           |  477 +++++
 drivers/net/ethernet/cortina/cs752x_ne.c           | 2225 ++++++++++++++++++++
 drivers/net/ethernet/cortina/cs752x_ne.h           |   13 +
 drivers/net/ethernet/cortina/cs752x_sch_tm.c       |  690 ++++++
 8 files changed, 3641 insertions(+)
---
base-commit: a53bed0517b24acc34c90244e81c675f9afa6056
change-id: 20261123-b4-cs7542-ethernet-59c15dbc7e7e
prerequisite-message-id: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
prerequisite-patch-id: 27fe25055bcadb3c3fbc8b6788f31c2fb791df38
prerequisite-patch-id: 3a72bfb97a8b8d54a532e67116fac24ef8e4cddf
prerequisite-patch-id: ba09f70c0f7c0acf2fe012c5ef8e06a05710657a
prerequisite-patch-id: 66fccae72a8f951ac0ee182490e98543af29bd89
prerequisite-patch-id: 7fbe9405265ef3d1ec62811415a46c0061afd7c8
prerequisite-patch-id: dc663ae1878ed0321a83eb8062ecf4fc379f122b

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>



