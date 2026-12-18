Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76AEF606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 21:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qK9sSdRe;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=I7smgy9Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tzg06fCdYmxFp0+PhmF6yVvy0gAzVSV4h63f/jtZmTA=; b=qK9sSdRe/Nbl/T
	J8y01mjhSHbwD6K1KWaR6h7pQaeUKbIlE2iOVJ0k1QlhgA9wS3oqAc1JGvPe9IeW6gCFquK78DCec
	gVbH4plFz81i24q19QqnxfalFK5VXuGZqaXi222Ity0fUcEjFQPg88AjpSlaNKrTSQzbDdZWjYbyH
	mgkxFYhQiekbs+i9BKYBErDMR7frrqzwSQT8NIXF4vazQq28hGoO5gvdGyTBcARRPx7vV/Wyt82IF
	I0ncOiKpOpwnbA2hAeAKOqXlvWoytxIlXpgIZ0Xe9Ss/8bLAoivF82+nlhukWK9OLG2s0nYDz4EB1
	6cV3mlPguzxyRuuj364w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeean-00000003cUn-2xoy;
	Fri, 18 Dec 2026 20:30:17 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeeab-00000003cOf-13tV
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 20:30:10 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f020d0169eso13298585ad.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 12:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625804; x=1798230604; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tzg06fCdYmxFp0+PhmF6yVvy0gAzVSV4h63f/jtZmTA=;
        b=I7smgy9ZzIEFV+Xqa7pBaiYu87XAgcvmNkKFsIOI3FZbvWlh8VsHqjvOZvNw+qLwRP
         FWTRTA855E/c77KoEtUrgbyC7m6Jd5UN1TP1ZfDHF0Zwd4giJfLZKLOoQJydItEYedF7
         ZfZZ5YQSsVS5dxe+zJ5cFCil9Qmkmsal7SXXArGbW2z/V/pzgPXpiIqAEQWM3wm10qNx
         G2WVvLTfAQc37sKkJ8f46x/FCMnNJrOiM4I17bQNMzsGBmz9K2YuQOJm22VkOb5kdzQe
         9DSap8Zc2pNgq84n+5EgKINLasC82PqycwRi6hBKpGl47LwsIl30F8gC7D099nzqNxnO
         Bs7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625804; x=1798230604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tzg06fCdYmxFp0+PhmF6yVvy0gAzVSV4h63f/jtZmTA=;
        b=vRkyc8FhPgelvFfz/nm8WKuh1Cdi2/MNKWT7zdG+FSDP8aIEcpuLhWMPbtgNt+4BcA
         AeLrF3luetWLF3Aws1YcZ9DGeyzFcAXeAUYS1NNz3wq4sV+hOWcDQIq6sl+20Ed67OEn
         Btytn5KZd3rS1Pcgoj8N+RzBj0bBn19uurA7dD/Rk+EZv5v4K1UmyJ2VoyhSEZP02ChD
         5P0rZsqv2xjrJFvA3guIzh7mfXQEridQHYyzmXQsoB/PF8Oe778RWznwWjVw4t4ASN0W
         T7c8CGEs4aT1wxwBhTieUaDoAd4diz5szWXfci2cJFfVJGjSpcdfgdnjcb+9Bjummzo8
         /4Gw==
X-Forwarded-Encrypted: i=1; AL+hErEcBQdLmUHb2Ujma4ey2SJIaemOB7aAFbESRtnOoysRCghxq2vTXuDQMtygK+YDVybD87zSNU66R7D/q6LT5BK+@lists.infradead.org
X-Gm-Message-State: AB4q+uHWZ1HQJMsZoTxbZgbTQO4ZM97WMDZDiyIbsu9llwrW/juNj7ZR
	/6mGCJ019Ckbuzol2Lg3c66XsORUY31aK2CwuVLIamF1y1bfcXJ9SL8E8WuE4fV7sWQ=
