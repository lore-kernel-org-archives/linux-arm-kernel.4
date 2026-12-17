Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB229606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=voRsZzNn;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=dFyIbDOY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sFOjUDLOudymWK6gq5eALp1LTDu4nNG0BmfxhQTuYhA=; b=voRsZzNnTZSUe+
	+FhrVG+gyK5sq1bcq0oPn5e/KLMZFmOywbbUc+DQipl/4hMSvqsUCOFlri/OytjZ0HduaSC9qGLX4
	8Z4mdLiwSdrxMcJFIFZ88nnW7ZWlBYvnuUCpLRGGJ0bEoWOy7gPDhy9S4O/o6EN7vsqT2N0Auqefx
	gXnQ/FnDnJPBQ2GdhPSOZyg0/0ZMAPIvzpvO/3B4qu1uS0TCatrpAyzSl8VLUguUL9MLozv3vzlrR
	IE8QHi3hwceBBgm2TxS1WbebHg/iH8rhl7lpcJyX6qTQ/+b+kGyu0rUtHgO7SQ80TbNPA0ii8qvEB
	tBmL6nnZ7cUy22k2AJaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGSG-000000009J2-15RX;
	Thu, 17 Dec 2026 18:43:52 +0000
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGS5-000000009DP-3WCG
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:43:43 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so633105a91.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533021; x=1798137821; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sFOjUDLOudymWK6gq5eALp1LTDu4nNG0BmfxhQTuYhA=;
        b=dFyIbDOYAhLffBAH730gfGqRT4HNbVDxD69Lb2gU23NAzeLQaoldhAd8CojiNJn+CO
         VqRM1p2+UTdRKxMHQxs+qChp6tlk/82caqkYBJuA7IWbcB2tU11Gv/IQxbVDWNdSn+4m
         G8VY9rtLMrk5W8PdjwGrrUjzeRwc1beBa8xP2/+/o058eca7Tu6tRrFcKs3jxRweckH5
         e9Y4VeDjYeRVlXV8gh5p02yugFqaNcU1KEXsKqINHypCnSJvNruPvAUAE3N060GE71Vs
         ukuid526oudoSAKGgKacYB5HnXDTYjLSzyuHNdyMDf36fHZwBZLm+NhkfOrYxVUF7JGs
         bCbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533021; x=1798137821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sFOjUDLOudymWK6gq5eALp1LTDu4nNG0BmfxhQTuYhA=;
        b=MdnHzoNeRVhev+rjC8LHoDbIuXTXEII27PS7S8I+PWabyemgb8f1qKpnzyrpkRBAKF
         AieTsF8vNG+eyO27xI1cY2I8oX/BDCamWGk2eBM4hFUZ4O/4GXAfcxjpukIsSDBgqSu/
         6KOqcZJrQcHvzypQM9t8jcwdXzwWbaCPzDtnbKE2CWjVMB6R8QdYFMPFUqMPBVLKYhH4
         2r5laJGbV4AwV+Dmn51aiLoDw+Xv1S/nUbKdsOVrar8WpFY+9MTWeUW7whhvaHGjRiFr
         mx/zE5MtQSJLdPo2eDaWSJ6gpt9ohTDNum/v6pctsIonAjfAS35spmqhO+KGlK2dHvM4
         zhSA==
X-Forwarded-Encrypted: i=1; AL+hErEgwBpYURg30Sun1gC6fIsLA1tl6kWZ2+3xYYQXPc6tSLwn+px04+ib2RxJgiUJJZKuCoIdPeksfyI58pselwp7@lists.infradead.org
X-Gm-Message-State: AB4q+uFPbKJ8FQANHFFNrE6oUgQwF0oU863emTS0bxatjCLyNuWZnkpP
	ABHvedf7JBzcZwUFqRiy1s8OZpVuNUR2V9LcQwjzPpgYRv882aafBUzNaZAnf5xa+2s=
X-Gm-Gg: AZFdTZeapN2/aUjV4M/xNXtZJOlcfEtrTlHONeiOKyBEzr3LdEIqqnBf5q/wRZEdj/I
	uLfizn/YUs4qzOQvAF48ZNYfg8dReRYp2kB8ZqZ3xq+V3Pcbf7TScZPxSrc7sKIxa8BL0jYwf4n
	eBHSerA98Y5V95z/ydPX6xgpB8mlZqtqId40KzY/RsESO18BPaYRv228ISPzWRAE+9XDS+LvS3+
	jA3AtfzXZnfteBxO8zCEqlyYTBBqwQfOwwyNyA8uimdyAT/eWUtoDevCUI29ywD3UX+zSuJk1Ys
	3BsxHrSIHw1dPFm/Jdj68MgtlawMEhR9suNtbhrN5YPmjlzrY0LWWaDB++mfXp1joqTBFwcoCcZ
	e6vY+Cu7X5/rEv4gMsDnsoYsqg8c3FM1Bxhd0/D7MRZ4ZCmDl3cTLh9UPrserlnKU2hUWICIRo/
	3ONN4uL6dtb3Q2PmeSgGgT0FHID6sMw9ldTIgq501aORpGIVEodpjtrqnTKyyB5d1ZKMz6ZH0yy
	uYgaPwGpeM4nUiPp72nk39PRFYliIS9QHbZQIMQFpsjHtv2J6wXbRz0PI+GLFDh3mAeBnYN9nT6
	Q2dxnaN8hpJ4ZuCQtip6BMAHhTrk7JHQsrRKd39T55rau6A8HEXVuKNeMtPOAFnqhDwMLArVfhp
	hKfqOnlw1VnrU
X-Received: by 2002:a17:90b:540c:b0:3b9:7cd0:2ec4 with SMTP id 98e67ed59e1d1-3b97cd03645mr1379499a91.23.1797533020897;
        Thu, 17 Dec 2026 10:43:40 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:40 -0800 (PST)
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
Subject: [PATCH net v2 1/9] i40e: fix double free when mapping an XDP frame fails
Date: Thu, 17 Dec 2026 11:43:18 -0700
Message-ID: <20261217184316.28888-12-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184316.28888-11-gsmecher@t0.technology>
References: <20261217184316.28888-11-gsmecher@t0.technology>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_104341_876916_16ECED6D 
X-CRM114-Status: GOOD (  10.13  )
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

If DMA mapping fails, i40e_xmit_xdp_ring() leaves tx_head->xdpf set, but
the caller frees the frame. It is freed again when the ring is cleaned,
or when AF_XDP Tx reuses the slot. Clear the pointer.

Compile-tested only.

Fixes: fe63ec97e394 ("i40e: add xdp frags support to ndo_xdp_xmit")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_txrx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
index 7f68adb5109b..ce56fb32bcb9 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
@@ -3858,6 +3858,8 @@ static int i40e_xmit_xdp_ring(struct xdp_frame *xdpf,
 		index--;
 	}
 
+	tx_head->xdpf = NULL;
+
 	return I40E_XDP_CONSUMED;
 }
 
-- 
2.47.3


