Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8474606A691
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 20:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ev0OcsGR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dI48/hXU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=00UypJgF98kLu2KsFRqrlS7Rnp0NDzMYbmYljn7qako=; b=ev0OcsGRhoRU9FvxHhWffZr+lI
	8jceAOPrJe5q5FMYzkTVSMX3KDTNTPOFuItPCJKJgeFNhhLcmlaPvgL5ahT9r2DcnPtAMaZg2Yh0u
	RBB9w5VuIcpsDBIYbue79KgXViV7DZ+rMdk9EiFo1ZRjT07fDme8Q3L5INeVNeRpXnWxr9l7D752i
	efA74FI0iCX85ajMiIE7qs9r3e9ZqG3EBI4hHwRVmNzpgzQhM2OJfBdC3sI7Von9SRmbC+R+0uCyY
	fFsXHjYJTxxzgF08N+9z+RDsREsoD1mI+v/d84oA9LVzfXDkj2m28YaR3ApCLcQxA1ntI7FMj6be+
	F4xKMdSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkU8-0000000GUHs-1Sta;
	Thu, 10 Dec 2026 20:11:24 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkU5-0000000GUGv-0tU2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 20:11:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D05454137B;
	Thu, 10 Dec 2026 20:11:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 892C81F00A10;
	Thu, 10 Dec 2026 20:11:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933480;
	bh=00UypJgF98kLu2KsFRqrlS7Rnp0NDzMYbmYljn7qako=;
	h=From:To:Cc:Subject:Date;
	b=dI48/hXUTNcdCFdC1+Hgmf/zJBuDormp8KJ3OyOGFT3BDgXw2djSIn5MH/DBFiPTv
	 Baqs6hGanE53aDy5ZumzVoO4XvWmk76ksUYAQqSzGSpTaND0jk3y+x2kG2bQOp5rA3
	 bcKS10vNXO5t23Qaf8ALJOjBxH/+eyDgZQZOR3zSvGbYN5hfY2fr5RNDQALZHVaday
	 mP74Zk0iwgLwdEVHBLdOcU5cffGiOG4BPcRgWGp8VK/hBm3fK+LK6iOt54jmpb2jYz
	 C+yH+yhBv7AfaVYXfaeS6Bw5AP8C/KGGjW54X0NcMc06cwBAtUsNtaqYyNspXI0oFc
	 aYFFa0xfp4cDA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Philip, Avinash" <avinashphilip@ti.com>,
	"shenwei.wang@nxp.com" <shenwei.wang@nxp.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Andrew Bresticker <abrestic@chromium.org>,
	Andrew Davis <afd@ti.com>,
	Ezequiel Garcia <ezequiel.garcia@imgtec.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Grant Erickson <marathon96@gmail.com>,
	imx@lists.linux.dev,
	Joachim Eastwood <manabian@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	Lokesh Vutla <lokeshvutla@ti.com>,
	Naidu Tellapati <naidu.tellapati@gmail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	NeilBrown <neil@brown.name>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Sai Masarapu <Sai.Masarapu@imgtec.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawn.guo@linaro.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Vaibhav Bedia <vaibhav.bedia@ti.com>,
	Vladimir Zapolskiy <vladimir_zapolskiy@mentor.com>,
	Xiubo Li <Li.Xiubo@freescale.com>
Subject: [RESEND v2 0/5] pwm: Fix various bugs reported by Sashiko
Date: Thu, 10 Dec 2026 20:10:42 +0000
Message-ID: <20261210201114.3564859-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

Resending v2 after two weeks on the list, rebased cleanly onto
linux-next and collecting the Reviewed-by tag from Andrew Davis on
patch 4/5 (tiehrpwm).

Cc: "Philip, Avinash" <avinashphilip@ti.com>
Cc: "shenwei.wang@nxp.com" <shenwei.wang@nxp.com>
Cc: "Uwe Kleine-König" <ukleinek@kernel.org>
Cc: Andrew Bresticker <abrestic@chromium.org>
Cc: Andrew Davis <afd@ti.com>
Cc: Ezequiel Garcia <ezequiel.garcia@imgtec.com>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Grant Erickson <marathon96@gmail.com>
Cc: imx@lists.linux.dev
Cc: Joachim Eastwood <manabian@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-pwm@vger.kernel.org
Cc: Lokesh Vutla <lokeshvutla@ti.com>
Cc: Naidu Tellapati <naidu.tellapati@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>
Cc: NeilBrown <neil@brown.name>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: Rasmus Villemoes <linux@rasmusvillemoes.dk>
Cc: Sai Masarapu <Sai.Masarapu@imgtec.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: Shawn Guo <shawn.guo@linaro.org>
Cc: Thierry Reding <thierry.reding@gmail.com>
Cc: Vaibhav Bedia <vaibhav.bedia@ti.com>
Cc: Vladimir Zapolskiy <vladimir_zapolskiy@mentor.com>
Cc: Xiubo Li <Li.Xiubo@freescale.com>

Lee Jones (5):
  pwm: mxs: Return early when disabling and fix error-path clock leak
  pwm: fsl-ftm: Enable ipg_clk around regcache_sync() during resume
  pwm: omap-dmtimer: Propagate get_pwm_status() errors in apply()
  pwm: tiehrpwm: Enable runtime PM before registering PWM chip
  pwm: img: Unregister PWM chip before disabling runtime PM and clocks

 drivers/pwm/pwm-fsl-ftm.c      | 12 ++++++++
 drivers/pwm/pwm-img.c          |  9 +++---
 drivers/pwm/pwm-mxs.c          | 34 +++++++++++----------
 drivers/pwm/pwm-omap-dmtimer.c | 54 +++++++++++++++++++++++++---------
 drivers/pwm/pwm-tiehrpwm.c     | 19 ++++++------
 5 files changed, 86 insertions(+), 42 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


