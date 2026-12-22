Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 465D9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 22:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0ywJC77L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=nS3EXv5v;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nm2yAaSH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=H8sX+iS0jm6upAW1SALyqMqv8lXfCOxozeZ4C8ZNA2c=; b=0ywJC77Lh5GJZI
	J1RdLioDuCuO+NybldbNEMe8loEAZZsciwvtMUAqglCGuxH5nLq1OuR6I0q32BN5nJ94UyBJsM+TV
	aHUnzgZEQ9WvSUe8JSFm8j9WLUxi+R1uoCqDnO/Sv/Q+oePO2MPbrvlYI/X9sitqwh5pFOigtMfY+
	JgucD2/xp/lm3Dqgewsxa8mE0Tn4fIZIpoVWtWcL6dGfMtJOuzrrJg7/Nc0iRHuNn1WREgxgasjF3
	kvaBWYTQGXxH1S/HQLnnTUt+8sphRngzW86x9S91dxw/+LSZsIcJsQwgMnx3Ue/8uKguzjwGICFc6
	Cbe38KMCimvzeOFqFEWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg8a2-0000000BkRl-2Sc5;
	Tue, 22 Dec 2026 22:43:38 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg8a0-0000000BkRL-2z6v
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 22 Dec 2026 22:43:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=H8sX+iS0jm6upAW1SALyqMqv8lXfCOxozeZ4C8ZNA2c=; b=nS3EXv5vGA/5piiZ8dc8zYwVre
	Z/71qa9pJr5iPW2xuWokKnnfErzVJKZwkDndhvaCAb+/eiLTUZbpstHIaQ+HkrB5e5xkeC7n7k+W8
	b/oFnegBItO4+d7QW772UVPfYNYsd6Cqsf6Ja+wwNGXlpN75LZL4IlxtKtdbQ5eLDGsLK1EWX55xM
	ZPl20/bcWvoZQC0WzjNsblwJYEbjT+NDNRJcXY7azPhShABePyJhKSnKsrr5ntwQVkF+I+ZO+Z03v
	sR6dPuTg8yndG/ndsqXB8RVtcgwRddeLs6HIJ2dg0Ge5LR352bHXHs/1TiahErxoAJ1awWaZvMJ99
	7HVqL/fw==;
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg8Zw-0000000BieE-15af
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 22:43:34 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so1564188a12.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 14:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797979410; x=1798584210; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H8sX+iS0jm6upAW1SALyqMqv8lXfCOxozeZ4C8ZNA2c=;
        b=Nm2yAaSHQ29M0wHa+9vmz/9zATTShHbTAsqEULADMTxAEYC6UCXH9lIbtaJTpXjL21
         mXfFur/RXa+aes8V63useOFgD1w/EDeIIXD9kn9CJxWuBHseiu3vTDwLOEWn3MA+AcaN
         mDCshOqepC5SU4gbw4yCfi/XLhSi4uBauTSvNSXmgF+cnbwoEXQQ2jCL+FHF2/l/qKw2
         bYocKIF98Dgpyg0uBFNfML1SSsMuUqsTZ+PqtUKXG2b6oEYJNPukEl6qLmzzKQxFnLEC
         1kvGoO6uetjP6lvx5OkPhzSuHQ511grwCQcwY1CM/TpqRKL4YNNRURdrJ6Bg7BQ2Jnls
         0mog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797979410; x=1798584210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H8sX+iS0jm6upAW1SALyqMqv8lXfCOxozeZ4C8ZNA2c=;
        b=XTLlx18eYntY4MwoutkOg83Dm/n3TUq3hMngJ/Kzo87zj/z5i2mT8rdZ+gjptkOENb
         nJWKiILZDg7eiSZ6yatHRUNB7XXqTw90J/12mh2z0695mB/RrxqAhAp0wcxWZ5ZMmAOd
         JGM0B/u0pQd6qqeX9DJiPp1OYyj5TEUTbVxZHbWiiEBu0bSq2GQb6cAjP86zmiu4u6qA
         TXCARJNQJIsO1cK0JjWa8TTBSFPTg4nlNDOpsixVQRrc8KTL6NkroeKOPiUq+arswpwo
         TbdXO9YkPJ7XkJVq2YWatwMydlAX+XbjtUOow8g658eZPjKtt9juI+IQD8jPLSHj45yd
         VOQw==
