Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7109606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 08:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r6iXNmWo;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JmgOlECe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DXaQjY5u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Bfgz3BzJj0e9hSMJwPNf/bRzv29jCaUUEv1xxOzskho=; b=r6iXNmWoEafxF2+a10bogRolvB
	pqvroIOnFWXYsy136lg99+s1JEHGqfBvi/CEez3p9Mo7CaGiBxcRsUAlOCt/uUiVfixOHiumZe17f
	DS0kVTKJ4Q55tsBRWEXiv1dMs4VZXcBvI6/rRIxjLUq/Qq1iVi7DqOXv86DUzzoU8TdEXEyjdS1Fk
	FrDB2Np4vSMiEHqFeJVE3jNbPQyKWOLN4yp8zyXgwZMyCXaoainM3hCzH18nfn0NDi6A7H3wgXIOj
	93wQiVNHzoE5AQgMc/bmXVbJldYyhq1yMFsjOznqDtPuKrmEJlUzepyQSdTImBLvImB/1Hsd4ZFwY
	I+XrCBCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xip9X-00000005EFB-1cTE;
	Wed, 30 Dec 2026 08:35:23 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xip9J-00000005E7Y-1t8e
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 08:35:11 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aP6F1325516
	for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 08:35:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Bfgz3BzJj0e9hSMJwPNf/b
	Rzv29jCaUUEv1xxOzskho=; b=JmgOlECeQIOd+5wPai1CRkEam7k1kuAHRmcnhb
	1fZWxWePsEZJeYGix8lJAynU7sItIXmS+KxpvxVQ5s1f4qTkuF6QNBi8aFi2QPPJ
	KaVUHNbQrDbX/ZXpFQYNz4Ugw3DuKCS4ixIXMQqzT0S5xeIbAOePA5WIBnWRlLDd
	SgqUJY+DidmBv8uYBGchxAFBC1dOGU3d99EGQE6Nw2gNTh9gvbTX6JOqlEPfX9q0
	5PE26JlsKiRDCsGnTyThu95iJ513DeHQuV2cM0M00X/5gnQQBEbO0gRrNNc9mTuu
	0R5myMTMyOma+su/XSe6saaVIQdohDQaD4IvGFKB2b6xpQiQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm233t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 08:35:08 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f250928625so6905833b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 00:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798619707; x=1799224507; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Bfgz3BzJj0e9hSMJwPNf/bRzv29jCaUUEv1xxOzskho=;
        b=DXaQjY5u2wT1oXiAMhnjcX6Kv0ZKNIfxPvlBgnrxSETplRDfVY4eiGFdkstNkWt4uy
         L2ivQF0paO6ju+c4tb5pLoEu+WY2+5aXJ40YOGC0AdJtwME5VEcL7MGWYFZlg8GiqJp/
         b04f67GwKpefnui0f685WNyiNNVJ3J0FBLsnN7jVpUeJnHLy+zCgZ9XKNZONMvTn3zpp
         ooLemUuf4AP4OC9ARr7j5ZvJtTBjrORX3GnwZTQkVSBru6hKENPOEXjD836yOxhhehfA
         lYs/wVXIYiVFRf4c+knM4YkbuzP5LaVKMFLDT13DNrMUfDTxrtIi7y5EVMuvx2uGPROX
         tmag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619707; x=1799224507;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Bfgz3BzJj0e9hSMJwPNf/bRzv29jCaUUEv1xxOzskho=;
        b=yYt7YxDuzyQqWr/zQ+HISXTKrU+biIAoKqpzLWC3dnlIEHu/9vKzA4xojJbTaMdzsH
         wxHVEZGmL6IAxHaeE1h2o6yHk+VTdOdVlDAk9e1Ts0YxgKqGjIOZhD5oLo5YHrQTgko9
         QEHphSQr4pI3FRJXIxuvlryKqwTRZczfkF2eJ9qVmkhp+Gee5d5rAXH3gj81mvutYOI/
         zCK7/oG2jeKJVEGzt2MHAww1VoYRkAL8YK1GJ4L4oO54kqO4RQr3KZ+neBvlZWWH5+vw
         H/qiR7gAVxz+UiZt8VqncQyfCIfjwii0yL/D/fbLcSRvz447VECV89H1CWp7Sd6uoTD0
         N83A==
