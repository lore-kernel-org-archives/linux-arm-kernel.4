Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12AB606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ryiz8VyL;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hvhiHATB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OAYrTq2r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:MIME-Version:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=H2zMEJGyN7OPc42NfPomAIpgjk0ebl/QY5sUL0GO2XU=; b=Ryiz8VyLoIrfRi4e6KSdTMwPov
	cHCAOSoHYKm1qwUqs2UGG53oAimyVdt+5/Kv8ZgxSesBLYQXu32DqYM1SW9PtVSfpA7pdcGBoibU6
	xBge+lkdYR4qU98At8jRP5TfqXRsVd6DDnA4cP4ypE2UhT5B6jmk9x6KdOIsOSJGrPWIBncHWtUXy
	iD5xH5m+yLaqxyhm/5mlpvYFXq3SfO2weTo5dmxU9MQYZriJQL+l6LEYw6WBKM3BUS+ygEb4RvZNT
	i1DjT5LEpDCeosbU0bhoK09JIF0b6vF7MTdSM3U5Gd5NHc+lrPCDBXQ0oYsOg8iwoKjubpLHVPv28
	t2To7l5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQ5u-00000008cNf-48tg;
	Tue, 01 Dec 2026 15:48:38 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQ5s-00000008cNA-2GOJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:48:37 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6iFF085422
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:48:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=H2zMEJGyN7OPc42NfPomAI
	pgjk0ebl/QY5sUL0GO2XU=; b=hvhiHATBAY+z5Bg/9sHYDnpi+KTKySi+IFsLKp
	4Bg5RbC56+1ncqx0NZ6Zkyp/C3xgxI/0cl2h6sE+BadEHGuxq3UGwFRUUiSrsfly
	ek14uynvgFU+AIUNHJ7Q84a6MK9X+eKWeaHAerbt35pNPTYctGczpX52rIaqV+6B
	uh3vGlZIih0UtooCoDCiA9vN1RDXmjZNhuipBxRoo3g+swP9QuAXX+v0hEDeaSI5
	Nocg638gmqiSSllusFzqRg86gIHJLI4r37qu5dhKvfZR9PkL5ylkUWnncO02Zocs
	N3xaVQuE6/+WUsWL0e6dTyaB3cLkaNowiFiDpQePKq2zN4gQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw795d8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:48:35 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2ed08904845so155457895ad.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:48:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796140114; cv=none;
        d=google.com; s=arc-20260327;
        b=VYWeQoqc0/ARmP6sj+QsJOm7UCEqDxppTzaYtbFm0fZKUyZyPDafkUQ1YhBAyZdksL
         n1pHNQoI/h5cMEgo9edSdMCcYncSAR/XS0woJfd7DJ5upZqN4/UwnyDZUFbPzg+WkDwO
         o4Nr8YZwOqFf5sAL5Rx+h0tAPP7r+ig8HlbklRufykmgK6QZDHGd6ec9YqqJJucwldJN
         FOaeAgKSDOYa2n3yDUzNp++rNOofeAonUD1bE8Gp5XrN+p4GnTJXnbPMdHhu1uRpIKHK
         CzBc7jk+a7a3TWl98ddSu8Sa0DsdkXL32fLpI4IMbmKIVCQg2KWfQELTGNRuYnEqOuqh
         RETA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=H2zMEJGyN7OPc42NfPomAIpgjk0ebl/QY5sUL0GO2XU=;
        fh=ZrpVsP2jskJpGfkZx8QGVulhkxxmB1LSFjHdx32pcv0=;
        b=P0TAAPoifmSHBlnTB4C9TgI7l1f7s4BqHNihl97b7/c6vfCtuz3juI81git9VKC4m0
         17VsYdPxkkbdebVDC0ucY3uJndqTBld5e6idfAZY6ICWFEft3N6/ZQAk1hYSu5KOcY1M
         ZC42w+/TthnRk1G4pX7epElQvOY07C1Ca9I7F+52nLZ9p/hiVZHXLKt3K5Zd1+znlrgL
         msP0uAk0pBlFWuoNQGv5LbjAgA/N6fG9egQiOQirqp5U0dOKQrVDQio5n7oXxHsqqHdA
         ttzrER41tLq4JHof2aVDcVKqgDAM4CIHe0ImczMhjx2qrBvjcAnoX8BCElWG6TV0w9H4
         AYdA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140114; x=1796744914; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H2zMEJGyN7OPc42NfPomAIpgjk0ebl/QY5sUL0GO2XU=;
        b=OAYrTq2r11YngMJFlteK4oANEr67VKJJF6N0Pr910YzQ+WbJLCUIgN+ZAap2NlR1+w
         wCOedLiakQkVmdG0V0Xf1uQFKpF++IXpGwr9IYDnJetJ0uuvJ9Nnys4/c3Uu7/+y/BqE
         HowKbo47TQiOH0XmfkL0I6CZXkw+5yTTLyY5S8cQTotnB75Eq5gLs9VTSkxuehzHLdbv
         3YJd/iZ/yaGmS+SAfG4/POsYFSA4ZrH5oQR5zwIs/iXIrZUlYZFYIZW0uMpJwAHXHdBc
         zn/45aF+PKFBOB4p8E9OU6EJb2o4DMR3Er+e1rx+md0esHmsCysF83xy81Gokh9mPpIg
         40mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140114; x=1796744914;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=H2zMEJGyN7OPc42NfPomAIpgjk0ebl/QY5sUL0GO2XU=;
        b=CSftMuvLp9P1/qVKhQuh0eazHlGdpBPUMoYdMiVlu9iHkS5nNcVmmTDZpQW5S7LRxV
         3mHOQzsFVzvVFyVK3DVr1sfeagIH3j48r50K0wQYz9OBCx9Iih4f5ceJz/oRiAbgk7V8
         XKGWimWrNqeciV6QBXfMRPoLjokhMGS6CAptAxQ3lu8H4pOhcgnw4cHclbs0KxbGVMvV
         KyAYnpCXBeqh+bLqGjO0HMVhSPsPYGpaTS2pVWt5B/u0znXEHjvGnCwcRIaSN6Vyk2OH
         2Hsmi1Sn0IDvC2V+bRWxO3yfxO22hOd+H3XzTZo8bky8A/+FGCAysg7yg+MWAdUVz/Wt
         eNeQ==
