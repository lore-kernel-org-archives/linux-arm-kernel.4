Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55832606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4RLfXm10;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=bY9yKqoD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gpo7iMyQcOZcH308TBIY/xWJEZr6Yom2ew3IrSa2PBM=; b=4RLfXm10k/0DnJhcoHZsmCKxlm
	1INE5chMRaR7MOesx/PMu44TiDnQtx7WmfSiK2mgYkjG9OexUDsF4o/LZL4WqTN9ZUu339kNtc5wi
	PvsuvZ/HjmHnSyiCZDo6fuJGsNAaMsnIHXAZdAC6EdpW9DsjHo4eqYzjsNrzj3gfPDFR5fdzrhKog
	qZ8jJyNQttfWql0xizQ+JWI641hlgDVdjZW4d8YtFwwXmrhllAhNL8Xye8bNtrplkyoLPwES6BzxD
	2m/M9zbPY4aB/RdclPzaO6EZU36YYvfVj0Po2y1eJI2bCx/S9i1mA/qOoFAk2MtX9QwsNXI2jW4Yi
	QWRCbv4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2TS-0000000190X-16Bb;
	Fri, 11 Dec 2026 15:23:54 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2TO-000000018zS-2Un7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:23:52 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709f219d6;
	Fri, 11 Dec 2026 23:23:46 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: ti: icss-iep: fix NULL plat_data dereference in the cap_cmp IRQ
Date: Fri, 11 Dec 2026 23:23:42 +0800
Message-ID: <20261211152343.1716509-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa265b406f503a1kunm75a1dfafe3dd2
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTRhJVk8fGkpNSEtLT0lKTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=bY9yKqoD6jlBQvuXrZwTOYW3m+RURyWVKf8MwOb8N6aftKE0GTbqv70k57faHOAxxbBFIeHMI6iDk7sc+MgzFaQF3y4ZpzNA0KkZkRCVPcqRKREYoQ8DNmD65kMwPyvWz7w/Yet/Ofjnr9BAog9j8aPRsW8sv5SjDC2FiBGr+yc=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=gpo7iMyQcOZcH308TBIY/xWJEZr6Yom2ew3IrSa2PBM=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_072350_889804_64981828 
X-CRM114-Status: GOOD (  13.25  )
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

icss_iep_probe() requests the "iep_cap_cmp" interrupt before it sets
iep->plat_data from device_get_match_data().  The interrupt is level
triggered and request_irq() enables it, so if the IEP block has a pending
compare or capture event, icss_iep_cap_cmp_irq() runs while iep->plat_data
is still NULL and dereferences it:

    BUG: KASAN: null-ptr-deref in icss_iep_cap_cmp_irq+0x3e/0x100 [icss_iep]
    Read of size 4 at addr 000000000000003c by task insmod/79
    Call Trace:
     <IRQ>
     icss_iep_cap_cmp_irq+0x3e/0x100 [icss_iep]
     __handle_irq_event_percpu+0x115/0x430
     handle_irq_event+0x59/0xc0
     handle_fasteoi_irq+0x15f/0x3d0
     common_interrupt+0x79/0x90
     </IRQ>
    BUG: kernel NULL pointer dereference, address: 000000000000003c
    Oops: Oops: 0000 [#1] SMP KASAN NOPTI

Assign iep->plat_data before requesting the interrupt.

Found by static analysis of probe() ordering and validated by injecting
the interrupt on a QEMU guest with the unmodified driver.

Fixes: f18ad402cd8b ("net: ti: icss-iep: Enable compare events")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on v7.4-rc6 (292ac9b693fa) with KASAN + lockdep on QEMU, with
icss_iep built as an out-of-tree module from the tree's unmodified
source: with a pending compare event and the interrupt delivered while
probe() runs, the unpatched driver crashes with the KASAN report above in
4 of 4 boots; with this change the same interrupt is delivered to the
handler and no crash occurs in 2 of 2 runs.  Compile-tested with W=1 and
default options on v7.3 (c03c1a14507d) and v7.4-rc6; checkpatch clean.
Reproducer available on request.

---
 drivers/net/ethernet/ti/icssg/icss_iep.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/ti/icssg/icss_iep.c b/drivers/net/ethernet/ti/icssg/icss_iep.c
index 8b05db259933..0c20c5185026 100644
--- a/drivers/net/ethernet/ti/icssg/icss_iep.c
+++ b/drivers/net/ethernet/ti/icssg/icss_iep.c
@@ -853,6 +853,10 @@ static int icss_iep_probe(struct platform_device *pdev)
 	if (IS_ERR(iep->base))
 		return -ENODEV;
 
+	iep->plat_data = device_get_match_data(dev);
+	if (!iep->plat_data)
+		return -EINVAL;
+
 	irq = platform_get_irq_byname_optional(pdev, "iep_cap_cmp");
 	if (irq == -EPROBE_DEFER)
 		return irq;
@@ -882,10 +886,6 @@ static int icss_iep_probe(struct platform_device *pdev)
 		return -EINVAL;
 	}
 
-	iep->plat_data = device_get_match_data(dev);
-	if (!iep->plat_data)
-		return -EINVAL;
-
 	iep->map = devm_regmap_init(dev, NULL, iep, iep->plat_data->config);
 	if (IS_ERR(iep->map)) {
 		dev_err(dev, "Failed to create regmap for IEP %ld\n",
-- 
2.43.0


