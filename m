Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA394606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 07:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RFkPLe/7;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=irPC+epK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AxG9liEs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FgZGZKu/AwsNOs0xMtJ5193ecQSh7/fHH2f5aqQ/j58=; b=RFkPLe/7aQql2JljW8l5KgiPMO
	CDSg9hXW4t0NY9X5kVLlzWs8gVvmsju7YopaJxrhFw94C6J/AI/swbSY3U/RGpdTF2ckmzW+0J6cJ
	HpU0uJf9QDpPhcdgv98e849vzRUA33febxCjqCEvIOkIjj4+fv9pCRZaqRYlW8krvB9zBfT7WH/KO
	A0wcf9lLgnPFrHre3ezrL9hBiuB6sj64M0YLJ/Xzoy2Ndq7KysYz+Uwy1F5dCtpbyYjZ5+yQBYnUq
	kE/ttg05EsMGAqm/GjvU/QeKS+V/EY5X2ICGKPALKulsrQigFybCz/VN/W7nIqkEkGjzKfsgjhBaD
	T24Npcrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRqO-00000003YSa-0irC;
	Tue, 29 Dec 2026 07:42:04 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRqL-00000003YS1-37Re
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 07:42:03 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mDS04124485
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 07:42:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=FgZGZKu/AwsNOs0xMtJ519
	3ecQSh7/fHH2f5aqQ/j58=; b=irPC+epKQtxKeii7HDy+bWIWcJ+uzBT8NX/cLb
	mcwMEwdzoNPjP1fiGv63cOWEpzSk6SdOH5y7OZ1R+mK+xBg+uc0vyAiBB+s6uIdx
	nyzbxkfnEdY5hnHzp3hceBrxlzm7J65Y4r+ecVhG6JJWxF2oDgNz62RnxbDD5+FF
	VZrYzs3NCBDqUxJxrW7OdFbuMRvnL+kh6UhuYOvKwLKwCeJ4bfLojeGhFXyHIrjq
	hqXmHS1zSKTRNs26yvVzZ3vi8nFNwrdxIjGvhmDndQyhAoeDfup0Wy1UbIc26zYs
	84Dt2T8U1fW/5ZBRSov3TINF7dF7/Sa70tnhbtPWF9cESztw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw58hwcv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 07:42:00 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso4698671b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 23:42:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798530120; x=1799134920; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FgZGZKu/AwsNOs0xMtJ5193ecQSh7/fHH2f5aqQ/j58=;
        b=AxG9liEsf1zR8omrr9sZxPQ7JIy7+KqgiJe2vM2cu7A8B85xJ8NhlAeQtS2PoLO6iw
         8vrPHxv5voH7rt/H5jD0ydY/K1tcw6uXAhk9GVqOnNiPV7xbB96PA5ug7SW0zuRtRuup
         Px6qY45X6q5J/gDwJSzEojP+i5ukCFNKAIjKseg7/aqLEEWzMMTf8rTtVSlLXig5Ug/C
         irufh7F59v3OuyUzFEH+fBa/gjKk8Ux+bVJ3tHWLqxUFwixq8M70xw28ijLhWy/AO3lV
         hNJQCvQkmkJLbwVxgNUpW10B4NJk/D7xveJxjvlG0PBaw93vHRkZqdo6DumA6soyo0At
         OpZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798530120; x=1799134920;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FgZGZKu/AwsNOs0xMtJ5193ecQSh7/fHH2f5aqQ/j58=;
        b=bM0ojMQ8J8M3mvHPyb/LQDpkMaGPQKMgG5gGDjj4ThSEQW9LI4SOWByV9FrAOjaxu+
         WJ81hZx1qgG5HmtLVlTn5nEq003h67nNvkFtSnW//9wLWTjtmybrvuinSAh5VhWMJF5K
         8hPApgtL/G/iBmzzPq4ep36MMiDZlnv3FahEcWF3UHUukTVj7XftMaIm43SzxZmfQpOv
         4evEPU7+swPeyUtOqEeZECtS6Q/V6Kf0F366dd59bGHTZ7x4BCCMmrrK7MQsxI1cPePC
         2Kwqf/Ucilml4MMkxJd7ZHi8ysmRGDqu/ZQTa8/1DFO9+klXKjVJTi4dlSnSkuIUoeZk
         ec7w==
X-Forwarded-Encrypted: i=1; AL+hErFX2Q7s6nTRqdm6BHQeFu6thHwtggkhcFdoeaQpQTPdCeV3jZaqQt0vlbDfmFx//SgEbzdE+fp+PEFNPoApMK6H@lists.infradead.org
X-Gm-Message-State: AB4q+uEyIRa8Y+0KEPqm5XB0oUTP/nnZ9+vHafgc6NPKyMVRFKJHpxSI
	96bBXa+T7IoO8vX8SGqJ7IeNOxNYzn+tNBLiUb2S08ep0f0sn4x59xUq2lyrK8gMCSSAo6Blg9v
	J96uVoa3YtkiMi4sXqtCdJBkadEn5+PBLKGYSlSGj6NcBsSj7qaHq/dv0hZ2ktNdDirJj+gHi/K
	l85w==
