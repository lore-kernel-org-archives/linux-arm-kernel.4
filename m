Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63778606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 02:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BOlEqiPC;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=g4yH2teT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tvQFKXOzbydT11vrkzW/2JrqyPrx7XM9RXvYg4Q/JwY=; b=BOlEqiPC+zcqA6acgYn344muEs
	Wqv+aj7Ia03XI95XX/yeZEwPrH5KW3FUsdGBsfX1gkTpPRMZ7TI0eyAKyRu3pQhcpS8iPcM3pAYOq
	ljZi9WSdi4cxf0r3uZqXuTlENCTUK6oMJwJnCL3hNY2qoHAIJaqZCYzJyeB4E4eaITk5UypQePj5G
	c8aGS5uM1n7uO+98f3F5ygIsPoNriBrWaFmcmQ6QlNwe/2LzBzhq2mc3MVePYY4Sn2MjbJFv0NSaX
	gVqkwgvolZU8CuC9FZK73ovOuG3zQYJcQO+fMHutKuVW0jDYGUpc0QMC6lD/OmBM/ETxVL9vX7Dwa
	CSvS4jNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfq0V-00000009XQu-1F7V;
	Tue, 22 Dec 2026 02:53:43 +0000
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net ([46.101.248.176])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfq0R-00000009XQY-0gru
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 02:53:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=tvQFKXOzbydT11vrkzW/2JrqyPrx7XM9RXvYg4Q/JwY=;
	b=g4yH2teTPlFHjb7TB5sm9qvBrJjBPwOk6vIuP1u1dCZAUOYWw7ysIFljH7fOgn
	zwxIASAGbwqZAAP+kdjxquJ4B5lAV923QSCCh0NsMwL/FigR5gE+uyadSkFwS72X
	wAGvog3GgatKeY/qz27kQMToDcLCuqO5ExbPRTPgWTKww=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgA3bxot5ilrvSSMAA--.48987S2;
	Tue, 22 Dec 2026 10:53:33 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wDn7l4n5ilrnhMdAQ--.3340S2;
	Tue, 22 Dec 2026 10:53:29 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>
Cc: MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] net: ti: icss-iep: avoid deadlock when cancelling cap_cmp work
Date: Tue, 22 Dec 2026 10:53:28 +0800
Message-ID: <179790800856.243262.15888685908242976674@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: Bw4BCgA3bxot5ilrvSSMAA--.48987S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxCFW7Jw1UArykAFWUJw15CFg_yoW7Jr43pa
	y3Z345t3yxtrW0gwsxJa12vr15C3ykKa4UG3y8Gan5uw1avFyjqF40g3W5GF1j9rWDJr4a
	qw4q9ws8Jr1rZF7anT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2
	zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF
	4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWU
	CwCI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJb
	IYCTnIWIevJa73UjIFyTuYvjxUfGNtDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgUJCGspRzUT0QAAs0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_185339_542002_512A92DA 
