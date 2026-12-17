Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E88606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=acWOrzC1;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=dSyG6m7f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=h75IfgdFsdqP9AIktjUOiQPUGk+TkG58xf0yFOO3+fA=; b=acWOrzC14LsCUG
	UwdQgbmvbBjWoZ8SM4YS8x7CkW985OIf/Jo3ieg8QGyp7Dn2BIlIEY091yXSYnymmj2d8LgdBYrUV
	AGp0RcfKyiZOuBhpk3bO7Y7IuttcYLQVeNa8Y2AVdhtgBRI62LXDS8KH0aJ2JwiqISHZoheX/ihYT
	oREIxWTch+M1EPK2YEYw9S8Te2c6OtAodzui33AybXugCNcUxV/qNCA4R+f0xnL3gTT+ESRy5uGvV
	hrC07XR1FDfvE/S+PlSIbGkRcGWz1gt8IoqfnoJCEulV4WjL12ubxJ/6CTWHeO7Y2kIcysFjOyul4
	zMA2A1IU2SURoP9PoJwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGSH-000000009Kq-0tlp;
	Thu, 17 Dec 2026 18:43:53 +0000
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGSB-000000009Gh-3hmw
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:43:49 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b413997581so579212a91.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533027; x=1798137827; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h75IfgdFsdqP9AIktjUOiQPUGk+TkG58xf0yFOO3+fA=;
        b=dSyG6m7fdp3/hNglIs2yXN0UppITw5UZJ6JttClTdMt+uNYeC2XI03weH0a6nYSyGz
         MQwPC2RxqfKb1GKD3K9v4TqX+I0hIN8x6B/nOROg/Rj2l1fGKSz7cdVXTDicEQ7j01mx
         pXwuLsT7Mu2Q7rf91NRZe9B/S0grUKkGQEw6oqJmDN4Ji4UtWXND9XInb/3+5gn1jJjo
         ccO3UEWJTzNRvXQDDKHgRbfdh8kCrVo2VyKEyI4na1G5xwJcCWfLVS+f/RvypH7MZbrg
         MOIUioMyjKHXj5Dgn8xKn0ddJ0tQk8JpY82hw2l1Pg/x9OHMKMLFydHga4cXYIvinLQ0
         8XUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533027; x=1798137827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h75IfgdFsdqP9AIktjUOiQPUGk+TkG58xf0yFOO3+fA=;
        b=bkmhqOX5D+RTfk2sTBJaeuTD4Qc9Ry18+SGmzCT6mK5FCLnuVJ3660I4tJhPSsrkGK
         VaziDCm0L0UK0lz9jCSfKVSwSh9uoLNZ3aQf0Y/KCAJI2jpPs7G4Iligj8PIHVTE8F8x
         PTXU9aCfov4kqJEgHUTgAWEywVCdpCcT3+DrFvP5D3vNog+uJsqfLJdLUtGcx8KUebMT
         NnUUcEVEKc5PrGmItgeNTN2T4p/+PlHgTWjlGROnfWJ01faLqUZfIBVNx+LHoDjIjj2L
         xfy8YWU7bxKBnCoc5KaoqU/HYBTK/9OxVTUYl/PLx6GeD7k1tygp2prqA0qhbBOAoTSB
         3agQ==
X-Forwarded-Encrypted: i=1; AL+hErG0BIV4Pr20E3P12ur1/xq7SO6n2YrxAySzs3Dnl3vh+oxXMcGtK2RimQnFH6Ta3ldbVtr2asQpM2OsXdzXoLWg@lists.infradead.org
X-Gm-Message-State: AB4q+uHhqd6ColJ4/GbDjfkEe2UfPijmmTgE2mnSgfq76JamolSQBGHu
	u0/hvRWeos1DENPgO4M2/yqRSSVmmx+GWFEsmZy0zjCGDx+yCSPyyLHzrxGYxlfVJL4=
X-Gm-Gg: AZFdTZevohFpyfriatNn/ZtRL1356z94lnsNGhx607LMoqmm4Xsj2W5Ghpjbw2Wr6a4
	vl3DKHErzaeR4oukTRaHz2++aZmRmK6naouaqe60kfdYFmt8kYiaKJe2NmIa/XKB2b1OfYihpT3
	yFc+GojdPsFEp5F30Q8m05EhpVEMuyY8s6Yv96VzHu6cPrIwxZ4Zen+0QTV94NwROyxiRCCQvf2
	5O7C9f0UQsjPh0W4EYDTXp22w489csEDpQ5htyK+UhddGyeg8azYwAjW+Kp7NMIIcdj9ojFOaNu
	QJwrvOYBfpJX/LsWZ2x4ikzI4jRyT4ndt2XClSRP+MLtqe0tujMOj8jaWgdpWV4I4OklkEcJddh
	mqEJky+hQFXyLVHE71NgtjtVCIBmyMHIz6OM3Lm6TjLnSg9CZ715W2rRnY89nJfS0eij9wzEhxw
	4NRb4uWB1PWs+rLr3A0VR23cN3JnUrt8Ys5n6m9A2oRGq8cDrrYyw+Q0pgiAgHEd+p66NtiUmkn
	MVELmhV7JsSIaKwmx9PYG5H1Jmc0ajVK8glZFJh6+mZjoYcNUC0pg4RajZAf6g91rKL5ItZRf6d
	HtaOT6s2hAbdBTwaVvxnHGlaXhg8hW5Ab6U273u+iNdVvBMu6r+vdvnxD9ZJc6j9GVeWxXyFzwO
	csBs+Yw6dr9A=
X-Received: by 2002:a17:90b:2552:b0:3b4:c9f8:abce with SMTP id 98e67ed59e1d1-3b97025f495mr2102060a91.35.1797533027247;
        Thu, 17 Dec 2026 10:43:47 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:46 -0800 (PST)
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
Subject: [PATCH net v2 6/9] gve: free the frame copy when XSK zero-copy XDP_TX fails
Date: Thu, 17 Dec 2026 11:43:23 -0700
Message-ID: <20261217184316.28888-17-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184316.28888-11-gsmecher@t0.technology>
References: <20261217184316.28888-11-gsmecher@t0.technology>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_104347_947958_C5B4F4EE 
X-CRM114-Status: GOOD (  10.60  )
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
copy is leaked. Free it.

Compile-tested only.

Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index b4dbfb1ba39b..d40aa660325e 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 	err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
 	spin_unlock(&tx->dqo_tx.xdp_lock);
 
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(err) && xdpf->mem_type == MEM_TYPE_PAGE_ORDER0)
+		xdp_return_frame(xdpf);
+
 	return err;
 }
 
-- 
2.47.3


