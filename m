Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F1B606A680
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 04:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I8CqH1oe;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=XqzhC54w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QDN1ET/up33iXDE/Ouz6yWjaiP6AOJVKv6V1jx9LthI=; b=I8CqH1oeTt7bOm
	S+gv9w+DSyZ6LAuwK8wjfSTtJ1c/tV6zoKycUXPzuKWfV4qc2N7dZDXmPjVwjuMBXtzrsF0SMDg0k
	dFnKnD90tpxWARmeVT/lEh7UvP2eaSVdPoni4GZrd4RD4io5XzAOMSvs9j9KUomQ07uyTK2dVtNCI
	yMlQEgj0vKlekk6yauQrv7CXi/mojeDGQdvWxya8qEzvtssr+n3sAi9KakdNfwE+RVICTlLioqXGa
	HaVWEyNOoLmTlf70TnXV4bgbEHLDziJp9lSgn5w26B4UovjfFHZzYfw5Rpxi4KOaX3xKf6j43BrQb
	EqM0A7BZFzVBT517m4hQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDZx-0000000CLAF-1oJE;
	Wed, 23 Dec 2026 04:03:53 +0000
Received: from mail-m3277.qiye.163.com ([220.197.32.77])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDZu-0000000CL90-0G9G;
	Wed, 23 Dec 2026 04:03:51 +0000
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71ecdf21d;
	Wed, 23 Dec 2026 11:58:45 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	William Breathitt Gray <wbg@kernel.org>,
	Lee Jones <lee@kernel.org>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Amin Gattout <amin.gattout@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Alexey Charkov <alchark@flipper.net>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	linux-rockchip@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	Damon Ding <damon.ding@rock-chips.com>,
	stable@vger.kernel.org
Subject: [PATCH v11 4/6] counter: chrdev: Fix device reference leak in counter_chrdev_release()
Date: Wed, 23 Dec 2026 11:58:30 +0800
Message-Id: <20261223035832.3903082-5-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223035832.3903082-1-damon.ding@rock-chips.com>
References: <20261223035832.3903082-1-damon.ding@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2a10d2e4203a8kunmfc93c332313429
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHk9DVhlOTE5KS0xMHR9MSVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=XqzhC54wWD5Z4H42AgumMqZICgpl3XngdI/lWbk4MQJLgWuAZjvbnHjDImBE6+LpMSfYwlPBVxi3+fHZsZpt01zD9v8Fnhl6kuOh53YMUD7UQG1zq0io3vHACbcQL76ur1MgkavGjNDY+uUmyXcWL0SiBiGz49ANsYeJp3TDY0Y=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=QDN1ET/up33iXDE/Ouz6yWjaiP6AOJVKv6V1jx9LthI=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_200350_301949_E7A1F850 
X-CRM114-Status: UNSURE (   8.45  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

counter_chrdev_release() returns early when counter_disable_events()
fails, skipping the put_device() that balances the get_device() taken
in counter_chrdev_open(). VFS ignores the return value of release(),
so the device reference is leaked.

Always drop the device reference, including on the error path.

Fixes: b6c50affda59 ("counter: Add character device interface")
Cc: stable@vger.kernel.org
Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

---

Changes in v11:
- New patch: Fix the device reference leak in counter_chrdev_release()
  when counter_disable_events() fails.
---
 drivers/counter/counter-chrdev.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/counter/counter-chrdev.c b/drivers/counter/counter-chrdev.c
index 61451ba74ca1..cd1889cba864 100644
--- a/drivers/counter/counter-chrdev.c
+++ b/drivers/counter/counter-chrdev.c
@@ -439,10 +439,6 @@ static int counter_chrdev_release(struct inode *inode, struct file *filp)
 	}
 
 	ret = counter_disable_events(counter);
-	if (ret < 0) {
-		mutex_unlock(&counter->ops_exist_lock);
-		return ret;
-	}
 
 out_unlock:
 	mutex_unlock(&counter->ops_exist_lock);
-- 
2.34.1


