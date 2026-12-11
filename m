Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4533A606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hGJY2A1t;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIv8IeK7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NWtxNyXyoRhkOND5DWfhfbHPprg517Pybb/6aX3LYCw=; b=hGJY2A1tbStgEP5jDEgxX8mst8
	7OZMLGor8xZYFYl/vvHFfcMMM1SKyDFA9kZZX83n1tT09a12XvEAsdpuW1E8XBW0Hq2TKMmFkCfkO
	O0PD/eJOXkCbo7jq1PXy//nbvmCQiAoISfuM4qxmdHlR8CkS6bGBcUfrd6IkSnwrFw3sz8QNC4Or1
	PAd3Wd6IjMJhrijNOPdIaVuG994I+Js/i6MWpEjJLTFgPqRKWFlvwnONKSjuRWJI3sqJ4pBv2LPWo
	gM4ziwstN5pgcKhNGNJ9pXFkvo7i2a8z0bJkcobXpdTRDP/NAmgX8tjPycOWQcxxY4HXwyhaDLGJ/
	hkzpH5gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4DV-00000001Pmu-0jYY;
	Fri, 11 Dec 2026 17:15:33 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4DU-00000001Pml-12ts
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:15:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A390063734;
	Fri, 11 Dec 2026 17:15:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1B961F01568;
	Fri, 11 Dec 2026 17:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009331;
	bh=NWtxNyXyoRhkOND5DWfhfbHPprg517Pybb/6aX3LYCw=;
	h=From:To:Cc:Subject:Date;
	b=cIv8IeK7hmmHGnEFe0sRlLwqJDU7RsvK7+VAlSQXqqzqh+yXWSNBCWeRXCjW6Hvix
	 05tBbDZrLvtLHMGUEuOxANOsFEwPSvkfPMvbKdcQCACK2DIZeEJ2VxU9mWbprUFoX+
	 U/J2LDnE2AQjfLOC1St4PPIDpM1GcPdvEhyXfior/BwPqK29TFLnx507FLEQZhZg3w
	 LSRth27kUDqRk27J4HijI/kENXjoC2huto6vXai+BOIbSkOMfWGeYncLJYVBuYjnYy
	 DaD0n1zu/CNNddqw5Nh/m4HSujA5XB60zXa1AnGGXLHYHs5MJx2l/oKCz8s1/KFzhG
	 iLBPcWhGZJNqQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	=?UTF-8?q?Horia=20Geant=C4=83?= <horia.geanta@nxp.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ashish Kalra <ashish.kalra@amd.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Brijesh Singh <brijesh.singh@amd.com>,
	Bulent Abali <abali@us.ibm.com>,
	Changwei Zou <changwei.zou@canonical.com>,
	Dan Streetman <ddstreet@ieee.org>,
	Dhananjay Phadke <dphadke@linux.microsoft.com>,
	Evgeniy Polyakov <johnpol@2ka.mipt.ru>,
	Gary R Hook <gary.hook@amd.com>,
	Haren Myneni <haren@us.ibm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Joel Stanley <joel@jms.id.au>,
	Johnny Huang <johnny_huang@aspeedtech.com>,
	Kim Phillips <kim.phillips@freescale.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-crypto@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Neal Liu <neal_liu@aspeedtech.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Pankaj Gupta <pankaj.gupta@nxp.com>,
	Paul Louvel <paul.louvel@bootlin.com>,
	Robert Jennings <rcj@linux.vnet.ibm.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Sahil Malhotra <sahil.malhotra@nxp.com>,
	Seth Jennings <sjenning@linux.vnet.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Thara Gopinath <thara.gopinath@linaro.org>,
	Thomas Huth <thuth@redhat.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Tudor Ambarus <tudor-dan.ambarus@nxp.com>
Subject: [PATCH 00/12] crypto: Fix DMA mapping, bounds, and error-path issues (batch 2)
Date: Fri, 11 Dec 2026 17:14:07 +0000
Message-ID: <20261211171522.144882-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

This second crypto batch fixes twelve DMA-mapping, bounds-checking,
buffer-lifetime, and error-unwind bugs across crypto drivers.

Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>
Cc: "Horia Geantă" <horia.geanta@nxp.com>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ashish Kalra <ashish.kalra@amd.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>
Cc: Billy Tsai <billy_tsai@aspeedtech.com>
Cc: Brijesh Singh <brijesh.singh@amd.com>
Cc: Bulent Abali <abali@us.ibm.com>
Cc: Changwei Zou <changwei.zou@canonical.com>
Cc: Dan Streetman <ddstreet@ieee.org>
Cc: Dhananjay Phadke <dphadke@linux.microsoft.com>
Cc: Evgeniy Polyakov <johnpol@2ka.mipt.ru>
Cc: Gary R Hook <gary.hook@amd.com>
Cc: Haren Myneni <haren@us.ibm.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Joel Stanley <joel@jms.id.au>
Cc: Johnny Huang <johnny_huang@aspeedtech.com>
Cc: Kim Phillips <kim.phillips@freescale.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-aspeed@lists.ozlabs.org
Cc: linux-crypto@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Neal Liu <neal_liu@aspeedtech.com>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Pankaj Gupta <pankaj.gupta@nxp.com>
Cc: Paul Louvel <paul.louvel@bootlin.com>
Cc: Robert Jennings <rcj@linux.vnet.ibm.com>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Sahil Malhotra <sahil.malhotra@nxp.com>
Cc: Seth Jennings <sjenning@linux.vnet.ibm.com>
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Tan Siewert <tan.siewert@9elements.com>
Cc: Thara Gopinath <thara.gopinath@linaro.org>
Cc: Thomas Huth <thuth@redhat.com>
Cc: Tom Lendacky <thomas.lendacky@amd.com>
Cc: Tudor Ambarus <tudor-dan.ambarus@nxp.com>

Lee Jones (12):
  crypto: caam - Check sg_nents_for_len() errors in rsa_edesc_alloc()
  crypto: aspeed - Use software fallback when cryptlen exceeds DMA
    buffer size
  crypto: qce - Do not free unallocated dst_tbl on CCM decrypt error
    path
  crypto: nx - Account for hdrsize when sizing compress() bounce output
  crypto: nx - Avoid 32-bit unsigned overflow in decompress() input
    check
  crypto: ccp - Validate firmware-returned blob lengths before
    copy_to_user()
  crypto: talitos - Include eptr upper bits in
    unmap_single_talitos_ptr()
  crypto: talitos - Check dma_mapping_error() in talitos_edesc_alloc()
  crypto: talitos - Check dma_mapping_error() in AEAD setkey handlers
  crypto: talitos - Check dma_map_sg() return values in ipsec_esp()
  crypto: talitos - Check dma_map_sg() return values in
    common_nonsnoop()
  crypto: talitos - Sync SEC1 bounce buffer for CPU before reading

 drivers/crypto/aspeed/aspeed-hace-crypto.c |   3 +-
 drivers/crypto/caam/caampkc.c              |   5 +
 drivers/crypto/ccp/sev-dev.c               |  30 +++++-
 drivers/crypto/nx/nx-842.c                 |   5 +-
 drivers/crypto/qce/aead.c                  |   2 +-
 drivers/crypto/talitos.c                   | 101 ++++++++++++++++++---
 6 files changed, 124 insertions(+), 22 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