X-Forwarded-Encrypted: i=1; AL+hErGRfeQd3mP47au+CRs5eiQ+Y3ybEuyh6sdXi+hY2nNzxx5JVdza3lXWAl4yMQC9WAsg+SqQgpr2NYOuFwFcawtB@lists.infradead.org
X-Gm-Message-State: AB4q+uHzeoynZUP6YrZlNAJGyBvvrx2O7fZKkcmt7Lzv8v5MMPS/Lryv
	uioOy3uefUZ6M6P3fL6tYzkpC0eAtcrzFGFaLPx6rZNhK5swo5d+U5uGdNxztWujSSN6T6qa7ks
	urGsr0IlWL9ryuI6nVLw53ni1vPxKXUw0GczYlbQcm56GFHUBWCNCCGA0pAh+IHWDglqLXOIwnZ
	30lw==
X-Gm-Gg: AZFdTZfaGNxInptr+QAmQLVC7q2WRfKPPED3GkS8pECr3S3bNZU0NsDajsfqz+DtriC
	LOu5Q2i1+dOwUMT1W0s30wFZ0/gH2BDnQPGl/OXo02AhZtoFMe77Oy7tyXTzcJclgITOAd2qTXZ
	edYyEb8PgMaPY+lMVhMd0cq6tSpNWdIgviCKFRedPgj346WyGRqnfNLSSqX7yXMR+8ljcen862p
	I2bingZ0lyGwv4TQVpzHu1qfTkk3WqkL9RCwQM7l7H8DkKgWbReYUIPHm+pXcS8OylBtJFzcYTw
	SnPOai/U1Wq2BrQwD0Cm/Ocy9j+dE1gRNPNUy0f8FAeF1DuJlZthML7s80ERQCqJr+tKodJN2H4
	Vut3KRc3mGclsYvJcNKFGlS+01y7DlnGml9Z0JX3ekH4aPhYlV9uAFFAiCU+XvNoe/2JoLVZ8SR
	Jl2lN7YxNaBkfqdhYB
X-Received: by 2002:a05:6a00:3392:b0:8e7:3a0:a7ff with SMTP id d2e1a72fcca58-8f274e00e67mr20666840b3a.35.1798619707349;
        Wed, 30 Dec 2026 00:35:07 -0800 (PST)
X-Received: by 2002:a05:6a00:3392:b0:8e7:3a0:a7ff with SMTP id d2e1a72fcca58-8f274e00e67mr20666800b3a.35.1798619706768;
        Wed, 30 Dec 2026 00:35:06 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm24186756b3a.49.2026.12.30.00.34.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:35:06 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH net v11 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
Date: Wed, 30 Dec 2026 16:34:54 +0800
Message-Id: <20261230-stmmac-safety-fixes-v11-0-d6d144db9c69@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAC7CNGsC/33OzW7DIAwH8FepOI8Kk0Jgp71H1QMfZmVaki2m0
 aoq7z6aXXJIdrGEsX9/PxjhmJHY6+HBRpwy5aGvD4CXAwtX178jz7E2mBRSg4SWU+k6Fzi5hOX
 OU/5B4q23gAms1wCsbn6NuHzUxTPrsbDLX5Nu/gNDeXrPsWumMoz3JXzSy/C/MZPmgifnAKM5y
 STxbSA6ft/cZxi67ljLEjS1a8psU22lGmODESo2DcIOZVaUlNuUqZSvEmhlY1Rxh7JrSm1TtlJ
 KnVTU6EKSe1eBWFt22wJRsWCaoKJ1Mnqxgc3z/AuWMw1XAwIAAA==
