Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D96E6606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 20:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WbyWHhHR;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=NrzttwZA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OXIG02yP6Ww+J21xlfyoj/KKjSYvV8Tmu/LP3UCdoxk=; b=WbyWHhHReDGoEs
	UhSDcO1RnC8PspEYjD6aOOSPGUrC/Lnf37kPnVXryeeXdu/+h2FMgWHigLk06ESuEEFfjjhOMp+8M
	iljV4PDynkh2vgr+SH58L0frz8FddsncTIE5RuPOU8xvrtRvc4z6MazLvoKh7qRiNPNJ4dPw/aWgx
	geZ4vfVIBq2BfLuxJ3epZnozSMgIw5K+p/QkPIu+5kaKlwgbtPlZrTxdPUx5mf+EeHiDJYM/RsHl6
	Brm3e2L9vy9hKrNbtu848kWMnTxUxadIIKPal1ArZj1sO+FDFGoqX8qj4fLOMo1cx+UxUIri0+byN
	g+I9DoS1Kv5NZP3Fwkag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeean-00000003cUb-2Wgp;
	Fri, 18 Dec 2026 20:30:17 +0000
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeeaa-00000003cOI-370B
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 20:30:06 +0000
Received: by mail-pl1-x62b.google.com with SMTP id d9443c01a7336-2f4f5bf835dso18042065ad.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 12:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625803; x=1798230603; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OXIG02yP6Ww+J21xlfyoj/KKjSYvV8Tmu/LP3UCdoxk=;
        b=NrzttwZAcRhiU5rsozMweTQ9hQXqqDNRV1SWhCwmnO9V69RuSwbA1umcaiBMsLz6lo
         BdzKPXrTfw3E3hxYaDziZed1OB/YR5x1vOnFx0YA4Wq1HfmOx9W0EkID7W/mq8j9UEQG
         BmQU1/sW0yW/fLYhRQPBx73PlvtMAAQ9gyQVBGDOq/CN0YuEJnYxT+KhBCGAGYCyM1rM
         MFefyT9roPhe4wgL57CfouhCzGWmo5Z6jXiQmV/s963GquiEjRJtTxqSGlHJbb0p2G85
         czxtrnbmV2U67ZD/ZaUWnRyJ5J2KRLZ0wvNZaG8SNxqQRNqsPHm0QTLNtV5CbfLK+cRE
         wMlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625803; x=1798230603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OXIG02yP6Ww+J21xlfyoj/KKjSYvV8Tmu/LP3UCdoxk=;
        b=iesClZ/0rv9zW08btVoYdloubTZt7v4JOXFXLUvc/Yh5CSUvZJ77KJsU7nBMdfnHuz
         ZjXF2DKaMvhXiFb4GxdYgZmdNYRv/MkYfyXgnmiFai3iJKAMkE/R564LHylmWf/0UPhD
         b/M+qIORL1ByKkYs7Swa62D0h1q2f/NpylGtCUdFinQU4XJtr9rvyo6bsV0apxlW9hVt
         ERxKhA9xmsaduAqqK2oW2kummkjoW2soGsq9AVLofx1frQbzMQt6mBrDHxx4hMBZP2fb
         CkEVPxLs4Gfiyur0HbwbFaBMxqVY2maEDAtOwogozelkW8ybv2I7Sfa06RPiDD1rLek1
         Zzog==
X-Forwarded-Encrypted: i=1; AL+hErGyCCIdCce86lpaPegUWSKvO43SVSeroJNstEsIip8uoxcdeAdPILpc47pV4RE9dyGoHUMSw2U6IJ1qDDCPG/53@lists.infradead.org
X-Gm-Message-State: AB4q+uEiNmDQa69jMk4u8u8Q98l+ET5bZMQH+JvZ+I29yhedUFN48DT8
	bpMEFU0I7O8yt9lqoOSxxBFKS4eQEGo1AAtytVGKaN4XEI+itXa2hIsRsi23tLZs0Ic=
X-Gm-Gg: AZFdTZeMunc1C4ttuitYIVAyiRaBBXVgxKl5qPKoJtxQ1Wneo4H+8KN4Jg0nGbotz/5
	7Zvr7HGfzTmf4c0WJBAtYtW+PjJ8oLhmxXWufpQhUqlcq7nqwB6aVDzS6HNx4DZEbC3bgnBB1gN
	52s0/FByovdKuB9ZmFNCa8yhnup+IELNgaSYaz4WTeVgsW4jug5fzEr6j8ViI3GadiIaZs/1+9C
	SOQjzeNicSbh+NEp7pRwzI0jYdAVaLYYZQytW9eG+FutW5ORApIrxEQluJwrUAIBz+NDU8XXuBw
	kGs/AjF8F1qfhcLv3KNu56SFnK41Ye/YDBprGwiMh0bxwx4kIy4aO6FZqjqgvJkO4KqTvs2ZTxz
	4xC2nXGi+8o6FWOgeszHpxAtWjtqcEj3KNn1VmMrdmXJELJIP22WlK9Rqzq+5t43lnNWuGfUKRy
	ZU8FCHzy6ja988B9lIkKLC6UhCqijARL9DNUKXa9kwZQAKRKROy4qov9Irf2qRcbXkQ7L1ysbjw
	EIJOTSBEhXk8rvQaU1qqNnOHlAfxWQ0nKXeKYAhhVwcJcr3I+jajuzleb6fbv2TTRT1goWxiRq1
	lm9QFqBOKXvv6M6g7Kr0BSnqfL8QTxdwgYaRhkX++hmHTnhKe+h8ghYHQbSanp3NHkEXOBZliuy
	yN+7KaXO0tPx61Q==
X-Received: by 2002:a17:903:4685:b0:2f5:33eb:ac24 with SMTP id d9443c01a7336-2f56b44eb49mr30747295ad.2.1797625803028;
        Fri, 18 Dec 2026 12:30:03 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:02 -0800 (PST)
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
Subject: [PATCH net v3 2/9] i40e: free the frame copy when XSK zero-copy XDP_TX fails
Date: Fri, 18 Dec 2026 13:29:56 -0700
Message-ID: <20261218202953.3275-13-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218202953.3275-11-gsmecher@t0.technology>
References: <20261218202953.3275-11-gsmecher@t0.technology>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_123004_797026_E6C5C479 
X-CRM114-Status: GOOD (  13.63  )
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
and releases the original. If i40e_xmit_xdp_ring() then fails, because
the ring is full or DMA mapping fails, the copy is leaked. Free it.

Compile-tested only.

Fixes: 0a714186d3c0 ("i40e: add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_txrx.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
index ce56fb32bcb9e..2a51fd4820334 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
@@ -2246,12 +2246,20 @@ static int i40e_xmit_xdp_ring(struct xdp_frame *xdpf,
 
 int i40e_xmit_xdp_tx_ring(struct xdp_buff *xdp, struct i40e_ring *xdp_ring)
 {
+	bool zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
 	struct xdp_frame *xdpf = xdp_convert_buff_to_frame(xdp);
+	int ret;
 
 	if (unlikely(!xdpf))
 		return I40E_XDP_CONSUMED;
 
-	return i40e_xmit_xdp_ring(xdpf, xdp_ring);
+	ret = i40e_xmit_xdp_ring(xdpf, xdp_ring);
+
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(ret == I40E_XDP_CONSUMED) && zc)
+		xdp_return_frame(xdpf);
+
+	return ret;
 }
 
 /**
-- 
2.47.3


