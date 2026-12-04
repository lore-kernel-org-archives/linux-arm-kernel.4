Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13069606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 20:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nqVgFf17;
	dkim=pass (2048-bit key, unprotected) header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail1 header.b=hlirZadI;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=O0Lo75JI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=21zhWvD2Z8tRPcdxdPZMiuNvr5HEq7gmHq7cbRwVZc0=; b=nqVgFf17AfcL5Zbbu8C34+JEUp
	EmpgFYNJytn0SJP4RTkDPLrmLy1vXp/p5nfVfu2VN7ueeXpRZzLPOd9efsYfi4f57ppy/eZ/7ZYp6
	9rNnjOq9XAIJCWDFV0Y/Yh7KtEn3cutjU+joeiu7XZbbar0QjxjFhwGt8GPIGvH3lmHBXjh05Bp/9
	evWo0x5YCarav98u9Otqv5pEboSjzM/yp6DichoDVjbeG2QdUkhL7cVMVtkRnGk4BJdPJJmNHiNxx
	k0p/yJdpwutOxKPlMIrymFuxi45KY+d9AxRgJ+CURzU3OjJX0eu2w4clBCcW5qeCo2VPwt5EG8vXv
	dbUeNfEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZxD-00000001S12-0bEF;
	Fri, 04 Dec 2026 20:32:27 +0000
