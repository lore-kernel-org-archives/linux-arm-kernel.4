Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F96606A686
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 09:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A/h3zhP1;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=AKYXH+Te
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6fKqAOnnOrmTIPZLVfyUtHpyHwUbiPZytxEtC8t43r8=; b=A/h3zhP1CgzU9mL9B99TKYWNEm
	p3eQLVKGKlv2UTdp71FUW7P9lgBe+flBaUrPl2I9KdtCca4RWQIFVN9iM6wpx+x1nu4x+lK8iOZ3w
	ibbx4SrUWHyMa9asneogQdsegTIAjUGAnxPliUIpVo7JQqkb7xnrc7ZHRVFGEsVL6yoszPE7GpkMm
	r2YydXAfp7SWZEq5aeAaOjHZCY3RADOBsGnVNoj+TiocwKCuaTvP9sGgT0WQwYHdJ4dGiaMEEFAiY
	R6HZQFlANY8KeCuBcpmnV4vKcAgQRzz1gtEyWlCCJf8hvn9L1AEVKf0BeO3aYXl4IiHnAaaoR7YQr
	c9xnXJ1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjYhR-000000012q6-09fN;
	Fri, 01 Jan 2027 09:13:25 +0000
Received: from azure-sdnproxy.icoremail.net ([13.75.44.102])
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjYhL-000000012pR-33sy
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 09:13:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=6fKqAOnnOrmTIPZLVfyUtHpyHwUbiPZytxEtC8t43r8=;
	b=AKYXH+TeR9x167xuAnh4eSN2hehbA0HkQaoLJY4DIe5S6bQD7syfho3QWlNUuv
	zmGBLkbgICKCyEsE2LRAdsS1DBRXArfdzjFHo/TxFHbht/6DPj0HLdPN9/7iVtvy
	koeZ835shVGu4MjJPGn0tP/JvlSvc6T/6mWuontZUCCVw=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgD3ph4objdrOIrLAA--.5471S2;
	Fri, 01 Jan 2027 17:13:12 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.96.199])
	by mtasvr (Coremail) with SMTP id _____wCXn18lbjdrkH8uAQ--.9702S2;
	Fri, 01 Jan 2027 17:13:10 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>
Cc: Willem de Bruijn <willemb@google.com>,
 MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH net v2] net: ti: icss-iep: avoid deadlock when cancelling cap_cmp work
Date: Fri, 01 Jan 2027 17:13:04 +0800
Message-ID: <179879478467.8468.10726831305038035773@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: Bg4BCgD3ph4objdrOIrLAA--.5471S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxCFWrZr18Cr1fWw4fuF1kuFg_yoWrGw48pa
	yfZr98X3yxtFWkKwsxJa1jvF15CrWkta4UG3y8Kw4ruw1avFyjqF40g3W5KF1j9r4DWF4a
	vw4qvw4UCr15ZF7anT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUB0b7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
	z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s0DM2kKe7AKxVWUXV
	WUAwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AI
	YIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_GF4lOx
	8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4kS14v26r126r1DMxkIecxE
	wVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4xMxC20s026xCaFVCjc4
	AY6r1j6r4UMxCIbckI1I0E14v26r1Y6r17MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCj
	r7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6x
	IIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAI
	w20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x
	0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxUfGNtDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgcTCGs2djYSvAAAst
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_011321_133385_4D2FF16B 
X-CRM114-Status: GOOD (  12.48  )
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_LOCAL_DIGITS,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

icss_iep_pps_enable(iep, 0) holds iep->ptp_clk_mutex while calling
cancel_work_sync(&iep->work).  Meanwhile, icss_iep_cap_cmp_work()
acquires iep->ptp_clk_mutex, deadlocking when PPS is disabled while the
work item is pending or running.

Release iep->ptp_clk_mutex before calling
synchronize_irq(iep->cap_cmp_irq) and cancel_work_sync(&iep->work) when
disabling PPS or perout so in-flight IRQs cannot re-arm the work item,
and skip hardware/PTP updates in icss_iep_cap_cmp_work() if neither PPS
nor perout is enabled or iep->ptp_clock is NULL.

