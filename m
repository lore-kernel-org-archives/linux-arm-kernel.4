Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744B1606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 04:28:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=px5VQwkE;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ArMx5GC8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OetlZd4k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2ym93YGaw6en99o+NeeD98/SVp+bYfoFweQl9LMnzH0=; b=px5VQwkE4jlmjBmII8gHfuXAVC
	zLmM1T4UF+AryPl0kikfQeDvFx42yAMvUgfRtGMfJGqzeDdQ5/hamLtJQqxUFBDMSJngl2g82y9of
	Irb/JMSPvDKeZVnKePhxfUaU1zSv7FyFSXwaGPYS4mJ/NQ3A46PArHtlPgOHWxUNRj4hsnkbC01Bp
	bjlDtrCsPgbFLMyH8zrBi19RxQaWSBKVsbH7avSaNVQp+T9AOywZnOIcXn+ajISY6fG6aqlxoYZ1E
	v0l3rn55yTRbiZG0XggphP0+oTQ4RvEAPFuWU0AJOeGF7tn+LP6SDaoHODgzr4qRXGT2mJG9hSeNP
	xl1/9gfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrTt-00000009fEJ-0RDV;
	Tue, 22 Dec 2026 04:28:09 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrTq-00000009fDv-2UwN
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 04:28:08 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0kQKJ831556
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 04:28:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=2ym93YGaw6en99o+NeeD98
	/SVp+bYfoFweQl9LMnzH0=; b=ArMx5GC8n7pdbaNlEenlDid65S9hLcFPg+nUTH
	f11F+jpR/50oRJCAJr3UaSztRIe+LJnaopero53fAmY2f4+GR13O4nhM8zLY3NfK
	P4Zxo1xT532Y47foUn3g5gMVfOmzJgF4Z7twW7HefYVgnb86gUtdQcRp+u19jTfV
	BVIrY6Xq94WFZQY2p41zVK5J6Im1BI8U231DGNUMS5DuMO19kKhx9kg7LTR13f8y
	P3PleCnsxer6l/HFo8gRIQdExmveotfBQ4/znObYO5+lf0GribRa7yYICHbmCc+C
	e9OgqwI9BXEcXPX7OS90my+52ATuGP3bEDzbUrWHPmWdO/Bw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s2ptc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 04:28:05 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso655862b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 20:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797913685; x=1798518485; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2ym93YGaw6en99o+NeeD98/SVp+bYfoFweQl9LMnzH0=;
        b=OetlZd4kTAG1QVCuZiu3dZfiCJxkX48s0zeh5l58Nfs3HstThUS6pNs1W0F+2LPQuq
         JwQMm4CQsapyWx5Tf8ZOhGNjVFynC/SRspGj8zztMtbTFFxd90eBxyDt7OTT6xNqCAuX
         ALTuVL3FwQ1zBRk5jOUoA9SgVOIxyqLDxDSR0V09ty4UO3RUXoBgyokQFVAzNhSETA/Z
         fIowuiiGET09Pe8TGoSPgfYJ6Jl3X4d1OHxYk3yBAtIfz/KTv99poshD5ZQ6ngcAusPB
         ynwjVkTBAUYTG6XLwvo3jCiRq5dMN8a7NiIPnRAAXXPIOnnSjI5RJg0BgL0Jr82XC9kh
         UXgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797913685; x=1798518485;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2ym93YGaw6en99o+NeeD98/SVp+bYfoFweQl9LMnzH0=;
        b=0wMed5dw12jQJSw86TF0ZMUn8nHfYZVIK0d0wNgFe3goD28H65GXusm7KwoWKpeQRr
         YCXWNfpYQSw5E49Opj8q378CWmxroyb08g124+oexG2Jg+N/noz9o1LxFElooP5Dcfth
         YFbb1KYv7XrI8H1m0Nkx1DfoKEJ692NHqhFdPKsCOgMl5KzZmNJAX/I5l+0trJ7C39t3
         dua83AhTwAHZaQ7z5Jn+E4NCT6a4oxL8m+A4LoEIHSyZPBO75OsT7IZmMl1aauDivFGx
         9x+2LEOcBVFvUteZEnodzWGtiI3Knk5gF/x11S1mjkpPIU7m5A97PtBxN7Nvr/8i8NGO
         VHVg==
