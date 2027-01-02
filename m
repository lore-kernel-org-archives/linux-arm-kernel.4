Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C37A606A6AE
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 16:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I7XgWB9q;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXKfkfwp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nUGLKrepshLdaSkH7s8Nn6OOfAwNZe3KEXFH1T6z1NM=; b=I7XgWB9qO03XS7mryLHzHsZl7Z
	OZU3XNkBGKluzLQ00WucCjGyHV+/y8/zjdaHeKNBfIyxidMkNZ5LDD7TnmtOoikUXTKj1x/2L1wCE
	K/ODv5JVjFRLFe7wdAhoyMzZB08VifuSxxSKVZ2/750n7X7Pq4jtEfpcQylUbX1o/OP5He9Z4i3ns
	ZKj3vSorWX/9oWlOWy/uHQ6BuoJpeVRiMbcp0Jlf/OMdURw7QdQNtrm6J59awqSuBklEJtjLZu87R
	sNGWLp6KnlUtAN9RASK82KGFrj8ed48zsp+Y8ZjZz6NooSOhCUHUlgNpsPxLlaB0Nql9jlkW2cdxy
	MFbbAvXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk2Q2-00000002j8O-2ysT;
	Sat, 02 Jan 2027 16:57:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk2Q1-00000002j85-3NQm;
	Sat, 02 Jan 2027 16:57:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E867960A50;
	Sat,  2 Jan 2027 16:57:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798909044;
	b=r440Ypv+nAPsXh90ZJf8qBnjhc6/Hmh7U/9V75pr7JPq4jctpfrY9zs5FQgtSqzx5ire
	 eit5+7zWcZZaeXaBSdX0LuuEeYUX/2RTzCPfX/cPFCRHh0/O/Yg+CK1eMtkltHnWxUv/7
	 kQfzgD+OlcaxTjqa9OGTSctzJBAkwYPu+YeQf5obZacs3yphbfs6yqWVsRai5qVScu6z0
	 wLhxyxdmF2xC62fhdo5oFO9OKo5jzupuWKbTQcu1puBQwisXerQR3Tjsdzdm05kbQC0zJ
	 UH7xbX/NS3C3S9XUQkYUEhrAFy0EmSLRUZNtlgkPRXcsgP18bQYkLac36WwSO0NUtkg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798909044;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=nUGLKrepshLdaSkH7s8Nn6OOfAwNZe3KEXFH1T6z1NM=;
	b=vLMFB0Y2t7Z0tvtdBa0QTAf5DULpBwOE2fugrKrD/C1A4OvY9MZWwyotoE3n1M3pIRgY
	 oCTis+ykUxHHwxQTzZBLYknuBl1SwTSNRxgMos90wcbax+2mHHbB0V90qYdzLLohSwoPV
	 Ursl5tbjhpLXxDYSREJGy5dNxK47zDqrnsrSpG5zt9F5t4sSSqlMNvvTJi/IrsJITQ/Kg
	 x12y6yTOvvZlohc7H08UJHyyyAQI/8f3bp4fc4EZB9p5Z+jdaIlYNc0C5Eu1+Uq1nZABb
	 tLWIpvyq6GfmP0rM9NvsvTLm76h1nhiaJPh+YaJd6bL2Cfaug4V6Q09oGuxxPaRVLyA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2E5951F000CA;
	Sat,  2 Jan 2027 16:57:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798909044;
	bh=nUGLKrepshLdaSkH7s8Nn6OOfAwNZe3KEXFH1T6z1NM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=QXKfkfwpwwvgewl4pF6B0ia4Bgb25DpjbKsHW8P2kKvK6px3iUkpAT5EGtD1LzBBQ
	 v4mLF4fJ4Cm/ljCnHymVS/fDEcZLpAtNvHXhOMPsGBilrWxtFGk1jHlLzKnGkELFAW
	 pJpwoySLfofqPAp7i3yZL7hZsaJr+p4O3GLz4Hqqqp9mR0FwdKkjOlq/2C36zHLupM
	 V1rV9OGNt5VPWplQ/P6BiKOFtTgPCWZfxJxDxyJzxv0zwf1qM4BQ8q5JpTwkgXcP/R
	 e7VgHUQ2YVWGJQSpjbKy6t51ZdPA+IIHTjcqyNUoqTaF6ijowJGY7cnvaphFf+yTFg
	 gEV0qtwKbaweQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 785A459667;
	Sat,  2 Jan 2027 16:57:23 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH net 0/2] net: ethernet: mtk_eth_soc: fix DMA unmapping on
 close
Date: Sat, 02 Jan 2027 16:57:20 +0000
Message-Id: <20270102-mtk-dma-unmap-fixes-v1-0-8db25353f417@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/0VNSw7CIBC9SjNrJwKpafQqxsUAU4sGbBjamDS9u
 6ALd+//NhDOgQUu3QaZ1yDhlSrRhw7cROnOGHzlYJQZlFYGY3mij4RLijTjGN4sOLhee3W2bE4
 EtTln/hq1eIXEBW4/URb7YFfaXotZEkabKbmpSZYrOEqhXP4PsO8fPCnZl6QAAAA=
X-Change-ID: 20270102-mtk-dma-unmap-fixes-7c41d09be25a
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 John Crispin <john@phrozen.org>, Michael Lee <igvtee@gmail.com>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798909042; l=1453;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=vqGWOrdFBzxsKxgCpc49tJ+vsQiO6NuaDzzaYOyv88I=;
 b=xBOMKC+oafODziW5k3+lcayE0CnO0a1wqd3eP3L5pUi2HJSJ0lB41KBnkyQZ2WEWAOsmab6aQ
 llavGZ12CdjClvYROmE5Cb7c2UkRRBiGGhYtccznH/53ZP4HevT9p6Y
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes for streaming DMA mappings in the close and reset path:

 - on NETSYS v2 and later the driver unmaps RX buffers whose mapping
   belongs to the page pool;
 - the QDMA scratch buffers are freed without being unmapped.

Both problems are old. The series applies to net on its own and does
not depend on my other pending mtk_eth_soc patches.

Tested on a Zbtlink ZBT-Z8102AX (MT7981B) with the net tree,
CONFIG_DMA_API_DEBUG, KASAN and lockdep, closing both MACs under
traffic 20 times:

                                 net       with this series
  DMA-API errors per close       4096      0
  4 MiB mappings left per close  1         0

The run with the series was repeated with heavier traffic, with the
same result. No DMA-API, KASAN or lockdep report was seen with the
series applied. No swiotlb or IOMMU setup was tested.

Claude assisted with both fixes, the board tests and the text.

---
Gleb Pesin (2):
      net: ethernet: mtk_eth_soc: do not unmap page pool buffers in mtk_rx_clean()
      net: ethernet: mtk_eth_soc: unmap the QDMA scratch buffers

 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 23 ++++++++++++++++++++---
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  2 ++
 2 files changed, 22 insertions(+), 3 deletions(-)
---
base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
change-id: 20270102-mtk-dma-unmap-fixes-7c41d09be25a

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>



