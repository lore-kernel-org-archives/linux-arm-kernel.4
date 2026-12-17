Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C350606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x/H5LpS9;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=CdbX1vOM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0TeyuDSeQ+uFepHJe03U6pt2Fj0Pdb5uLALIdCAabYk=; b=x/H5LpS9St84ne
	4jo0ZLEjMYGSPBmwzqpxdb2LeEkAY8MNKCgGvaHygsKKrLFApSiyw5F7Oz905d/AzJPOcrvXX/aYK
	kLyLyZvdt4KlmxSars8H1rBBqBInTTEeGxv/omAO8Di5Qloj/lF++i/bjfLdDTu+x2HA6PBqyYfNi
	RmTRt5SwZOO/zhMrAaEYD5GY2TlpJriVJFWgnF7m48dMmiWtt73ZJLT7Ktrq9w/+GKvtR7tczuDMk
	Y0pqSigGgAZNdCxpHUns/QYX6xANLBSNET0B9IEzC9+p92lBr3nPcmNACwibISSQR1y/8Mj4NexPK
	Rilyq17coyYvG5tOKbBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGSG-000000009JT-2DmK;
	Thu, 17 Dec 2026 18:43:52 +0000
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGS8-000000009EI-0y6v
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:43:45 +0000
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso463048a91.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533023; x=1798137823; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0TeyuDSeQ+uFepHJe03U6pt2Fj0Pdb5uLALIdCAabYk=;
        b=CdbX1vOMNHwcQl0NWa/Lm9Q+Opv6fym9Bc73ZDIwUAH7DwMEsWFot7cnvHdekJ7pnF
         VN4xfGFzAzK6TRny0mttOJh/XDV6ePhMAEwIM2EgOvE+axOamdVF5TxR2Mnbb03FwDVE
         ddYZgdGNYhhCNAnOnz1Tyxy1B5KSrWGR13g/t7T8fP3V2YX/PbfTfDeqXobuEct1nlSz
         7bWDVl9JNowMcieLE1CjxQa5swmjuRVDw6yYd/XTrmVXitTfyGExtXLBlj9JeHeIWnkE
         Bft0Tr0xAY+QnKdXKPFT4+otzeOEmuPJfVw5Ig8HvGU7wDGkL72x0C6AiXHM+cpdXnlv
         DsnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533023; x=1798137823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0TeyuDSeQ+uFepHJe03U6pt2Fj0Pdb5uLALIdCAabYk=;
        b=WpFzrPfrlEeFinvXq814T9x3SOf3u+Ot8DD5GQq2vPUTUj7bFrUABK1ybiXuQGOduS
         G2aLCKog19aJK3buR0V8oROb29YD6o6lV0k4KoqTAauSKVYl/DqcHaNCwP5aQAZ3tUvZ
         QoI8IpC20xiYBEEpKWsimZ5IJtgUmUnb4FKOJv3XkJtzg8vt7jtU8pT/QNPg+1CbLpmo
         JNE6zizwmyY3BMypieMIDV8yFmMl7EP63iEDT+giw2c4VGKICFAeb5KrEVDGkSgW7knI
         p+GqJq1ti33rCiMlzip/dGzyiIednq1EHjsGeajUM+C5kA7npXJUxNggIXNuCb3rX/cR
         ZadA==
X-Forwarded-Encrypted: i=1; AL+hErHbODb0bj7jRke8SHEaPSsIa2UTbuAVi7O84C6uLM1wUTk2I8R3BJv87+gMW+TqhZRxwJhT2DFRtwF1VPOVLSRX@lists.infradead.org
X-Gm-Message-State: AB4q+uFjgaCEmcbyvYPoXv+wuRrhGavIJ42PLO+/1spp+NaxUMYJJfaP
	hrbihs+rjZfJ8U2KwtaVr5DQ15qC7F5LalGeprTa4Pds5x830+HAuEzUSjzwU3PAxBg=
X-Gm-Gg: AZFdTZfaA70NjToXvhE6EggcW/giRsbAagh72d78SVabgCcN26EDSZpmrTQhZ/zspbe
	N3sobz4Il5uLDfEWSbMDII5tZqDQD5VE4zVJF/7m6r795XWBQ4yRXcTLBLTnsTbu7Cupt+qKa/Z
	2kUFOnhcVHZmsxJHPShOXSLN8Dtgjpvv8Ff2ZeIEpO6OHLDhA6mvHsb4sydT5dMXIWpxfETE012
	c9so7LrsvqrRcv6lygSXHOVGMffwmbXRLXuCc+Ep+OihkxvSTd/ogSJ9R+IIuMmOGJ+YbChybpz
	HOKbWUrYVXwL3tPk8jXyZ6u0nDOPzT93Ftsv4JyOtpe7tZwGZA9bBjirjZ+0ygDdJk87Hdt7lA3
	2e3irHgwow00EuR2l+hzudwg1YBmIkSjVeBaNaHXSI+GwRGshFZMjv4oWP0nZugVBmZijZ8ms9b
	OGc0Haq+0SeP077YUs/68610Url2go46q8PBksbZ0v56aTvzxA6h8kuCTntQC8ubJ+uW67TDkhX
	WOxWSvANXtHFRtZoFE13Z0kdZTJf7DxfjRW4/02q0HKoaoeYk0KceV8NiQxlts4RRsiJc80Tdnu
	rmajbSJXR7GEJ3r0inqmwvYBhcjplPC9B3KcVMNmHPps6d4DSu1+oc7ZD1YqyB04Vfr5g03BRng
	GNrECrqC83s4=
X-Received: by 2002:a17:90b:48ca:b0:3b9:4928:6161 with SMTP id 98e67ed59e1d1-3b97013e0ebmr2185143a91.23.1797533023292;
        Thu, 17 Dec 2026 10:43:43 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:43 -0800 (PST)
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
Subject: [PATCH net v2 3/9] i40e: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings
Date: Thu, 17 Dec 2026 11:43:20 -0700
Message-ID: <20261217184316.28888-14-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184316.28888-11-gsmecher@t0.technology>
References: <20261217184316.28888-11-gsmecher@t0.technology>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_104344_298656_953271A7 
X-CRM114-Status: GOOD (  16.55  )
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
index 03dd949a16b5..580d0002938d 100644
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
+ * Returns the number of descriptors used by the frame.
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


