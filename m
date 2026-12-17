Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81461606A324
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 06:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c/2lRr05;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O8YKU/u5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SN2doA7N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fkcZI1/82glJOdz7hy+IrjWoN/T1rwJ+2kfOutjwDLA=; b=c/2lRr059kMePWId56/uP9uteV
	x4GgHWPbWr4AAceMZ0rrWPUADcnk16q0+ZClcJcJPKlL+fdoSyYYyTDo44wMyRwRgFMyuo+X5cmPq
	FfV0nCGWIteXRH1DsjUVLu5ev9qgfGoSHL6i9Y7Y7O029UzTTcP/7SHfjgQRxvGRNvLbTqUeT66Av
	d2XaMCcml+WwvpwaWUePXVok/scnENMRB560DA6epcPXsV+nS+jHZmPls0QqYtGO8LkaxQk7OCrX2
	OtxKsUe4pQO5uarstCIqXjN3Yh4gBfQ4kuQJy99n33ypY111RzyMpfnzhA4YczbnN/xXpx4zdFSjZ
	avUFGwQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4eR-0000000Fpon-3ITz;
	Thu, 17 Dec 2026 06:07:39 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4eO-0000000FpoS-1hCF
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 06:07:38 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bB5g3529045
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:07:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fkcZI1/82glJOdz7hy+Irj
	WoN/T1rwJ+2kfOutjwDLA=; b=O8YKU/u53AU1ZID9k2WAFTKveghHjx+KtMrm2U
	JzIRbhtOEwhWptlJ+/PvgVvNFElvz2K6gFLHqOKkDPW8208TxLhJCPpgy/um57Rt
	pFq2a94RJOFRhY+vuZj4ZIvtZp3uH8BmswH2sZhHJcXfjsQghFVEI241/pG433/C
	smN1916XnMIRqNbZ/UlQw98FdkvA5U8GIqrN+FJAzV3THxBAS3h1YpDRZDVv0usk
	X0/YyKHr+WVGrMPhw2ELeM3/jKm2pMRV2j6apOqhk943537l3Gu/GBatxHN13VrH
	jPduRHw6bwSCcAkkrmtMS8jSB4q8lPm+14q1CknJAKPMfCvA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h3j4n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:07:35 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f04580de55so3722715ad.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 22:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797487655; x=1798092455; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fkcZI1/82glJOdz7hy+IrjWoN/T1rwJ+2kfOutjwDLA=;
        b=SN2doA7N9rJEjpddDsKzP4QDcqDua1wsRrlu3k9cXhzZrJbIqlw8vavvzD/2gPNnzx
         cwvgNRFX3xx4Mz3/TeMYOxXIquiIZ+GAMojEZnmppqSZljvBk5SyYwhHW5q9AOsvEFHI
         MItzmcoJtRfG+3wQXKWQJ6171tpLRSNzHe4oMpDCX9/W9E9S1rIWzn1FsmGN9ea64vEr
         pbFI07O2BTrNZXmystgVg6dWQmVi5hyVEojyLvuIvr9MEIwc9WuLJlCx8qvT8Ud/1JVW
         xSFBi/vjtO7MXRM27Mlh12yPRHEim8iGt0+8FP9V+KlV60255jIsoQfqHsyUNvGOcYdp
         L3WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487655; x=1798092455;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fkcZI1/82glJOdz7hy+IrjWoN/T1rwJ+2kfOutjwDLA=;
        b=A38p8UY32rMOX08NA2jM13pYuyuB64QRrpIO3ytkCvQa8SorkSNuleidcwxLebKnyV
         Pa/ASWuWUOBAjEVjJqVYmRfxqLDWfgEZ3lwhBHdJ3MAAVZywfjcWv6sB2+RXKhWVhvtq
         wgK3vKxJYUJ94gQuCNVlNh9BtEkn3imbw6WPaLo6DwPOMGTvyUSlSkNG/ZvTvMe3DGVa
         P1r7zIlTZ2UuEQwRQSfgireUvxQEZ/aB11M4IAEbwoKkzMmsI9RkryCQqB2q9qNvZKM7
         gSSHiPhG2VoTKm8PZzJ+wPCAgqHgwtKOhQUa94pfHrxuFr102ES82eFVVToczIdboxio
         12Vw==
X-Forwarded-Encrypted: i=1; AL+hErE4/sWVph54Qw4gMedwVbMBHCZHExS4abSPN91IWYWXgPU7oRkAHH/WO/miLlx5kBNE6Bjvz061R+NMqDaaf+hu@lists.infradead.org
X-Gm-Message-State: AB4q+uHn3iTzUNNTFax0VBosBBrq2ccre0an5RD+t4U0tzzjUE1h6D7K
	hukWSBpOPDQagFLC3WzQHV+LiEWOutyIeuh6L4CGDdac5I+YYtbdjGH2beZ6wfzGf3O8D6n8ma4
	S9JZ6bxEWGYPhbu9icamBKP7nweuZYv9Td7MkzlxG32XFS7mW0a4enTfYWO50qlsXhs2VbdCYut
	0lLA==