Outer serialization across icss_iep_pps_enable() and
icss_iep_perout_enable() is already provided by the PTP core via
ptp->pincfg_mux, and the only other caller, icss_iep_exit(), invokes
them after ptp_clock_unregister().

Found by code inspection and compile-tested only (no TI ICSSG hardware
available).

Fixes: f18ad402cd8b ("net: ti: icss-iep: Enable compare events")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Changes in v2:
- Drop the unnecessary iep->enable_lock mutex and document the PTP core
  ptp->pincfg_mux serialization contract in the commit message (per
  Willem de Bruijn).
- Add the 'net' target tree prefix and compile-testing note.
- Link to v1: https://lore.kernel.org/r/179790800856.243262.15888685908242976674@whu.edu.cn

 drivers/net/ethernet/ti/icssg/icss_iep.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/ti/icssg/icss_iep.c b/drivers/net/ethernet/ti/icssg/icss_iep.c
index 8b05db259..65024afdc 100644
--- a/drivers/net/ethernet/ti/icssg/icss_iep.c
+++ b/drivers/net/ethernet/ti/icssg/icss_iep.c
@@ -487,6 +487,7 @@ static int icss_iep_perout_enable_hw(struct icss_iep *iep,
 static int icss_iep_perout_enable(struct icss_iep *iep,
 				  struct ptp_perout_request *req, int on)
 {
+	bool cancel = false;
 	int ret = 0;
 
 	if (!on)
@@ -515,11 +516,17 @@ static int icss_iep_perout_enable(struct icss_iep *iep,
 		goto exit;
 
 	ret = icss_iep_perout_enable_hw(iep, req, on);
-	if (!ret)
+	if (!ret) {
 		iep->perout_enabled = !!on;
+		cancel = !on && iep->cap_cmp_irq;
+	}
 
 exit:
 	mutex_unlock(&iep->ptp_clk_mutex);
+	if (cancel) {
+		synchronize_irq(iep->cap_cmp_irq);
+		cancel_work_sync(&iep->work);
+	}
 
 	return ret;
 }
@@ -534,6 +541,9 @@ static void icss_iep_cap_cmp_work(struct work_struct *work)
 
 	mutex_lock(&iep->ptp_clk_mutex);
 
+	if ((!iep->pps_enabled && !iep->perout_enabled) || !iep->ptp_clock)
+		goto exit;
+
 	ns = readl(iep->base + reg_offs[ICSS_IEP_CMP1_REG0]);
 	if (iep->plat_data->flags & ICSS_IEP_64BIT_COUNTER_SUPPORT) {
 		val = readl(iep->base + reg_offs[ICSS_IEP_CMP1_REG1]);
@@ -553,6 +563,7 @@ static void icss_iep_cap_cmp_work(struct work_struct *work)
 	ptp_clock_event(iep->ptp_clock, &pevent);
 	dev_dbg(iep->dev, "IEP:pps ts: %llu next:%llu:\n", ns, ns_next);
 
+exit:
 	mutex_unlock(&iep->ptp_clk_mutex);
 }
 
@@ -579,6 +590,7 @@ static int icss_iep_pps_enable(struct icss_iep *iep, int on)
 {
 	struct ptp_clock_request rq;
 	struct timespec64 ts;
+	bool cancel = false;
 	int ret = 0;
 	u64 ns;
 
@@ -606,15 +618,19 @@ static int icss_iep_pps_enable(struct icss_iep *iep, int on)
 		ret = icss_iep_perout_enable_hw(iep, &rq.perout, on);
 	} else {
 		ret = icss_iep_perout_enable_hw(iep, &rq.perout, on);
-		if (iep->cap_cmp_irq)
-			cancel_work_sync(&iep->work);
 	}
 
-	if (!ret)
+	if (!ret) {
 		iep->pps_enabled = !!on;
+		cancel = !on && iep->cap_cmp_irq;
+	}
 
 exit:
 	mutex_unlock(&iep->ptp_clk_mutex);
+	if (cancel) {
+		synchronize_irq(iep->cap_cmp_irq);
+		cancel_work_sync(&iep->work);
+	}
 
 	return ret;
 }

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0


