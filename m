Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6268C606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vhh7EcEs;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Rd5aTMQ9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q0rDk2TMebIWB6LY+G3OghKBzhzlZ8wriyS6YtIf6rI=; b=Vhh7EcEsSnaxNs
	iv9XCv1+Z+0YwylL8AE6rofU8++ChI8qRaSFx8PH4OdeJ80nTSx0LlNKk+OrJJ7FjTh04MR3vnpmP
	KzLdAz5O6iIHn7b/azUFLFsm8+vOteBSHykhFQpmJdCsJJbvfOTs5sk9YXW1uZVW3h6gEFoRdWJcL
	pkWGF2JUMOhXze8/2z3PURVnFmR/+24KDW3H/hNM+XiH/zyj4tS4msaXjjgSbSf5Wj4GQ8GW7P8Rp
	1MhMhWBCSURdVf5Fivb2XmTQgi9eKuPCFgGZy+p85KM3aHD9K47lt5z/6Lys1eF0ZY+4HfxOX/kMz
	Qm90uMHb5uubOtEY1hFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGT5-000000009x6-1D63;
	Thu, 17 Dec 2026 18:44:43 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGSG-000000009Ia-03KK
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:43:53 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f53ed6a424so7325885ad.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533031; x=1798137831; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q0rDk2TMebIWB6LY+G3OghKBzhzlZ8wriyS6YtIf6rI=;
        b=Rd5aTMQ9wSugCcpMu2LmeN5DWl2gFXXXdG0Rt5THUFcaVzzFDjdfiNkGKp6ddBqGO9
         DWqNufx0jYfC7XgJQtq/6p7OwntaliFliADf27arCK8NknA5KS6F7mUtD0Agx1jV9sE7
         otaiYKEShR0LvQVPik6U80hy0WtmjunEtXS2JVrKK6E8pvqCTRkkyBqkdCsjz16diMrL
         VhI4Ks4Q2sXM5wODBGG1/pmh9sO7lOIB+6UlxtyK8A9TLM2u5SBRTpmTT3qlYHj9fqPf
         UUyPHERmFW7f+Jbq7xTjWNWdMzuH2yHHuhZDnqsr6S7nubM3K6SpKu1xKtL/wX/k0lLq
         iMAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533031; x=1798137831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q0rDk2TMebIWB6LY+G3OghKBzhzlZ8wriyS6YtIf6rI=;
        b=kCiMkpkhfHLbQrlQm+5rTuhejFJAzJsK/4L96gj308e85trApGRWSml3s1iqTK9Dw+
         tV3Z5nAPCGRIF9K4cHQaGvWBM3e3vghGL3MlY5cfjwoyLiyvdrzJquaESFX73bCiDvP3
         PNrr7FmLnuZ5luJOAZBCP2CVVAUR5UumqnN23PZD3px/rY0QgA7/Z0OPXN1ID0bwnicr
         D/064n1475s5aMAYQu5yKKGSMVR/+A3x3tshvhDZhOlQ56eD7fZzmso6QvCjW4I2Fmbu
         zDDiyyISYe81cAMBiyg1DoxQy77W+LXoxc5o2bsM+qOf+DJn22kNxjNeQePQD5yBdUuf
         TkKw==
X-Forwarded-Encrypted: i=1; AL+hErHM6h46opaimVpcy0lu0Kg4N4Gsy48/fh+ol3e2KvGsIR3wwxwGnbkTLjVMQE+HFNirlpgm0xbXQgoaMZTdFBEU@lists.infradead.org
X-Gm-Message-State: AB4q+uEMEQJJoZVnjh1EJTfusVJxW3CXVnDZm1XTvxaJwfB4g7+MXgKP
	XTrlb/eMRHfQuIekUJ1J0hPxPueuKKVAnFyRTn3yLQj+MfXEG+lrVksf/Yq+wcy7K3M=