Received: from sendmail.purelymail.com ([34.202.193.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZx7-00000001RyH-0z7E
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 20:32:25 +0000
DKIM-Signature: a=rsa-sha256; b=hlirZadIhUpbEh+KeII4W8/wQ6dAu1q5I585B5MZWeY2P3WxAcUbzA9bAF2+YFg5eFD2mPSgWK2HVCOfDfF2vmMBfoe3rTdp5lO9V+U0NWUGJ+HSezMGVLbKPj29T8kZQhpIY2z2IN6eg2E/fkM5jw5COEBlCoV3HVM0m7DWQUmOZgQ1iLLN3Vure5g9Xi5is5ymZ9dBun4sAi4L4tuTs5pGMiAsY+QlXaKbAsxxJupeo1nca/T/j2KEd9IJtHfhttmpArdPm221z8OrDHLgPqvPJAis+Ik1ncytD6ciwUmQngrPXlk/VapwY+cGLAmu77qezXUhWJm2G4EdcFtgzw==; s=purelymail1; d=c127.dev; v=1; bh=ATM380pF2T3f6LHFrpY6+8DcLrRDTK+iu9W+ZwNuHSQ=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=O0Lo75JIwR9Sf0A2Q9ecekLXmy4IWNkd7Ixy6E3RWJhwFZs4gLhdao4vmc9bShrcr491MOVMR/aYd+ImcGiw/Z74QboMJuu5ugTzqhRdDR7RYErCza+a01BXU+OXnDkmCdaz7Tu4Kta6lefmV5aQ4aez+kEgq5MOLidI9dwMmqEymnNxiTgs87oQT46gprnuCupx8FEVgmcv7Lg1AMfI/EO68qvXKbNgSaf2iEVeJ+Ih9/5G7gBDIDrEZwgKyfJdmUD6l+m/GSKTI7g9sDHeozWctbURhT0lNuYsSydJyr7ix85fT6hqEMqwkqxQEkE51fQyAGouBq42aJtLzAcDTA==; s=purelymail1; d=purelymail.com; v=1; bh=ATM380pF2T3f6LHFrpY6+8DcLrRDTK+iu9W+ZwNuHSQ=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1017243:43747:null:purelymail
X-Pm-Original-To: linux-arm-kernel@lists.infradead.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1639315925;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Fri, 04 Dec 2026 20:31:46 +0000 (UTC)
From: Johan Alvarado <contact@c127.dev>
To: Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Yao Zi <me@ziyao.cc>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Johan Alvarado <contact@c127.dev>,
	Pengfei Zhang <zhangfeionline@gmail.com>
Subject: [PATCH net-next 3/3] net: stmmac: motorcomm: mask the MSI vector during NAPI
Date: Fri,  4 Dec 2026 15:31:30 -0500
Message-ID: <20261204203130.287919-4-contact@c127.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204203130.287919-1-contact@c127.dev>
References: <20261204203130.287919-1-contact@c127.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_123221_457601_FD8CCBCF 
X-CRM114-Status: UNSURE (   9.58  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the YT6801, an RI or TI set while the DMA channel interrupt is
masked for NAPI raises no MSI on unmask. During a 64-byte UDP TX flood,
bpftrace shows over 1300 gaps longer than 2 ms between
stmmac_napi_poll_tx() calls per 10 s run.

The glue INT_MODERATION register, set to 200 us by motorcomm_init(),
adds up to 200 us of RX latency on top of RIWT (ethtool -C rx-usecs).
With rx-usecs 33, the median ping RTT is 0.32-0.36 ms with
INT_MODERATION at 0 and 0.53-0.54 ms at 200.

Set STMMAC_FLAG_NAPI_MASK_MSI_VEC under MSI-X and INT_MODERATION to 0.
The vector mask alone keeps ping RTT at 0.80-0.87 ms, and moderation 0
alone drops 64-byte UDP TX to 50.2-50.8 kpps.

Orange Pi 5 Pro (RK3588S, YT6801 on PCIe 2.0 x1), 7.3.6 backport,
default coalescing (rx-usecs 328, tx-usecs 5000, tx-frames 25), iperf3
to a peer one routed hop away, 10 s per test, 5 interleaved runs,
min-max. TX poll gaps are gaps over 2 ms traced with bpftrace.

                              before        after
  ping RTT (ms)               0.82-0.86     0.60-0.66
  TCP RX (Mb/s)               917-923       931-935
  TCP TX (Mb/s)               826-866       839-867
  UDP 64B TX (kpps)           67.3-68.1     76.9-78.7
  TX poll gaps per run        1381-1587     14-298
  UDP 64B RX loss (%)         0.65-1.60     0.01-0.06
  CPU, TCP RX (%)             10.1-12.4     11.6-13.9
  RX interrupts/s, TCP RX     1751-1776     2999-3007
  TX interrupts/s, UDP TX     884-928       7684-8492

RIWT alone now times RX interrupts, which accounts for the extra CPU.

motorcomm_resume() calls motorcomm_init(), so the setting survives
resume. Link down/up during a UDP flood left no unbalanced enable_irq()
warning.

With a single MSI only the moderation change applies:

                              before        after
  ping RTT (ms)               0.62-0.74     0.63-0.66
  UDP 64B RX loss (%)         0.68-2.20     0.01-0.03
  CPU, TCP RX (%)             9.2-13.2      13.6-14.1

TCP throughput did not change.

Signed-off-by: Johan Alvarado <contact@c127.dev>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c b/driver=
s/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
index 42f0b11a7b60..627cf4000dea 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
@@ -174,8 +174,9 @@ static void motorcomm_init(struct dwmac_motorcomm_priv =
*priv)
 {
 =09writel(0x0, priv->base + MGMT_INT_CTRL0);
=20
-=09writel(FIELD_PREP(INT_MODERATION_RX, 200) |
-=09       FIELD_PREP(INT_MODERATION_TX, 200),
+=09/* Interrupt coalescing is left to the stmmac core */
+=09writel(FIELD_PREP(INT_MODERATION_RX, 0) |
+=09       FIELD_PREP(INT_MODERATION_TX, 0),
 =09       priv->base + INT_MODERATION);
=20
 =09/*
@@ -272,7 +273,8 @@ static int motorcomm_setup_irq(struct pci_dev *pdev,
 =09=09res->tx_irq[0]=09=3D pci_irq_vector(pdev, 4);
 =09=09res->irq=09=3D pci_irq_vector(pdev, 5);
=20
-=09=09plat->flags |=3D STMMAC_FLAG_MULTI_MSI_EN;
+=09=09plat->flags |=3D STMMAC_FLAG_MULTI_MSI_EN |
+=09=09=09       STMMAC_FLAG_NAPI_MASK_MSI_VEC;
 =09} else {
 =09=09dev_info(&pdev->dev, "failed to allocate MSI-X vector: %d\n",
 =09=09=09 ret);
--=20
2.56.1


