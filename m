Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD29A606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 20:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N3FiUtLP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cdbVCgq1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CEvarbWG9Y+DMvhxVA1yKfMa8eiBpcy1SSNbe6/w/18=; b=N3FiUtLPqt2agie7+VmmRq2TOQ
	PHZGNo5Mdky71tmBNdyTqM5fjRQW3r3wUZN+gmqE8e8ICGQAOKWK7YvtaCK06qksAX+ryyoxvHS9a
	lZ2w0AJC4zy4aWGNZF0NHKRrGesnDZ9gTadgwiD/iH82PNWw0QGInk7URTXSsNwECluFBKv/pQsh2
	JXSxf8Bl7kZ8eILXs6GX6/1JorLj829ZxF3LP3SYnzL3Lyxx1AL+mDAQ7dbKGLWwpc3TWxa4cnSfQ
	xuBFZlXZ3gQzyW4QKdcBXsG/hLhaZliz41cBbpOq8HuROm+HV31PRBD3cVu6D6lt1PF8bFTyNonUY
	HxqQ92sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaIdM-000000041wh-42MD;
	Sun, 06 Dec 2026 20:14:56 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaIdK-000000041wM-2qNm
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 20:14:55 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-385c497bf94so778403eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 12:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796588093; x=1797192893; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CEvarbWG9Y+DMvhxVA1yKfMa8eiBpcy1SSNbe6/w/18=;
        b=cdbVCgq1F0fbEwKQ2zR2lOBIubM6qOuIYj/fj6Jq9CzN8vnzNurTddVFdKYxySCKks
         mRyOeNuSdmzkg8BfmrjauBi3QulzeUivKhj2XBmF2CK6V3lHAzRdwR2WJ/iB7innQay9
         BgX0oJSM4sriSi+GcVGxAQ36vU4mdZxogJOcK/V2gYHifRutBv64pa85jI2WYIwlmnj3
         QjVDubwENdW+nfJT5LL6KaJt/bnkWpL7ADdjSP0h2Bl/RNXQxhSl76r1tXv6WwB2J14J
         76QCYopnsYxboJusFkc+FPXma+86Wgxb3QWdJ+uqJzElgTXXF+cgGdYz6lD6CUTiVpHx
         KR2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796588093; x=1797192893;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CEvarbWG9Y+DMvhxVA1yKfMa8eiBpcy1SSNbe6/w/18=;
        b=Kt7X2vkMZN3/8kyYh+9E7aT2TECyBUcahuC0qrxC7dLPRIjoBWi3Kkq11Y99AcfbI7
         /yUuVwp13zWDPmljY0G/wCkEVQGZe+Oi66/G8YRIZ29lMU5NAkgyw0XvGSuqHa8qsl6M
         cvLGBHxb5XP3bpYiRDrUHYkZYeVFMsB+oDTy2zN1/xlvgPR1J6EyiCoYgtcVE6dpknjj
         elSDawiF0vTHJ0xKRFm8KxSUbQbHXW6w39p2SbJF9wfIa3FRmOMbddnltEmxbXonMJJl
         D53c8AjQAW0WlOQiwEjXdCe2XXzeslOOAmA4abl2cnSn/fs4V4mgbHAWK1EXPjQ01dsy
         sN1A==
X-Forwarded-Encrypted: i=1; AL+hErFtsZAaacsSwUtxprADjlTzGUYFbpcWIkZi5mJeC4hgPijEP6iC1RQz2f08QNmsStx8xjInhtHEByySlwPujJne@lists.infradead.org
X-Gm-Message-State: AB4q+uHme5zFrxktk+qZm+taGfINKygtG+rxp5OD9LgXxuvg73n4r4Ed
	U0Y4ULW+R3tC4wo6ig0IBwQ8L0uLee0had3uQ86mc+yAbHE67Ds0w89c
