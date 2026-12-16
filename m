Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53AB4606A324
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 15:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dKZthwKu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6k+W2ZWKXSjKtZVShU2sGUCao38oGW0WdFVzuR2GMZE=; b=dKZthwKuHkmYQN
	Py1TCsJKIy7y9Lr7T+KDc8/9QtHg+RHnVOYc+0s1N7xIAtvQSEjChOAfrbT/Qg8gSh8KCSv+ncNOi
	c5qGIvUcKUTeRHceUGiyfLM3sUjD+9sJcvLPWlWi5Q6iAJW4t68BLz1Z1urUdsfxeybBC8NLc/j9Q
	FUzkpZj5o5qQayQ/PnLAWcSaxGXlfFfuorQyM3jusTsxjd74iIO5ZSR6WmLGZwFjCugxhipG6bs+6
	uXfFZLZ9d2CdnwPec557xZkRCNmoIepV/0uyuMKCOAWnX4ZJB9OkJktmJ/LsLl6jpSPN6ztAgryzx
	q9GMJGI17vtYCVoYxFEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqe1-0000000E9Ax-1h2A;
	Wed, 16 Dec 2026 15:10:17 +0000
Received: from mail-e681.seohost-mail.eu ([213.239.133.36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqdv-0000000E982-3Inb;
	Wed, 16 Dec 2026 15:10:15 +0000
Received: from static-46-238-236-132.awacom.net ([46.238.236.132] helo=localhost)
	by h84.seohost.pl with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <piotr@kubik.pl>)
	id 1xdqdq-00000002IZ9-3dBA;
	Wed, 16 Dec 2026 16:10:06 +0100
From: Piotr Kubik <piotr@kubik.pl>
To: Gleb Pesin <dormancygrace@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Frank Wunderlich <frank-w@public-files.de>,
	=?UTF-8?q?Ar=C4=B1n=C3=A7=20=C3=9CNAL?= <arinc.unal@arinc9.com>,
	John Crispin <john@phrozen.org>,
	Michael Lee <igvtee@gmail.com>,
	Stefan Roese <sr@denx.de>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	bpf@vger.kernel.org,
	Piotr Kubik <piotr@kubik.pl>
Subject: Re: [PATCH net 2/3] net: ethernet: mtk_eth_soc: track DMA ownership per MAC
Date: Wed, 16 Dec 2026 16:08:53 +0100
Message-ID: <20261216150853.3120865-1-piotr@kubik.pl>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215-mtk-eth-resource-fixes-v1-2-e5e84e87f940@gmail.com>
References: <20261215-mtk-eth-resource-fixes-v1-0-e5e84e87f940@gmail.com> <20261215-mtk-eth-resource-fixes-v1-2-e5e84e87f940@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authenticated-Id: piotr@kubik.pl
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_071012_001213_9D74910B 
X-CRM114-Status: GOOD (  13.34  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 00:12:32 +0000, Gleb Pesin wrote:
> MAC keeps its reference and NAPI until its own close. I did not
> test the failure on multi-MAC hardware or run kernel selftests.

I tested patches 1/3 and 2/3 on an MT7988 board with two running
GMACs: one with a fixed 10GBASE-R link to an external switch, and one
USXGMII port with an Aquantia PHY and no link partner. The kernel is a
vendor 6.18.60 tree with the two patches backported. Its mtk_open()
and mtk_stop() differ from net (an RSS block and early returns for an
Ethernet mux), so this is not a test of net itself.

A test-only change makes one step of the reopen in mtk_pending_work()
fail once, and a local debugfs trigger starts the reset:

- mtk_open() of the second GMAC returns -ENODEV in place of the PHY
  connect. Without the patches, the next transmit on the first GMAC
  oopses in the TX path (pc in mtk_tx_map_set_txd(), a vendor helper
  called from mtk_start_xmit()) and the kernel panics. With the
  patches, the first GMAC keeps passing traffic, the second one is
  closed, and "ip link set <dev> up" opens it again and attaches its
  PHY.

- mtk_start_dma() returns -ENOMEM. Without the patches, the kernel
  prints "refcount_t: underflow; use-after-free." and then
  "refcount_t: saturated; leaking memory.", and the next ifup of the
  first GMAC panics in the same place. With the patches, no warning
  appears, and the GMAC passes traffic again after the ifup.

The code of patch 1/3 runs only on NETSYS v1, so this board does not
exercise it. Not tested: the XDP path, mtk_remove(), NETSYS v1 and v2
SoCs, and a real allocation or PHY failure.

An AI code review agent found the same fault in November, while it
reviewed a local change to the frame-engine reset. The fault was then
reproduced on the same kind of board with the same fault injection,
and I had a local patch with the same approach, so I dropped it in
favour of this series.

The test of this series was done with Claude Code (Claude Opus 5.5)
under my direction: it ported patches 1/3 and 2/3 to the vendor tree,
built and flashed the images, ran both cases with and without the
patches.

Tested-by: Piotr Kubik <piotr@kubik.pl>

