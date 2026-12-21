Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B58606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=udCBKwwg;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TnXfI0jr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c0aA8nBP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lxLdPV863W2MO29+T2BTv0+OIxo2LmjTHFjefE8qDrE=; b=udCBKwwgsAMduWfRNie3z7++d/
	mlpHcXK3gvg2gcZqvYDx3j6fMlfsLaDKiplwiZ+AiYrLMmiFbNQjDtdyTqGMo+XrKjXtI6wTu1WsN
	wzqs9I3k+WfRxJVQXl49TVMedR2dmjK/ftsooO6tEy8503vWUkN7Geh1BlJ/zdrw9ywTnpmrTT3ui
	ZGSkt7Kqpz7r51beoGYJp93d4+kb1/lvZoEN1+Srv7pm1II5lJuiFNdgsDavmYFjiEuul5A5TLVVN
	+jw5Sk6TGIR6oKsx/tlQPvuRgEZ0mTVBKpqVN14vlb1bXFm445jU+oicEtbTN5iG8VSWfNfHgdzlq
	vRj0g/TQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdCA-00000008474-0TiZ;
	Mon, 21 Dec 2026 13:12:54 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdC7-0000000846e-1fPq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 13:12:53 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV64a3464423
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 13:12:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=lxLdPV863W2MO29+T2BTv0+OIxo2LmjTHFj
	efE8qDrE=; b=TnXfI0jr9Y8eGXG3AD+k4fu+43uBCvairtBAW3NzFptkFqB1enj
	iYowtJjx3iFcHJcfzRYyMauFiTTwjJz44mkjj2SWEBtitenCLPa0cDM/1GyvLdfv
	Nk9PCtT4N5TqpUtNlCBmZjHIyS2TGXzfe4HrK50DfaTAWJ/3fqLJEpVFe9CbNkJp
	pgl+6Z5uvy/V7IaHIwMks+40/9LGAhr6DKC8AXOs6NMcEicXWbmhEispAUq6qrrx
	j/ZussXbRvE/a0W1CWCwG6NKVZ9nKsNBbMVe6MghhusN5xH8wDaETo6CITDn71ah
	Q6uwvbxm8i+5xi821/iRU259ZLpWhwhYsng==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wygc9d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 13:12:49 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f1cec8a50eso2527443e0c.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 05:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797858768; x=1798463568; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lxLdPV863W2MO29+T2BTv0+OIxo2LmjTHFjefE8qDrE=;
        b=c0aA8nBPQp+lHSVmazDAqn8J4eFjuCyErYB6IacCZKxYIYM1Bp0SN1N7g5AC4CNBiQ
         sPSf2zwood6al7+y7NkOQXLpez7B9Uzlb5B+JU0+fbxC+S+w2FNVV/opsV/9vB4AucDJ
         RWJV/CFeGH3l98czfplR7HkZNY9acNy8xKlvIkjCl2ZT/olqiV2YHwn8LM2O/QlY7vOH
         wtqGsrIXjCecwA8KZc2xiPmpCMuIUw4smFLqdTw/DnCIRNedIcj1t5pTNnkWPJqZsk8e
         n2VWZThSJ88KyZXprz9UsVPK6dTH4xAfnPT7Af6D1dVN5cQq2RBzFuQdlRSiGFHc8AKE
         NFAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858768; x=1798463568;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxLdPV863W2MO29+T2BTv0+OIxo2LmjTHFjefE8qDrE=;
        b=b1SQ7dFlQdzvWsjiqquGshuCttdMh7Xu7UcKl8UsFsp39C5xl7ukm3Ghv3MLMvuVuG
         u7s/dM6SAc9LDHBmSIk9OpWaHQWZxcx5q3kzQZs25HYv7z/Z1vkdongnnRw0db9oEeeH
         beg54VFJXC1y8EtTNaSiR1+P6VLbUEzaAOkCv14CnL8vDXEvBVHzrzAs0/RaxI1/jg6I
         c0Q1QVCstsKR/h17AwhkYDa4/NQ6PYeFRU7ofg4qnjEcAvcBU7t4TWIU88HhrF9Jbc3h
         1WFqam/wdEAhuEwM0UDjyvQ1brXdy1OK5Veu+i7hWbJSGqgPn4w9dCm/DR55n8zztU7m
         zPTA==
X-Forwarded-Encrypted: i=1; AL+hErEOO2ukOIL8lQTs5M465HBmrumSQkQ+7nY+kKVV79fEZKrcPgHP0LOTuT2HwXQ9O3HWHS0fWRzJ/GMnjh4cUPKm@lists.infradead.org
X-Gm-Message-State: AB4q+uGIeyy0LcEG/l5IiaUmZhsgxZoeOoW3oSpxy/ZQT/DNUaMewRd0
	WjOq6XsLlmJhat2jW/ftQmO7xwN9bmnwRAqVrn0iocfYHDFAMBJeIYO679GRbaNerl+VHeeDF+C
	bRMFL/4rnFeLwVXXySZPT+A2PPk1CrWKQ5OWsYWsy1u4qFz2mTBARyAM0ROGebBm1RT0YcoKiP5
	nEgQ==