X-Gm-Gg: AZFdTZeE6pPHvpVPXJqdGKFHmIJmykXrzrksz3s3UpxiQYuO+XaS+01dwcs8kBwy5pQ
	3IsSfo2px/k+UAB7/OxyjTq+wu+rj0iYNQEbIU7kv1e+QyInbfdocBO8gPWhovhOELAcZN6Xzz6
	01ZSfjFN7qtFHHMEJDppCLhudw+gkzjQ2ZBv08LU/7BFnYda5Vg/XBJqTEQ07wAumOpo983fSDV
	n2uD9ViJP1pq/i9WDvoyRliTUKjNwBesaekXSWRtq/VwAA3VIWGXBsR+u2Xfgm0b1sxG9TfQmWU
	oZhchu/vz2x5c06Q2VeaVVf4M5rTtcS/E9Q/P+AgUgrAMiw5TRZu7haL0dUPatV6Cq1WwLC1bTR
	7SStEaQEA6+pznQLiBGEuqIS+pQk/nGYpwg7zyeDhRKlbqIPAhlh4LmrQKAwK0kLyHdaykdlcq1
	vq+ELCwSdKITLNvq1YlawqdU40X+PBWYp3Lj7M2OotvkVWYC9n2ls1nNNyJwNm9APgH9Fx3OZ0H
	IZdXgzhg7BvcVobIX7wVY8JQ39YauhJKmjOCbVb7o89IDdo6CrnyhAYU93EeGYyYcqq7Q772q2C
	WzznrqM45MuDcQxB9WCkjbdDQbWyFDCJwJqdYgm56RviJu7ID+BIi3D+QQxXoQV7xmiDaNAF/E3
	UF7B7M1z3Dp8DChjIUDcRphk=
X-Received: by 2002:a05:693c:2e85:b0:381:a037:b060 with SMTP id 5a478bee46e88-38752169154mr8554498eec.9.1796588093025;
        Sun, 06 Dec 2026 12:14:53 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm39666964eec.21.2026.12.06.12.14.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:14:52 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	netdev@vger.kernel.org
Cc: Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH net] net: stmmac: service DMA channel status from the MAC IRQ in multi-MSI mode
Date: Sun,  6 Dec 2026 17:14:47 -0300
Message-ID: <20261206201447.29596-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_121454_756987_60D4303B 
X-CRM114-Status: GOOD (  13.81  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In multi-MSI mode (DMA_BUS_MODE INTM mode 1) the normal RX/TX completion
events are signalled on the per-channel interrupts, but abnormal DMA
channel events can be signalled on the common MAC interrupt. This was
measured here for RBU; the other abnormal events (RPS, FBE, ...) are
expected to use the same line. stmmac_mac_interrupt() only handles the
common MAC events: it neither reads nor clears the DMA channel status, and
it always returns IRQ_HANDLED. Once such an event is raised, the
level-triggered MAC interrupt therefore stays asserted and the CPU taking
it is stuck in an endless interrupt storm.

Commit 1b9707e6f1a9 ("net: stmmac: enable RPS and RBU interrupts") made
this easy to hit, as RBU is raised whenever the RX ring runs dry. On the
Allwinner A733 (GMAC210, Radxa Cubie A7A) a bidirectional iperf3 test hangs
the board within about a minute: right before the hang the eth0:mac count
jumps from 0 to over 118000 in about 1.4 s while the channel 0 status
reads 0x44c5 (AIS and RBU set).

Service the DMA channel status from the MAC interrupt handler too, as the
shared interrupt handler does. With this change the same test runs for
600 s at 912/673 Mbit/s; eth0:mac fires 718 times, matching the
rx_buf_unav_irq counter, about one per second.

Fixes: 1b9707e6f1a9 ("net: stmmac: enable RPS and RBU interrupts")
Signed-off-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com>
Assisted-by: Claude:claude-opus-5-5 [Claude Code]
---
Tested only on the Allwinner A733 (dwmac-sun55i, GMAC210). The change
also affects the other users of STMMAC_FLAG_MULTI_MSI_EN (dwmac-intel,
dwmac-s32, dwmac-loongson, dwmac-motorcomm); testing on that hardware
would be welcome.

 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 9ded31150..cda02730f 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -6466,6 +6466,13 @@ static irqreturn_t stmmac_mac_interrupt(int irq, void *dev_id)
 	/* To handle Common interrupts */
 	stmmac_common_interrupt(priv);
 
+	/* With per-channel interrupts, abnormal DMA channel events such as
+	 * RBU can still be signalled on this line: service the DMA channel
+	 * status like the shared interrupt handler does, otherwise the level
+	 * interrupt is never cleared.
+	 */
+	stmmac_dma_interrupt(priv);
+
 	return IRQ_HANDLED;
 }
 
-- 
2.54.1


