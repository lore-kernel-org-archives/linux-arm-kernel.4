Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 127C3606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 19:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YErBbtpW;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=lbVvZWCQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mv/EurxyGRBiHhuLXa5BLtLppgegKY+5HBWLjI0nw24=; b=YErBbtpW4T9WNciyPL/SCpVVMH
	05RbYOHENRrmJyen8voOvfZzMTph1wA3uxU2Pg8owCGiAdRl3ib6Sc4zi2iqj/w4sFPm0kCpGY6nz
	GZxd1L/b826ER5IqEtUrLODzt6/GkMCrIEmt7sUCgKDsrs7DtakvZ+djMVQEucBns+6I0qNjdSWVM
	0mEOn/JrvKEotXiHj8T42CZR3ZUgtqCXtVBQVDhzYfpoZP4PTzfEcuims5gRpsZHfTXEVI49lzs9H
	VoLvLbq7sM7AKLMTIbwHkS0uvTHD6RRbM/6/AGPWeCU2gVWphT7qtXPMZ8elx/PDmoBSL6T+qWVP1
	+M7G9o/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfM9Z-00000006gGs-0uSR;
	Sun, 20 Dec 2026 19:01:05 +0000
Received: from mxd-2-a10.seznam.cz ([2a02:598:64:8a00::1000:a10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfM9V-00000006gEo-0cVU
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 19:01:03 +0000
Received: from email.seznam.cz
	by smtpc-mxd-64cc55b57b-5nwbq
	(smtpc-mxd-64cc55b57b-5nwbq [2a02:598:64:8a00::1000:a10])
	id 4d6fca13b39b78b94de1440b;
	Sun, 20 Dec 2026 20:00:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797793236; bh=mv/EurxyGRBiHhuLXa5BLtLppgegKY+5HBWLjI0nw24=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=lbVvZWCQ7DTCWlN+n2/TbL12yUfc5DhKSzY7OvTqrO4ELOW4beAIal0z4NdkpyS3W
	 XKoXSEChDtJnLCU9Q8wE3P86Aavx8QYnfiB9wezPbkRhG/pDxOggBH/RjmEtRt0AGr
	 MuNyC5Zlh37DkTCak6ciLIHl65fW3MvozMdbUqXlTKbnziX/8tWD3ExUf4wRGHY17b
	 QcuEDrs/S21rfo3aL9Ob0e6JkfY1gnYKoID+y7ObGMihBdEGTcc7PJCk2eZdyVNtUC
	 E4/TqLi7Is9WRu8NUel4DWBkkTgjfuRRVeslmn1apZSjZmu5ndmc1LzrDiBSB1/+R7
	 spj3msNWUrVSw==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-k67kg (szn-email-smtpd/2.1.9) with ESMTPSA
	id 78d5b361-6092-4762-a3af-543263e324bc;
	Sun, 20 Dec 2026 20:00:24 +0100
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
	Marek Vasut <marex@denx.de>,
	linux-crypto@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/7] crypto: mxs-dcp - Fixes and faster request processing
Date: Sun, 20 Dec 2026 19:59:58 +0100
Message-ID: <20261220190011.313877-1-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_110101_919317_0F4AF01B 
X-CRM114-Status: GOOD (  28.93  )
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
not built. Patch 3 does not allow unbinding the device through sysfs,
as the transforms that exist at that time keep using the freed device.
All three are independent of the rest of the series.

Patches 4 and 5 speed up the AES path. The buffers are no longer mapped
and unmapped for each transfer, and the requests are started from the
context of the caller and completed from a BH work item instead of the
kernel thread of the channel.

Patch 6 keeps the state of a hash in the request, using the context
switching of the hardware. Currently the state is kept in the hardware
and in the transform, so concurrent requests get wrong digests, update()
takes a mutex in atomic context, and export() and import() do not carry
the state of the hash, so the hmac template cannot be used on top of the
driver. The patch is large, as it replaces the hash path as a whole and
moves it to the request processing introduced by patch 5.

Patch 7 resets the block after an error or a timeout, as a channel does
not recover from an error without it.

Results on i.MX6ULL (single Cortex-A7), current driver vs. the series:

                                        current   series
  cbc(aes), 1424 B requests [MB/s]         23.0     39.4
  sha256, 1424 B requests [MB/s]           34.6     61.7
  IPsec ESP, board sends [Mbit/s]          24.4     29.2
  IPsec ESP, board receives [Mbit/s]       24.9     53.0

The first two lines are measured by a kernel module with 8 requests in
flight. The IPsec lines are iperf3 with one TCP stream over 100 Mbit/s
Ethernet, transport mode, AES-128-CBC with HMAC-SHA256, where cbc(aes)
is provided by the driver and the HMAC by the software implementation.
With hmac(sha256-dcp), which can be instantiated since patch 6, the
board sends 32.7 Mbit/s and receives 69.9 Mbit/s.

The series was tested on an i.MX6ULL board with v7.4-rc1:

 - the crypto self-tests including the full tests,
 - a test module comparing random AES and hash requests with the
   software implementations, after each patch,
 - IPsec traffic, also for one hour together with the test module,
 - injected errors and timeouts, also while the device is stopped the
   way remove() stops it,
 - lockdep, DMA-API debugging and KFENCE.

Changes in v2:

 - Patch 2: The hashes are registered also when their software
   implementation is built as a module, as the core loads it when it
   allocates the fallback. Because of this change, I dropped the
   Reviewed-by tag of Frank Li.
 - Patch 3 is new.

Changes in v2, from the review by Frank Li:

 - Patch 1: Added the Reviewed-by tag.
 - Patch 4: Added measurements to the commit message.
 - Patch 5: DCP_TIMEOUT is now DCP_TIMEOUT_MS, the value in
   milliseconds.

Changes in v2, from the review by Sashiko:

 - Patch 5: The status of the interrupts is read, cleared and passed to
   the work item under a lock, as both interrupt lines share it. The
   interrupts are requested after the reset of the block. When the
   device goes away, new requests are refused, the interrupts, the
   timers and the work item are stopped before the block is reset, the
   transfer in progress is allowed to finish and the requests that are
   left are failed. The first transfer of a request is started before
   the second one is prepared.
 - Patch 6: The hash algorithms are registered with
   CRYPTO_ALG_DUP_FIRST, so the core does not use the copies in the
   memory of the device. Messages of 512 MB or more are passed to the
   software fallback instead of being rejected with -EOVERFLOW, and so
   are empty messages. The commit message no longer claims that
   requests with virtual addresses work: updates of such requests give
   wrong digests because of a bug of the core, for which I sent a
   separate patch [1].
 - Patch 7: All channels are checked before any transfer is started,
   so nothing is started right before the reset, and the first error is
   reported. The channels are disabled while the driver waits for the
   transfer in progress. The block is reset under the lock of the
   interrupt status, so no interrupt of an aborted transfer is taken for
   an interrupt of a new one.

Not changed:

 - Patch 4: On ARMv5 (i.MX23, i.MX28) coherent memory is neither cached
   nor buffered, so I tried input buffers allocated with
   dma_alloc_noncoherent() and synchronized for the length of each
   transfer. On i.MX6ULL this takes 8 to 19 % more CPU time per 1424 B
   request and 30 to 45 % more per 4096 B request, so the series keeps
   the coherent input buffers. I have no i.MX23 or i.MX28 board to
   measure it there.
 - The lock is still held while the data is copied to and from the
   bounce buffers. All SoCs with the DCP have a single core, and copying
   outside of the lock would need the kernel thread back.
 - The error path still waits up to 1 ms for the transfer of the other
   channel with the lock held. It only runs after an error or a timeout
   of the hardware, and a reset during a transfer can hang the system.

v1: https://lore.kernel.org/linux-crypto/20261213231310.397182-1-tomaspaukrt@email.cz/

[1] https://lore.kernel.org/linux-crypto/20261214055008.542404-1-tomaspaukrt@email.cz/

Tomas Paukrt (7):
  crypto: mxs-dcp - Do not submit an empty bounce buffer
  crypto: mxs-dcp - Register only the hashes with a software fallback
  crypto: mxs-dcp - Do not allow unbinding the device
  crypto: mxs-dcp - Do not map the bounce buffers for each transfer
  crypto: mxs-dcp - Process AES requests without a kernel thread
  crypto: mxs-dcp - Keep the state of a hash in the request
  crypto: mxs-dcp - Reset the block after an error

 drivers/crypto/mxs-dcp.c | 1457 ++++++++++++++++++++++----------------
 1 file changed, 858 insertions(+), 599 deletions(-)


base-commit: b4ad2021a7c1b66188b13649a5b6c10c13dd6f56
-- 
2.43.0


