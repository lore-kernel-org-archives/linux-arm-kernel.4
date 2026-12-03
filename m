Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D42606A681
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 00:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zJ6rTtU2;
	dkim=pass (1024-bit key, unprotected) header.d=dashjr.org header.i=@dashjr.org header.a=rsa-sha256 header.s=zinan header.b=bKAyZK8z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AEv2kbbkQch2A0nCILv9NgoGQiJC9IjRWqUP8rI78gg=; b=zJ6rTtU29osH4v
	3t1h9ukCaA+uk25VdUI/t5+Jr/vsgIx8AM8vXnmE/Ixg8RlZ/GP++WXol59tplw/ZHpv5GzZZfLBS
	/kzKfgBNcY57XB+kEZltMscl1aVoXAgZvys0yGzeYXNSy9bj1oZIpXkzs2LHywE0QxG2QNeAnHIkx
	62FzLMeR3nHSfFutZRwAnmffyLcq8zpjrg683j3N651jXcfCQtveDzTBoDTVvIrUDnvwL+I3LKmDe
	WPkxnOEwxv5NB50N/PcDTenTgBgoIHg24Wk7MzSCu1yCHw3kBpQs1+QsjiGHe2VTU4B61oyUcYOa3
	0k0URCpVBZSOYZNslHrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYuK4-0000000D3gN-2WX3;
	Thu, 03 Dec 2026 00:05:16 +0000
Received: from zinan.dashjr.org ([2001:470:88ff:2f::1])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYuK1-0000000D3g2-3iVB
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 00:05:15 +0000
Received: from [1.2.3.4] (redacted.redacted [1.2.3.4])
	(Authenticated sender: mailrelay)
	by zinan.dashjr.org (Postfix) with ESMTPSA id D542038B02CB;
	Thu,  3 Dec 2026 00:03:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=dashjr.org; s=zinan;
	t=1796256311; bh=nwnDXJyAg9M2hYslUti24cCPaTAUDi5ouZhThrN2Pg4=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=bKAyZK8z0DmPBH0qfn9+pgMJQmMzJQcHHJQwc5OG9561zLKA5o+MBiBidDQtzQBbG
	 IJVOfxvBCyzXyPb7Ut4weOLItsKfJpTYXgeNB6S8d+5iUXU3EIry+O7w0WeJiQwsmA
	 leRvTh09u2+InWoAqTSPNzGpDrLRg+XGx5T1be6Q=