X-Forwarded-Encrypted: i=1; AL+hErHHKLViE3hyFXkVvqezuLen8UTf/WjmJLLN/z1i4O2lGlnlaVHhsVssehki52eEukdAMWtKsb1APKAVgUVYe2hQ@lists.infradead.org
X-Gm-Message-State: AB4q+uENswO3GeDBsdU2X4gqiQxUNaII44i4zsIWySJS53AqFpkmuzma
	4VZgi5R0rHgorc4l1oZBraYk/uNHeyN6AYZVjFLRU8mJD70YpLgdZ9nl
X-Gm-Gg: AZFdTZeIHWiTzUIkPb++OaK14jW+xt3WvFkM5uKX6ys0MhK2X/yuTU4w0w8FuOEff5U
	w5TDVWpmuuEtjE+ev22SLu6ZeL6Koo9KBn9AZI6vUoYnBU0Al/09pIOZRCRdiD2kRNa5bbUPJre
	5E9vC3XNtVeur0EWGbcVXAkyQM23EWpcQwCP2jww6PT1bJ+RQ9uoyeqGlCAtsdBoics+kIKWM1p
	tHe9KsDgYoieMqkgqrSIAOzeEiu9x3GrhvlDgb9KQ7w9A5Zg6KtBSEIShPNnS76omuke27OYekw
	wF2bnpHGM3rkg0xjUqC/LDlCGeNmDZoJKfAxqIoWnviYf2fU7zenFA73xpBsGTrr00KaJdtBqwx
	Zbkx6UH4P1TTfOwcqZVa9Fty1Ssg7QpLcasvhA3sPxnTF/A3CES2MunlM8H6b84XkK+4YUQUIjF
	Z8fQwzt/hxg91W5ZpwZVRuTUiCD0BfH2g9MLgnQUhL4n0j4/vAMAmV4VTc+dFgeAtBVzQeqgfOe
	9Yi/T8CafF9LPlmU6UltVJfkBa+vyhf86rDA0UPI0QkeETUxMxnvD57sT/MnKS9M7w+yt0CWbMr
	+8wexSVUbFsDA5LtW1J22rVvlJtk07rfv5oO6ztTeBWuRd0zq8gGTYDyhATwQA==
X-Received: by 2002:a17:907:2d2a:b0:c55:47e4:686f with SMTP id a640c23a62f3a-c59ea7f87edmr243964766b.12.1797979409660;
        Tue, 22 Dec 2026 14:43:29 -0800 (PST)
Received: from dev.Default ([2a0c:5a86:4d07:5000:3c0f:a5ff:fe86:2946])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm279691866b.25.2026.12.22.14.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:43:28 -0800 (PST)
From: Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
To: Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	han.junyang@zte.com.cn,
	stefandoesinger@gmail.com,
	nbd@nbd.name,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 0/5] net: ethernet: zte: zx279128s: offload flows to and from WLAN interfaces
Date: Tue, 22 Dec 2026 23:43:26 +0100
Message-Id: <20261222224326.1571798-1-isasmendi.agus@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20261222123018.594250-1-isasmendi.agus@gmail.com>
References: <20261111144426.1321237-1-isasmendi.agus@gmail.com> <20261215074111.741074-1-ghahramani.navid@gmail.com> <20261222123018.594250-1-isasmendi.agus@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_224332_978194_29972594 
X-CRM114-Status: GOOD (  31.96  )
X-Spam-Score: -0.2 (/)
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

Hi Navid,

While working on v2 I found a bug in the receive path of this RFC.  You
have the same code in your test tree, so here is the fix.

What happens: after some million frames through the WLAN ring, the
engine's count of pending RX frames stays one too high.  The driver
trusts that count, reads a descriptor that is still empty, drops it and
skips the slot.  This repeats on every burst, so transfers stall, and it
does not recover by itself.  rx_bad in wlan_state goes up when it
happens.

