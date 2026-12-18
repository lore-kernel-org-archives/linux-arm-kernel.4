Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630CC606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 20:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QeNvYKWm;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=YbZJsDPN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SxkJ+/Iz6XM3KxB7kTwwJUL+h2ixxOrwyrj9bRR7mQk=; b=QeNvYKWmWWdWkU
	Bu6yx10z83LTnYF5cNmSd65lGhcAlfYC3JMMSgFV0lyRHJ9FvOC/LMVGjaoubqQOnupZaGmCB1RZb
	iN2PaXQYcfC0tZxlCw3xszugitW1imx9hr6nF1Zb1QD7fqUn6OovtClakPIPBP0KBpEdcjDC1IFef
	Gh29uABj6JWSmMPQ5A3wRv9h5ZT9l9unYHyIohclgXkn51JZeD2PF/LgT8noUcsSfeyvPkxASz9cu
	AEqw4WGr7ZDEFEjQ+UY4w1/ATTgtEU8v6rYhfpRLi0wXMXofS52h5d6HpAdoJPvEbcdZ7qHTlyEd4
	huZ4H6uOpK8ISdCBXXlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeeao-00000003cVr-1sfZ;
	Fri, 18 Dec 2026 20:30:18 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeeah-00000003cRr-1glY
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 20:30:13 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f052ae3c86so12866685ad.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 12:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625810; x=1798230610; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SxkJ+/Iz6XM3KxB7kTwwJUL+h2ixxOrwyrj9bRR7mQk=;
        b=YbZJsDPNVSbT7KGp0DU4xU+k15QUK0JsxPYJSICIYV691tCAFOlEpyjH1MoQpov6Al
         WcjidI3ivvyuCrqKA4OAsXXfFE0CpBlFGg6vsB/8HVh4/AZx6vzgqvuAD/krsrZ31ORj
         /TUt+9o6RUss8EYyN3wDz33o6Ybnp0gh7Wt4Flk4B2kjevmxgunhcmvmBHV0OMXQgrFc
         mA0YXYgoZGhVHfb0vpKpMTC0DWo8mcZOLabAQuoz9NCDizbU9EF0CeUGhs7G9O/b7Zp6
         NOice9Pm2Zngf8+Bwpiwwq47yu08G85QbgujekLaXr21RFSsVy/6vXlaqsINYX70hqAP
         jkhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625810; x=1798230610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SxkJ+/Iz6XM3KxB7kTwwJUL+h2ixxOrwyrj9bRR7mQk=;
        b=FUpge8bi/FcC1+dNOCCrUDGZRPsJvIPh7oAm+oNQDYx2JpHou9DBRxLKchPPoWbuY0
         Tsc6IKSQ+lksIswND7pxt3xvpcQN6ZfLFb6uMzhqyR3pBsuZUFkdviYpgaKq9Aj+UPOo
         K5i0mJ2SJga7Pl4ogOlkRapJcKMQcnqQihfvnPI5XVS+++yxSXKO/f2rTaWOx5g9oy5i
         02TE76T7nn4JgZHMGBGhmeMZu7q9xbc2lXCd4dKFH8gW/ewozoPXyVJkDDA6zfr1mlfa
         0pUS/vEJrIIWCB63gRal/shVMsDEXoIcpMi1l6Sa6BAq5y/aAmbngpC+9P/o28F7MJwt
         k/9w==
X-Forwarded-Encrypted: i=1; AL+hErE/m7LJV3gWMHGz0ZxiH65ibTbkjn15SJp07+66aUNrlAVs9MIoj/QYphwTgUbcWUD6gn95YsE0m89bF4orkzxd@lists.infradead.org
X-Gm-Message-State: AB4q+uEEMtwj1v6X+wiYynBgCqkyFJJ4xe2XX/850O7cFQQd3K6gI8oM
	FzrPdo6NiXqntBltD+diMjil5CulXsWh1bfVTPg7Z7kov9A6f5C/Ob7WjVoFO0GTGXA=
X-Gm-Gg: AZFdTZf0a4VodD49fM+S+WrfjtaagdMigez5wcTOF/nv5z8DP64hqPXWADTAyBDM8BL
	Ronkhm5rfPVwagR/9Pbmdp2Ojeh474EkqAqfKrRnvXkGX4oS8DdbGMQ9ZNY2FSseNSiDvgCIG4v
	t6VNdUI+078sZw6XF0+oD7A60OttHo0EWItlM585fB+YVG2Wxfk9j1JnpkayO1rq6rtNJTqxucB
	c/QhJe74EfnutLap+aATz1Lr+YX37tCoQUIjCZgBHzHQhbxzCEtyhGlNjr2/pa9N37fvzr+dVct
	9U8iA3blqIp31cibqp8Mqt3tuaSTJJNE/zmE6NA+BeEI5KYD2KRCIg83rXC+4mmyXgS7yWziBdD
	l/46Sg2AXym6AS5hwgrB2V3FGR1clzJG9Zy5u8iTl2r8Iban59vyfz1ij/cGhLg0qLTqAuxPke6
	0FIx8VU6oy8Lbhy9csBfG6fU+Um8LgciEXNTfw3/Hfg9BnV8MWO6CSJuWo7uWO9u8o8JSK2aqOF
	voUEk+iDq+3x3z3vSfzIKen7k7cjg4+aEOyBmhm7lsmic9GcpQ7Iayy/mqwtQPysuBya70x95JC
	CMTxvymz/IV2njHSAaZQCFO3BZdq6HlfoehmP8vpRabF/FJZnTMH49FngmA5Q2tszBIIfkDz12F
	QI58lWQXQ+LU3gfeA+z8fximSOnsJUvXVexw=
X-Received: by 2002:a17:902:f64b:b0:2f1:ac49:7e28 with SMTP id d9443c01a7336-2f548ed3edemr61285885ad.43.1797625810320;
        Fri, 18 Dec 2026 12:30:10 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:09 -0800 (PST)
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
Subject: [PATCH net v3 8/9] net: ti: icssg: free the frame copy when XSK zero-copy XDP_TX fails
Date: Fri, 18 Dec 2026 13:30:02 -0700
Message-ID: <20261218202953.3275-19-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218202953.3275-11-gsmecher@t0.technology>
References: <20261218202953.3275-11-gsmecher@t0.technology>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_123011_457172_56CB4EDD 
X-CRM114-Status: GOOD (  11.31  )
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
index 4a7d1a6f470b1..989e85ab6a1fe 100644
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