X-Hashcash: 1:23:261203:maxime.chevallier@bootlin.com::f5QGYnPxH25dlzNV:agFjx
X-Hashcash: 1:23:261203:netdev@vger.kernel.org::+GfMJCKZOqxBxaSR:X58P
X-Hashcash: 1:23:261203:andrew+netdev@lunn.ch::PkjQlH5uOgBE+5+J:cmKN
X-Hashcash: 1:23:261203:davem@davemloft.net::OqYTfdObdclk+4tr:yu/q
X-Hashcash: 1:23:261203:edumazet@kernel.org::56gmEyAyy94h/n=o:aMKD
X-Hashcash: 1:23:261203:kuba@kernel.org::zdR9dGbCF8NipeHh:pGRh
X-Hashcash: 1:23:261203:pabeni@redhat.com::Q6W9w+UQN+9/ZSNq:NOXY
X-Hashcash: 1:23:261203:willemb@google.com::dOjx2qNamMTKlWUQ:VYYv
X-Hashcash: 1:23:261203:horms@kernel.org::t=d4YYTMWdeB0IUy:hXs=
X-Hashcash: 1:23:261203:leitao@debian.org::=ybIpRsRuR7gZLvT:iby/
X-Hashcash: 1:23:261203:gustavold@gmail.com::x3mi3/VWoYUhESxe:eGMm
X-Hashcash: 1:23:261203:mcoquelin.stm32@gmail.com::m6J/9WY6jLlwmoFr:w5nR
X-Hashcash: 1:23:261203:alexandre.torgue@foss.st.com::EDDteOTFBJXqMYHT:XwSG
X-Hashcash: 1:23:261203:linux-stm32@st-md-mailman.stormreply.com::ht2Sp0riNjx4+jlX:D+K+
X-Hashcash: 1:23:261203:linux-arm-kernel@lists.infradead.org::TEB4k+PIow=tAtUF:uObN
X-Hashcash: 1:23:261203:stable@vger.kernel.org::EMDloomimhcuno9t:QRMH
Message-ID: <50dd925f-88ad-4ee7-9171-9c77fe42c6b4@dashjr.org>
Date: Wed, 2 Dec 2026 19:03:53 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [PATCH net 1/1] net: stmmac: use plain TX queue lock in the NAPI poll
From: Luke Dashjr <luke@dashjr.org>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Breno Leitao <leitao@debian.org>, Gustavo Luiz Duarte <gustavold@gmail.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
References: <4083b9a1-a447-4dde-a377-4aafd41bd182@dashjr.org>
Content-Language: en-US, en-GB
In-Reply-To: <4083b9a1-a447-4dde-a377-4aafd41bd182@dashjr.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_160514_084981_FD9349D3 
X-CRM114-Status: GOOD (  20.10  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Netpoll may run a device NAPI ->poll() callback with hard IRQs disabled
while it holds that NAPI's poll owner. netconsole takes this path: when
a transmit does not complete immediately, __netpoll_send_skb() retries
through netpoll_poll_dev(), which claims napi->poll_owner and runs the
driver poll callback with a zero budget.

stmmac_tx_clean() serializes against the TX queue with the BH-enabling
__netif_tx_lock_bh()/__netif_tx_unlock_bh() pair. The unlock ends in
local_bh_enable(), which services pending softirqs inline. Because
irqs_disabled() does not imply in_interrupt(), a pending NET_RX_SOFTIRQ
can run net_rx_action() -> napi_poll() -> netpoll_poll_lock() on the
same CPU, and netpoll_poll_lock() then spins forever on the
napi->poll_owner that this CPU still holds. The CPU hangs, which defeats
the no-UART recovery path that relies on early netconsole.

stmmac_tx_clean() is only called from the two NAPI poll callbacks,
stmmac_napi_poll_tx() and stmmac_napi_poll_rxtx(). A poll callback always
runs with bottom halves already disabled: softirq context, the
threaded-NAPI kthread (which takes local_bh_disable() around ->poll()), or
netpoll with hard IRQs disabled. The BH-enabling lock is therefore
redundant in the first two and harmful in the last. Use the plain
__netif_tx_lock()/__netif_tx_unlock() pair, as the core transmit path
(HARD_TX_LOCK) and the other poll callbacks already do; the queue lock
and its ownership accounting are unchanged.

The same class of bug was fixed the same way in the USB CDC drivers:
cdc_ncm in commit 108ca34cf4b4 ("net: usb: cdc_ncm: don't enable BHs in
tx_fixup under netpoll"), and cdc_mbim the same way. There too a _bh
unlock reached by netpoll with IRQs off ran softirqs inside the
netpoll-held section, and the plain lock was used because every caller
already has BHs or IRQs off.

The bug was first observed on a downstream 6.12.112-based kernel with
out-of-tree iMAPx910 support, where an unpatched image hung in about 2-3
of 12 boots during the netconsole printk-backlog replay.

Validation and testing were on mainline 7.4.0-rc5. The natural
reproduction did not modify the kernel: it needed only a local, test-only
tweak to QEMU's npcm_gmac model that defers the TX-completion interrupt to
emulate DMA latency. The deterministic case additionally built a local
test module (removed for submission) that drives netpoll_poll_dev() with
IRQs disabled. Booting the emulated npcm845-evb with the console on the
extended netconsole, the unpatched kernel hung in netpoll_poll_lock() in
17 of 20 boots, while all 20 boots reached /init with this change. No
physical hardware was available, so the testing is emulation only; no QEMU
code is part of this submission. No kernel selftest exercises this path.

AI-assistance disclosure: the bug was found by an AI code review assistant
(GPT-6.2-Sol, high reasoning effort); its guardrails refused a follow-up
request to help prepare the report, so a second AI assistant, DeepSeek
V4.1 Flash (high reasoning), was used for the source analysis, the
reproduction, the testing and this changelog.

Fixes: 8fce33317023 ("net: stmmac: Rework coalesce timer and fix 
multi-queue races")
Cc: <stable@vger.kernel.org> # 6.1.y
Signed-off-by: Luke Dashjr <luke-jr+git@utopios.org>
---
drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 4 ++--
1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c 
b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index a685ce4..a13ee14 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -2862,7 +2862,7 @@ static int stmmac_tx_clean(struct stmmac_priv 
*priv, int budget, u32 queue,
unsigned int entry, xmits = 0, count = 0;
u32 tx_packets = 0, tx_errors = 0;

-__netif_tx_lock_bh(netdev_get_tx_queue(priv->dev, queue));
+__netif_tx_lock(netdev_get_tx_queue(priv->dev, queue), smp_processor_id());

tx_q->xsk_frames_done = 0;

@@ -3032,7 +3032,7 @@ static int stmmac_tx_clean(struct stmmac_priv 
*priv, int budget, u32 queue,

priv->xstats.tx_errors += tx_errors;

-__netif_tx_unlock_bh(netdev_get_tx_queue(priv->dev, queue));
+__netif_tx_unlock(netdev_get_tx_queue(priv->dev, queue));

/* Combine decisions from TX clean and XSK TX */
return max(count, xmits);
-- 
2.43.0



