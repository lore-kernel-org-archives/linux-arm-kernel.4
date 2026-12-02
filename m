Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB384606A325
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 07:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wn90mDqc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nrWeiqLV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gzGkg26BS0d72zw5D4m24g90spKiBbef99rz0VSAwx4=; b=wn90mDqcaR3tVF/P3Kjt+u84F1
	N4hjidM/V5ti5rffgonqAcj0yVVQsA48Vy90G8Pii7mWCAk2AG25kjI37FkAcsLz1/C2eeZ/FrP/F
	3/Crv4CFTnMJztaGP5tBYX9zgd8sbsMfouV5igXTILzXYPBusDB6jogfJWli5WH5wDPEVkEc0AaZO
	0sZqORhmlqBusUVIDjZuqB8YTCsJh161eooCX4tA2t0abPlcs3MqknrazGNaAYD3b7UrgY/eY7Pgr
	N6VatTHfORP7/HkgHD+bDRTjLFfUXx/IFwIuXZ96yn92yTgTBGaMUeyPw7EQ3bcZYop3fCQQ8Euty
	hDP9BqIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdn5-0000000ANtE-0jJs;
	Wed, 02 Dec 2026 06:26:07 +0000
Received: from mail-oa1-x36.google.com ([2001:4860:4864:20::36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdn2-0000000ANsH-1sis
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 06:26:06 +0000
Received: by mail-oa1-x36.google.com with SMTP id 586e51a60fabf-4bd734cf350so7352862fac.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 22:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796192762; x=1796797562; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gzGkg26BS0d72zw5D4m24g90spKiBbef99rz0VSAwx4=;
        b=nrWeiqLVto9gQ+hwIDVVjl5SFjDe3yJUKZ1vuwnwWV2cb3E//P2yGHBtBS7cWHPQQ3
         lAszRvxCzChVLda+B8daih/+y3HAdbrBnChFAwrfzC8yn6Yk7TbQufV7lNC7nd3e8uRE
         3ZO234zgwFhQ0kbSzEMIVr8chymbudqSRTDlvo7un7UfWs83GQIQfJr1AicivsE2iObU
         yRjn+UHTLNoomqObiXeyFlR3fQgamHAhZ65QAD7+lXiMLHFUdCVUaBkMF0JZY+ldBIBA
         mW1S/4mrZlOSXTQKnuXfWx8rDZ60oXpeW+DD47w83nRXoc4ksM4IUqsyKnwG/0TDDYmG
         CcxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192762; x=1796797562;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gzGkg26BS0d72zw5D4m24g90spKiBbef99rz0VSAwx4=;
        b=OLjxAeJbmkZ+FSw6yrwkjM/06sU6QBkypCaIAPzjW3hFfhQ3nAMWeyawebQ6V/FDIG
         Hy2fv48VCe3+c6vNlbrDYkDEJSiOk4uShuMKCjJTuQ7BgiCpqC+F60eKLXK9gWQDQ1UA
         sYdHwgSvGu1ckaxO98LNDS1Izc7pJ2zlOtmvYuOObJi0ofBDBkc7SvQ0ID80mXztogJz
         zRjlhb5FQEPa8DaBauckZNEZXgDkJcQmHBIjgxEImxCmOFVOM9CP2P0rSRTMLEbvPy7y
         2fMQRo8HIpMZEWtB6kv9NhGf3QRIeQad/6fTMHKZvAyAmWRvs2zaExnHExdXGO6+hdk3
         zGEg==
X-Forwarded-Encrypted: i=1; AL+hErEHel/l9KYoz/tMBAETyJ2xjHePJKzbnOn0xksJl8f1/9Jy5IPUe0xlHuAqvvjx6538+Yorlrc7KqhodzWNdxwk@lists.infradead.org
X-Gm-Message-State: APuU4Z/I3un8LZTmrjhbZqFm3PWIfNmDiEcTUkOQb+A4ulkHPbBxWF+l
	BSy7GQxcXY8en9p5/hOW6+9cxtG3/+EC/Bhe2/VTZlkfNzB8e6mFlV1I
X-Gm-Gg: AZFdTZeHy6jqYsPkq8g4JGq1yYWdogXuFQJvlDj5A0wlLDFJsxTSwQt6Pca4WZ2VZ0K
	mOOkyNE9MWva69S3v8ikq1eMS34JINe3yHZwoos3b7dzD4oQmhZBxI7XwlnJtxzfgFiFzAreIRy
	rNzqi+LJVlaPlMwycTd20kB9U1bShDkWtt8y66/tfyo6YqsmerdoDjZfDzn0pOZoFrZjU164BO3
	yXiuBUoKXJxHcZcBGrw/IbiXZbWiVvMBvvL5JhU5W0kDXsza6L3l1wTIov/xAC5qwzVKTaqWENB
	ZxEmqFLB+X0Bhnwd8+hvveYzUFfA00CiLRBMn9FKyLm3j4Gws3ygO1+eSqzih0MbleZZJHmhgFZ
	kSBDoWeTlQMZ0f7BVtfRcG64roRd3aMAgALHLLYuRb5cNHJIEmdQx4bjvW3KEXWAFY34nFRgoQG
	+IRhe8TNPJnSTX6CZnOZFYzRNfEqGtw8m5VzGdNbmYJ2qR2Nt3DzD06M5Sjtc2N9lu+HuHB1L2G
	vYNu+As9JY4x7TB5s0CqDDj86scbIKBZOBuO6Hhq2+f0zP5XmoREgqBU6ZQ9VNAjAS8lPyx1Cz4
	BSHdjK36NpeOfN2uRXQeRPrUx+o/yUJjdE4/5J8YNSAX3jo2FuwpRgJ3i1X0nQ++XoxNxhvAdkd
	PvXkvio+LsOJ99dlv1LUxQR6gA9KRFNmCWW1gUyTHNJqX9eaQ83F429eZge4g8EtOXf4Zv9TLQO
	wcr7jN8TBBRYUei/LbVUfeiexZcX2/scAYNsW9qYVMLYL2CkO/LXTHrA==
X-Received: by 2002:a05:6871:e498:b0:494:21ea:9805 with SMTP id 586e51a60fabf-4bc83c544f2mr38750390fac.32.1796192762604;
        Tue, 01 Dec 2026 22:26:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5b07d766sm33499846fac.2.2026.12.01.22.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:26:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH net-next v3 0/4] net: stmmac: support ethtool rx-all on
 sun8i
Date: Tue, 01 Dec 2026 23:25:41 -0700
Message-Id: <20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XPwW7DIAwG4FeJOI/JmAWynvYe0w6GOC1TmmxAo
 0xV3n1e1kMv0yQEsoy/H66qcE5c1KG5qsxLKmmepLAPjYonmo6sUy+1QkBnDKIul3BOVY6pSzq
 vNI56MRqdczEOSICgZPYj85DW3X1VE1c98VrV229HiHeO9Ye93c38eZHoehsIVFjH+SxBhwaos
 54scNuGwIQ0BDBxgGA5QjS9757JW+p3/ZRKnfPX/p3F7Ng/L5cF2oEXxnuMrXs5nimNjxK/iwv
 eK+1fCory1DPYIcje+Xtl27Zv4my9L2gBAAA=
X-Change-ID: 20261122-submit-sun8i-rxall-v1-2666ccf2a020
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>
Cc: Jakub Kicinski <kuba@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_222604_502471_CC9035E8 
X-CRM114-Status: GOOD (  11.36  )
X-Spam-Score: -1.8 (-)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On H616 the PHY can count a bad-FCS frame even when it does not appear
in a packet capture. Enabling rx-all lets a capture see the complete
errored frames the MAC can forward. On this hardware, a 64-byte frame
with a bad FCS reaches DMA, but a 63-byte one does not, even with runt
forwarding enabled. Both lengths include the FCS.

The sun8i RX checksum-delivery fix previously posted for net [0] is
carried as patch 1 here, superseding that standalone submission. The
remaining patches add common stmmac RXALL handling and enable it for
sun8i. The fix and feature were split into net and net-next submissions
following Maxime's review [1], but the posted fix cannot apply as a
prerequisite on current net-next, as reported for v2 [2].

[0] https://lore.kernel.org/r/20261125-submit-sun8i-rx-features-v1-v3-1-79273f18a028@gmail.com/
[1] https://lore.kernel.org/r/a91278be-9c14-4769-81f1-38497c38c47b@bootlin.com/
[2] https://lore.kernel.org/r/willemb.218976a7774bf@google.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v3:
- Carry the checksum-delivery fix as patch 1 against net-next, superseding
  its separate net submission and removing the external prerequisite.
- Rebase onto net-next at 0a837a30e55b, following Willem's review.
- Link to v2: https://patch.msgid.link/20261125-submit-sun8i-rxall-v1-v2-0-4de03fbde087@gmail.com

Changes in v2:
- Drop the RX_CTL1 lock and leave DMA start, stop and mode setup unchanged.
- Align the EMAC_RX_MD definition in a separate patch, as Andrew requested.
- Apply rx-all alongside the other receive filters, independently of RX checksum reporting.
- Link to v1: https://patch.msgid.link/20261122-submit-sun8i-rxall-v1-v1-0-607789772c56@gmail.com

---
James Hilliard (4):
      net: stmmac: dwmac-sun8i: deliver RX checksum errors to the stack
      net: stmmac: dwmac-sun8i: align EMAC_RX_MD with tabs
      net: stmmac: add common RXALL handling
      net: stmmac: dwmac-sun8i: support ethtool rx-all

 drivers/net/ethernet/stmicro/stmmac/common.h      |   4 +
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 115 +++++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/hwif.h        |   4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c |  59 +++++++----
 4 files changed, 150 insertions(+), 32 deletions(-)
---
base-commit: 0a837a30e55bbea2afb01cf0b3ec0c1d789a73ad
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261122-submit-sun8i-rxall-v1-2666ccf2a020

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