X-CRM114-Status: GOOD (  18.07  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_LOCAL_DIGITS,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

icss_iep_pps_enable(iep, 0) holds iep->ptp_clk_mutex while calling
cancel_work_sync(&iep->work). Meanwhile, icss_iep_cap_cmp_work()
acquires iep->ptp_clk_mutex, deadlocking when PPS is disabled while
the work item is pending or running.

Add iep->enable_lock (ordered before iep->ptp_clk_mutex) to serialize
icss_iep_pps_enable() and icss_iep_perout_enable(), drop
iep->ptp_clk_mutex before calling synchronize_irq(iep->cap_cmp_irq) and
cancel_work_sync(&iep->work) when disabling PPS or perout so in-flight
IRQs cannot re-arm the work item, and skip hardware/PTP updates in
icss_iep_cap_cmp_work() if neither PPS nor perout is enabled or
iep->ptp_clock is NULL.

Fixes: f18ad402cd8b ("net: ti: icss-iep: Enable compare events")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/net/ethernet/ti/icssg/icss_iep.c | 29 +++++++++++++++++++++---
 drivers/net/ethernet/ti/icssg/icss_iep.h |  1 +
 2 files changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/ti/icssg/icss_iep.c b/drivers/net/ethernet/ti/icssg/icss_iep.c
index 8b05db259933..dc799f6e58d9 100644
--- a/drivers/net/ethernet/ti/icssg/icss_iep.c
+++ b/drivers/net/ethernet/ti/icssg/icss_iep.c
@@ -488,6 +488,7 @@ static int icss_iep_perout_enable(struct icss_iep *iep,
 				  struct ptp_perout_request *req, int on)
 {
 	int ret = 0;
+	bool cancel = false;
 
 	if (!on)
 		goto disable;
@@ -504,6 +505,7 @@ static int icss_iep_perout_enable(struct icss_iep *iep,
 	}
 
 disable:
+	mutex_lock(&iep->enable_lock);
 	mutex_lock(&iep->ptp_clk_mutex);
 
 	if (iep->pps_enabled) {
@@ -515,11 +517,18 @@ static int icss_iep_perout_enable(struct icss_iep *iep,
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
+	mutex_unlock(&iep->enable_lock);
 
 	return ret;
 }
@@ -534,6 +543,9 @@ static void icss_iep_cap_cmp_work(struct work_struct *work)
 
 	mutex_lock(&iep->ptp_clk_mutex);
 
+	if ((!iep->pps_enabled && !iep->perout_enabled) || !iep->ptp_clock)
+		goto exit;
+
 	ns = readl(iep->base + reg_offs[ICSS_IEP_CMP1_REG0]);
 	if (iep->plat_data->flags & ICSS_IEP_64BIT_COUNTER_SUPPORT) {
 		val = readl(iep->base + reg_offs[ICSS_IEP_CMP1_REG1]);
@@ -553,6 +565,7 @@ static void icss_iep_cap_cmp_work(struct work_struct *work)
 	ptp_clock_event(iep->ptp_clock, &pevent);
 	dev_dbg(iep->dev, "IEP:pps ts: %llu next:%llu:\n", ns, ns_next);
 
+exit:
 	mutex_unlock(&iep->ptp_clk_mutex);
 }
 
@@ -579,9 +592,11 @@ static int icss_iep_pps_enable(struct icss_iep *iep, int on)
 {
 	struct ptp_clock_request rq;
 	struct timespec64 ts;
+	bool cancel = false;
 	int ret = 0;
 	u64 ns;
 
+	mutex_lock(&iep->enable_lock);
 	mutex_lock(&iep->ptp_clk_mutex);
 
 	if (iep->perout_enabled) {
@@ -606,15 +621,20 @@ static int icss_iep_pps_enable(struct icss_iep *iep, int on)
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
+	mutex_unlock(&iep->enable_lock);
 
 	return ret;
 }
@@ -895,6 +915,7 @@ static int icss_iep_probe(struct platform_device *pdev)
 
 	iep->ptp_info = icss_iep_ptp_info;
 	mutex_init(&iep->ptp_clk_mutex);
+	mutex_init(&iep->enable_lock);
 	dev_set_drvdata(dev, iep);
 	icss_iep_disable(iep);
 
diff --git a/drivers/net/ethernet/ti/icssg/icss_iep.h b/drivers/net/ethernet/ti/icssg/icss_iep.h
index 0bdca0155abd..a75cda85845d 100644
--- a/drivers/net/ethernet/ti/icssg/icss_iep.h
+++ b/drivers/net/ethernet/ti/icssg/icss_iep.h
@@ -70,6 +70,7 @@ struct icss_iep {
 	struct ptp_clock_info ptp_info;
 	struct ptp_clock *ptp_clock;
 	struct mutex ptp_clk_mutex;	/* PHC access serializer */
+	struct mutex enable_lock;	/* Serializes perout/pps enable and work sync */
 	u32 def_inc;
 	s16 slow_cmp_inc;
 	u32 slow_cmp_count;

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0


