Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 299DF606A338
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 13:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3rintKdE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maKoQjUO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HcctcQ9BkcQKDk6MSPDJy0GAGI/bIxzWOEkOIrJaLiA=; b=3rintKdE0AJnd3
	cOg/NDSrIbwkyWWd5e5Tr5snSEqJ6ukD+vMQ6nTpWaL6LsaoHi13sElGtOZCqsM/QL7ZKqA4NWfSO
	wvnzjEqVAGYJRbPbHZFtEpHYTVru7VmdAITMYw/TlSlZ8WBI4mPPCYhLgQpFOWU9JgdqXt44TTLSA
	8GoMBstb+W3a3aTWx3voTioZ9AqGQe1w+Qq2gmPGug5eOHMJLInF6L3lNUf4ZXlKPomW5y4aKmEe9
	U71XOcsx/o6rZJj+Y9Pf2QwUGcBJZUFJFACQHjlAYNa6DN8D47X+Z+0NQXAjjjczEMy6DteSrApgN
	Abo0Ea43+Sh0FdAXohvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavRk-000000096Qb-3pHo;
	Tue, 08 Dec 2026 13:41:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavRd-000000096PJ-3eXb
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 13:41:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4E6B943524;
	Tue,  8 Dec 2026 13:41:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B09261F0092B;
	Tue,  8 Dec 2026 13:41:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796737285;
	bh=HcctcQ9BkcQKDk6MSPDJy0GAGI/bIxzWOEkOIrJaLiA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=maKoQjUO8pOKJwBtSw5EIj1A4EfNrz+ANkR7WRcEaDJn/PGBPhSVuDz1wr/9k3wqR
	 D0TER7itsjHeWf/ib7c072ruA+q3m0bOmYchTdM4etTfCBJh1XGTMVcnNFT12m0W3H
	 NVIiok67VxyllWKbTi2eA0HUT3DmsVLa4fv+QpvczS9OdXt7NiTYz8Qy/jZiTrUo/X
	 S4JBSzIzVnfsk/Bqt+/4zpAV6SZHImTzv93ENKWX0VeUwTUxckDsdEJumXbMe5Xk4f
	 raqClAcRDlllCV1LQBCWpXzLgkw849yIS226pmfGetpq4tQHX9e+wWD2QAfuSh+YaV
	 DRC35iRv3YHsg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Peng Fan <peng.fan@nxp.com>,
	Pengfei Li <pengfei.li_1@nxp.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 6/7] thermal/drivers/imx91: Use pm_runtime_resume_and_get() in imx91_tmu_change_mode()
Date: Tue,  8 Dec 2026 13:39:07 +0000
Message-ID: <20261208134006.225299-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208134006.225299-1-lee@kernel.org>
References: <20261208134006.225299-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When enabling the thermal zone, imx91_tmu_change_mode() calls
asynchronous pm_runtime_get() and immediately writes TMU control
registers before the device has resumed and enabled its clock.  On
error, it also returns without dropping the incremented runtime PM
usage count.

Use synchronous pm_runtime_resume_and_get() instead.

Fixes: c411d8bf0699 ("thermal/drivers/imx91: Add support for i.MX91 thermal monitoring unit")
Closes: https://sashiko.dev/#/bug/linux-c0418783-a24c-4ee1-a794-72b47eb4dfce
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Peng Fan <peng.fan@nxp.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tags from Frank Li and Peng Fan

 drivers/thermal/imx91_thermal.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/thermal/imx91_thermal.c b/drivers/thermal/imx91_thermal.c
index 6d0aba992244..081e9f812886 100644
--- a/drivers/thermal/imx91_thermal.c
+++ b/drivers/thermal/imx91_thermal.c
@@ -206,7 +206,7 @@ static int imx91_tmu_change_mode(struct thermal_zone_device *tz, enum thermal_de
 	int ret;
 
 	if (mode == THERMAL_DEVICE_ENABLED) {
-		ret = pm_runtime_get(tmu->dev);
+		ret = pm_runtime_resume_and_get(tmu->dev);
 		if (ret < 0)
 			return ret;
 
-- 
2.56.1.987.g2ec0ab4260-goog


