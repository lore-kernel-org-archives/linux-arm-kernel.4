Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7383C606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 23:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cOeDkc2e;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=myWe3CIb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yNrxxACGu2f2Q6uTTzumA53TXlTK+fDkuA9EXd7Z1Z8=; b=cOeDkc2ecIdTRPV41BiRbyVKBw
	hhsDEGOAq5eSKo39r39Ly9/SgAkbtRREJ03L6bkzXLPrSmm84p1hN0Ra9X8y76msuyGhjA6llQ3Iw
	DN0+FOSDvHsH7N0sG3RmsSV+jj+Cke8gftVqqNWdQT3DD3Zu0Vwc3TTv8crzOjbLXBs+k/4aZhnI3
	4lsbpqGzJrrY3VWRYn9+ZfrwlfD8GKhtQw+1Eog9+yG8vOHTBePHUbjfAKtpET/PEMUVnx+qvfdRb
	t0xjj0OWDTHoAeUFc/w+ruLXUoIyky99qZWGNVpvtd5Fd3N9up/9bFoXzjZpDGuzKEoAbRZihJE8H
	V3A30V4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcsle-00000005prv-2Hfv;
	Sun, 13 Dec 2026 23:14:10 +0000
Received: from mxd-1-a0f.seznam.cz ([2a02:598:128:8a00::1000:a0f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcslb-00000005prS-0YUY
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 23:14:09 +0000
Received: from email.seznam.cz
	by smtpc-mxd-6df5d499bc-nvfvc
	(smtpc-mxd-6df5d499bc-nvfvc [2a02:598:128:8a00::1000:a0f])
	id 001ca927fee81b8d0092273f;
	Mon, 14 Dec 2026 00:13:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797203626; bh=yNrxxACGu2f2Q6uTTzumA53TXlTK+fDkuA9EXd7Z1Z8=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=myWe3CIbsNwt6nBtfUR/k5RFSOb6NE6up1/1E9qnnN3RVAXZIreVt8RuGK71aENQV
	 ZDO1X50vionDiH72cM9vvLNvfNWqyoPTrGrASwZ0Th4mtBiHxau2DHFtKiaNuccaxf
	 ojqcwohq6WJvLcpFz08wJqIS9T5x1c+JZmTNjBEwM5dLaXfotroHc/YpUDDU3UG4Wr
	 g0Xq7lp4RaWK5Z7ttVo/6OfhBkQdJa0ZdEOo0fVeXp6/yRv2U6u7PueV0eagqQKuwH
	 mRygvqnEgg+zUXIAVygAffZb2TXNF/e0ALEjBXJ67dXfMOCuB/zOAI4nMy7sNLXjHG
	 KexOQ/5QV8gjg==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-d844dc688-h68zn (szn-email-smtpd/2.1.8) with ESMTPA
	id 0cc36538-70d3-4e1e-ac87-13eb73b4858f;
	Mon, 14 Dec 2026 00:13:34 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Tomas Paukrt <tomaspaukrt@email.cz>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Radu Solea <radu.solea@nxp.com>,
	Franck LENORMAND <franck.lenormand@nxp.com>,
	Leonard Crestez <cdleonard@gmail.com>,
	linux-crypto@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/6] crypto: mxs-dcp - Fixes and faster request processing
Date: Mon, 14 Dec 2026 00:11:26 +0100
Message-ID: <20261213231310.397182-1-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_151407_920360_E8140679 
X-CRM114-Status: GOOD (  15.70  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

this series fixes several bugs of the i.MX DCP driver and removes most
of the overhead that the driver adds to each request.

Patch 1 fixes a wrong CBC output IV of requests whose length is a
multiple of the bounce buffer size and whose data ends at the end of a
scatterlist entry that is not the last one. Patch 2 stops registering
the hashes that cannot be allocated, because their software fallback is
not built. Both are independent of the rest of the series.

Patches 3 and 4 speed up the AES path. The buffers are no longer mapped
and unmapped for each transfer, and the requests are started from the
context of the caller and completed from a BH work item instead of the
kernel thread of the channel.

Patch 5 keeps the state of a hash in the request, using the context
switching of the hardware. Currently the state is kept in the hardware
and in the transform, so concurrent requests get wrong digests, update()
takes a mutex in atomic context, and export() and import() do not carry
the state of the hash, so the hmac template cannot be used on top of the
driver. The patch is large, as it replaces the hash path as a whole and
moves it to the request processing introduced by patch 4.

Patch 6 resets the block after an error or a timeout, as a channel does
not recover from an error without it.

Results on i.MX6ULL (single Cortex-A7), current driver vs. the series:

                                        current   series
  cbc(aes), 1424 B requests [MB/s]         23.1     39.4
  sha256, 1424 B requests [MB/s]           33.8     62.1
  IPsec ESP, board sends [Mbit/s]          22.5     29.4
  IPsec ESP, board receives [Mbit/s]       24.7     53.6

The first two lines are measured by a kernel module with 8 requests in
flight. The IPsec lines are iperf3 with one TCP stream over 100 Mbit/s
Ethernet, transport mode, AES-128-CBC with HMAC-SHA256, where cbc(aes)
is provided by the driver and the HMAC by the software implementation.
With hmac(sha256-dcp), which can be instantiated since patch 5, the
board sends 32.5 Mbit/s and receives 76.1 Mbit/s.

The series was tested on an i.MX6ULL board with v7.4-rc1:

 - the crypto self-tests including the full tests,
 - a test module comparing random AES and hash requests with the
   software implementations, after each patch,
 - IPsec traffic, also for one hour together with the test module,
 - injected errors and timeouts,
 - lockdep, DMA-API debugging and KFENCE.

Tomas Paukrt (6):
  crypto: mxs-dcp - Do not submit an empty bounce buffer
  crypto: mxs-dcp - Register only the hashes with a software fallback
  crypto: mxs-dcp - Do not map the bounce buffers for each transfer
  crypto: mxs-dcp - Process AES requests without a kernel thread
  crypto: mxs-dcp - Keep the state of a hash in the request
  crypto: mxs-dcp - Reset the block after an error

 drivers/crypto/mxs-dcp.c | 1272 ++++++++++++++++++++------------------
 1 file changed, 686 insertions(+), 586 deletions(-)


base-commit: 33ef9b450225bf0e6d6578849a4491476db4c232
-- 
2.43.0