X-Change-ID: 20261217-stmmac-safety-fixes-7b91ef19b611
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Serge Semin <fancer.lancer@gmail.com>
Cc: Choong Yong Liang <yong.liang.choong@linux.intel.com>,
        Wong Vee Khee <vee.khee.wong@linux.intel.com>,
        Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org, Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798619699; l=9857;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=8C64VcyNxl20SInpTl/x4oH5gS6hNMLo+N05eb3kyVE=;
 b=Aomv+lC9UUYvdJBzIBgQsEI73A420x0uW7qWcz5lU/6bvVFBdL64PjMVnQNcs/HHn0wW16MlJ
 w0KnN/lQG6vD+5q2jeFT+CqpKyHZD++ipbCz/ZTuPS/6d3OPCmB9UZc
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMSBTYWx0ZWRfX4Hadl4vvwigO
 G7h0fLX0wEnqg4B66UJPN7otXqrVVbXCUmTftCVY5O9QTLp2KZtfZQW6PPkdMA25lKbWPck3VXX
 am/0PJI3qEaWIAfPXBMsLNGEAMrqsgI=
X-Proofpoint-ORIG-GUID: A8gbmj61ueM0yt0EbIiUds_YM7zHMNrY
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b34c23c cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=ue2jlbql-e6wSx74InsA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: A8gbmj61ueM0yt0EbIiUds_YM7zHMNrY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMSBTYWx0ZWRfX9NSbsRUFXqDs
 bjwj0GBFrQ05PlPWMdvz9Pr+FHeo7m7shkHPCsjKTFK5GSts1s7oXRP/w+dn1A5XQe6x9vBhbpE
 LpsQeEBCBlhLez5K3isaDYGDG3qpLPQrAJhOQeY8QJsPCE89CLpeZ1DjB8sXBdvVqPdimoLfZ49
 RLHYxb3TOUoToYooSOJehn943TuVQlt1n6L2KJ6Pve2G3OT31RPEOzseim59dZSRDgA6/wmswPC
 /Mkrqo8/FZJ4gr6DJE1x+JyE/ec/HkCZRkOtWC/kryMIRj99flgQ1EYOLmdN+Ebtuaq9YZBm6U4
 NbkV+ZkBt6zzvBOplV/7EcX4ALVSNbaAY4vSylcEsMBZfOtmUcfIEEdoA4vaJoxCq47VC0ZCzpf
 ZU1h1XO/N1/mc+0w/7EzfLfX3aKkG4rWbHh1Diy/lXwXf76k7ftnoNe9j9fdKWUXlr2UcPYJ3/g
 cBdhkG/1dfwPqzrKY/Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300031
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_003509_619721_B9D88DDA 
X-CRM114-Status: GOOD (  25.04  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series contains 2 patches, both fixing regressions introduced by
commit 5c2215167d12 ("net: stmmac: Add driver support for common safety
IRQ"), which added a dedicated sfty_irq line to the stmmac driver.

Patch 1 fixes a DMA soft reset timeout in dwmac-qcom-ethqos. Commit
3c466d6537b9 enables the SGMII loopback before the DMA reset only at
probe and on runtime resume. Safety error recovery does
dev_close()/dev_open() back to back, so no runtime resume happens, the
loopback stays disabled from the last mac_finish, and the reset runs
while the PHY has not yet recovered its CDR lock. Add a pre_reset hook
that enables the loopback before every DMA reset.

Patch 2 fixes a watchdog crash on PREEMPT_RT kernels caused by an IRQ
storm on the dedicated safety IRQ line. The FuSa checkers are enabled
by default at power-on and keep reporting errors until the link is up,
so the safety IRQ fires as soon as it is requested in stmmac_open(),
and each error triggers stmmac_global_err() -> dev_close()/dev_open()
again. The fix keeps the checkers and their interrupts disabled from
stmmac_hw_setup() until link up, and disables them again on link down.
The issue was reported on a Qualcomm SA8797P device during a reboot
loop test.

Note for dwmac-intel: safety_feat_cfg fields set to 0 are now actively
disabled instead of being left at their reset value. This matches the
intent of commit 5ac712dcdfef ("net: stmmac: enable platform specific
safety features").

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Changes in v11:
- Patch 1: update the comments in ethqos_scmi_setup() and
  ethqos_clks_config() to mention the pre_reset hook. No functional
  change (Sashiko).
- Patch 2: start phylink after enabling NAPI and DMA interrupts in
  __stmmac_open(), matching stmmac_resume(), and keep
  stmmac_vlan_restore() before stmmac_request_irq() as upstream, so RX
  events cannot be lost while NAPI is still disabled (Sashiko).
- Patch 2: add a comment that BIT(5) of XGMAC_MTL_ECC_CONTROL is
  reserved (Sashiko).
- Link to v10: https://patch.msgid.link/20261229-stmmac-safety-fixes-v10-0-c83c5d9a2db0@oss.qualcomm.com

Changes in v10:
- Rebased on latest net.
- Patch 2: drop the XGMAC per-field safety_feat_cfg gating and the new
  mrxfee/hdmaee fields; the XGMAC enable path is now unchanged from
  upstream (including writel(0) to MTL_ECC_CONTROL, superseding the v7
  RMW change), and per-field gating goes to net-next (Maxime, Sashiko).
- Patch 2: do not enable XGMAC_RXFCEIE, which has no
  dwxgmac3_mtl_errors[] entry (Sashiko).
- Patch 2: clear XGMAC CPEN in the disable path, so CSR parity is also
  off until link up (Sashiko).
- Patch 2: use memchr_inv() to detect the all-zero disable cfg instead
  of a field-by-field check (Sashiko).
- Patch 2: update the commit message to match.
- Link to v9: https://patch.msgid.link/20261225-stmmac-safety-fixes-v9-0-5545d6eacf21@oss.qualcomm.com

Changes in v9:
- Rebase onto the latest net tree
- Patch 1: reword the commit message and the pre_reset comment to
  describe why commit 3c466d6537b9 does not cover a back-to-back
  dev_close()/dev_open() (loopback left disabled by mac_finish, no
  runtime resume in between), and the scope of the hook. No functional
  change.
- Patch 2: drop the RCWE check on MAC_DPP_FSM_INT_STATUS. The
  unconditional write-back clears it in both clear-on-read and
  write-1-to-clear modes.
- Patch 2: revert the new RXFCES, SCES, SAMS, SUES, RXFAMS and RXFUES
  entries in dwxgmac3_mtl_errors[], they belong to net-next. Keep
  mrxfee and hdmaee in struct stmmac_safety_feature_cfg, as the
  per-field gating in dwxgmac3_safety_feat_config() would otherwise
  leave RXF and HDMA ECC disabled on enable.
- Patch 2: drop the !dma_cap.asp early return in
  stmmac_safety_feat_interrupt(). It was added to skip the spinlock,
  which has since been removed, and has no functional effect.
- Patch 2: document in the commit message that the
  stmmac_xdp_set_prog() path predates this series and is not covered.
- Patch 2: reword the root cause (checkers keep reporting errors until
  link up) and list all code changes in the commit message.
- Document that a safety_feat_cfg field of 0 now means "disabled",
  which affects dwmac-intel (raised in the v7 review).
- Cc dwmac-intel developers for the safety_feat_cfg semantics change.
- Link to v8: https://patch.msgid.link/20261222-stmmac-safety-fixes-v8-0-b9c81659dd5d@oss.qualcomm.com

Changes in v8:
- Remove !stmmac_xdp_is_enabled(priv) guard in stmmac link down and up
  before doing safety configuration.
- Add target tree name in the subject.
- Link to v7: https://patch.msgid.link/20261218-stmmac-safety-fixes-v7-0-389c805d33e1@oss.qualcomm.com

Changes in v7:
- Use read-modify-write for XGMAC_MTL_ECC_CONTROL in both disable and
  enable paths to avoid clobbering unrelated control bits
- Remove safety_lock spinlock: in single-IRQ mode safety and DMA share
  the same IRQ, the lock adds overhead to every TX/RX interrupt; the
  drain/read race it protected against only risks missing one safety
  event which is acceptable
- Update commit message to accurately reflect all ABI changes: add
  missing hdmaee field, full list of new ethtool -S counters, XDP gate,
  and per-field safety_cfg gating; fix "zeroed safety_cfg" description
- No changes in patch 1, resent for completeness
- Link to v6: https://patch.msgid.link/20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e@oss.qualcomm.com

Changes in v6:
- Rebase onto latest net tree
- Add Reviewed-by tag for patch 1
- Link to v5: https://patch.msgid.link/20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com

Changes in v5:
- All changes are in patch 2, no changes in patch 1, patch 1 got
  reviewed-by tag from Bartosz Golaszewski
- Update bits 16,17,18,20,21,22 in dwxgmac3_mtl_errors[]
- Add hdmaee to stmmac_safety_feature_cfg structure and guard HDMA ECC
  error enablement
- Skip safety configuration for stmmac_xdp
- Move safety_lock to its own cacheline
- Link to v4: https://patch.msgid.link/20261214-safety_fix-v4-0-46e0555123c9@oss.qualcomm.com

Changes in v4:
- Change in patch 1:
  1. Replace fix_soc_reset with a new pre_reset hook in
     plat_stmmacenet_data structure. And assign callback in the Qualcomm Ethqos
     glue driver. The glue driver previously called stmmac_do_callback() via
     fix_soc_reset, which is a core-internal macro not intended for platform
     drivers. The pre_reset callback now only performs pre-reset setup, leaving
     the DMA reset to the core.
  2. Call pre_reset in stmmac_reset().
- Change in patch 2:
  1. Add drain of MAC_DPP_FSM_INT_STATUS in dwmac5_safety_feat_config() when
     asp > 0x1
  2. Add early return in stmmac_safety_feat_interrupt() when !dma_cap.asp to
     skip spinlock acquisition on non-FuSa devices.
  3. Remove unbalanced phylink_stop() from irq_error: in __stmmac_open(),
     introduced by moving phylink_start() to after stmmac_request_irq().
  4. Move safety_lock next to sfty_irq in stmmac_priv structure.
- Link to v3: https://patch.msgid.link/20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com

Changes in v3:
- Update commit message for both patches with detail changes
- Add disable and drain logic for dwmac5_safety_feat_config()
- Add XGMAC_DCEIE back
- Add a IRQ-safe spinlock to serializing safety status registers
  accessing to avoid race between draining and hwirq safety reading
- Move safety config call before phylink_start() to avoid safety being
  re-enabled before IRQ registration.
- Link to v2: https://patch.msgid.link/20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com

Changes in v2:
- Rebase onto net incorporating commit ed3135d0881a ("net: stmmac: program
  the FSM timeout timer") and 9c9863f9b9f1 ("net: stmmac: re-enable on-chip
  parity checkers for XGMAC ASP 0x2")
- Change in patch 1:
  1. Call stmmac_do_callback() directly in qcom_ethqos_dma_reset() instead of
     dereferencing priv->hw->dma->reset
  2. Remove plat_dat->core_type check before assigning the fix_soc_reset
     callback
- Change in patch 2:
  1. Change error status clear to be based on RCWE
  2. Add mrxfee field to struct stmmac_safety_feature_cfg and guard
     XGMAC_RXFCEIE enable on mrxfee
  3. Disable MTL_ECC_CONTROL in the XGMAC safety disable path
  4. Enable MTL_ECC_CONTROL based on safety_cfg settings in the XGMAC safety
     enable path
  5. Add early return in dwmac4 safety config when safety_feat_cfg is non-NULL
     but all-zero
  6. Remove stmmac_safety_irq_configuration(); HW-level FuSa interrupt masking
     ensures no spurious IRQ fires before requesting irq
  7. Check asp in xgmac safety disable path, skip DPP/FSM settings if
     asp = 0x4 to align with enable path
- Link to v1: https://patch.msgid.link/20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com

---
Hongmei Xu (2):
      net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
      net: stmmac: fix MAC safety IRQ storm before handler registration

 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 26 +++++++++-
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       | 35 ++++++++++++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  8 +++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 55 +++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |  3 ++
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 59 +++++++++++++---------
 include/linux/stmmac.h                             |  1 +
 7 files changed, 155 insertions(+), 32 deletions(-)
---
base-commit: a786e9f71866ac875e994e166e555e1da57042c4
change-id: 20261217-stmmac-safety-fixes-7b91ef19b611

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>