X-Gm-Gg: AZFdTZczC+/gjuXQsS6zhDCLZcWE780WMv9r1nNFgPbWLyaMoLY0VNmbtdWGg2AukbS
	ok0xSdwQfS5dYtPK29Ny4tmmYwCgChZjObgSFZdxNZNG5AyByFDxDS1DaT7UFmTbbJYMhXJtMsE
	vLnJOUO1PhQeHJ2GpEBB5Q+mJXNHCwCiPf4BIAAvOV+ljmccA4ErKM4EhIXL2eAA3AwHF3K2WVJ
	AJE41Qwgk+s41qphS0eSw4oPvOQZDkoM6Xg5Y8jBz6LfeLNcarfBmbG1Ak9fMkd/4ap5r/xDdPg
	n7bZuaZGYZKpOYDiXxMFKJ/2HDhENOcnzrDmLMEIEpiThFdGXwGf87DBXYYzVNwk9vU9wssA9J6
	dhJKJ3jToUEUxGmKXmt8rS+4vBb25fpCuf0vbg3xjkvPpuygZa44YBe5a+02+uS2Tlfa3WcvWqZ
	YD26lqybHGj/JKMez50idOOys6olqIM1jVJKYAwTmRaQ==
X-Received: by 2002:a05:6122:e22a:b0:5f0:464f:32dd with SMTP id 71dfb90a1353d-5f1d9f308ffmr2278858e0c.15.1797858768321;
        Mon, 21 Dec 2026 05:12:48 -0800 (PST)
X-Received: by 2002:a05:6122:e22a:b0:5f0:464f:32dd with SMTP id 71dfb90a1353d-5f1d9f308ffmr2278827e0c.15.1797858767819;
        Mon, 21 Dec 2026 05:12:47 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm170230066b.63.2026.12.21.05.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:12:46 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Linus <torvalds@linux-foundation.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Cc: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] pmdomain updates for v7.5
Date: Mon, 21 Dec 2026 14:12:44 +0100
Message-ID: <20261221131245.341128-1-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX+7JnvibmrTJH
 Z6gQYaLNlt13B1/BJaYTHuEHXXrhTMO9MXtlS8MM97xf7UoG+0K17WhenEk79BUGVs1PqVfWJfw
 bXSTyLMLl/5/El/EeEZbr5hxyZPew/A=
X-Proofpoint-GUID: Z7TJYXzR8fkBT5Ekhx27MqChl6x1bgoF
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b2925d1 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=JvJoRe0hyDdSxZhasKUA:9 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX31/uiURa3d07
 aInaRZx6AeM0K/g9K5BbYrhPYR0FhgsN/TOfXIot4fyzistaS9w44WhqAQdjC2Mjn9Z1EXaKJOb
 OqH3pvGCvtidvyJbZmLpEGZugt2jXvdLhUADqCjYjaf/kvsHp0is2MuMBG2v7ddY2J9WDJz8r8t
 K/aFAUclx4Qz90q9LbTBy+OlU+5Jid+YtCIvqu48aKQ+rV8v6bWw5dIFdIcA8ktqUErYl7eEnDD
 g/nnOALuN2o3whK6SU3E29RjXnGSB3mxm23BlQO5txlXkIcGnM72NBWojNIPCXsJm+uxS/nUonr
 0oDxP/n2+gIvKXb8nI3OmuJWNE04ticNajgC/s2kHE+N3yGooMIu84w2v0Vo1NegR5vLmqEWNtO
 ac1KV9QyYEclBHddvPduwJfBtWKIBungq8FxR4v8sguzwHA2fm/1Yt0sygmxPzxHliHeEU7c8F9
 fSCPETMiuuNu8+i3THw==