I saw it in three runs with the L2 cache on and the ring mapped as
coherent, after 3 to 17 million frames.  With the L2 cache off I did not
see it in one run of 26 million frames.  I don't know why the engine
miscounts.

The fix goes by the descriptor instead of the count, and corrects the
count when it is wrong.  With it the count went wrong again with the L2
cache on, the driver corrected it, and the 166 transfers of 64 MiB after
that had matching checksums.  I also made the count wrong on purpose
during traffic, and it recovered each time.  I tested the fix on my v2
tree on v7.4-rc1; the patch below is the same change for this RFC, only
build-tested.  It applies with or without your AP address fix.

About the TCP retransmissions from the client: here I get them with the
CPU path, the software flowtable and the hardware path alike.  In
captures on the server nothing was duplicated or reordered, and the
missing segments were already missing in the AP interface's RX counter.
So on my setup they do not come from the offload.  tx_busy stayed at 0.

I counted the two offsets for the frames that come back from the fabric:
all 93000 started at offset 0, so I dropped the second one in v2.

Agustin

Assisted-by: LLM

diff --git a/drivers/net/ethernet/zte/zx279128s-eth.h b/drivers/net/ethernet/zte/zx279128s-eth.h
index a5c8df1c60c3..e11eeab4f5c1 100644
--- a/drivers/net/ethernet/zte/zx279128s-eth.h
+++ b/drivers/net/ethernet/zte/zx279128s-eth.h
@@ -181,6 +181,7 @@
 #define ZX_WLAN_TX_DESC		1024
 #define ZX_WLAN_RX_BUF		1732	/* vendor buffer size */
 #define ZX_WLAN_RX_HEADROOM	32
+#define ZX_WLAN_RX_WAIT_US	20	/* for a counted descriptor */
 #define ZX_WLAN_TX_LIMIT	512
 #define ZX_WLAN_TX_RECLAIM	256	/* per reclaim, as the vendor code */
 /* Descriptor word 1 */
@@ -377,6 +378,7 @@ struct zx_wlan {
 	u32			rx_nossid;	/* no station id: dropped */
 	u32			rx_nobind;	/* no interface bound: dropped */
 	u32			rx_bad;
+	u32			rx_resync;	/* corrections of the engine's count */
 	u32			tx_busy;
 	u32			tx_count;
 	u32			trap_count;
diff --git a/drivers/net/ethernet/zte/zx279128s-wlan.c b/drivers/net/ethernet/zte/zx279128s-wlan.c
index 29970db47a41..527e875670bd 100644
--- a/drivers/net/ethernet/zte/zx279128s-wlan.c
+++ b/drivers/net/ethernet/zte/zx279128s-wlan.c
@@ -7,6 +7,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/debugfs.h>
+#include <linux/delay.h>
 #include <linux/dma-mapping.h>
 #include <linux/etherdevice.h>
 #include <linux/if_bridge.h>
@@ -296,6 +297,46 @@ static void zx_wlan_rx_deliver(struct zx_wlan *w, int slot, struct sk_buff *skb)
 	dev_queue_xmit(skb);
 }
 