X-Forwarded-Encrypted: i=1; AL+hErE6R5ZkQACT959T/kiUI9jClA+vXjaebfGuB09JNrV9DvgG2sS1EF16wBLgFhK7VoFcAuz9TyCQgfeP3iugVdGe@lists.infradead.org
X-Gm-Message-State: AB4q+uGJaBbk1wtI2R93q3palg9BkVnsngx7UU75LBiJfuO4IK+giEX7
	mYsLzrPioVUJJ0Si7oFkrePF6HF88tbEeIYCDlq/ZJ9x2WpVdSgaXXn/WfGPGGbiojT2xI+XGDB
	0wygpWlo8HpRt86lS4R2PIutWD8ZBt9pWBFizpD+kLdEdW5HdIBY18UiI8o2S7ydb419xzsPco7
	LY9A==
X-Gm-Gg: AZFdTZeCiYvEM6s1CXKX574eoNZmv4cvTtlQYtbJmwIbBWhxxJoJOwkaHfa400I5MTL
	WM7UN/SoOcnGzZB25+ZeNq7ZLEK51oh9/ElJGRDzz8bR6X9dJtSCMre89uNlQdhKBxZrIKpWsF6
	ckkf5cuAPu3D5CqWjZpwEe+8W9z4d6iZrD1bOZWI0q1hsA0/SIYU3iYBntx2S7rhNXG0hToJZD5
	YYnfzRtqPiJZDklMtNhRDGYuc3Z2tiGOAoW0UAXTNat3rwE/1OV5TR/EejGDvrQcv10iN87ZZf9
	bmOBnVZJjG2QV4OFMLuSLUSnwBUicLmG8VfhWbWbd1YNktG7zntpJtvB6rvT7ignOO9q6sfDyw/
	uC+nUaqpz4dSUTCOimLDwp3FVFk18vpCZvOyB9FTTlQ9eQk1geNEnSw6TilzMk/RMThvVeseEJt
	8JYFEfWKjPVMTLSwZ/
X-Received: by 2002:a05:6a00:2d89:b0:8df:49d8:9c9 with SMTP id d2e1a72fcca58-8f26fc37df0mr1284404b3a.31.1797913684995;
        Mon, 21 Dec 2026 20:28:04 -0800 (PST)
X-Received: by 2002:a05:6a00:2d89:b0:8df:49d8:9c9 with SMTP id d2e1a72fcca58-8f26fc37df0mr1284376b3a.31.1797913684330;
        Mon, 21 Dec 2026 20:28:04 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fba4sm7062759b3a.55.2026.12.21.20.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 20:28:03 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH net v8 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