X-Gm-Gg: AZFdTZfNq2xkkjZP0Ce4S9P3vYvBF+Bjpo0ckXxNyR16KqFxU9upiteRBe33adZ7cEo
	gULCP3bouUJZkR8+J6JPpt+0EJQJYsuLjL7F6crEAgJj3FmZ52JE0vrAlheYVUws6Vows1rBqWg
	/AZij9KF2+aIwN5PdZriqt5yO9YrWiadXLm75sD7MV/LGI4T/R3//qkgShHtPb1kmsl/Ien1biZ
	LMlXir16+czCvtDob7ux6y1Z4Q/omYq0XoHFGb6fNqxgV/cIu59NO2zdX5j9el61/A32Dxm4ZnP
	u6+yQB9C96+RYfai+jivuXsFFDkmcOJrZXY+z4/K55BSf87A1TSVOSElQTyZ3nXGujbcqLzNgsY
	dyGc3cJk/W1xOomDovGTmn5CTC0upXrmTS8G1TRhQqxoga5KTDDjvXCr4JogO+Q1h8G9+59Pl2r
	sfMnlR5g+2OHwkX+Ldbfx15JYvVVZHeJ3c0IyPFgrW59XbVqckyNi9ONZE1L/HGO/bte06gFxSE
	Hd/LutssYjdql2ct6MAHAu48SZRhFB4aee+2P+yLavgMIgtYmmVVBPDhLa6oduEdfnhwOay6Jhi
	JuGa79NgfSHH8vjyZEPYgvDnybpAXm3FpfCxBoC8xiohOd1iiCJhZVr4luQeKV/GimMfjp5RJOl
	P6oXYpt6d50luxg==
X-Received: by 2002:a17:902:cf42:b0:2e5:54b9:6b5c with SMTP id d9443c01a7336-2f548eb9209mr58686575ad.20.1797625804197;
        Fri, 18 Dec 2026 12:30:04 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:03 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ankit Garg <nktgrg@google.com>,
	Jordan Rhee <jordanrhee@google.com>,
	Philippe Schenker <philippe.schenker@impulsing.ch>
Subject: [PATCH net v3 3/9] i40e: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings
Date: Fri, 18 Dec 2026 13:29:57 -0700
Message-ID: <20261218202953.3275-14-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218202953.3275-11-gsmecher@t0.technology>
References: <20261218202953.3275-11-gsmecher@t0.technology>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_123005_305638_339D57AB 
X-CRM114-Status: GOOD (  16.65  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An XDP frame with frags uses one descriptor per buffer, but only the
first has tx_bi->xdpf set. The cleanup for rings with an AF_XDP socket
treats the others as AF_XDP descriptors: it reports bogus completions to
userspace and never unmaps the frags.

Clean all of a frame's descriptors together.

Compile-tested only.

Fixes: fe63ec97e394 ("i40e: add xdp frags support to ndo_xdp_xmit")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_xsk.c | 71 +++++++++++++---------
 1 file changed, 42 insertions(+), 29 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_xsk.c b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
index 03dd949a16b5c..ed7976150c17b 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_xsk.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
@@ -621,19 +621,38 @@ static bool i40e_xmit_zc(struct i40e_ring *xdp_ring, unsigned int budget)
 }
 
 /**
- * i40e_clean_xdp_tx_buffer - Frees and unmaps an XDP Tx entry
+ * i40e_clean_xdp_tx_frame - Frees and unmaps an XDP frame
  * @tx_ring: XDP Tx ring
- * @tx_bi: Tx buffer info to clean
+ * @ntc: index of the first descriptor of the frame
+ *
+ * Return: the number of descriptors used by the frame.
  **/
