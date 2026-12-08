Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31FB7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 13:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3sA27DW6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgmN7TNM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6fEwwo/kaiw/bnkBP9LiFe9cqIJfMRnIMBijdoHfdZk=; b=3sA27DW6gTKApKpXY367ogui0A
	iXYUstrpzbKS7LHNNH2CiDhI5zuDQbavp1tvoC8+NRI+QAbBP9E9MgRlGDbV8CZ8u9hG0/B2qgQ+n
	vB7uSsq4n70TZe2awXg5EDjct97kFxJkMVuZJ8CNCPfCjJS7Og8uDlereogWQ9Vi+PeoJm/t4Thbl
	RkQmeV66ymzSQZSFAqWC+LSZpxX3+bMwLPRPvC6hldDAnQsbj5VOp+23yCMpw7oAx3/ZCJOVmPbeK
	fzKZdGDJqgCLwi9WqZaJT/NUDIJNYSwrf50bY3J7EgLQ0frcSPgarLkHdBLhNhqZ50znshMgW7ps1
	rZiBoBCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavQa-000000096Ik-3wXS;
	Tue, 08 Dec 2026 13:40:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavQW-000000096IR-1LXJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 13:40:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6BB7A625A5;
	Tue,  8 Dec 2026 13:40:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 604021F0092B;
	Tue,  8 Dec 2026 13:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796737215;
	bh=6fEwwo/kaiw/bnkBP9LiFe9cqIJfMRnIMBijdoHfdZk=;
	h=From:To:Cc:Subject:Date;
	b=HgmN7TNMxki6BuwHKTaLV3qr0eV0cH3Z7XlA9zIZZ7A82M7ZCvBnLFOsrRLsKWwJ3
	 sXMj6/2Wdz/+3fhIy4N03S1xq8dFqwsxkR6D2EcmdihOIyf4AegM9k1jhrNncsaugN
	 +55Bh8bFH+5RGXf0JhjDFpXTc09M5dAxFB9gIIAIgh8oRJMPPCp6tqjtVa0fwSvGUz
	 Y+bByCS9p9qzgwTxJUCR52FGDI2n2uvU0slh5+4wv7+4QudJ6a0IBKrkLLqMqU/Nbu
	 2ms+/NSD6EZLrIijcBHQA2RPEkjNAut9vZq297ouS8vEma0nhHYUx3Bp08uqamt3IG
	 kOzSid4lwpBSw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
	=?UTF-8?q?Matti=20Lehtim=C3=A4ki?= <matti.lehtimaki@gmail.com>,
	=?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Aubrey Li <aubrey.li@linux.intel.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Eduardo Valentin <edubezval@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	imx@lists.linux.dev,
	Jez Ng <jez@sfcompute.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Len Brown <len.brown@intel.com>,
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
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
	Rajendra Nayak <quic_rjendra@quicinc.com>,
	Ricardo Neri <ricardo.neri-calderon@linux.intel.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawn.guo@linaro.org>,
	Stephan Gerhold <stephan.gerhold@kernkonzept.com>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Zhang Rui <rui.zhang@intel.com>
Subject: [PATCH v2 0/7] thermal: Fix 7 remaining critical and high bugs across thermal drivers
Date: Tue,  8 Dec 2026 13:39:01 +0000
Message-ID: <20261208134006.225299-1-lee@kernel.org>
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

v1 => v2:
 - Rebase onto thermal/linux-next
 - Drop 3 patches already applied (intel_hfi alloc_pages_exact byte size, int3400, tmon)
 - Rework intel_hfi to keep info->hfi_instance linked for DPTI recovery and publish hdr with release/acquire semantics
 - Track thermal zone mode in imx91_thermal and return -EAGAIN when disabled
 - Collect Reviewed-by and Tested-by tags

Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
Cc: "Matti Lehtimäki" <matti.lehtimaki@gmail.com>
Cc: "Niklas Söderlund" <niklas.soderlund@ragnatech.se>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Amit Kucheria <amitk@kernel.org>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Aubrey Li <aubrey.li@linux.intel.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Eduardo Valentin <edubezval@gmail.com>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: imx@lists.linux.dev
Cc: Jez Ng <jez@sfcompute.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Len Brown <len.brown@intel.com>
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
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: Priyansh Jain <priyansh.jain@oss.qualcomm.com>
Cc: Rajendra Nayak <quic_rjendra@quicinc.com>
Cc: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: Shawn Guo <shawn.guo@linaro.org>
Cc: Stephan Gerhold <stephan.gerhold@kernkonzept.com>
Cc: Thara Gopinath <thara.gopinath@gmail.com>
Cc: Zhang Rui <rui.zhang@intel.com>

Lee Jones (7):
  thermal: intel: hfi: Guard against uninitialised hfi_instance on
    allocation failure
  thermal/drivers/qcom/tsens-v1: Validate sensor count before legacy
    calibration
  thermal/drivers/qcom/tsens: Bound sensor initialisation by num_sensors
  thermal/drivers/qcom/tsens: Drop __init from ops init callbacks
  thermal/drivers/rcar: Free IRQs before cancelling delayed work on
    remove
  thermal/drivers/imx91: Use pm_runtime_resume_and_get() in
    imx91_tmu_change_mode()
  thermal/drivers/imx91: Return -EAGAIN when disabled and hold runtime
    PM in imx91_tmu_get_temp()

 drivers/thermal/imx91_thermal.c        | 16 +++++-
 drivers/thermal/intel/intel_hfi.c      | 22 +++++---
 drivers/thermal/qcom/tsens-v0_1.c      | 73 ++++++++++----------------
 drivers/thermal/qcom/tsens-v1.c        | 60 ++++++++-------------
 drivers/thermal/qcom/tsens-v2.c        |  2 +-
 drivers/thermal/qcom/tsens.c           |  2 +-
 drivers/thermal/renesas/rcar_thermal.c | 18 ++++++-
 7 files changed, 99 insertions(+), 94 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