Date: Tue, 22 Dec 2026 12:27:22 +0800
Message-Id: <20261222-stmmac-safety-fixes-v8-0-b9c81659dd5d@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIACr8KWsC/32NwQ6CMBBEf8X0bAlbFIon/8N4KGUrNUK1W4iE8
 O8WvHggXjaZnZk3EyP0FomddhPzOFiyrotC7ndMN6q7Ibd11EykIgcBBafQtkpzUgbDyI19I/G
 iKgENlFUOwGLz6XE1YvHCOgzs+n1SX91Rh4W3xBpLwflx3R7yNfx3Zsh5yo1SgLU8CCPw7IiSV
 68e2rVtEs86NBS/KLmNKiIqk6WW6bHOMoQN1DzPHz/urucfAQAA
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
Cc: Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org, Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797913676; l=7129;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=QEXmMPxgit1ZBHlZjrqUy8R7DekUGQ7SqYpQ/Rqw+qw=;
 b=0Q0HtiCWFnxbazXgkubuEEEB5fb2Q2FsN6SLP19uEEfOZkZFOIlzMib0gY3a0s84r4G6LRq6p
 ivaiQFmodrNCgMreqDlhJPH6qvP3fqb5hPOEAJkUUA2Q+xf1GesEfH8
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxMyBTYWx0ZWRfXzIx5y8zK9ZZh
 rIk5Qx9gfoWJKecBm+gILggosEBK8OGQmfWl9J63K7o7zL9MDevi8aS65aj0PwX4eOpkdT7AYuu
 gTjf/h5teHBTGUhhsHfudqzNtFPGge1M6EmU/Nre6Dm8n8L3sdaSz9hTNilQ6bOzp3rBCDESaDT
 8w+WT0o5rcTdDHow5xwe7Y20e1t56jPzuVokmYkKkZi3skcRh+F44e4hc5vxUJGaxD4NkbIUCXQ
 2FgyFGyXXSE37FoH2AI47q8Syl4K8SlqvqR8s9dkUNQao7++ZFiL/JUJxVkBm16HaG3iv4MisP7
 6ONtIqn0fXxoL8+SWch79tsoKVe5tWbH1VKlD4ifZjRdxVPDUZH17BXiEMF3zBKXOvDtaEfK4TN
 vs97eTJl4yJ8NVsfTfapRgHQQET+OBbrh2QSTa3JRuyD5ZHSRUpq/n0AUw12EiXdI7BrtP36XNC
 sjlJKESBnqNHGZtEN1g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxMyBTYWx0ZWRfX6oYq+uPgYeM8
 Gwb7wrRg8yOyQsjKo3RuKtRKBLVTEhrXMz0JkgUwHa3YKwQ/qJtdaq4s0DnyV9RmVdlweD5KnWA
 G/4IhZo/TIUD2fDmSt+ZvMzTanKPVKE=
X-Proofpoint-ORIG-GUID: V1t_HoYg2QoHs7tsMNiT13oMZ4I0cvu_
X-Proofpoint-GUID: V1t_HoYg2QoHs7tsMNiT13oMZ4I0cvu_
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b29fc55 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=CF3XPJomW-8aXntL3OwA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=OpyuDcXvxspvyRM73sMx:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220013
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_202806_650083_07A02C33 
X-CRM114-Status: GOOD (  23.19  )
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

Patch 1 fixes a DMA soft reset hang in dwmac-qcom-ethqos. After a
functional safety error, stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts
down the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
The fix registers a pre_reset hook that enables SGMII TX-to-RX loopback
before each DMA reset, providing an internal clock reference independent
of the external PHY. The loopback is cleared on subsequent link start
via mac_finish(). This issue is reported from Qualcomm 8775 and 8255
devices when performing FuSa error injecting test.

Patch 2 fixes a watchdog crash on PREEMPT_RT kernels caused by an IRQ
storm on the dedicated safety IRQ line. The XGMAC MAC fault hardware
interrupt is enabled by default at power-on and stale status accumulates
during boot. When stmmac_open() registers the safety IRQ, the interrupt
fires immediately. On PREEMPT_RT, ifconfig is preempted repeatedly by the
safety IRQ handle looping through stmmac_global_err() ->
stmmac_reset_subtask() -> dev_close()/dev_open() again, leading to
RCU stalls and a watchdog crash. The fix masks all FuSa interrupt enables
and drains stale status registers in stmmac_hw_setup() before IRQ
registration, and re-enables them after link is established. This issue is
reported in Qualcomm 8797 device when performing device reboot loop test.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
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

 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    |  15 +++
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  39 +++++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  10 ++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 135 +++++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |   3 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  53 +++++---
 include/linux/stmmac.h                             |  21 ++--
 7 files changed, 225 insertions(+), 51 deletions(-)
---
base-commit: 11c49aab69561fecbf7640c5e0bd6c5d74f5fa84
change-id: 20261217-stmmac-safety-fixes-7b91ef19b611

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>


