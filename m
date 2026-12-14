Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA73606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 02:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K7qxk8Gs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mAHObxreDHCUhUGNZ0yc5XGouyxzhqetwXHNljIgx7Q=; b=K7qxk8Gsb2lNY5
	wmob9RzgP/I8DwhmLS75F1vtHJ5EjBskoPE0U7tQl/I46/Yl6GBT621SJviUdncbRG67U5RTqs+80
	GmdGzRVfJS6sHB8KNT1m/NiU1FN/InyAfED93/KnR/re5KSu/IByxFo8wC+lSYkvAkQGUpnkdhJCx
	T2pCnN8mBcpBB7r+3YfL3O+gvBA461hNV5auRPYlZ5UWir0xNHTio6+C32jhX/pqlqYGJvSHHK3M4
	R0jUGXcsdm57ASQxOUc9jyOJtkCxcQmZHEeoj9Xp96rIJh7zmMY7nm7HaCZ6g4UdtHnZeQUHiakzE
	sQzHFX5l2kjp7skXiKYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvcJ-000000060Pv-4ADq;
	Mon, 14 Dec 2026 02:16:43 +0000
Received: from out28-76.mail.aliyun.com ([115.124.28.76])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvc7-000000060LW-3VzY;
	Mon, 14 Dec 2026 02:16:34 +0000
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.2593471|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00762284-0.000535142-0.991842;FP=16582238924652226469|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam011083006203;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=13;RT=13;SR=0;TI=SMTPD_---.kNCzOL0_1797214581;
Received: from nj-vm-261.pxvirt.local(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kNCzOL0_1797214581 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 10:16:22 +0800
From: Xiaolei Wang <wangxiaolei01@kaihong.com>
To: andrea.porta@suse.com,
	linusw@kernel.org,
	florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	daniel@dragonzap.com,
	iivanov@suse.de,
	phil@raspberrypi.com,
	wangxiaolei01@kaihong.com
Cc: linux-gpio@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 1/2] pinctrl: rp1: use raw spinlocks for the GPIO, RIO and pads regmaps
Date: Mon, 14 Dec 2026 02:16:15 +0000
Message-Id: <20261214021616.959177-2-wangxiaolei01@kaihong.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214021616.959177-1-wangxiaolei01@kaihong.com>
References: <20261214021616.959177-1-wangxiaolei01@kaihong.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_181632_042636_059F1284 
X-CRM114-Status: UNSURE (   9.32  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Not all rp1 register accesses are made from sleepable context.
irq_set_type() programs the interrupt registers with the irq
descriptor's raw spinlock held, and the driver also takes its own raw
spinlock around the register writes. The GPIO chip is declared
non-sleeping (.can_sleep = false), so ->get(), ->set() and
->get_direction() may be called from atomic context as well; they reach
the RIO registers through rp1_get_value()/rp1_set_value()/rp1_get_dir()/
rp1_set_dir(). ->set_config() may be called from atomic context too,
and rp1_gpio_set_config() forwards it to the pinconf callbacks, which
program the pads registers.

All three regmaps are created with the default spinlock_t, which becomes
a sleepable rt_spin_lock on PREEMPT_RT, so a register access from those
contexts triggers "sleeping function called from invalid context".

Switch the gpio, RIO and pads regmaps to raw spinlocks so that the locks
match the contexts the registers are accessed from.

Fixes: 4732f079cd19 ("pinctrl: rp1: Implement RaspberryPi RP1 gpio support")
Cc: stable@vger.kernel.org
Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
Reviewed-by: Andrea della Porta <andrea.porta@suse.com>
---
 drivers/pinctrl/pinctrl-rp1.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
index dd0e85c2ca33..507c6005ed53 100644
--- a/drivers/pinctrl/pinctrl-rp1.c
+++ b/drivers/pinctrl/pinctrl-rp1.c
@@ -1693,6 +1693,7 @@ static const struct regmap_config rp1_pinctrl_gpio_regmap_cfg = {
 	.rd_table = &rp1_gpio_reg_table,
 	.name = "rp1-gpio",
 	.max_register = 0xb11c,
+	.use_raw_spinlock = true,
 };
 
 static const struct regmap_config rp1_pinctrl_rio_regmap_cfg = {
@@ -1702,6 +1703,7 @@ static const struct regmap_config rp1_pinctrl_rio_regmap_cfg = {
 	.rd_table = &rp1_rio_reg_table,
 	.name = "rp1-rio",
 	.max_register = 0xb004,
+	.use_raw_spinlock = true,
 };
 
 static const struct regmap_config rp1_pinctrl_pads_regmap_cfg = {
@@ -1711,6 +1713,7 @@ static const struct regmap_config rp1_pinctrl_pads_regmap_cfg = {
 	.rd_table = &rp1_pads_reg_table,
 	.name = "rp1-pads",
 	.max_register = 0x8050,
+	.use_raw_spinlock = true,
 };
 
 static int rp1_gen_regfield(struct device *dev,
-- 
2.34.1


