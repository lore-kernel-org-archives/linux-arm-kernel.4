Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E2A5606A335
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4sSEtXAG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b85JzDXR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=f6h4sSesXScXaSMermhQ7MT2sr0Sfnq+CAx96g7rptE=; b=4sSEtXAGAvmvzs0O5kMmitWwUg
	vIFZimLrJImE3/4wVVGdWp7FWeqoWUukxLtVbJEp2bu2jBbCfZFoIap9DqmdM1JcmgzplXaoE8J5z
	7BafAukYnyhRucXsiVYjxnbFfCgNKPynKt0dCdmeDE3ihtGOZxchb4i0lyWBa4YGIuTWUpkkAYdYa
	LFI3Ayb0h1OmoTsWwnELfHZS1kgXYP8ZgWpNCr+Ji1m6Emaik9HV1XlXfo/IgSE2Oy1rD4pDOmTLV
	CmrihzM3lz7dqM12jCPZYF/gVyTnD5GjK1cWfVKB1evS4Vp0Tgg3LdH5N3V1VuVShBTDijdnWDvT4
	SoR1IsJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCu5-0000000Fs5S-1pWZ;
	Thu, 03 Dec 2026 19:55:41 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCu2-0000000Fs58-3ebe
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:55:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EAB0B416FB;
	Thu,  3 Dec 2026 19:55:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 741F71F000C2;
	Thu,  3 Dec 2026 19:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327737;
	bh=f6h4sSesXScXaSMermhQ7MT2sr0Sfnq+CAx96g7rptE=;
	h=From:To:Cc:Subject:Date;
	b=b85JzDXRjMu3NNoAI3Wo4hlCEL94zkP5m5TrvqRlupMVZgVjaOdlwtePML8tMLlhK
	 iaF7jMvLZMfH5wg1aBWeZEvos8FNCU5YAMd1U/CTnxoIV29vSnZFiSYMHceW09zmVk
	 IQUGwiOpf6USI/Uz6C+aQGITWxWBH6ZxSiuPNKF3Nu5LuFJE9LmG+8Z3TkiqzfDXkk
	 l9Ynm/kWxlM2pj4fLM0M7IOQW9EY4QmhfajIbvKQ2rgCLdA/b2RiDKfo33T0gd9EJe
	 Jvv2B54fedTFU2wCB5TqNBMxAJx/cPeVcc0ZmMEATFjkxVvgVtYgtfKn6P+pXzJvGQ
	 4H9WEx10CVY8Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Aubrey Li <aubrey.li@linux.intel.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Eduardo Valentin <edubezval@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	imx@lists.linux.dev,
	Jacob Pan <jacob.jun.pan@linux.intel.com>,
	Jez Ng <jez@sfcompute.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Len Brown <len.brown@intel.com>,
	Lina Iyer <lina.iyer@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Lukasz Luba <lukasz.luba@arm.com>,
	Magnus Damm <magnus.damm@gmail.com>,
	Matthew Garrett <mjg59@google.com>,
	Neil Horman <nhorman@tuxdriver.com>,
	Peng Fan <peng.fan@nxp.com>,
	Pengfei Li <pengfei.li_1@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
	Rajendra Nayak <quic_rjendra@quicinc.com>,
	Ricardo Neri <ricardo.neri-calderon@linux.intel.com>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Zhang Rui <rui.zhang@intel.com>
Subject: [PATCH 00/10] thermal: Fix Critical and High issues reported by Sashiko
Date: Thu,  3 Dec 2026 19:54:11 +0000
Message-ID: <20261203195529.3063246-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

Cc: "Niklas Söderlund" <niklas.soderlund@ragnatech.se>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Amit Kucheria <amitk@kernel.org>
Cc: Aubrey Li <aubrey.li@linux.intel.com>
Cc: Bjorn Andersson <andersson@kernel.org>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Eduardo Valentin <edubezval@gmail.com>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: imx@lists.linux.dev
Cc: Jacob Pan <jacob.jun.pan@linux.intel.com>
Cc: Jez Ng <jez@sfcompute.com>
Cc: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Len Brown <len.brown@intel.com>
Cc: Lina Iyer <lina.iyer@linaro.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-pm@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org
Cc: Lukasz Luba <lukasz.luba@arm.com>
Cc: Magnus Damm <magnus.damm@gmail.com>
Cc: Matthew Garrett <mjg59@google.com>
Cc: Neil Horman <nhorman@tuxdriver.com>
Cc: Peng Fan <peng.fan@nxp.com>
Cc: Pengfei Li <pengfei.li_1@nxp.com>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: Priyansh Jain <priyansh.jain@oss.qualcomm.com>
Cc: Rajendra Nayak <quic_rjendra@quicinc.com>
Cc: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
Cc: Rob Herring <robh@kernel.org>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: Thara Gopinath <thara.gopinath@gmail.com>
Cc: Zhang Rui <rui.zhang@intel.com>

Lee Jones (10):
  thermal: intel: hfi: Pass byte size to alloc_pages_exact() and
    free_pages_exact()
  thermal: intel: hfi: Publish hfi_instance only after successful
    initialisation
  thermal: int3400: Clean up ODVP attributes after unregistering thermal
    zone
  thermal/drivers/qcom/tsens-v1: Validate sensor count before legacy
    calibration
  thermal/drivers/qcom/tsens: Bound sensor initialisation by num_sensors
  thermal/drivers/rcar: Free IRQs before cancelling delayed work on
    remove
  thermal/drivers/imx91: Acquire runtime PM reference in
    imx91_tmu_get_temp()
  tools/thermal/tmon: Open log file with O_NOFOLLOW before validating
    and truncating
  thermal/drivers/qcom/tsens: Drop __init from ops init callbacks
  thermal/drivers/imx91: Use pm_runtime_resume_and_get() in
    imx91_tmu_change_mode()

 drivers/thermal/imx91_thermal.c               |  9 ++-
 .../intel/int340x_thermal/int3400_thermal.c   |  3 +-
 drivers/thermal/intel/intel_hfi.c             | 15 ++--
 drivers/thermal/qcom/tsens-v0_1.c             | 73 ++++++++-----------
 drivers/thermal/qcom/tsens-v1.c               | 60 ++++++---------
 drivers/thermal/qcom/tsens-v2.c               |  2 +-
 drivers/thermal/qcom/tsens.c                  |  2 +-
 drivers/thermal/renesas/rcar_thermal.c        | 18 ++++-
 tools/thermal/tmon/tmon.c                     | 36 ++++++---
 9 files changed, 110 insertions(+), 108 deletions(-)

-- 
2.56.1.911.g883d8bcb20-goog


