Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6449606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 20:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=napCzLO7;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=i6CaJ98W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=; b=napCzLO7m43w4R
	vkbuPILiD4m9VOoPRNd8qG0h9WPYkJhDs2h+/e09VonlAbKqcB7GJlHoqPGyPkGoKUZj2JJCl1C1q
	YZuxCAidUcsEWHRdUVZPm/JLYwyqTK/QBRxjNil12cORhTulY0retHBoOusVAnXYwacp9vhC1UBdK
	m8XLLvZpA6xjqZdbg25NXLLAcyP3Dy5RcipigNyJgW4jDa/imy/UKV4WXNvZFAiKARJkjoQZ0I7+D
	VzWQmkAYmvpe5oQwrC1gJ8hMebVqieElGCvD9NAQBb6Bdz15ywAriNKRcjuSEzMHCvYHUIkN6FySj
	UzK0Lv2nT80+tHhN8OwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeeao-00000003cVU-0hL6;
	Fri, 18 Dec 2026 20:30:18 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeead-00000003cPn-2ab0
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 20:30:12 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f04f61282dso11677865ad.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 12:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625806; x=1798230606; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=;
        b=i6CaJ98W3JrGvkdEwPKcvFwbgZvd1FL2pUbCEq2fYhQuUI94hyosRN2tgnkGelOy7b
         qlkyeJPzF/PN9R/omI9fxIbB9/Hm1jHwq9KLPkLLQmKP9RotGI6yTDxz34yetmn/togB
         s79nQjsV1ifqXz7v40Frdr71SqvcwfTzmeWSjTjvc17dNFHnQSm3SbdYTQkh310/hiW6
         dt8PenlZM8jX4n/p4uh2LBGH4Vwj8OjjSVKUrW1Pb7nrL886ydwgTHPWx7YshRLKrF3T
         oQgiXgc9/ZDEt1oyd7JqLMS6SOONU4jEfKmpI+FoMonx/82VIJzrcX7pX5rxNHcScvWS
         Dn1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625806; x=1798230606;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=;
        b=bllgrzW+uLcicxbJHrkxjt9MLvcj+gNwbdJHyISZHobcZO/Yx23Xp1jyynvqJBLAZu
         IJjVzVNeolEVyPz0MjJ4AH2Trypbtv17uDx+KW7008c6XGbCVGBh8BjR3vCfUVIMEe5a
         y7cPrWXI9ubommWDW4NYtt2ojRKWXvMIRXPgiytEg7fpjblEnGnPkAakr4K1iqzZrvVQ
         LJgyf/GJS7y4TuklXXAGjJYOnKYDHxR2ZzToQRv4bbnzgp1IXgsttlt59h5J+mw4yrbY
         y0VYssJgX/N/KnCbI6eP6fzRHWFj9nUMs6sDa4iJEymcv0yBQ5H8fJNhcl/9SnNSOJ33
         62JA==
X-Forwarded-Encrypted: i=1; AL+hErGc2tgdiI3spKFd9spfCXwnRq7RR0ku0Srtiw3Bd6ZGQJyNJ1zd3dQ/aaEOLSiSPBHJYOohnmdjHHzrGx/Yj5/Y@lists.infradead.org
X-Gm-Message-State: AB4q+uGGean2g9uWDYXzMRQtnGUPK57cDVvPWOCB3zNFUS3nYN+TRS2N
	GtORiAakIfH2GMPXUTRk8S/BK0sg7/tAK3ZKmZJQOzukMmnSPytaDSNQ5aKiQYAfWqY=
X-Gm-Gg: AZFdTZeO7ESptTy/GAXk0YkxJI1W6w0/1cC6hfYhH/+vejYg+frH/MLZ0y/QGd1KLiE
	BB4eqdgpATpUhEJSasjrdHj60/pFn3jSM7Eukhafd4xWG9EZ8mPDV248pYQCrbpezgAIdeXzIch
	+Ysh0hNVoVXg+OoG6s79ETqU6LsBO9LTlIewkCNsus6XafmB/xFKkbDbUG+jKf8i4VemBlTyueg
	yueAC1Z3jWfTQ5xOoX7ygphJaYRVReGmH6tK0uY3CdONsWMZBFz0Kh5AL+PAoo2QSXIqrk/v4AF
	O5SESt5Qin5BRxZHRmJPCm5FfS9ZH0qfVSU82jZvLaH4VhVSR1Z30Rat9SDVeo4cgrcCAu6AAz8
	CtEjBun/kxo4ZdKGf/4D8u5Gk64TzgUxUGgzsAH5XSHvT4rAmM96RBCRWosdwAn1rFPH8mjqYEM
	1/k/JGnL57tQnF+63G77tkrCmUdgABgn5Tpx7KuXLVrXlgKvxP8uYzm4kIOjBOcKWcXRY7T5Wkw
	Snbv9AUW5c6UFnkcNa2x9uH71KRM9dlKrVLZ4GRuW67EZFq+REnOMKwfU1sJBizjkwiLunBixj4
	UnwwQQc2MFTI5o8nRbOp2qKwlaSAusWeBkvrbBcurQYgvL0F3RK1fz6OJzb5dVyluczbsfmPO70
	qaxqSMTPXM0wrPA==
X-Received: by 2002:a17:903:38c3:b0:2ef:a639:8b2e with SMTP id d9443c01a7336-2f54901dd6fmr55171795ad.33.1797625806600;
        Fri, 18 Dec 2026 12:30:06 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:06 -0800 (PST)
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
Subject: [PATCH net v3 5/9] igb: free the frame copy when XSK zero-copy XDP_TX fails
Date: Fri, 18 Dec 2026 13:29:59 -0700
Message-ID: <20261218202953.3275-16-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218202953.3275-11-gsmecher@t0.technology>
References: <20261218202953.3275-11-gsmecher@t0.technology>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_123010_056369_2E63AAA4 
X-CRM114-Status: GOOD (  13.90  )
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If there is no Tx ring, or
igb_xmit_xdp_ring() fails, the copy is leaked. Free it.

Compile-tested only.

Fixes: 2c6196013f84 ("igb: Add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/igb/igb_main.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 131df3e09ba14..b6ccb8b9d88da 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -2955,6 +2955,7 @@ static int igb_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 
 int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 {
+	bool zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
 	struct xdp_frame *xdpf = xdp_convert_buff_to_frame(xdp);
 	int cpu = smp_processor_id();
 	struct igb_ring *tx_ring;
@@ -2969,8 +2970,10 @@ int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 	 */
 	tx_ring = igb_xdp_is_enabled(adapter) ?
 		igb_xdp_tx_queue_mapping(adapter) : NULL;
-	if (unlikely(!tx_ring))
-		return IGB_XDP_CONSUMED;
+	if (unlikely(!tx_ring)) {
+		ret = IGB_XDP_CONSUMED;
+		goto out;
+	}
 
 	nq = txring_txq(tx_ring);
 	__netif_tx_lock(nq, cpu);
@@ -2979,6 +2982,11 @@ int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 	ret = igb_xmit_xdp_ring(adapter, tx_ring, xdpf);
 	__netif_tx_unlock(nq);
 
+out:
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(ret == IGB_XDP_CONSUMED) && zc)
+		xdp_return_frame(xdpf);
+
 	return ret;
 }
 
-- 
2.47.3


