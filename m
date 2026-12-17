Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B10E606A6BB
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 07:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s1A7RXAu;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=LEaovIAR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hNsr2bkgA3tbV6XQKTZJqiHoqigbzawFGVPO6cVkHWQ=; b=s1A7RXAulfvG+MbDGUDBAP5Onw
	cks9eexnw0C+lPIHYi5e8riLxAYxy9ciwQl2YHXwQ79QmBSIObNfGfk57ZttMDHep+wJGjaAsWE9z
	e3IykSHxrddxCRRaknpuJ6tNtZz19eucwsdOskj7y/JGJuyRqi3EFuYcKn06CDa8QhHiGoH8FLB9e
	mbInqTPUEczHUldTu4u3NheemAHM1/7UfyNTqHrqC/lB5DfyLUOW5cKqjBtUdjBcBoVOy1CoMkCgL
	1R8RhD6HczhJxPFajyKC75SayZqjIWnqhjyeJZfgu5VqafwGiv2vE42DAeBWSO8Bs7K3Uor4R7tTS
	nlUjv+vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5o0-0000000Fw6f-0PgQ;
	Thu, 17 Dec 2026 07:21:36 +0000
Received: from out28-75.mail.aliyun.com ([115.124.28.75])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5nw-0000000Fw5X-0LbP
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 07:21:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797492084; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=hNsr2bkgA3tbV6XQKTZJqiHoqigbzawFGVPO6cVkHWQ=;
	b=LEaovIARb15px49HrjZrKqA1/2GpMqv9lNph3Cdj+x5FEmddrLVLf19XCo+ptLNaPMYDKrVcIKT5Vx5aD/dB2Rr3cfpMumikBluWQc2QQ3Lm/4GerzEW3O9rx0biloqhyJgjVb0Rp8KaWsSJoOcO4V1az3kU0nEcSM7h5EBvNd0=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.0826778|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.0107684-0.0214757-0.967756;FP=3250580466688622235|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kQ-03yM_1797492082;
Received: from localhost(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kQ-03yM_1797492082 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 15:21:23 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: Nishanth Menon <nm@ti.com>,
	Tero Kristo <kristo@kernel.org>,
	Santosh Shilimkar <ssantosh@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] firmware: ti_sci: reject a response with an out of range sequence
Date: Thu, 17 Dec 2026 15:21:22 +0800
Message-ID: <20261217072122.2322963-1-guozh23@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_232132_535785_23C0A304 
X-CRM114-Status: GOOD (  13.01  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ti_sci_rx_callback() takes the sequence number of an incoming message from
the message header and uses it as the index of the transfer that it
belongs to:

    xfer_id = hdr->seq;

    if (!test_bit(xfer_id, minfo->xfer_alloc_table)) {

The sequence number is a byte and comes from the firmware, while the
allocation table and the array of transfers are sized for the number of
messages that the firmware supports: a message that carries a sequence
number above that makes the driver test a bit outside of the table, and
the index is then used to reach into memory that does not belong to it.

Reject a message whose sequence number is not one that can be in flight.

A userspace copy of ti_sci_rx_callback(), given a message with seq 100
while the descriptors allow 20 messages, is reported by AddressSanitizer:

  ERROR: AddressSanitizer: heap-buffer-overflow
  READ of size 8
  0 bytes to the right of 8-byte region

Fixes: aa276781a64a ("firmware: Add basic support for TI System Control Interface (TI-SCI) protocol")
Cc: stable@vger.kernel.org
Reviewed-by: Weibin Liu <liuwb@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
---
 drivers/firmware/ti_sci.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/firmware/ti_sci.c b/drivers/firmware/ti_sci.c
index 33d7c4a4181e..179d53e05258 100644
--- a/drivers/firmware/ti_sci.c
+++ b/drivers/firmware/ti_sci.c
@@ -261,6 +261,11 @@ static void ti_sci_rx_callback(struct mbox_client *cl, void *m)
 
 	xfer_id = hdr->seq;
 
+	if (xfer_id >= info->desc->max_msgs) {
+		dev_err(dev, "Message for %d is out of range\n", xfer_id);
+		return;
+	}
+
 	/*
 	 * Are we even expecting this?
 	 * NOTE: barriers were implicit in locks used for modifying the bitmap
-- 
2.50.1


