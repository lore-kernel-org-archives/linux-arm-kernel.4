Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2396D606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 13:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h0MCA3QP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GwF6JTX7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mMwAoN+PQ3QLbL0k40piPdmV8+ltu4AqcG0Ya7+CEeY=; b=h0MCA3QPK+YQqYXDdLufB+iKVj
	aTFKwJWHXxJqB3qbtcWFy+e7lcUcNrcO8zRlrjI/CFS8NjRlnmDPka4VYGLgUEFFgJmYz5GoO4adh
	iSDobvkG0AF8oQhLw1V1ER9pbSt34ZMzw2XnLrw1g3tFEvmzHb8IV2E2iMBS2uHBgmeHEkoQD+a82
	zk41RCCxOjjnhuF1HWQCwNAXIWKArhyXd8OQQDI+8bW9GHwYRUP1vUrgNWYVObuTi4vXP/FTzk0WW
	Ti2v2Pn6y7h5R/y/uqWv15Q9LyWe/C7CqtVtfIIUsKojEu9itCqc00QMsXYSAmxa9FknoLZpGSaGG
	HbRLfG6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xetBo-00000004lVA-10lb;
	Sat, 19 Dec 2026 12:05:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xetBh-00000004lSn-0ExJ;
	Sat, 19 Dec 2026 12:05:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3FEC560F1B;
	Sat, 19 Dec 2026 12:05:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797681919;
	b=XSZgy5x3fv3/EetSAWMn+YN8mhfHrxJp9RkWIji80Lb4Z4Cz5HPUIW8c9ztj4JfJL/i3
	 U32Jwnk0gUrh09S5n5hBRSoSdRq8QOMhUSBI9tb0VCpK08d+pHiibFMgcACt72Jmrm/ok
	 Y1QKkA/2OrJspeyqjYJ4M7r6ZgRU34NXTRus5Zjpx+TpeqG1LdC0ipe6mnNEIJ6JlrpzU
	 B6PaumIuYd1HnNrYNi+JqvKxI/pfzXqJWOIhqwpEoPfUNDwNTYg+xmJ8Hu09CKYbJb9jy
	 MSsoP6/qio+d8fUSEJvpIU06KWAzqaP6/dEHqB0AzKJt9g3UT1I+KCsCx/963/zz5ZQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797681919;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mMwAoN+PQ3QLbL0k40piPdmV8+ltu4AqcG0Ya7+CEeY=;
	b=SwMhs6fs9IqvqH5KqPXRcU79TwaofzGuLjWeu5Bxd8TXJoaENxSwj9vfgY5vEv1d8Lpq
	 FQ+MggefAK+M+ipZvSBh2d7z6p1/g2lCY3F1G+cPqTrQ6sUs7hSVz7Rexa1YPwnz9JC4l
	 SdX8lGPykyGj7kuynWr5ZqxlntRrs8su9i592MKtPtsAHeuoCNqRVdJQHuyWZnDHey8y/
	 IUkOi+wUfLYr0FZoHWa/1JW2qABi/Irdm/7yFlDp6iwDY6wPMb8rGjCxoo/xOoTrDrtU9
	 4bKnEDuW7GmiJ+bkZEsQ/5VPwiEkjQ//dkOlxbMCm4ZoG9S/0z0fGQ4nuvGqbp9zrvQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 372231F000DC;
	Sat, 19 Dec 2026 12:05:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681919;
	bh=mMwAoN+PQ3QLbL0k40piPdmV8+ltu4AqcG0Ya7+CEeY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GwF6JTX7tUES9+TLXMHS9uX56frawZ8Cpcm6ELekN0NR7FaDleP2Y/e4OnBWfFZ9J
	 Hgxg1ccBVzegdbrvpb+6goAcm/Y2uNzYJNqddmnBPJ4d1h3AZ3RQnX2mHmPDCqhj7j
	 HyWnolQcP9ED99RDaaiWu7nPRVuO942W3ohLQFNAZGwNwx4aQ2+q9VdZO1g7ZN42mP
	 CbkvOgDKnl6e8X0fwnjLWKeOvc5QmHQhK72BmDvD7cMlc0iHeNWS/oZCc/XCYl4jB8
	 hS36cYB0HXoRg81UWWsXNjdDbVYKzH1RCIeJp+hSUlQueVHx3OouZLbqwkxc09q6Lt
	 SPp0KdRkJfABA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B6CE65586F;
	Sat, 19 Dec 2026 12:05:18 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 12:05:12 +0000
Subject: [PATCH net v2 3/8] net: ethernet: mtk_eth_soc: disable clocks on
 MT7628 reset failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-mtk-eth-resource-fixes-v2-3-0723d5df86db@gmail.com>
References: <20261219-mtk-eth-resource-fixes-v2-0-0723d5df86db@gmail.com>
In-Reply-To: <20261219-mtk-eth-resource-fixes-v2-0-0723d5df86db@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Russell King <linux@armlinux.org.uk>, Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, Sean Wang <sean.wang@mediatek.com>
Cc: Frank Wunderlich <frank-w@public-files.de>, 
 =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 John Crispin <john@phrozen.org>, Michael Lee <igvtee@gmail.com>, 
 Stefan Roese <sr@denx.de>, bpf@vger.kernel.org, 
 Piotr Kubik <piotr@kubik.pl>, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797681915; l=1877;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=h2jIpPPya5/W3FEZ/7K6i8oL9MI/K6cqxaOZ/7rL3+4=;
 b=Gp00wGVYGdYGRI3tnaq7VkKBwkKNBwepUyS9SN6+oSd0dQdTyAt6/o0i7vbOCwN5O+sOuNzjw
 EVOgERQkbgvCKMGpvfquri3DvuNZo+VdoGQD+pxNLCy/Fg+gYTE5dlc
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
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
Reply-To: dormancygrace@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

If device_reset() fails during probe, mtk_hw_init() drops the
runtime PM reference but leaves the clocks enabled. Probe skips
mtk_hw_deinit() when initialization fails.

Unwind the clocks on this path and clear MTK_HW_INIT when undoing
initialization. mtk_clk_enable() unwinds its own partial failure.
Leave clocks and runtime PM alone during a running device reset.

This came up during independent review of the MT7620 RFC. OpenAI
Codex (GPT-6) helped isolate the failure path and prepare the fix.

With stubbed PM and clock operations I injected clock enable and
reset errors into the probe path. I also checked that a failed
runtime reset keeps the original resources. I did not test these
errors on MT7628 hardware or run kernel selftests.

Fixes: 296c9120752b ("net: ethernet: mediatek: Add MT7628/88 SoC support")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 0c4446d249d0..71d1e05d4bc5 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -4181,7 +4181,7 @@ static int mtk_hw_init(struct mtk_eth *eth, bool reset)
 		ret = device_reset(eth->dev);
 		if (ret) {
 			dev_err(eth->dev, "MAC reset failed!\n");
-			goto err_disable_pm;
+			goto err_disable_clks;
 		}
 
 		/* set interrupt delays based on current Net DIM sample */
@@ -4339,8 +4339,12 @@ static int mtk_hw_init(struct mtk_eth *eth, bool reset)
 
 	return 0;
 
+err_disable_clks:
+	if (!reset)
+		mtk_clk_disable(eth);
 err_disable_pm:
 	if (!reset) {
+		clear_bit(MTK_HW_INIT, &eth->state);
 		pm_runtime_put_sync(eth->dev);
 		pm_runtime_disable(eth->dev);
 	}

-- 
2.53.0



