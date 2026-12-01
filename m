Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0E5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 19:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hi7x3MOn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3DNHEmJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZgT5ypupXZb47KPrJQFCD+FrpkSism4nghdoeFMIRgQ=; b=hi7x3MOn2yXOoAjbOqHj+2y2Cn
	MLN0TtSNuJX2mgw6iUu3ZtjuoVvt0BoHDPAi9e0Y562XNshpLu3SoCOlahIfeEphfbhr/8z2KbJt+
	Gv2MtMB29uHBgs5UJU46mY58I6apXT8VLjvXlQqTx1m2/pkCzDgcuJ3slGIYcfxu9FHKd6pRleEQk
	3vP0Z+3npBGNnrmMDGwSvZz5idJioWJwmSIviAvj7ReS8MPq0Hw4CS0sdMXLoxvjD45gsZFmijLxn
	MY2rLoifr0nbdXTHxD425/0xP6brK8W/8VOHBYUSdpsGP+nMV8IqH7gVr0Md3V28Gs+GiML6+Dntu
	7wgjcBjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTIS-00000009AIG-2yBN;
	Tue, 01 Dec 2026 19:13:48 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTIO-00000009AGG-3D9s
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 19:13:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 39B8B61F15;
	Tue,  1 Dec 2026 19:13:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152423;
	b=x5/c/SU2uDxbBTHT9InnRZ1cbMI8NOeNxEfAmoLoR/Ti2aMCe95Rwnewfm5X/n2HD+ST
	 oRGj6YPL9Uz+OyJLG7xAgQemCD9gnUaVqvsV9bMmSvCqZqONAycet058aRn8FwKwCwVM9
	 q4VdcpyWDpc54igBNqsQZmU1uiP0LX/r5zLwYQIVDTfJimwWKQFc5I9VbHAep9x+y5gVj
	 q3wBdPUbxcVO18vopE2diaayzpCbEBcqSrN75SZW6gnDJ6p/mdH3T4UJsO9uOhdBacId9
	 FfpKSzEPaebfdRvtxrgTo4oqqQkK1M2jRaAfbX/cXdYFde7ca6IL5jS5bbW2s9g2pMg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152423;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ZgT5ypupXZb47KPrJQFCD+FrpkSism4nghdoeFMIRgQ=;
	b=qy1OuJpW+k/NdnRJr7KOF1LuIEfDB3P9TmH66z4zW0zFAqhoea61NHPLe8z/01gYfWPi
	 uiKjsQJ2+oC703ZLUKJpFZch9nLbcnBh/hfwukvZv4YyB5VtMjaBFg1hlf52j800ZFDok
	 Jq7w4s/yh+DcZFDek79oK24otN5Qio/Lmpq3JZMe5WqOuGyxWjqDejWfkVOCmMlQy0K0l
	 wQNnrYsw05eFUAl1QhcafU4NcH3/0908X4bijAZwd9DE9ukS5QciBOmc2/UBVHUCIx7RA
	 leRCnvgdGuwdNZBUWzW2aiZV1d5LgUdr6jW2Pji2YBQpkadN7D5LQj/J4KYHZ/h7QTA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 037931F000C1;
	Tue,  1 Dec 2026 19:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152423;
	bh=ZgT5ypupXZb47KPrJQFCD+FrpkSism4nghdoeFMIRgQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=H3DNHEmJm0COLs4sxVsbIbcDIZsZkxfcJgMpT41Z8uY1w2EhrZjIjfylT9U9gu83Q
	 uaigUXYBpIHYdg2zk64Ym9MXbTBOGt/4JTCNL7LJlBPsNoVSJJZXaNJU19KR41k64W
	 n6n5jD9ygRUJ3YVnTTwUG7c25/iQNNwO9SlxrSii3M2wDGWYfkfvKehxv3+tPPR05W
	 xbpigrSwrqieqsKNAYonvFZGRcVerIloXc/KB8FUxbNavsQl84UaYr3I8S8xtHSn50
	 Nfx/jkZ+RPggrGXFqxpi6+J4KD0QHim64226J95f5OsB644bwwMeQ4sN1kgakMMhxl
	 C3p7PyA8YAwSA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 875AC4EF59;
	Tue,  1 Dec 2026 19:13:40 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Subject: [PATCH net 0/5] net: free per-open allocations and interrupts
Date: Tue, 01 Dec 2026 23:13:36 +0400
Message-Id: <20261201-s2p-lpr-net-v1-0-6d9279b0f3f1@mbzuai.ac.ae>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QqDMBAEf0X2uQdJFFv6K9KHai7tlRJDzoog/
 rupPs6yMyuUs7DiXq3IPIvKGAvYS4Xh/YwvJvGF4YxrrTOW1CX6pkyRJwoh+OvNNN72NYqRMgd
 ZjlqHcsDjHPXXf3iY/h1s2w6+j9XGdAAAAA==
X-Change-ID: 20261201-s2p-lpr-net-fffd7804d1b3
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Michal Simek <michal.simek@amd.com>, Esben Haabendal <esben@geanix.com>, 
 David Heidelberg <david@ixit.cz>, Jialu Xu <xujialu@vimux.org>, 
 Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Byungho An <bh74.an@samsung.com>, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>, 
 Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 oe-linux-nfc@lists.linux.dev, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152419; l=1740;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=8Rz9g3SoHlzBnht1qPJtPovL98qLM94lScuSk3Yr2/Q=;
 b=MXBK/0ra2cs/3aZ+7QmFwsBUk2ILO0k47+Zitp+Q8olYbBU8pL4aAIisRhiv4w2CCB4+YHXZU
 XUdDSNVxjHzAmjvVi+PKgof7LCH4y+w82J3uIViQ61Uvj7CD5L/D9z+
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These drivers allocate memory or request interrupts with devm in
ndo_open or in the line discipline open, so every open leaves them
behind until the device is unbound. In sxgbe every open after the
first one then fails with -EBUSY.

I found this with spec2patch. I model-checked the probe and remove paths
of the driver with CBMC against formal specifications of the kernel APIs
it calls. The specifications are checked against the kernel source, and
some of them are proved in Rocq against a transcription of the kernel
code. I also checked lock usage separately. With the help of an AI
coding assistant (Claude); I reviewed the analysis and the fix.
Compile-tested only, not tested on hardware.

The other 2014 sxgbe authors' addresses are no longer valid, so they are
not in Cc.

To: Niklas Söderlund <niklas.soderlund@ragnatech.se>

---
Arina Kharlamova (5):
      net: rtsn: fix irq name leak in rtsn_request_irq()
      net: sxgbe: free the interrupts in sxgbe_release()
      net: sxgbe: free the TX ring arrays in free_tx_ring()
      net: ll_temac: fix rx_skb leak in temac_dma_bd_init()
      nfc: nfcmrvl: do not use devres for the reset GPIO

 drivers/net/ethernet/renesas/rtsn.c             | 13 +++---
 drivers/net/ethernet/samsung/sxgbe/sxgbe_main.c | 60 +++++++++++++++++--------
 drivers/net/ethernet/xilinx/ll_temac_main.c     |  8 ++--
 drivers/nfc/nfcmrvl/main.c                      |  9 +++-
 drivers/nfc/nfcmrvl/uart.c                      | 15 +++----
 5 files changed, 67 insertions(+), 38 deletions(-)
---
base-commit: c712df600d056cc35ef7621e43c8e12513bae886
change-id: 20261201-s2p-lpr-net-fffd7804d1b3

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>