X-Gm-Gg: AZFdTZessXCyWc64bLHsuE3lLODzgufb8wSvyv1FZNMHGfK+fUvzkmPiVmplfaED6d5
	e7zrSNRTZ1RZEysCB3lrMoiOnPkmyiJo/FSy2PcIst7sokKWnvq8//QrgCkxWWpb382Z16oURY4
	6XfWTz16kNpvOQ/1G+EfFL/oEzlyC+7ICEeU+6tC/TiYlvKXvzf94+USv6ygyP36vKKMlVogfus
	yduoMSHL3a54adminVghCjufsOxtttAp1U1xKKIIBeJc+bMHJOXf8A5xj6cY4vfzf5R3ffSATNl
	p67FzYCvwAfUhvu7gsCdzz58uS1v7oVm3ZyPN9H2Fb3qx7XiyPPm07YQ/A7yG2DP9yi1i+nrBfr
	oJ3RU7aUCcu6+oa107A2L3J2TJ9MBG0/+ri0hY+PROyVSoilLA5cqqU2veuKeSO3CVugyruC6eu
	rpM9WgPKlZAyLts011
X-Received: by 2002:a17:903:2301:b0:2e6:1828:59fa with SMTP id d9443c01a7336-2f548b6c23bmr10060005ad.18.1797487654591;
        Wed, 16 Dec 2026 22:07:34 -0800 (PST)
X-Received: by 2002:a17:903:2301:b0:2e6:1828:59fa with SMTP id d9443c01a7336-2f548b6c23bmr10059825ad.18.1797487654056;
        Wed, 16 Dec 2026 22:07:34 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm60539045ad.45.2026.12.16.22.07.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:07:33 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH v6 0/2] net: stmmac: Fix regressions from dedicated safety
 IRQ support
Date: Thu, 17 Dec 2026 14:07:21 +0800
Message-Id: <20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABp8I2sC/yXMwQrCMBCE4Vcpe3bBzSGlvop4SOKkrtAq2ViU0
 nc31ePH8M9KhqIwOnUrFSxq+pgb/KGjdAvzCNZrM7mj8+KkZ6vTFBJbyKgfzvqGcR8HQZYhehF
 q5bPgN7TwfPnbXvGOVPcr2rYv6tXFmncAAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797487645; l=6164;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=QWHiOS5xMTDDEpP1vVsLUNqPtWln2BJxxA+2tKds1Hg=;
 b=gdcDwLsAjCcm2TvPKZDV149eby6H0DQ8dQzxwMz3OOcONa7/zSoVBQ5fj5MkBsIqUML+bccJw
 RScZ/85act3D7GsRu3J70ef8bPZGTVfJqxXhTSJJcboOqMldp712Ibz
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNCBTYWx0ZWRfXwWyj35+VJ/7J
 BY1JSyJTMklOyrM6Efc0WpUSUTFO/Bhg208nMdidFrcnnXjV+KcEBpEL0ATqIs+8sDE11vNhWFm
 a1K5vXD4mCZOmLDqVA9XdhpzV57RLGVkCKI71Hp0zMVh9sN95sCHpM5b32on2pJNa5oxBhSKQ0P
 qcyMCIUySFLUTED8z2Ws5Sfz0WA5t5gJV0ILq7uGIo3PDJRtekCg3s1aSzlVj5gvDkc/ThhWHrD
 9JbV72KkEhlFx3MYLvq06Uh4h8RYInHDywmrJhAPhwJDCZpkEdYaoz0hXLIqHGCfo27n9RFXsvl
 e6Krx29T4KGA3fpK33ijnEFMoF9qCSefXS5ZEyK3wggNlDx+ZvNTeld/WEmyyVxUDKKcf/Ph9iP
 mjegJOEUd+7OjOQBnPVIIk5VlFUz5PGrfeJIZ1EUS5DU49Eq1hgxB9egTwBgbwnzkv7aaH883VI
 ZCvWtlepBezta2psPWA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNCBTYWx0ZWRfX8kiWv7c2DUtk
 PZYZZahCwvE0SZvq+E9cIIwTRR5XTyAmAKFz6JdW7j02IJMsoymL6u8PLn8ESQaPpcgi3v3yo3O
 1+8LX6I0oymkPRmEV/S+GGiQCNe8tN0=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b237c27 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=CF3XPJomW-8aXntL3OwA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: zK0RMLdKsB2WZHEF-gthUa59e8nnYBDh
X-Proofpoint-GUID: zK0RMLdKsB2WZHEF-gthUa59e8nnYBDh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_220736_482013_A891DF2E 
X-CRM114-Status: GOOD (  21.10  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 132 +++++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |   3 +
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |   2 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  64 +++++++---
 include/linux/stmmac.h                             |  21 ++--
 8 files changed, 235 insertions(+), 51 deletions(-)
---
base-commit: 11c49aab69561fecbf7640c5e0bd6c5d74f5fa84
change-id: 20261217-stmmac-safety-fixes-7b91ef19b611

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>