X-Gm-Gg: AZFdTZdGjgbIqIz/A1q8FFdSCubahpoj+N5i6M6wQgQisLfuK5QJ85bHs7i/ArMS/t0
	0Sv7ipNskgC7OBy4GikT9EKRyK4CgFgAXTPigc33P1zo6fnPXoGVPgKFws5A1IAkSorLnaCAiD6
	DGTaKfJ2AWHYvufyBB56FeHT/BdTjTAezOwsjAv94QTD9kDIFeiJiBcTy1F3n4AgFWc66ARPeC+
	P0t1rtcjRPTsucNZvWuYN4bVkJLmsNr4A94PngH8RkT/s50viwfMJvvI2ke9C7KcII22/ZroaCe
	ZwZDUR2UvL1XohA7cTORlGz9jfZr55BwrqHYwwaA975QEZqtBW96ZuC/Gu90mBq0ls4I5fRK76M
	3FhlpbZVqmFgu7icIdVMpkR1pzheCra+LePUHG5eFf3K1cbADqq1UxNUOmEw1h985O5Y9N57Hvs
	AVdzMqY4Q2+rOwBLvSljSTOp08tzLuSlyR1mpm0xdV5HViBDS/Uq1KhLa9UHMuVPsVQw41RyWn7
	KzPq7oXjC7gDTGLXoi32JAgIlQDQQ5xeJRstNgNiZKq9ipqb8/RZzt9XK+jiLQmzCplC1WZuUWr
	60KE7b2txTRnMtuGI+2NAmTGRDBg3cCa3xYOUkB4rQDpx/7cU6Up8z+PDfwLatJLXwAShMaRhYg
	oqKPwHeyrGes=
X-Received: by 2002:a17:90b:1d0a:b0:3b9:54a6:5a5f with SMTP id 98e67ed59e1d1-3b9702a214bmr2011416a91.46.1797533030913;
        Thu, 17 Dec 2026 10:43:50 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:50 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	intel-wired-lan@lists.osuosl.org,
	Joshua Washington <joshwash@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Gerhard Engleder <gerhard@engleder-embedded.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Dima Ruinskiy <dima.ruinskiy@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jeroen de Borst <jeroendb@google.com>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Praveen Kaligineedi <pkaligineedi@google.com>,
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
	MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Meghana Malladi <m-malladi@ti.com>,
	David Carlier <devnexen@gmail.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 9/9] ixgbe: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings
Date: Thu, 17 Dec 2026 11:43:26 -0700
Message-ID: <20261217184316.28888-20-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184316.28888-11-gsmecher@t0.technology>
References: <20261217184316.28888-11-gsmecher@t0.technology>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_104352_056462_A59A5CCA 
X-CRM114-Status: GOOD (  17.81  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An XDP frame with frags uses one descriptor per buffer, and only the last
one has the RS bit. The cleanup for rings with an AF_XDP socket frees the
frame when the first one is done, and treats the others as AF_XDP
descriptors: it reports bogus completions to userspace, and never unmaps
the frags.

Wait for the last descriptor of a frame, and clean all of them together.

Tested on X520 by redirecting 1000 and 3014 byte frames to a ring with an
AF_XDP socket.

Fixes: 470bcfd6039b ("ixgbe: add xdp frags support to ndo_xdp_xmit")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c | 84 +++++++++++---------
 1 file changed, 46 insertions(+), 38 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
index 37ca74862331..ac46a71f4105 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
@@ -446,14 +446,34 @@ static bool ixgbe_xmit_zc(struct ixgbe_ring *xdp_ring, unsigned int budget)
 	return !!budget && work_done;
 }
 