X-Gm-Gg: AZFdTZfqlBDGJpuKoWGE207Kx0Ew5z443ioDHksGAaCWWrKh0E2nc+3F/SVeMGX/rgv
	4M2IRtEbWQbh0TRWNRXr8unopAs0VT+z2yosl+ZArrH32wO3n9mrYpopbyVoORY4O7HTXqxRP7v
	RPWH6xWdgoDD67vfsGutMs3dxrhVMek9HSP+WDzjm4sr2BSr+M/NGISjkH791Mh+nkV7yOKM379
	VFroRdUikbepPv3TmBUSyp9N14ZphEayQzLwtuJBQOLqxhxP+OYGFrT7uvm4fKoNTyhTnxqKpdt
	IeDhA5GfzMKedWpwcJB5JzDD3LGYBMXpj7FCStj6c8Ig4c/G6D5d2ic9KSjaVG08asI0kMtqaYm
	qjY258fLoYXtnZXSeqVSNFUaoxA1f3EmeNTsvvGhngXEfd9/FZxkJtP9eJRJrcfKUwbDy3oG5g6
	7c2eUrpj2Hu507tcbp
X-Received: by 2002:a05:6a00:1789:b0:8f2:3e45:5059 with SMTP id d2e1a72fcca58-8f274d9dd2fmr18241693b3a.30.1798530119380;
        Mon, 28 Dec 2026 23:41:59 -0800 (PST)
X-Received: by 2002:a05:6a00:1789:b0:8f2:3e45:5059 with SMTP id d2e1a72fcca58-8f274d9dd2fmr18241658b3a.30.1798530118748;
        Mon, 28 Dec 2026 23:41:58 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm22274831b3a.44.2026.12.28.23.41.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:41:58 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH net v10 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
Date: Tue, 29 Dec 2026 15:41:46 +0800
Message-Id: <20261229-stmmac-safety-fixes-v10-0-c83c5d9a2db0@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADpkM2sC/33OwW7DIAwG4FepOJcqJoXATnuPaQcCpqVqki2m0
 aoq7z43u+SQ7mIJY3+/H4JwzEjibfcQI06Z8tDzA6r9ToSz708oc+SGUJUyoKCRVLrOB0k+Ybn
 LlH+QZNM6wASuNQCCN79GXD548UP0WMTnX5Nu7QVDeXrPsXOmMoz3JXwyy/C/MZORlUzeA0Z7V
 Enh+0B0+L75axi67sBlCZqaNWW3qYap2rpgKx3rGuEFZVeUUtuUZaplCYx2Mer4gnJrSm9Tjim
 tjzoa9CGpravmef4FI2U7rbYBAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798530110; l=9229;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=X08RayfwIc2oj4sxob35Zoh+qFHqQDyjAhatAydBgmE=;
 b=qEn/MlUYhSzMv7drpFxNxcx3mY/u/gtK0E3xVwyqhWn0vTGz2rSwjQjVCxg+KgZq2OoPEge6A
 3fSOjkoMVucBGyOdgZid6AvDeRsN50rtjeXB2OkGF1Ops+OC7kBok94
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-GUID: U-sooyx9o-0dPsnI0QPP6zMmdqzQkxMi
X-Proofpoint-ORIG-GUID: U-sooyx9o-0dPsnI0QPP6zMmdqzQkxMi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAzMCBTYWx0ZWRfX67S7ewqQ4Ba3
 EvCmylrYWkXgVBjBRNvHSwRLdBM5o15N8V4JEq+jtFadEB2yCl4+ZzfnBZ8x6EhJs6CDNYHF19s
 e19ddYE7LKHyiFtRWFzjtFbY9WD8pGxxuGo5j+Pommrz62jPhGpAXUJ2b1lC9inlwCnVYw2zGiV
 ZtNMtOdpqAsm2ydnb8lkXcj89/4fthObFEthE53mx2x3cpSEfOTCtmzsA28E/hsmNpUGfpk6hWP
 Z2OOSV61ABEEy9yB461NX+7T6kBZeIwig2+ZeaSVS6lcFG2eWya/nYpG2bqfFK9Zn6BNTE+fQ9b
 iZCOKZuC6ppPHZhDE/2E9+22ZY2usFCi/M3y5JsRqnzUqK1xmRvnPiIcSiInsSicEQrJN0J8bVh
 ypHD+EUWyLDfj8sBqq4sdaaLW1WcYuKzAmR6XGtfaYFByEufr9Br8eC6LyCvqEiPMxVeR03qLwk
 88tmBaUmNOiafNIB00Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAzMCBTYWx0ZWRfXxybbXhsghgpP
 tU1QS8XU9NE9jUE0biIIWIdu7e8ILlGaD3/m5W5uQUwdxiyRX19q7IAAD6p3ovbBLO41ORh3G70
 1abYc/JHse94vtgaAzpOHfgiV88N3mQ=
X-Authority-Analysis: v=2.4 cv=U6YHnuru c=1 sm=1 tr=0 ts=6b336448 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=ue2jlbql-e6wSx74InsA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 suspectscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290030
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_234201_820947_CBDCC993 
X-CRM114-Status: GOOD (  24.56  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 18 +++++++
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       | 35 +++++++++++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  7 +++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 55 ++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |  3 ++
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 63 +++++++++++++---------
 include/linux/stmmac.h                             |  1 +
 7 files changed, 150 insertions(+), 32 deletions(-)
---
base-commit: a786e9f71866ac875e994e166e555e1da57042c4
change-id: 20261217-stmmac-safety-fixes-7b91ef19b611

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>


