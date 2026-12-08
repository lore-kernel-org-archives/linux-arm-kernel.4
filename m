Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A1B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EH7bcIOA;
	dkim=pass (2048-bit key, unprotected) header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail1 header.b=SPYGFUod;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=g6LcWh6R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KP34gLGKMZLoGMCun3evtqyeLuvBRJ3k4xGfTlsd9WE=; b=EH7bcIOAThgccTwhw1UYDJlD+W
	Wi7m8Btozq2QjeI0d0hl+k3CKPUFPv/EQycSfQp1fpvOp8GEFeXcposiSJaHVwMDgAtp53L7KUNQ/
	fD43CdbVqTYtQxgl/xwImEnuzGMj5MlAamIMZKt9Igu9FR/OQirYyf+TjyWHyYr8xGrgI+1FQABPI
	Mhb2MTiXPIvrSSHc1S/NWNUstzLnU8e7df2ltN6/Vnhviws6vj4YUQCAsO1SH6B57IiGLTepjuj0g
	V7qgNPohIF30ew1ciWInQrXB+5m3JXQQgJlnsfnMwZRdCc+IRe6TshydETDsJkzgXf5VYFrkyurTK
	zBo0nQFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaz24-00000009pIc-0mBz;
	Tue, 08 Dec 2026 17:31:16 +0000
Received: from sendmail.purelymail.com ([34.202.193.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaz1d-00000009pBn-0sZD
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 17:31:01 +0000
DKIM-Signature: a=rsa-sha256; b=SPYGFUod4KjGMm/bc1ro6kovR8ExlXptDhoawFfptmSdyh6TK2YIkEbuUKVeOrj4IvgR8IYQWjIPaF++ll8gLnKEiakLNhcpesCtnKvIiRaZLGGAE0g5YBjwtO44RSmVivQoMXN2B6StgSdy51inw7aCERL7o3LCMIQOL91VWtOiKhMedIaaumaWKPXqrmLGnZq8ccxQfFVe72eNFfH3YXX6izCzQZM+y20SMXzNAn6hYLCCYlhsogjyXBNJa9wXCJ322BXy11BVEQaw9bPYhIfVr0UhPvqdSZ93L9NVdHZ6KkpgCk/w+vepqAcvShiFBMxU0Y8Qp87iwz4bdtZx7g==; s=purelymail1; d=c127.dev; v=1; bh=KP34gLGKMZLoGMCun3evtqyeLuvBRJ3k4xGfTlsd9WE=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=g6LcWh6R0PTA/Suj8eOY/N+AM8KGSooWq4m6UFWeqUdtxctP4RFLY1boJI/mUX/WC0hU41rDn2vl2GP8YH/BArNmbK781U1ESmVjDBdJcb82Cy7rf/W+j9EmhjGP175beUq54xqEEi2bnLdcwoy40xbOeGq1b6ZiSrUHbdX47lN7fwq8KFz+mTFjC6b83WyOGoJvTU/lrxjC6mibsWhIdYlRo+dVekCafJY8j5VYP6WzwXAAJ7rS3uIVAFCp8/y/olkf9MUqMdySBP1Cs6iWEUw182TtkexDxEcNZxjutJEEMq3n4wifr4pmBaVa2JEM8ogsWGyDGX8TMniQ7qC2eg==; s=purelymail1; d=purelymail.com; v=1; bh=KP34gLGKMZLoGMCun3evtqyeLuvBRJ3k4xGfTlsd9WE=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1017243:43747:null:purelymail
X-Pm-Original-To: linux-arm-kernel@lists.infradead.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 739938292;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 08 Dec 2026 17:30:17 +0000 (UTC)
From: Johan Alvarado <contact@c127.dev>
To: Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Yao Zi <me@ziyao.cc>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Johan Alvarado <contact@c127.dev>,
	Pengfei Zhang <zhangfeionline@gmail.com>
Subject: [PATCH net-next v2 1/3] net: stmmac: dwmac4: do not treat TBU as a TX event
Date: Tue,  8 Dec 2026 12:30:09 -0500
Message-ID: <20261208173011.28240-2-contact@c127.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208173011.28240-1-contact@c127.dev>
References: <20261208173011.28240-1-contact@c127.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_093049_324705_7AB56014 
X-CRM114-Status: UNSURE (   7.35  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 1103d3a5531c ("net: stmmac: dwmac4: Also use TBU interrupt to
clean TX path") made dwmac4_dma_interrupt() report TBU as TX work.
TBUE is not in the default DMA interrupt mask and only enabled bits
are cleared, so TBU stays set on every idle TX channel.

With a shared interrupt, stmmac_dma_interrupt() checks all channels.
Every interrupt then schedules TX NAPI on every idle TX channel.

Only use TI to trigger TX processing, as commit 305deb54c6c2 ("net:
stmmac: xgmac: do not treat TBU as a TX event") did for xgmac. The
author of that commit pointed out that dwmac4 has the same problem [1].

On a YT6801 forced to a single MSI, throughput, ping and interrupt rate
did not change (5 runs each).

Link: https://lore.kernel.org/netdev/20261014045607.3421104-1-zhangfeionlin=
e@gmail.com/ [1]
Signed-off-by: Johan Alvarado <contact@c127.dev>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c b/drivers/net=
/ethernet/stmicro/stmmac/dwmac4_lib.c
index 02aa1a3dd1e2..55ca17233234 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c
@@ -188,8 +188,6 @@ int dwmac4_dma_interrupt(struct stmmac_priv *priv, void=
 __iomem *ioaddr,
 =09=09ret |=3D handle_tx;
 =09}
=20
-=09if (unlikely(intr_status & DMA_CHAN_STATUS_TBU))
-=09=09ret |=3D handle_tx;
 =09if (unlikely(intr_status & DMA_CHAN_STATUS_ERI))
 =09=09x->rx_early_irq++;
=20
--=20
2.56.1