+static u32 zx_wlan_rx_len(struct zx_wlan *w, u32 idx)
+{
+	__le32 *d = zx_wlan_rx_desc(w, idx % ZX_WLAN_RX_DESC);
+
+	return FIELD_GET(ZX_WLAN_RX_LEN, le32_to_cpu(READ_ONCE(d[1])));
+}
+
+/*
+ * The engine counts a frame, but its descriptor is empty.  Either it is still
+ * on its way to memory, or the count is wrong: after some million frames at
+ * full speed it can stay one too high for good.  Taking the count's word for
+ * it would then skip the slot of the next frame, every time.  When nothing
+ * moves for a while, take the excess off the count and stay at this slot, or
+ * skip the slot if the engine has gone past it.
+ */
+static void zx_wlan_rx_resync(struct zx_wlan *w)
+{
+	void __iomem *base = w->adapter->base;
+	u32 pending = readl(base + ZX_WLAN_RX_PENDING) & 0xffff;
+	u32 idx = w->rx_idx;
+	int i;
+
+	for (i = 0; i < ZX_WLAN_RX_WAIT_US; i++) {
+		if (zx_wlan_rx_len(w, idx))
+			return;
+		udelay(1);
+	}
+	if (zx_wlan_rx_len(w, idx + 1)) {
+		w->rx_bad++;
+		w->rx_idx = (idx + 1) % ZX_WLAN_RX_DESC;
+		pending = 1;
+	} else if ((readl(base + ZX_WLAN_RX_PENDING) & 0xffff) != pending ||
+		   zx_wlan_rx_len(w, idx)) {
+		return;
+	}
+	w->rx_resync++;
+	writel(FIELD_PREP(ZX_WLAN_KICK_NEW, pending) |
+	       FIELD_PREP(ZX_WLAN_KICK_DONE, pending), base + ZX_WLAN_RX_KICK);
+}
+
 static int zx_wlan_rx(struct zx_wlan *w, int budget)
 {
 	void __iomem *base = w->adapter->base;
@@ -312,13 +353,16 @@ static int zx_wlan_rx(struct zx_wlan *w, int budget)
 			u32 idx = w->rx_idx;
 			__le32 *d = zx_wlan_rx_desc(w, idx);
 			struct sk_buff *skb = w->rx_skb[idx], *new_skb;
-			u32 word1 = le32_to_cpu(d[1]);
+			u32 word1 = le32_to_cpu(READ_ONCE(d[1]));
 			u32 len = FIELD_GET(ZX_WLAN_RX_LEN, word1);
 			dma_addr_t new_dma;
 			int slot;
 
+			if (!len)
+				break;
+			dma_rmb();
 			w->rx_count++;
-			if (!len || len > ZX_WLAN_RX_BUF - ZX_WLAN_RX_HEADROOM) {
+			if (len > ZX_WLAN_RX_BUF - ZX_WLAN_RX_HEADROOM) {
 				w->rx_bad++;
 				d[1] = 0;
 				goto next;
@@ -352,8 +396,14 @@ static int zx_wlan_rx(struct zx_wlan *w, int budget)
 			done++;
 		}
 		/* consumed and refilled: the same count */
-		writel(FIELD_PREP(ZX_WLAN_KICK_NEW, n) | FIELD_PREP(ZX_WLAN_KICK_DONE, n),
-		       base + ZX_WLAN_RX_KICK);
+		if (n)
+			writel(FIELD_PREP(ZX_WLAN_KICK_NEW, n) |
+			       FIELD_PREP(ZX_WLAN_KICK_DONE, n),
+			       base + ZX_WLAN_RX_KICK);
+		if (n < take) {
+			zx_wlan_rx_resync(w);
+			done++;
+		}
 	}
 	return done;
 }
@@ -728,9 +778,9 @@ static int zx_wlan_state_show(struct seq_file *s, void *data)
 
 	if (!w)
 		return 0;
-	seq_printf(s, "rx=%u rx_nossid=%u rx_nobind=%u rx_bad=%u tx=%u tx_busy=%u tx_pending=%u\n",
+	seq_printf(s, "rx=%u rx_nossid=%u rx_nobind=%u rx_bad=%u rx_resync=%u tx=%u tx_busy=%u tx_pending=%u\n",
 		   w->rx_count, w->rx_nossid, w->rx_nobind, w->rx_bad,
-		   w->tx_count, w->tx_busy, w->tx_pending);
+		   w->rx_resync, w->tx_count, w->tx_busy, w->tx_pending);
 	seq_printf(s, "trap=%u trap_nobind=%u trap_noparse=%u gso=%u gso_fail=%u flows=%u inject_all=%u\n",
 		   w->trap_count, w->trap_nobind, w->trap_noparse, w->inj_gso,
 		   w->inj_gso_fail, w->flow_count, w->inject_all);