X-Forwarded-Encrypted: i=1; AL+hErEBVK2y6oRVzsjntxP0fu8b4k3GglmwfhuIzxv35wzYSPo+T10jHjPPTh0Ee9lZh9GojVKHhFkxUmD+XQH4SrXb@lists.infradead.org
X-Gm-Message-State: APuU4Z+xdZAsyn/rS75meJqbQRkgVTx5LbWV30CLXlfx6R7vCezUcFkW
	fsc0ABXwf+N1+hsSfy9NRyZtyiutr0mwE23Ja7larPaUZUmC0N9zTwPI3ViyzbO/B0ZJiiCqteD
	h2Slpm1akWTKWxL6dEpy4WeQYx9QIimpVdu7GiLGCIrpoYxZbW0h7MrP7hXcuIjuPU2X62ri2IS
	Oh1lpDq3dGm8X8m3ulf7Rkhe9mlEFAS/yg1kEbjFtEwm0QTkPWZyfC
X-Gm-Gg: AZFdTZeYSWl5qYO3S2uOswcoQcfZBYljam+01+cC6dkJYH6crw7IL9Nhn0y7tQIpOyM
	UmAouZ16vsE2HdOvmwIusGUBgQN97b9NlnUrF2zGhuCum7xUemqVIB/66X8Ju8MsHTt4yaAgqO1
	qzGuCKk6AfJ+ypnCLD7e6mHQcQvOoWlAAPSLnf/fQk3oZIRbm25+PojFmBpA==
X-Received: by 2002:a17:90b:2c86:b0:3b0:a9de:9886 with SMTP id 98e67ed59e1d1-3b41c8d9179mr38015413a91.12.1796140114515;
        Tue, 01 Dec 2026 07:48:34 -0800 (PST)
X-Received: by 2002:a17:90b:2c86:b0:3b0:a9de:9886 with SMTP id
 98e67ed59e1d1-3b41c8d9179mr38015376a91.12.1796140114028; Tue, 01 Dec 2026
 07:48:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:48:22 +0100
X-Gm-Features: Aa3M54pt6bcCSAV1NzWxM2CE03jVA6tpr4NzhpyZUokkX65ADIBvjo5jE78Sk8Y
Message-ID: <CAPx+jO9_jWqFA3nnA++faQQL2Aer1K9QmiTgU-8moZptdDLU2Q@mail.gmail.com>
Subject: [GIT PULL] pmdomain/cpuidle-psci fixes for v7.4-rc6
To: Linus <torvalds@linux-foundation.org>, Linux PM <linux-pm@vger.kernel.org>,
        "open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>
Cc: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        "moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX4GO1ev16CtyS
 y8iPYsUQf513A5wGoeYbhisP9Z89Z9A9QlqOC1tkGCydcPQbG/VMIQ3wWKcWQp13MOteJOKKTJ2
 4FUgswDo6z2a1Nfp5pEQJnhJ7Soz1dhxLQTeK8gDv/inFR58LsYzh+ZjOp01ddp2A9hhhXrQvHG
 S1DhzL0WseZVTKdlpKWWC1DqeWbcwPVR14FHLoqacG7BbR1of+bCmPi8F3qeoAjF5K2AbK4PqJq
 8X+0PCO+sjswAmh2jiZk5sIgshK/DgJNZGwRtvjwNA2bp+3BIKtdBgWohNevqM68tEjBAEpfaYl
 NHyTarKttSDKOlr/VQRSWVmNXPv0YE8IwA+RUM9InioR5gbl5A8L/go6qIGEHdoizD5FuHSIZJj
 fNmAcYxBxsnVljkZ7FUMhUPrYcNDoXH/d+E4qIs2FyoV9e+eXYX5Ck27E32WuRaeB8dWTKSwPsE
 dJyzRnopHS0t2+86DZg==
