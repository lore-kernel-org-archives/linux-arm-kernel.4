Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C230E606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I0lCAObv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FB5twtkJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KdfLyI4opTzxUszrkNRfCYD8pviUIsUQ3sXZwa0Q6is=; b=I0lCAObvtD6XBv
	NQW4xm9seuiQGCnm7BpIaqWGVzsYGYmcPu3cyfDcFl3M4dugZdFgJd+DovRw+v5Zkct3k+F/g/Ul8
	41QWt/myJA3eNRzqlmpbsNa44UmaImjtX1J01Bk5uuRK/QgUBW/K/DAEc29ty2QGostk1F1Oh+oYw
	y4DLMPgM3fAtneiN1RGTo93nttdB55WZHi3otHNzxV8EdPB948KPJqlEnMwWcfbl4pjHBLtkCbpgu
	8Z9twBeudcqlhDkxOc2aMFq6ArtIPUJIgCiMRkABJWBDO0j7Zl+PcNPT8QjsClVuefUgLXW4JsEtl
	6y93izkA9GssjL5OPtLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac3j-00000006bF2-3zmQ;
	Mon, 07 Dec 2026 16:59:27 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac3i-00000006bEF-3As6
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:59:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 347A045573;
	Mon,  7 Dec 2026 16:59:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 611891F00936;
	Mon,  7 Dec 2026 16:59:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662766;
	bh=KdfLyI4opTzxUszrkNRfCYD8pviUIsUQ3sXZwa0Q6is=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FB5twtkJ+2ZsuHZAgpnS3UMCealR+3J/LhVaWK9HmAyRhARTMBMubgMyvka0hc9Xi
	 MTKQz/YwUeSGD48g6bDCatP4Ecnt2hhGgKMmnKZPghma5hHseStg4Dcxn9TXXLe7Qb
	 uxKWV/+aHFN72TW5Qz0hIFFhGQ7RmT0pUPOZrBBrDqEFcWjCkNOqXS22heaDHlTyXX
	 +WeQ6REg6uurOk8kx0yYojL4QMXNGBKh74LRkIx3XIgdiYi3rUUXPYTa6yZsfL03sS
	 ergwQfirAfe334aIuP7aVug8o9g3wSbpCUCprOFSit4fCigbTVo1s35aljM4U4lflj
	 UpTJGNu1bvDsg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 01/10] serial: ma35d1: Validate serial alias index in ma35d1serial_probe()
Date: Mon,  7 Dec 2026 16:58:18 +0000
Message-ID: <20261207165913.619240-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207165913.619240-1-lee@kernel.org>
References: <20261207165913.619240-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ma35d1serial_probe() checks only ret < 0 after of_alias_get_id() before
indexing ma35d1serial_ports[ret].  A device tree alias >= MA35_UART_NR
writes out of bounds past the static ma35d1serial_ports array.

Reject alias indices >= MA35_UART_NR with -EINVAL.

Fixes: 930cbf92db01 ("tty: serial: Add Nuvoton ma35d1 serial driver support")
Closes: https://sashiko.dev/#/bug/linux-24e4bfc6-1e16-4873-ab31-f4503088f0d2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tty/serial/ma35d1_serial.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/tty/serial/ma35d1_serial.c b/drivers/tty/serial/ma35d1_serial.c
index 3be30fb05513..a1c4535bb204 100644
--- a/drivers/tty/serial/ma35d1_serial.c
+++ b/drivers/tty/serial/ma35d1_serial.c
@@ -704,6 +704,10 @@ static int ma35d1serial_probe(struct platform_device *pdev)
 		dev_err(&pdev->dev, "failed to get alias/pdev id, errno %d\n", ret);
 		return ret;
 	}
+	if (ret >= MA35_UART_NR) {
+		dev_err(&pdev->dev, "serial%d out of range\n", ret);
+		return -EINVAL;
+	}
 	up = &ma35d1serial_ports[ret];
 	up->port.line = ret;
 	res_mem = platform_get_resource(pdev, IORESOURCE_MEM, 0);
-- 
2.56.1.915.g69d5ec7298-goog


