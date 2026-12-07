Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF3F9606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IrmtY24l;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gNiVI+Wl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4UiafnInKvs4nUbjd/65zi+pMwe49vRDaV/o/PWEbMQ=; b=IrmtY24lEBWvGflpD5qgTvyNtZ
	4VHue6H73KzlO3+4XaAqbonq4f4YRpZAr04AN0GlUiy6RHnmHoFL5grHx93IQVaCi+BCM796YvjMl
	pqnacKJf3vP8pZEGAUpoQ64r2f602drqMoa3zbuvqIgawgclCV50vBXQIOwhzOI2N4a3TCgq/eWYc
	rgZmoDEswny3UCU35zZ3wMpxmDNKaemD3IxEyeEmBtMiPZiEBJoo4RNHm6HrMuYaOK8UPQjqmA7pW
	1zOyZNjKzZJzZW0h03W5BL3RsyNGv6a0pV0//NEjYhgh2f4/9//lxvfSPj8VHbVi55yBZMAcWT4Z5
	SmH9Y47w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacNN-00000006eyB-3lgL;
	Mon, 07 Dec 2026 17:19:45 +0000
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacNL-00000006exn-1YfH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:19:44 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1353824a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663982; x=1797268782; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4UiafnInKvs4nUbjd/65zi+pMwe49vRDaV/o/PWEbMQ=;
        b=gNiVI+Wl0iW0lBo/mK074tl6AwpsgNvNHvijzS8v0Cu6jIgOcNyYOD/GaN8T7ZJYmE
         B7HNrkOiebFrEnVAqDHjFRolJTD5fHFStGjAJsTc/tH0F9OmzjxkYZtSwvyaLCQNv2pz
         Gm+TWNweNnMXactCyK3rhOKc0FKQS+xm8QIqxpD+FdTq6c3MSE1xgVZbdr6gFkxD9TCT
         2FvsOMsfWrlbAJb0phTXMhkPrzfol3Aytngw/TuOoKMD2iT/ohuAXakn1lk39TnyqvEH
         zvCWYK4hgSrIpFapIKU4U3OVM2ME8qGRb86E5HX1ecmm0avhllJ0EhYAmQGFlQXK2jsW
         WCkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663982; x=1797268782;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UiafnInKvs4nUbjd/65zi+pMwe49vRDaV/o/PWEbMQ=;
        b=DmIK77eFtn9657zlQDjn6LQLPHu0iI+oeyMcN1UTWAnTTEa2vyf83q80vU/UeCneQ8
         hFRmKtsORweAgizCPun4bynrppuoWAlhY9iAEwY8LMdVqHCoYBeFIHYjgn2+4dRMirY1
         CZ2NDiJxpOWQeif03gbmMcS9SXoUurFlWWsLlzV5dESa4pOiugGDpxVeUr+Jkxj+iU5S
         wnySV3cBJvciwNgfCoYLjntfAVmj5KtQG6Ii5EE+LQTqNEgnQDJcgBBua0soznDLDgJK
         kpweKumqcolEoWuuy7tv8RjUvr/SKW6zu6EXS1Etu/U5xLYRSjIH9lcZAB23YPlECpKh
         bmJQ==
X-Forwarded-Encrypted: i=1; AL+hErHbBtyA91gnwoI7iA62ABoFs4HxNn6FVltuvZlzkwNOw1vaQJCUZ9EWuFPA3WaBeRYHHCY3gGVug4RDglbWD+VZ@lists.infradead.org
X-Gm-Message-State: AB4q+uGnE3TsCYUpAfCwGs7MLa2lo0U8z9Iuz9UXVrPJVsEWcCyL4hPx
	nCU5ckPrK+7aiyS2P6UsTCnEk8+NwbFnrSGgm3dqykisEpFQBWC91f6mGo8u2k6Q
X-Gm-Gg: AZFdTZcwUfH2obUJlWGkZyDLiHSgH/g73GIDv9zUQ7f9d0mUz0ucnLsM/S5UB/s9l6+
	532V62tPoCdgOMgk2EZv15J3JACGTVG1VGyEHEUqjnFgJKs8+Kpqq+G6OEtCuv5c0McwQ3nNoO1
	uV0bPjTRdMpYjiIqRPIJwSQkxUDry+fAfefmCy0b5CSK2IR8tkD4X/nrsnm2wVf1S4u7y4htbjL
	rbC50MXQuaORkz2fsaiEfwJ6hJtOBZZQ/XU8SbPLGurTEKjzcJdzqN9GZpmAJ1TzmS598BEpyO6
	pCM8KgSak+jVSZyPdGI7GrctHMbQ4YwbEwJ21ADN+YWn38b4n+VYU23gIuGzEF8fF7GxJk/2xix
	ztzStUXlxBkX6wv3FuO5L4psgDlzuR2C3Szdu5aeN5RaEcTQvVCvbgFcMWMU9dfaT/NHj/kN8pV
	Rdgu9J5Mmc21h0lEH0wQ6MqEBwEXk+R91uK4i153612of58KazADjhHEeLFssvgbgAKAGBldVyZ
	bHWhWFFx24h8FhSXejp1e2LjQz6xwivE3Qy8E6ECseUcSfFX1bkXptmytTAg3dIKRlXEWd40WjP
	zN8I+x5KLmtmVJeJayGI/XCxRcSka7eN2qCFU9EhbKuILHAORfgdMQjHRWltMZvdC6z/HVmRpHG
	JyCO0IkyNTdHDHnjKFSQc4r8RrcSu/0xczqRwxm45XQfyFOPzr8GRdOReIqUB1OX5
X-Received: by 2002:a17:90b:4c81:b0:3aa:f2c4:12e9 with SMTP id 98e67ed59e1d1-3b5e0567a58mr10005736a91.3.1796663982358;
        Mon, 07 Dec 2026 09:19:42 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-592e-19d3-d0b1-8e30-d4e5.dynamic-ip6.hinet.net. [2001:b011:2005:592e:19d3:d0b1:8e30:d4e5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7fd9sm141872a91.12.2026.12.07.09.19.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:19:41 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] pmdomain: imx: imx8m-blk-ctrl: Fix runtime PM usage counter leak
Date: Tue,  8 Dec 2026 01:19:26 +0800
Message-Id: <20261207171927.59379-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_091943_412812_B3F41AC7 
X-CRM114-Status: GOOD (  11.55  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pm_runtime_get_sync() increments the usage counter even when it fails,
and the error path here does not drop it. Use pm_runtime_resume_and_get()
instead, which leaves the counter unchanged on failure.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
Found with a Coccinelle script that checks runtime PM get/put balance on
error paths. The patch was prepared with the help of an AI coding
assistant (Claude).

 drivers/pmdomain/imx/imx8m-blk-ctrl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
index 9df933a7a2380..1d93bd6a62a01 100644
--- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
@@ -132,7 +132,7 @@ static int imx8m_blk_ctrl_power_on(struct generic_pm_domain *genpd)
 		regmap_set_bits(bc->regmap, BLK_CLK_EN, data->clk_mask);
 
 	/* power up upstream GPC domain */
-	ret = pm_runtime_get_sync(domain->power_dev);
+	ret = pm_runtime_resume_and_get(domain->power_dev);
 	if (ret < 0) {
 		dev_err(bc->dev, "failed to power up peripheral domain\n");
 		goto clk_disable;
-- 
2.34.1