X-Proofpoint-ORIG-GUID: 9PVLzA3lKQoNkbCl6xuR3EsWo54Tb5IH
X-Proofpoint-GUID: 9PVLzA3lKQoNkbCl6xuR3EsWo54Tb5IH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfXwI5WwCn5k9RN
 eUvPLhN6A0LxpxvSKXxA5FskU8eSmFl8MJQPKPx4dD3Mowmv6Dki6KbxDWHCNF58h+16wVfkBw6
 BTozAdeSNB2WjwU7GCFnXo1N5WzdXSQ=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0eec53 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=_ShSeisApqc3NCtF-H0A:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010062
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_074836_693040_52F7A350 
X-CRM114-Status: GOOD (  14.44  )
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

Here's a pull-request with some fixes for pmdomain/cpuidle-psci intended fo=
r
v7.4-rc6. Details about the highlights are as usual found in the signed tag=
.

Please pull this in!

Kind regards
Ulf Hansson

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb=
:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/linux-pm.git
tags/pmdomain-v7.4-rc2

for you to fetch changes up to 249b101e717607a60904d46101916133997e3ceb:

  pmdomain: samsung: fix device node leak in exynos_pd_probe()
(2026-11-26 14:18:56 +0100)

----------------------------------------------------------------
pmdomain core:
 - Wait for device link removals before dropping genpd->dev
 - Clear states after freeing them
pmdomain providers:
 - Fix some memory leaks and reference countings during probe/remove
 - cpuidle-psci: Skip SET_SUSPEND_MODE when OSI is unsupported
 - mediatek: Fix a couple problems in the probe error path
 - mediatek: Fix silent audio from premature sync_state for mt8183
 - qcom: Don't clamp gfx and gmxc before sync_state for rpmhpd
 - rockchip: Fix a couple problems in the probe error path
 - rockchip: Manage the RK3576 GPU domain supply

----------------------------------------------------------------
Anfernee Cao (1):
      pmdomain: core: clear states after freeing them

Cunhao Lu (1):
      pmdomain: rockchip: Roll back power-on when leaving idle fails

Dario Binacchi (1):
      pmdomain: imx8m-blk-ctrl: Remove the power notifier on probe failure

Guangshuo Li (1):
      pmdomain: imx: gpc: remove all initialized power domains

Jan Sebastian G=C3=B6tte (1):
      pmdomain: core: Wait for device link removals before dropping genpd->=
dev

Jiaxing Hu (1):
      pmdomain: rockchip: switch off the subdomains of a regulator
domain at probe

Leonard Lausen (1):
      pmdomain: rockchip: Manage the RK3576 GPU domain supply

Nils B=C3=BCchner (2):
      pmdomain: mediatek: Don't power off default-off domains in probe clea=
nup
      pmdomain: mediatek: mt8183: Fix silent audio from premature sync_stat=
e

Oleg Keri (1):
      pmdomain: qcom: rpmhpd: don't clamp gfx and gmxc before sync_state

Patrick Delaunay (1):
      cpuidle: psci: Skip SET_SUSPEND_MODE when OSI is unsupported

Ryan Brue (1):
      pmdomain: mediatek: Don't power cycle domains on probe deferral

Yao Zi (1):
      pmdomain: rockchip: Only put clocks that have been successfully obtai=
ned

Yige Jiang (1):
      pmdomain: imx: gpcv2: Take a reference to each PGC node

Yuho Choi (1):
      pmdomain: renesas: rcar-sysc: Fix CPG/MSTP node reference leak

Yuwei Chen (1):
      pmdomain: samsung: fix device node leak in exynos_pd_probe()

 drivers/cpuidle/cpuidle-psci-domain.c         | 10 +--
 drivers/pmdomain/core.c                       |  8 ++-
 drivers/pmdomain/imx/gpc.c                    | 28 +++++---
 drivers/pmdomain/imx/gpcv2.c                  |  2 +-
 drivers/pmdomain/imx/imx8m-blk-ctrl.c         |  4 +-
 drivers/pmdomain/mediatek/mt8183-pm-domains.h |  9 +++
 drivers/pmdomain/mediatek/mtk-pm-domains.c    | 70 ++++++++++++-------
 drivers/pmdomain/qcom/rpmhpd.c                |  2 +-
 drivers/pmdomain/renesas/rcar-sysc.c          |  7 +-
 drivers/pmdomain/rockchip/pm-domains.c        | 99 +++++++++++++++++++++++=
+---
 drivers/pmdomain/samsung/exynos-pm-domains.c  |  1 +
 11 files changed, 184 insertions(+), 56 deletions(-)