X-Proofpoint-ORIG-GUID: Z7TJYXzR8fkBT5Ekhx27MqChl6x1bgoF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_051251_555670_49A70D8F 
X-CRM114-Status: GOOD (  21.12  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-25.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

Here's the pull-request with the pmdomain updates for v7.5. Details about the
highlights are as usual found in the signed tag.

Please note that there are a few changes for the reset subsystem part of this
pull-request as well, due to dependencies to power domain providers. No
conflicts have been reported.

Please pull this in!

Kind regards
Ulf Hansson


The following changes since commit b04f713a9e00297db9f43b9714a3e5f9789d0033:

  pmdomain: mediatek: mfg: Handle MT8196 EB clock enable errors (2026-12-14 12:00:21 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/linux-pm.git tags/pmdomain-v7.5

for you to fetch changes up to df8979f53af17d5c2e3eaeda8c751cef78ef0f87:

  pmdomain: Pass genpdspec to .attach_dev() callback (2026-12-17 12:33:14 +0100)

----------------------------------------------------------------
pmdomain core:
 - Add tracepoints for domain state changes
 - Improve genpd_get_from_provider() and export it
 - Let the ->attach_dev() callback use the genpdspec

pmdomain providers:
 - Various minor improvements for ->remove(), error paths and to logs
 - amlogic: Fix power up of all SM1 NNA memory for meson-ee-pwrc
 - imx: Fix support for domains powered on by the bootloader for imx8m/gpcv2
 - imx: Fix system suspend/resume order for imx8m
 - mediatek: Add support for MT7629 power domains
 - mediatek: Add support for MT8196 Ethernet power domains
 - qcom: Add support for RPMh power domains for Seca and Halliday
 - qcom: Don't clamp the vote for the NSP rail before sync_state for rpmhpd
 - renesas: Add SCMI remapping support for r8a78000
 - rockchip: Enable support for wakeup sources for RK3568
 - rockchip: Fix power on for RK3576 NPUTOP/VOP power domains
 - spacemit: Add support for power domains for the SpacemiT K1/K3 SoC
 - st: Control DB8500 EPODs from the power domains for ux500

reset core:
 - Add reset_control_get_from_provider_exclusive()

----------------------------------------------------------------
Abel Vesa (1):
      pmdomain: core: Add tracepoints for domain state changes

Arnaud Ferraris (2):
      dt-bindings: power: Add IDs for MediaTek MT8196 Ethernet domains
      pmdomain: mediatek: Add support for MT8196 Ethernet domains

Arun Iyengar (3):
      pmdomain: rockchip: keep the pm_qos regmap error code
      pmdomain: rockchip: use dev_err_probe() in the probe path
      pmdomain: rockchip: report domain errors where they happen

Bartosz Golaszewski (2):
      dt-bindings: power: qcom,rpmpd: document the RPMh power domains for Seca
      pmdomain: qcom: rpmhpd: add RPMh power domains for Seca

Chuanhong Guo (1):
      pmdomain: mediatek: scpsys: add MT7629 support

Coia Prant (1):
      pmdomain: rockchip: mark PD_PIPE as active wakeup on RK3568

Daniel Drake (1):
      pmdomain: amlogic: meson-ee-pwrc: Power up all SM1 NNA memory

Dario Binacchi (3):
      pmdomain: imx: gpcv2: Keep the domains left on by the bootloader
      pmdomain: imx8m-blk-ctrl: Keep the domains left on by the bootloader
      pmdomain: imx8m-blk-ctrl: Hold boot-on domain clocks until sync_state

Dong Aisheng (1):
      pmdomain: imx: scu-pd: Drop unused IMX_SC_R_MLB_0 domain

Geert Uytterhoeven (13):
      pmdomain: Make genpd_get_from_provider() always return on first match
      pmdomain: ti: omap_prm: Use pm_clk_no_clocks()
      pmdomain: ti: omap_prm: Remove dummy generic_pm_domain_data handling
      pmdomain: core: Remove unused generic_pm_domain_data.data
      reset: Extract __reset_control_get_from_provider()
      reset: Add reset_control_get_from_provider_exclusive()
      pmdomain: Make genpd_get_from_provider() return -EPROBE_DEFER
      pmdomain: Make genpd_get_from_provider() public
      pmdomain: renesas: r8a78000: Drop MDLC name comment
      pmdomain: renesas: r8a78000: Replace sentinel by explicit ID map size
      pmdomain: renesas: r8a78000: Shrink IDs to 16 bits
      pmdomain: renesas: r8a78000: Add SCMI remapping support
      pmdomain: Pass genpdspec to .attach_dev() callback

Jiaxing Hu (2):
      pmdomain: rockchip: manage the RK3576 NPU domain supply
      pmdomain: rockchip: settle RK3576 NPUTOP and VOP after power-on

Jingyi Sun (1):
      pmdomain: qcom: cpr: avoid 32-bit overflow in cpr_interpolate()

Julien Stephan (2):
      pmdomain: mediatek: mt8365: fix defines
      pmdomain: mediatek: mt8365: add missing define

Linus Walleij (2):
      pmdomain: st: ux500: Implement more power domains
      pmdomain: st: ux500: Control DB8500 EPODs

Loic Poulain (1):
      cpuidle: psci: Do not log probe deferral as an error

Ronald Claveau (1):
      pmdomain: amlogic: meson-ee-pwrc: power up memories for boot-enabled domains

Shawn Guo (1):
      pmdomain: qcom: rpmhpd: Don't clamp nsp before sync_state

Stanislav Aleksandrov (1):
      dt-bindings: power: qcom,rpmpd: document the Halliday RPMh Power Domains

Tian Xuechen (2):
      pmdomain: amlogic: Tear down EE domains and their OF provider
      pmdomain: amlogic: Tear down secure domains and their OF provider

Ulf Hansson (2):
      pmdomain: Merge branch dt into next
      pmdomain: Merge branch fixes into next

Vitor Soares (1):
      pmdomain: imx8m-blk-ctrl: fix suspend/resume order

Yao Zi (1):
      pmdomain: rockchip: Don't log when of_clk_get() fails with -EPROBE_DEFER

Yiwei Lin (1):
      pmdomain: imx: imx8m-blk-ctrl: Fix runtime PM usage counter leak

Yixun Lan (3):
      dt-bindings: power: spacemit: Add power domain controller IDs
      pmdomain: spacemit: Add power domain driver
      pmdomain: spacemit: Suppress driver bind interface

 .../devicetree/bindings/power/qcom,rpmpd.yaml      |   5 +
 arch/arm/mach-ux500/Kconfig                        |   2 +-
 drivers/clk/davinci/psc.c                          |   3 +-
 drivers/clk/renesas/clk-mstp.c                     |   3 +-
 drivers/clk/renesas/r9a06g032-clocks.c             |   3 +-
 drivers/clk/renesas/renesas-cpg-mssr.c             |   3 +-
 drivers/clk/renesas/rzg2l-cpg.c                    |   4 +-
 drivers/clk/renesas/rzv2h-cpg.c                    |   4 +-
 drivers/cpuidle/cpuidle-psci-domain.c              |   3 +-
 drivers/pmdomain/Kconfig                           |   1 +
 drivers/pmdomain/Makefile                          |   1 +
 drivers/pmdomain/amlogic/meson-ee-pwrc.c           |  37 +-
 drivers/pmdomain/amlogic/meson-secure-pwrc.c       |  36 +-
 drivers/pmdomain/arm/scmi_perf_domain.c            |   3 +-
 drivers/pmdomain/core.c                            |  74 +--
 drivers/pmdomain/imx/gpcv2.c                       |  77 +++-
 drivers/pmdomain/imx/imx8m-blk-ctrl.c              | 191 +++++++-
 drivers/pmdomain/imx/scu-pd.c                      |   1 -
 drivers/pmdomain/mediatek/mt8196-pm-domains.h      |  58 +++
 drivers/pmdomain/mediatek/mt8365-pm-domains.h      |  11 +-
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c       |   3 +-
 drivers/pmdomain/mediatek/mtk-scpsys.c             |  14 +
 drivers/pmdomain/qcom/cpr.c                        |   7 +-
 drivers/pmdomain/qcom/rpmhpd.c                     |  26 +-
 drivers/pmdomain/renesas/r8a78000-mdlc.c           | 498 ++++++++++++++++++---
 drivers/pmdomain/rockchip/pm-domains.c             | 178 ++++----
 drivers/pmdomain/spacemit/Kconfig                  |  21 +
 drivers/pmdomain/spacemit/Makefile                 |   1 +
 drivers/pmdomain/spacemit/spacemit-pm-domains.c    | 425 ++++++++++++++++++
 drivers/pmdomain/st/ste-ux500-pm-domain.c          | 269 +++++++++--
 drivers/pmdomain/ti/omap_prm.c                     |  39 +-
 drivers/pmdomain/xilinx/zynqmp-pm-domains.c        |   4 +-
 drivers/reset/core.c                               | 115 +++--
 include/dt-bindings/power/mediatek,mt8196-power.h  |   3 +
 include/dt-bindings/power/spacemit,k1-power.h      |  14 +
 include/dt-bindings/power/spacemit,k3-power.h      |  12 +
 include/linux/clk/renesas.h                        |   7 +-
 include/linux/pm_domain.h                          |  11 +-
 include/linux/reset.h                              |   8 +
 include/linux/soc/mediatek/infracfg.h              |  21 +-
 include/trace/events/genpd.h                       |  85 ++++
 41 files changed, 1933 insertions(+), 348 deletions(-)
 create mode 100644 drivers/pmdomain/spacemit/Kconfig
 create mode 100644 drivers/pmdomain/spacemit/Makefile
 create mode 100644 drivers/pmdomain/spacemit/spacemit-pm-domains.c
 create mode 100644 include/dt-bindings/power/spacemit,k1-power.h
 create mode 100644 include/dt-bindings/power/spacemit,k3-power.h
 create mode 100644 include/trace/events/genpd.h

