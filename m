Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E12606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vf0uu18S;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oPFw8h1L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BpurdK2zvhQhUcK28Fj+zXzcR0OnNpUvkFJlvQxkkZQ=; b=Vf0uu18SOlKam5KtIDTiekS85/
	4hbsRwkIZOJRyDP4zw6N+ophko/UjAtcfs40NXp5Hr6fiBlulehiebE+YCFtco02fsnHXsQfz7W5Q
	/13+nZqwkF82tnRyeTf84uhsNTlPiEXvlLphBZZTLa3I6B0bNrpL088cMfx8VsNt2fyseqU0JooCC
	i6HcKb8lQsuI/8u8TX5m+wjhEeaLRqO/oA2V9xUi1NCt/V84cDUIJCOH3BTe7YwQIXmYIpzCKHEfH
	g6syJtYgzHQmSEFZ7oW8kFhN4xo/IMNzyapUVE0xEzaMOFcIewEbW/jYgrFUbUCNzTFPtu/l//hFd
	rS+wk19A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEJM-0000000HN8W-2uaP;
	Thu, 17 Dec 2026 16:26:32 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEJL-0000000HN89-1e9H
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:26:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CB88C413B8;
	Thu, 17 Dec 2026 16:26:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F8E01F000D9;
	Thu, 17 Dec 2026 16:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524790;
	bh=BpurdK2zvhQhUcK28Fj+zXzcR0OnNpUvkFJlvQxkkZQ=;
	h=From:To:Cc:Subject:Date;
	b=oPFw8h1LuQ9bRlYcGgRjPEuVKrXNCM9DvZzMAFhuX1SxotVledfGsA+O212QKwHEd
	 MCneiAe0Hp5O86Mh7hQCNQ/f+lUGmY6CcDR+wuwMT9D1ZGeXyQEA5+SDdqp4wgcj4M
	 5LtR23cFNgWHRoygUrUt5GwHOlcO2iHClS+c6C4Bnwv5bprrN38ip+jcmDI7RVqAeP
	 NmycZV3gzgoMjFXmKhndhRZrIuvAFEHHszc5E2X45xWkekW29+4uZbS/6EJsCLPud8
	 7mZPysmHl36J8zPn2opQJO7SuY1L1LLBs/PKadb9AU7pQomXfAgEPbSzYv172Pl/lL
	 I771qIVyiRrPQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
	=?UTF-8?q?Matti=20Lehtim=C3=A4ki?= <matti.lehtimaki@gmail.com>,
	=?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Eduardo Valentin <edubezval@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	imx@lists.linux.dev,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Lina Iyer <lina.iyer@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Luca Weiss <luca@lucaweiss.eu>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Magnus Damm <magnus.damm@gmail.com>,
	Muzaffer Kadir <muzafferkadir@mainlining.org>,
	Peng Fan <peng.fan@nxp.com>,
	Pengfei Li <pengfei.li_1@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
	Rajendra Nayak <quic_rjendra@quicinc.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawn.guo@linaro.org>,
	Stephan Gerhold <stephan.gerhold@kernkonzept.com>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Zhang Rui <rui.zhang@intel.com>
Subject: [PATCH v3 0/5] thermal: Fix 5 remaining critical and high bugs across thermal drivers
Date: Thu, 17 Dec 2026 16:25:29 +0000
Message-ID: <20261217162622.3203486-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

This v3 series covers the five remaining patches after the intel_hfi and
imx91 pm_runtime_resume_and_get() patches from v2 were applied,
incorporating review feedback from Niklas Soderlund, Frank Li, and
Sashiko.

v2 => v3:
 - Rebase onto latest linux-next and drop the two already-applied
   patches (intel_hfi and imx91 pm_runtime_resume_and_get())
 - qcom/tsens-v1 (patch 1): only fall back to legacy calibration when
   tsens_calibrate_common() returns -ENOENT, propagating 0,
   -EPROBE_DEFER, and other nvmem errors
 - rcar (patch 4): disable delayed work via disable_delayed_work_sync()
   first, then disable hardware interrupts and call devm_free_irq() per
   Niklas Soderlund
 - imx91 (patch 5): drop redundant pm_runtime calls from
   imx91_tmu_get_temp() per Frank Li and clarify disabled-zone clock
   gating in the commit message

v1 => v2:
 - Rebase onto thermal/linux-next
 - Drop 3 patches already applied (intel_hfi alloc_pages_exact byte size,
   int3400, tmon)
 - Rework intel_hfi to keep info->hfi_instance linked for DPTI recovery
   and publish hdr with release/acquire semantics
 - Track thermal zone mode in imx91_thermal and return -EAGAIN when
   disabled
 - Collect Reviewed-by and Tested-by tags

Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
Cc: "Matti Lehtimäki" <matti.lehtimaki@gmail.com>
Cc: "Niklas Söderlund" <niklas.soderlund@ragnatech.se>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Amit Kucheria <amitk@kernel.org>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Eduardo Valentin <edubezval@gmail.com>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: imx@lists.linux.dev
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Lina Iyer <lina.iyer@linaro.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-pm@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org
Cc: Luca Weiss <luca@lucaweiss.eu>
Cc: Lukasz Luba <lukasz.luba@arm.com>
Cc: Magnus Damm <magnus.damm@gmail.com>
Cc: Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: Peng Fan <peng.fan@nxp.com>
Cc: Pengfei Li <pengfei.li_1@nxp.com>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: Priyansh Jain <priyansh.jain@oss.qualcomm.com>
Cc: Rajendra Nayak <quic_rjendra@quicinc.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: Shawn Guo <shawn.guo@linaro.org>
Cc: Stephan Gerhold <stephan.gerhold@kernkonzept.com>
Cc: Thara Gopinath <thara.gopinath@gmail.com>
Cc: Zhang Rui <rui.zhang@intel.com>

Lee Jones (5):
  thermal/drivers/qcom/tsens-v1: Validate sensor count before legacy
    calibration
  thermal/drivers/qcom/tsens: Drop __init from ops init callbacks
  thermal/drivers/qcom/tsens: Bound sensor initialisation by num_sensors
  thermal/drivers/rcar: Disable delayed work and free IRQs on remove
  thermal/drivers/imx91: Return -EAGAIN when disabled in
    imx91_tmu_get_temp()

 drivers/thermal/imx91_thermal.c        |  7 +++
 drivers/thermal/qcom/tsens-v0_1.c      | 73 ++++++++++----------------
 drivers/thermal/qcom/tsens-v1.c        | 60 ++++++++-------------
 drivers/thermal/qcom/tsens-v2.c        |  2 +-
 drivers/thermal/qcom/tsens.c           |  2 +-
 drivers/thermal/renesas/rcar_thermal.c | 18 ++++++-
 6 files changed, 77 insertions(+), 85 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


