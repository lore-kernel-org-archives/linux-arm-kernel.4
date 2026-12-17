Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4B8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hbGlxZV5;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=FPIQ421g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=88B0uQIlSYHc4J15jHgqREL7CLDDbY9E1/G1tOFbauE=; b=hbGlxZV5TZRDoC
	4gM+QEDRRWJG2C1KmEglHeBYQLzk2u/ZZhcekkW/I7LKw3eQ/+r/W798Mq7zOT1pm84jUiKdoEbRr
	rNGFBwh41q8nB9rkQhb63wkJUlejdYpnrAuhvZEg/6BabqNcfLqP9pOMzcWRoO94XUlfcal2+W4oA
	ZnZ9oSxMGx8Yn9f6ocY+ri+exwu+L+TGJKJDUCDpBtB0pjoDboLU4ywt47l3/EzVjyHvbWwYLDXfU
	R3NfYAOujYAqVe9mFpxmm1Z2fnUmRFjAkERXf4QVGFRUopIOHW6po1228Q07/B4kx94y8RC2uHYez
	fau+Av0e0NVZncYu9FhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGT5-000000009wz-0gDK;
	Thu, 17 Dec 2026 18:44:43 +0000
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGSE-000000009IC-2Xzn
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:43:51 +0000
Received: by mail-pf1-x42e.google.com with SMTP id d2e1a72fcca58-8f0bb67c65eso878590b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533030; x=1798137830; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=88B0uQIlSYHc4J15jHgqREL7CLDDbY9E1/G1tOFbauE=;
        b=FPIQ421gt+2wq4yIdUPLu2TxE49twVxLI4cwHZuCDuh7RzFIBOcRw+ANvKttHNGi7+
         eLlajYu93kuo9Co8eC7osxOchn6PyTVu63kp/rnmd8afYEvdpuClrUsdD7rWyhYg59PA
         JXNAWvDlBDl/SFRFQtxkHAFGRmP/f6ulMHVeErrStPC7n4HspNaDm+qVfFE9ce/YMwIJ
         OTfCiQtcSPCb2kirPWf8FknC67f82tJ+DcakmJRAaMShA3/tHR/AJGgYoWA/K6VnuEPJ
         37V9EWuZ3iNo17WFrZLr4PCOt3lNc+1NJb4mnHbVYudM21pkYmjgcpUs0sqn0La+GpYH
         AgMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533030; x=1798137830;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=88B0uQIlSYHc4J15jHgqREL7CLDDbY9E1/G1tOFbauE=;
        b=h/bJu6GWt83vDliHqcKC3T5vQ8xjmviGeFpapaXBe6nOf5OASOvx36U5TVG5FGITSe
         rk9tzQxu2j6I7N+U+3JCm72jagwIyDM42yPXpSEJcSlE9IXZwSE5W4pABsGv08OEjstF
         hjdGrEi/UW8uB+kJoyt5mQ9uISBt7fIopJmsmxJRTIpa54HOLfl2lgHPK7RKDMOkySSW
         BEjy7+phK/KTjaLqH5eI6CAo/MJ6QyjoVcYW4JdQ74fIfW45Wi+6yMvyi4gLLSTkNa+x
         40hkI9nVr6p88YfuV+Qm32+VPeAn1mggiWX8kpZ0v4JSfQWYzn3EYwh27GUIPvb8Toh3
         ZjKg==
X-Forwarded-Encrypted: i=1; AL+hErHE15lfHqv4KzX7XCmvrP4VlEDFHSPDDLZczYklp35Ppr6hNPOL7mcia2YyqwuwpIfhwP8ffUk5TB64/o0t5C0f@lists.infradead.org
X-Gm-Message-State: AB4q+uHQfd8jBVp0xTHlx3JLOsBXLW3TINhLJjW/N4lcFA2B8ZhkAnYs
	rB69pEKthg7ddbBxpfP4IJbFn0r8alv3fIZb5BiJYHoxhsibKCxXIQbiI1RFpeDmptw=
X-Gm-Gg: AZFdTZdKeITPzOCsOLWHuBMMV/Yuir9rhs+71cSmSIqrdQjTwUKBWqPl3jkH6tDDFDp
	anKUgsG5EHl9NiZV6jkfH23QNN7+EXI3gY1eXAI3dIwCRoxI/Ff8lFssNH/0nKpiiH+qrAQiTdS
	hz6wo87tn2rP7YLEyAYLHsqVmn8sPvpj7W2EYO7P6hPegLfHR4K0VnwR5jIqE83an/h64MhGpyW
	j6Hpf3Nlkb51xSuSj6DjKepo+tRVcrhS3PgrJ0j/c+YSM5ZATqUnVfggoPQCvp/CVOczyx0chQp
	T22INQB3ENhhmwSvHWWP/jHxi7OXgrtoRTnmkpyANy/t8ghlUHj39fm8JOtH/liJWqAuy1VPkA2
	Y1XlpPO7KT21Qp/w08fULhTOE+GhKkflYqvaaKqaLe2sLe19u0t0vEEJAEOZWOl1dpLIxFOaQY1
	FLD7MTw0pXymIugZ54nALautZQA2iotTevNvOh0DYAFimicrIxiaofIBZbi9r4L6W4NNFjhgBnt
	stYzmtrNFn9qTARmUoN+hAJrC/z8W6UDsflEHlN+LdP6vvQPfaWpg94Dc2gPBdZorJfq34fCk9L
	hRJviL6NrtKEkqemXnxJxb02PYPQO8rz6CfouPDWGk31AxRUmW4178lT/73W7DFJX8hQEmvDZEU
	0C8L/yWcZeTWPkncFQOUsigVM35YLuluQ
X-Received: by 2002:a17:90b:5246:b0:3b9:5393:1fa3 with SMTP id 98e67ed59e1d1-3b96fe68ab8mr2372292a91.6.1797533029676;
        Thu, 17 Dec 2026 10:43:49 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:49 -0800 (PST)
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
Subject: [PATCH net v2 8/9] net: ti: icssg: free the frame copy when XSK zero-copy XDP_TX fails
Date: Thu, 17 Dec 2026 11:43:25 -0700
Message-ID: <20261217184316.28888-19-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184316.28888-11-gsmecher@t0.technology>
References: <20261217184316.28888-11-gsmecher@t0.technology>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_104350_651676_F6836960 
X-CRM114-Status: GOOD (  11.20  )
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

On zero-copy XDP_TX, xdp_convert_buff_to_frame() copies the XSK buff into
a new page and releases the buff. The copy is leaked if the frame can't be
queued. Free it.

Compile-tested only.

Fixes: 7a64bb388df3 ("net: ti: icssg-prueth: Add AF_XDP zero copy for RX")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/ti/icssg/icssg_common.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/ti/icssg/icssg_common.c b/drivers/net/ethernet/ti/icssg/icssg_common.c
index 4a7d1a6f470b..989e85ab6a1f 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_common.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_common.c
@@ -833,6 +833,9 @@ static u32 emac_run_xdp(struct prueth_emac *emac, struct xdp_buff *xdp, u32 *len
 		__netif_tx_unlock(netif_txq);
 		if (result == ICSSG_XDP_CONSUMED) {
 			ndev->stats.tx_dropped++;
+			/* With zero-copy, xdpf is a copy: free it */
+			if (xdpf->mem_type == MEM_TYPE_PAGE_ORDER0)
+				xdp_return_frame(xdpf);
 			goto drop;
 		}
 
-- 
2.47.3