-static void ixgbe_clean_xdp_tx_buffer(struct ixgbe_ring *tx_ring,
-				      struct ixgbe_tx_buffer *tx_bi)
+/* Unmap and free the XDP frame that starts at ntc. Returns the index of the
+ * descriptor after the frame.
+ */
+static u16 ixgbe_clean_xdp_tx_frame(struct ixgbe_ring *tx_ring, u16 ntc)
 {
-	xdp_return_frame(tx_bi->xdpf);
-	dma_unmap_single(tx_ring->dev,
-			 dma_unmap_addr(tx_bi, dma),
-			 dma_unmap_len(tx_bi, len), DMA_TO_DEVICE);
-	dma_unmap_len_set(tx_bi, len, 0);
+	struct ixgbe_tx_buffer *tx_bi = &tx_ring->tx_buffer_info[ntc];
+	union ixgbe_adv_tx_desc *eop_desc = tx_bi->next_to_watch;
+	struct xdp_frame *xdpf = tx_bi->xdpf;
+	union ixgbe_adv_tx_desc *tx_desc;
+
+	tx_bi->xdpf = NULL;
+
+	do {
+		tx_bi = &tx_ring->tx_buffer_info[ntc];
+		tx_desc = IXGBE_TX_DESC(tx_ring, ntc);
+
+		dma_unmap_single(tx_ring->dev,
+				 dma_unmap_addr(tx_bi, dma),
+				 dma_unmap_len(tx_bi, len), DMA_TO_DEVICE);
+		dma_unmap_len_set(tx_bi, len, 0);
+
+		if (++ntc == tx_ring->count)
+			ntc = 0;
+	} while (tx_desc != eop_desc);
+
+	xdp_return_frame(xdpf);
+
+	return ntc;
 }
 
 bool ixgbe_clean_xdp_tx_irq(struct ixgbe_q_vector *q_vector,
@@ -462,38 +482,32 @@ bool ixgbe_clean_xdp_tx_irq(struct ixgbe_q_vector *q_vector,
 	u16 ntc = tx_ring->next_to_clean, ntu = tx_ring->next_to_use;
 	unsigned int total_packets = 0, total_bytes = 0;
 	struct xsk_buff_pool *pool = tx_ring->xsk_pool;
-	union ixgbe_adv_tx_desc *tx_desc;
+	union ixgbe_adv_tx_desc *eop_desc;
 	struct ixgbe_tx_buffer *tx_bi;
 	u32 xsk_frames = 0;
 
-	tx_bi = &tx_ring->tx_buffer_info[ntc];
-	tx_desc = IXGBE_TX_DESC(tx_ring, ntc);
-
 	while (ntc != ntu) {
-		if (!(tx_desc->wb.status & cpu_to_le32(IXGBE_TXD_STAT_DD)))
+		tx_bi = &tx_ring->tx_buffer_info[ntc];
+
+		/* Only the last descriptor of an XDP frame has the RS bit */
+		eop_desc = tx_bi->xdpf ? tx_bi->next_to_watch :
+					 IXGBE_TX_DESC(tx_ring, ntc);
+		if (!(eop_desc->wb.status & cpu_to_le32(IXGBE_TXD_STAT_DD)))
 			break;
 
 		total_bytes += tx_bi->bytecount;
 		total_packets += tx_bi->gso_segs;
 
-		if (tx_bi->xdpf)
-			ixgbe_clean_xdp_tx_buffer(tx_ring, tx_bi);
-		else
+		if (tx_bi->xdpf) {
+			ntc = ixgbe_clean_xdp_tx_frame(tx_ring, ntc);
+		} else {
 			xsk_frames++;
-
-		tx_bi->xdpf = NULL;
-
-		tx_bi++;
-		tx_desc++;
-		ntc++;
-		if (unlikely(ntc == tx_ring->count)) {
-			ntc = 0;
-			tx_bi = tx_ring->tx_buffer_info;
-			tx_desc = IXGBE_TX_DESC(tx_ring, 0);
+			if (unlikely(++ntc == tx_ring->count))
+				ntc = 0;
 		}
 
 		/* issue prefetch for next Tx descriptor */
-		prefetch(tx_desc);
+		prefetch(IXGBE_TX_DESC(tx_ring, ntc));
 	}
 
 	tx_ring->next_to_clean = ntc;
@@ -544,22 +558,16 @@ void ixgbe_xsk_clean_tx_ring(struct ixgbe_ring *tx_ring)
 {
 	u16 ntc = tx_ring->next_to_clean, ntu = tx_ring->next_to_use;
 	struct xsk_buff_pool *pool = tx_ring->xsk_pool;
-	struct ixgbe_tx_buffer *tx_bi;
 	u32 xsk_frames = 0;
 
 	while (ntc != ntu) {
-		tx_bi = &tx_ring->tx_buffer_info[ntc];
-
-		if (tx_bi->xdpf)
-			ixgbe_clean_xdp_tx_buffer(tx_ring, tx_bi);
-		else
+		if (tx_ring->tx_buffer_info[ntc].xdpf) {
+			ntc = ixgbe_clean_xdp_tx_frame(tx_ring, ntc);
+		} else {
 			xsk_frames++;
-
-		tx_bi->xdpf = NULL;
-
-		ntc++;
-		if (ntc == tx_ring->count)
-			ntc = 0;
+			if (++ntc == tx_ring->count)
+				ntc = 0;
+		}
 	}
 
 	if (xsk_frames)
-- 
2.47.3


