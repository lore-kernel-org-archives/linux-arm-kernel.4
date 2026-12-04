Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32332606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 20:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tv3905LK;
	dkim=pass (2048-bit key, unprotected) header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail1 header.b=XMcBVKQa;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=lH266G2b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KP34gLGKMZLoGMCun3evtqyeLuvBRJ3k4xGfTlsd9WE=; b=Tv3905LKCW0auN0uHSixwGcI8o
	YtHkwiWHEURKoI6L3rEtmA2gWFbYzCvYRBSPeBygsHecAmGmd6KV55KucYdPHfWfJsFe6qNMKk9xE
	bwX8rPBnwHkzo4naDI2tkBw75tNoH16BHtiE6qbzxv+llDWQWGJu/mLLpr0eYx4RSYKS1lrpDtjor
	fCQq0eSnMzWF7SOTl2u95p2Ay14IE243me6ToLueDf1hwxiJj4WWjPWLRQDe/sPOWM+orTQ9E3yWQ
	h3dq5tTDiQX8kLDibJs6QtVbQRxzjljP3M9KgNQwy+HR2MyMa3Rm2hPhB/G6OoVRA5i9D5RBqKSab
	UivGnRtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZxG-00000001S2l-1zVb;
	Fri, 04 Dec 2026 20:32:30 +0000
Received: from sendmail.purelymail.com ([34.202.193.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZx7-00000001RyI-1M4N
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 20:32:26 +0000
DKIM-Signature: a=rsa-sha256; b=XMcBVKQaywc48AhI9TkUPXtK/WaXk/EVDgQz/onfcMx5D0tBSKMV4JQRjC0M6ZAom2izD3rLO+M1jX2auO2Zh7iKWqvaZQpYqH4xOcKzicsWjkxVemBUtufMKId/dARIN6qqxXV2Jw8czcnKZgR3Yt9TX/T7UoAFh2JXDDXJcvu3D61L5gH8sQoPMKXFiU+/R9hfSl8tEk3N8j189q4/x4/7Eql9AQ8hQmUNuW3iW7Exn7uJfLS0WqfwKxD4OVO1jEBVrwzOrm1XrE70EBRMgG0YCLRb9roChs0XKLzpJ4pfmkOch5+oaHgX/hoQWEE/Axoff2GmV/izgjtQja9HSA==; s=purelymail1; d=c127.dev; v=1; bh=KP34gLGKMZLoGMCun3evtqyeLuvBRJ3k4xGfTlsd9WE=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=lH266G2b+y3A6VTthAOLK4jU5g0ZsDnHtO595L65N0/Ah8sgGETARGwTuxc+moSzKBf+iAHnKTMXrM3gyNsdJ8aYdt38ZecdZPBmhpDNFwx1nIZ/r4m4PuBTJWf3ZZKy1X3KfL3LooE2ZUf7DrDPoPp1igKBxc8jLPgXGx6TH215sFLr3aGw5b/23UOG3DnGPWQpNYjZBUeglXOMxEskFjuDY3kz67JiwQWcKuISO+3AdXkfYFLOzShsE3thdDXN/Tp1GlVIuD0IDFtoIE1L/7lua8i1bt7cGYI9k6E3jg4cORGbf+7NeTL863GG1AV34UHQXlh1td+UmyIVWS3gvg==; s=purelymail1; d=purelymail.com; v=1; bh=KP34gLGKMZLoGMCun3evtqyeLuvBRJ3k4xGfTlsd9WE=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1017243:43747:null:purelymail
X-Pm-Original-To: linux-arm-kernel@lists.infradead.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1451670068;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Fri, 04 Dec 2026 20:31:42 +0000 (UTC)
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
Subject: [PATCH net-next 1/3] net: stmmac: dwmac4: do not treat TBU as a TX event
Date: Fri,  4 Dec 2026 15:31:28 -0500
Message-ID: <20261204203130.287919-2-contact@c127.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204203130.287919-1-contact@c127.dev>
References: <20261204203130.287919-1-contact@c127.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_123221_562651_8C2434F9 
X-CRM114-Status: UNSURE (   7.70  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


