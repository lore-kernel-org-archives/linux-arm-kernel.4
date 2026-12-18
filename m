Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42406606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 02:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uLs58G6L;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=EEmQ49ev
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hQvcEFI0Xjyr+70wYuQAH311Tx5XZA+vTnctxa03wQ8=; b=uLs58G6LPnWAkxq3uYku6TB3pU
	RNU7rWWfpFU2PFjHCNoy8BAyNR1qtZ3YsdkJLnpE1puXqPUOOukE55L5aS+Vyw9HnH7QZw54U4aZV
	2fQFjAIjXq6k6+KsJKttfWgocD5vI/bkm5f48Rni0gAFus9PaLJy6kLk7VK5NX5b4plAZHSXIMiiW
	CyWrQ3s3R8hePRbuoSO6khVF9xAOHGAWUET1o1YspfiKcPQHPaGtkIICy1dysyP6Nqg5Eqgupk2um
	pFi6Q5dzWAnMKxbf8E6jijGANarcydtVUG865ibZPo26ZO7cDHCK5892fNeci8eb5XljKPObxzBv/
	ProOkIVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNnN-0000000123j-17aC;
	Fri, 18 Dec 2026 02:34:09 +0000
Received: from mail-m60190.netease.com ([210.79.60.190])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNnH-0000000121j-3O8y;
	Fri, 18 Dec 2026 02:34:07 +0000
Received: from xf.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 715ee3ec9;
	Fri, 18 Dec 2026 10:33:55 +0800 (GMT+08:00)
From: Finley Xiao <finley.xiao@rock-chips.com>
To: Finley Xiao <finley.xiao@rock-chips.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH] thermal/drivers/rockchip: Use devm_thermal_add_hwmon_sysfs()
Date: Fri, 18 Dec 2026 10:33:53 +0800
Message-ID: <20261218023353.1031599-1-finley.xiao@rock-chips.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa286ffb6c303a8kunm49e4f94040b89
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQ0gdVh5LTU8eT0IeSU5PTFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=EEmQ49evLIS8tFfR6dAcSEd1ob01UqKpKQDpCFn+EtHIcAFx4lYkHAnOMZWq0kUhfbDStvWV3ZUnH/MxqieafwHE6LzFIhxPpCykYEEztxK0yzHuAriKFYZgfXOyaGlVmrMiDLddp3fpPcDcHTD7K+Js25ek5u11L1z2CBLl4MY=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=hQvcEFI0Xjyr+70wYuQAH311Tx5XZA+vTnctxa03wQ8=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_183404_100623_2335417B 
X-CRM114-Status: GOOD (  10.07  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the device-managed devm_thermal_add_hwmon_sysfs() helper instead of
manually registering and removing the hwmon sysfs interface. This
simplifies the remove path, since devres unregisters the hwmon
attributes automatically on unbind.

No functional change intended.

Signed-off-by: Finley Xiao <finley.xiao@rock-chips.com>
---
 drivers/thermal/rockchip_thermal.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/rockchip_thermal.c b/drivers/thermal/rockchip_thermal.c
index 5e32703960ba..8bce08c4991e 100644
--- a/drivers/thermal/rockchip_thermal.c
+++ b/drivers/thermal/rockchip_thermal.c
@@ -1778,7 +1778,8 @@ static int rockchip_thermal_probe(struct platform_device *pdev)
 
 	for (i = 0; i < thermal->chip->chn_num; i++) {
 		rockchip_thermal_toggle_sensor(&thermal->sensors[i], true);
-		error = thermal_add_hwmon_sysfs(thermal->sensors[i].tzd);
+		error = devm_thermal_add_hwmon_sysfs(&pdev->dev,
+						     thermal->sensors[i].tzd);
 		if (error)
 			dev_warn(&pdev->dev,
 				 "failed to register sensor %d with hwmon: %d\n",
@@ -1798,7 +1799,6 @@ static void rockchip_thermal_remove(struct platform_device *pdev)
 	for (i = 0; i < thermal->chip->chn_num; i++) {
 		struct rockchip_thermal_sensor *sensor = &thermal->sensors[i];
 
-		thermal_remove_hwmon_sysfs(sensor->tzd);
 		rockchip_thermal_toggle_sensor(sensor, false);
 	}
 
-- 
2.43.0


