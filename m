Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896CC606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 07:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=crMRYrw3;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=gcbMMoxv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KxM1nfUiiGUnRhtHp0ZdKVzBGTOtJEYLIIeJFB9FXrw=; b=crMRYrw38ZAfmhA41X5fow1f52
	BxCAP32gKViij/KyOH4kBn3BektxoGkgNH+R1+EVYQHvatxw5ezNUiuH1PLeua48VSj0+/Twhf1SO
	3owU+H2TNtIeq8j1bm8sk/M1i7HS1RKBUo5Qb/y48N3L68i8EFq+yGpwwwGVNhM+ZoSJv0eJprnwC
	BfJNAhf5naTM9VgdMZ5LAwu588UPvUw1IX3DrlpfyBHXSlJyfJPaVoAnoR77ZuGX685u/5kPVcBwi
	hZD0XwFwT7beDlpUqdkJEmBlZrEahcCPv/yNhvYp/BvlDAOfBwHArlkBU8bXbWhrS5cpmw3JnfMZb
	K4f56OHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcHhc-00000002eGH-0QOh;
	Sat, 12 Dec 2026 07:39:32 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcHhV-00000002eFh-2s2Y
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 07:39:28 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ac47073;
	Sat, 12 Dec 2026 15:39:22 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Steen.Hegelund@microchip.com,
	daniel.machon@microchip.com,
	UNGLinuxDriver@microchip.com,
	richardcochran@gmail.com,
	quentin@q-lab.dev,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: stable@vger.kernel.org
Subject: [PATCH net] net: sparx5: init PHC state before registering clocks
Date: Sat, 12 Dec 2026 15:39:20 +0800
Message-ID: <20261212073921.3135573-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2693134a803a1kunm6e5f23f910bc91
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSkNPVhgeSU1DTEkdT0lPTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=gcbMMoxvV1Coc6H8scNEh+sZp2xFwf6dyDVKNefTfm1i4znYCZPaRsbn8Y3HJwi0JtHxa3xE+eGewRWstFGrWSuNlEDy2WMwJvFXXnLpZSP8YbWQ4LZu9RnbmGEGOjYqgxqEBnO/6HpfrC0eotN1GCNLkIB/HXCXN+yFBd/FBCU=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=KxM1nfUiiGUnRhtHp0ZdKVzBGTOtJEYLIIeJFB9FXrw=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_233927_045112_0AF765DF 
X-CRM114-Status: GOOD (  14.46  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sparx5_ptp_phc_init() publishes the PTP hardware clock to user space
with ptp_clock_register() before the per-PHC state is set up:
phc->index and phc->sparx5 are only assigned after registration
returns, and the container is zero-initialised, so phc->sparx5 is NULL
while the clock is already reachable. The three PTP locks
(ptp_clock_lock, ptp_ts_id_lock, ptp_lock) are likewise initialised
only in sparx5_ptp_init() after all PHCs have been registered.

ptp_clock_register() exposes /dev/ptpN to user space during
registration, before it returns, so a clock_gettime() on the new clock
within that window reaches sparx5_ptp_gettime64(), which dereferences
the NULL phc->sparx5 (read at offsetof(struct sparx5, data)) and
crashes the kernel.

KASAN report on Linux 7.3.0:

  BUG: KASAN: user-memory-access in sparx5_ptp_gettime64+0x45/0x370 [sparx5_switch]
  Read of size 8 at addr 0000000000014940 by task trigger/89
  Call Trace:
   <TASK>
   sparx5_ptp_gettime64+0x45/0x370 [sparx5_switch]
   pc_clock_gettime+0x99/0xf0
   __x64_sys_clock_gettime+0xda/0x160
   do_syscall_64+0x116/0x5f0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

Assign phc->index and phc->sparx5 before registering the clock, and
move the three lock initialisations ahead of the PHC loop. Both only
depend on the sparx5 pointer and the loop index, and no failure path
needs additional rollback.

Fixes: 0933bd04047c ("net: sparx5: Add support for ptp clocks")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

Found by a static analysis of probe ordering in network drivers.
Tested on Linux v7.3 (KASAN) in an out-of-tree stub environment; the window
after ptp_clock_register() was widened to make the race deterministic, i.e.
the kernel under test was modified for reproduction. Without the patch the
crash reproduced in 3/3 runs; with only this change applied it did not occur.
The patched driver builds with W=1 and no new warnings; on master this change
was only git am'd and run through checkpatch. A reproducer is available on
request.

diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c b/drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c
index 9f61692b243b..e02f74281278 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c
@@ -596,13 +596,12 @@ static int sparx5_ptp_phc_init(struct sparx5 *sparx5,
 	struct sparx5_phc *phc = &sparx5->phc[index];
 
 	phc->info = *clock_info;
+	phc->index = index;
+	phc->sparx5 = sparx5;
 	phc->clock = ptp_clock_register(&phc->info, sparx5->dev);
 	if (IS_ERR(phc->clock))
 		return PTR_ERR(phc->clock);
 
-	phc->index = index;
-	phc->sparx5 = sparx5;
-
 	/* PTP Rx stamping is always enabled.  */
 	phc->hwtstamp_config.rx_filter = HWTSTAMP_FILTER_PTP_V2_EVENT;
 
@@ -657,16 +656,16 @@ int sparx5_ptp_init(struct sparx5 *sparx5)
 	if (!sparx5->ptp)
 		return 0;
 
+	spin_lock_init(&sparx5->ptp_clock_lock);
+	spin_lock_init(&sparx5->ptp_ts_id_lock);
+	mutex_init(&sparx5->ptp_lock);
+
 	for (i = 0; i < SPARX5_PHC_COUNT; ++i) {
 		err = sparx5_ptp_phc_init(sparx5, i, &sparx5_ptp_clock_info);
 		if (err)
 			return err;
 	}
 
-	spin_lock_init(&sparx5->ptp_clock_lock);
-	spin_lock_init(&sparx5->ptp_ts_id_lock);
-	mutex_init(&sparx5->ptp_lock);
-
 	for (i = 0; i < sparx5->data->consts->n_ports; i++) {
 		port = sparx5->ports[i];
 		if (!port)
-- 
2.43.0


