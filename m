Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27BA606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 03:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CCN1rq8n;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qZr1GlDs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=COfRpTMv5zyR/Qyd0kgZ7WX/XfB2RgPqU4w2eoqk1iw=; b=CCN1rq8nl3dqY4eJb1G36I/Q7n
	vbKDOVMGUIqB2AYmJLSwRT41at19JVHJr+pua+1mW1qYzESor9rMZ0JGGFO9iF3waMP+46Hr4NwIN
	Pq0H12bEuZioaF1I6BoUicvORjUtEAMVXkI292A9Spccv8NSGQVO8UH5NpSH6bPJJdGs80de9wAjx
	af2wr0yN4crkBSbUlotcCEA4TXVIJRVrVI4TVMn0HpBmQ/lhxLIDnrhUYFziBUW4yC5lAq0nBqBkT
	Y8WAqLZ/G8D9xylURtlD6o9TNmUR+uuE9Guli3bimxmyuawWZyhXQL8IhHNlbZGfEsmIHjCPOjgqY
	b+KVWWKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJlr-0000000GTsx-3eSa;
	Fri, 04 Dec 2026 03:15:39 +0000
Received: from m16.mail.163.com ([220.197.31.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJlg-0000000GTps-0ghM
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 03:15:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=CO
	fRpTMv5zyR/Qyd0kgZ7WX/XfB2RgPqU4w2eoqk1iw=; b=qZr1GlDsteDN4P/cdd
	ioAQAtiDPotFHTElXs0rEhjdTnLkgJ0pKYzEDd37dvIvq5w3VwUpdbEigqh+rpQF
	+mO/NlY52sytRBNWTXbx/5g7lDxO0wyAprBSNaJSYdL34j7XnS7lpOPxlaZOtPst
	waD+VMhpRgPqbSirDJoyDJPOA=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wA3_844MBJrECD4Lw--.31615S2;
	Fri, 04 Dec 2026 11:15:05 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Michal Simek <michal.simek@amd.com>
Cc: dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: xilinx_dma: check done_list before list_last_entry() in cyclic mode
Date: Fri,  4 Dec 2026 11:15:04 +0800
Message-ID: <20261204031504.1758753-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wA3_844MBJrECD4Lw--.31615S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KF4UZw1rWF48XF1DGF1Utrb_yoW8GF1UpF
	4rG3y2kryxta4rZFy8GF9I9FWjv3W3Cry29rW3Cas3Zr43Xr40v3W3Jas09r98Xry8XF1r
	XFWaqr98CrW7ZaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jm0PfUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Rl5yWsSMDmvuwAA3g
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_191529_922629_838A034F 
X-CRM114-Status: GOOD (  10.93  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In xilinx_dma_start_transfer(), when chan->pending_list is empty and
chan->cyclic is true, list_last_entry() is called on chan->done_list
without checking whether chan->done_list is empty. If done_list is empty,
list_last_entry() returns a bogus descriptor pointer derived from the
list head and the subsequent segment loop traverses invalid memory.

Guard the cyclic re-queueing path with !list_empty(&chan->done_list).

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: f61d145999d6 ("dmaengine: xilinx: xilinx_dma: Fix residue calculation for cyclic DMA")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/dma/xilinx/xilinx_dma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/xilinx/xilinx_dma.c b/drivers/dma/xilinx/xilinx_dma.c
index b89f2c3c1..d4461003c 100644
--- a/drivers/dma/xilinx/xilinx_dma.c
+++ b/drivers/dma/xilinx/xilinx_dma.c
@@ -1618,7 +1618,7 @@ static void xilinx_dma_start_transfer(struct xilinx_dma_chan *chan)
 		return;
 
 	if (list_empty(&chan->pending_list)) {
-		if (chan->cyclic) {
+		if (chan->cyclic && !list_empty(&chan->done_list)) {
 			struct xilinx_dma_tx_descriptor *desc;
 			struct list_head *entry;
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0


