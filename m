Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF41E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 07:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GT5bcHAT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbAQxXJZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uOnDNlo7T+OxlTHLB+RPEV/1iv5XdqbW3SbeR40D+iU=; b=GT5bcHAT/pffUn
	gwgoH1bPed9SUh9jY08tnGBSNg8XK8DsWBT85MqigKhceiRkTCbYgO3p2FgYjyHMIy5b/XjJVfypo
	VrpuW4tXKiUUHAnHg2j1me8/d2zjgkgP/LO0hNYcEnjwxduni86rwPS9TeWJnviwuu31fzEkyXyor
	I1hggPv82VxHRyPsJFrvSX59Si/Ad0y6nnvSAqTs4psf8uBhBBolpbfSXNNQVIS3GGTl1QOhuc139
	RBJfN+iRWbBu6Uw8Fx5R+iE1d0Y1pSaMZmpf3p2uBruszUmjvjqd17aFeHUGob6DJkxP6PxZ51Uq4
	H4bRJijPb8izUK8/m16Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5Vo-00000001nD6-39z7;
	Mon, 28 Dec 2026 07:51:20 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5Vn-00000001nCw-2JpW;
	Mon, 28 Dec 2026 07:51:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E09234124A;
	Mon, 28 Dec 2026 07:51:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C326B1F000D9;
	Mon, 28 Dec 2026 07:51:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798444278;
	bh=uOnDNlo7T+OxlTHLB+RPEV/1iv5XdqbW3SbeR40D+iU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=KbAQxXJZjhCZ8bdtF6kzZ2QRwDO+4o3Lk0k8pHP1QoCAK30MfrnWNWN8Vr8gIfBod
	 4AR4dqes1iziDirV8/OF5I+r8HbmGzFM1272XIQXsNn/iw50v9ZIIGZlGeL2rQ+6la
	 mVOtGZeYPXcj/WGOYODvP3BqzD42FTQlF9P0qMdjP2gugbLICPLfRzX8I+BLiN+xJa
	 DdUTh72L7/oGFC93I2iaevBLWmNHdbhfY30BtAJIUnIrNek+Wn/p6GTHt2LDrIOYAJ
	 lTlpnG95uIlMBd2Ro7awF9NxK6p9QL1mGQtLKzgtXBVA3wgzMOuUR9T/MsgPskxoi0
	 G5TRycN8AJ72w==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 01/15] scsi: ufs: dt-bindings: allow multiple
 interrupts
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, google-soc@lists.linux.dev, 
 linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>, 
 Ajay Neeli <ajay.neeli@amd.com>, Heiko Stuebner <heiko@sntech.de>, 
 Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, Jan Kotas <jank@cadence.com>, 
 Li Wei <liwei213@huawei.com>, Peter Wang <peter.wang@mediatek.com>, 
 Chaotian Jing <chaotian.jing@mediatek.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, Zhe Wang <zhe.wang1@unisoc.com>, 
 Avri Altman <avri.altman@sandisk.com>, linux-rockchip@lists.infradead.org, 
 Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261226-blazer-ufs-v1-1-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
 <20261226-blazer-ufs-v1-1-b40144510d55@linaro.org>
Date: Mon, 28 Dec 2026 08:51:13 +0100
Message-Id: <179844427352.57310.7410286736607132891.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-26 08:18 +0000, André Draszik wrote:
> ufs-common.yaml caps interrupts at maxItems: 1, which rejects UFS 4.0
> controllers that wire dedicated per-queue MCQ completion interrupt lines
> in addition to the main UFSHCI interrupt.
> 
> Relax interrupts in ufs-common.yaml to minItems: 1 and maxItems: 33
> (one main UFSHCI interrupt plus up to 32 MCQ interrupt aggregation group
> lines, matching the 5-bit CQxCFG.IAG field). Add explicit interrupts:
> maxItems: 1 constraints to the existing UFS bindings that relied on
> ufs-common.yaml so their validation remains unchanged.
> 
> Cc: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
> Cc: Ajay Neeli <ajay.neeli@amd.com>
> Cc: Heiko Stuebner <heiko@sntech.de>
> Cc: Orson Zhai <orsonzhai@gmail.com>
> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
> Cc: Chunyan Zhang <zhang.lyra@gmail.com>
> Cc: Jan Kotas <jank@cadence.com>
> Cc: Li Wei <liwei213@huawei.com>
> Cc: Peter Wang <peter.wang@mediatek.com>
> Cc: Chaotian Jing <chaotian.jing@mediatek.com>
> Cc: Bjorn Andersson <andersson@kernel.org>
> Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
> Cc: Shawn Lin <shawn.lin@rock-chips.com>
> Cc: Zhe Wang <zhe.wang1@unisoc.com>
> Cc: Avri Altman <avri.altman@sandisk.com>
> Cc: linux-rockchip@lists.infradead.org
> Cc: Manivannan Sadhasivam <mani@kernel.org>
> Cc: linux-arm-msm@vger.kernel.org

Please drop the autogenerated scripts/get_maintainer.pl CC-entries from
commit msg. There is no single need to store automated output of
get_maintainers.pl in the git log. It can be easily re-created at any
given time, thus its presence in the git history is redundant and
obfuscates the log.

If you need it for your own patch management purposes, keep it under the
--- separator.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