-static void i40e_clean_xdp_tx_buffer(struct i40e_ring *tx_ring,
-				     struct i40e_tx_buffer *tx_bi)
+static u32 i40e_clean_xdp_tx_frame(struct i40e_ring *tx_ring, u32 ntc)
 {
-	xdp_return_frame(tx_bi->xdpf);
+	struct i40e_tx_buffer *tx_bi = &tx_ring->tx_bi[ntc];
+	struct xdp_frame *xdpf = tx_bi->xdpf;
+	u32 i, nr_descs = 1;
+
+	if (unlikely(xdp_frame_has_frags(xdpf)))
+		nr_descs += xdp_get_shared_info_from_frame(xdpf)->nr_frags;
+
+	tx_bi->xdpf = NULL;
+
+	for (i = 0; i < nr_descs; i++) {
+		tx_bi = &tx_ring->tx_bi[ntc];
+		dma_unmap_single(tx_ring->dev,
+				 dma_unmap_addr(tx_bi, dma),
+				 dma_unmap_len(tx_bi, len), DMA_TO_DEVICE);
+		dma_unmap_len_set(tx_bi, len, 0);
+
+		if (++ntc >= tx_ring->count)
+			ntc = 0;
+	}
+
+	xdp_return_frame(xdpf);
 	tx_ring->xdp_tx_active--;
-	dma_unmap_single(tx_ring->dev,
-			 dma_unmap_addr(tx_bi, dma),
-			 dma_unmap_len(tx_bi, len), DMA_TO_DEVICE);
-	dma_unmap_len_set(tx_bi, len, 0);
+
+	return nr_descs;
 }
 
 /**
@@ -646,9 +665,8 @@ static void i40e_clean_xdp_tx_buffer(struct i40e_ring *tx_ring,
 bool i40e_clean_xdp_tx_irq(struct i40e_vsi *vsi, struct i40e_ring *tx_ring)
 {
 	struct xsk_buff_pool *bp = tx_ring->xsk_pool;
-	u32 i, completed_frames, xsk_frames = 0;
+	u32 i, nr_descs, completed_frames, xsk_frames = 0;
 	u32 head_idx = i40e_get_head(tx_ring);
-	struct i40e_tx_buffer *tx_bi;
 	unsigned int ntc;
 
 	if (head_idx < tx_ring->next_to_clean)
@@ -665,18 +683,17 @@ bool i40e_clean_xdp_tx_irq(struct i40e_vsi *vsi, struct i40e_ring *tx_ring)
 
 	ntc = tx_ring->next_to_clean;
 
-	for (i = 0; i < completed_frames; i++) {
-		tx_bi = &tx_ring->tx_bi[ntc];
-
-		if (tx_bi->xdpf) {
-			i40e_clean_xdp_tx_buffer(tx_ring, tx_bi);
-			tx_bi->xdpf = NULL;
+	for (i = 0; i < completed_frames; i += nr_descs) {
+		if (tx_ring->tx_bi[ntc].xdpf) {
+			nr_descs = i40e_clean_xdp_tx_frame(tx_ring, ntc);
 		} else {
+			nr_descs = 1;
 			xsk_frames++;
 		}
 
-		if (++ntc >= tx_ring->count)
-			ntc = 0;
+		ntc += nr_descs;
+		if (ntc >= tx_ring->count)
+			ntc -= tx_ring->count;
 	}
 
 skip:
@@ -763,22 +780,18 @@ void i40e_xsk_clean_tx_ring(struct i40e_ring *tx_ring)
 {
 	u16 ntc = tx_ring->next_to_clean, ntu = tx_ring->next_to_use;
 	struct xsk_buff_pool *bp = tx_ring->xsk_pool;
-	struct i40e_tx_buffer *tx_bi;
 	u32 xsk_frames = 0;
 
 	while (ntc != ntu) {
-		tx_bi = &tx_ring->tx_bi[ntc];
-
-		if (tx_bi->xdpf)
-			i40e_clean_xdp_tx_buffer(tx_ring, tx_bi);
-		else
+		if (tx_ring->tx_bi[ntc].xdpf) {
+			ntc += i40e_clean_xdp_tx_frame(tx_ring, ntc);
+		} else {
+			ntc++;
 			xsk_frames++;
+		}
 
-		tx_bi->xdpf = NULL;
-
-		ntc++;
 		if (ntc >= tx_ring->count)
-			ntc = 0;
+			ntc -= tx_ring->count;
 	}
 
 	if (xsk_frames)
-- 
2.47.3


