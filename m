Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87136606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 07:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i/Fl7OAQ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NpIa/6bF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YQsxJMDl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=; b=i/Fl7OAQQYMuq2
	hvWDesQNuUBVUs2PtGDfl6U9cc5YGw+9VUC2vzKu7alzeRYi1UheLGNM3PcBx7tXx6yvt5nm4w6Nc
	rjVzhIe3wsuTsNjduACOnJuaA+uGBf27Cv2xKKfxGrEivFjdVK+NvOtdoScmiOCAPtL/vwkASpoac
	adz5+ExB4JcFU4WBTGzcYdqs7MiT+I0Bh7XEOWXjMbAF1ydCoqifmAzaHScZRKHeMXChK9sBQYb+i
	U+0msxYMtrx6xJUs3bUQkdkydC9/Vz7Vzx88UztEFebh2w6xWhH745HXlz60xi2zH5glnxSTNS60i
	tAAgKYSVrXy40IHr4Wug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRqY-00000003YUg-1SzK;
	Tue, 29 Dec 2026 07:42:14 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRqS-00000003YTN-3bOD
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 07:42:10 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mJ9R1885670
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 07:42:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=; b=NpIa/6bFQU4wnv0o
	TbtdXNQ+cm0MUGLD9KY6V8Wh1S6E9vgAkCIadepREra20HpPgPq+1f98JgHwtOTD
	dVN9BkkZI4hEnLrIPV8mQWgbFLdWP2Oj1ekEE8Vc5MLi+cCInKyNHPNu9BAkMnHN
	/U1pBz/EsDhsAm3I+gRskimstVgOlUEFQpqJKwfCLNpJHeGzNWbIbL47qlo+3XuV
	5eU2MW2YHDXF/u3SpUJXS7kGrk9qQLb8k4SaoAN+3e8IfOTSrEA/6z28fgAVcc0b
	n4QBVXRRpZNgeCMyGDPgMrW6NZrSMqC2RVMJkkg/6Aab4LP0GGkoYBiOFsW0x47v
	u2Ycvg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qhj30-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 07:42:08 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2c860dbd2so4176254b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 23:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798530128; x=1799134928; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=;
        b=YQsxJMDlghonozVh3W4MSfE3Gl4z1v04DFhGnc0VAjAeMP1z/YHcUFuDDNfyKhifgm
         Ti/SchTMRi7oPe2mY5mWQJoElyQ4wXJgF9uQHJclWbfb3QFsA9m1oDYuLwcZI9/Jcyte
         EIipiP4yseuICQJ8JMMkHMiHoGMWHDAkyQJVsZ9JmCpHiJh8oSnSZFFe5njghvCYJrV5
         IcDr+qB9lN43M4g9Sa9Wx+8xQF0mGdHbBGVzgqou+Yk/Wu9ndHJ+VwQzVoL8FFHZtLRp
         IzPQWkSJRvRpUZuhZtyWdsb6e++emxXRSK3GRi6FP+oJmOh3vBM55gbIYfEhlUgMsWq/
         vH5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798530128; x=1799134928;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=;
        b=qlj46/RAgDO2BPKIvffxBg5IHRW0jMQNG7CDvrXASa7gpQYxDBye1TVMd+IB6FzKsU
         Khu5PR3YQek9EOHeKBYSVhlg5tgkjJpCg5Ypylnhm8N1qAO4PsgXTdJw7DUOp/QxqxBv
         6jm71Ajfuuie298auJTJ5dOTb0huc+hIEpinK4B0J6s4/7yxG1umvJXGmg3+rhoSyYJS
         fDiplxo22k0g8wMcgfK17rvOF4JrStP0qgLxgHeDVEUxRMu0RuCM7zqKnbc2ZcCk6VbI
         SrhnyNLVtlYM2d1FqQnfsM5KLXZbanGX0+Xk6vmE2v9UkPEwDB23kHLUVuYRTaVwC5hT
         n61A==
X-Forwarded-Encrypted: i=1; AL+hErH7gEDCb+AexYdjatST+k2RO0sbQDDOQBtlumaxSAX/HUgzl9s7D7XuUsbRVrhIzbGu8tvxMoh5oXurjusgHHHn@lists.infradead.org
X-Gm-Message-State: AB4q+uGKzLMrwN3sx86je2r1t70TEbjTKjtMv9wYFah1ntLBFJQrdwRM
	DGGnm6rEkMBLNVroVijsDihnC6DTgEnn+aGlttsb9uRVzN4bwKy99+aSt6pQrifWpaqWQtIgHIJ
	LFSLiVt9tYaU7tkvw88u8XwYi1EFUqF9/EGeI2qaoNAumCxRujMBbTL+KKDc4TuUMKzLxPuFk/I
	pHCQ==
X-Gm-Gg: AZFdTZfi+d0VaBDiBgCmG5N5YMEIViUtl9yt6Hq7Zwy0K7MwLivohU2K0axh2JxGPDz
	NWK1FvKmw7vpnRWghP6n25M4LcJCXHv6c/unnCQ9usum/PiyUWW7mOt23c81nL+n5l+JiXu+gSi
	OZbPpB0BPkhwDxHRbMGrBko6rqf8lieV/YoaFNwu27/eEpg393QNcKnYVR0dL0hW32Gg3s/PXF7
	I7khHFoy+AhdGF0Ua3tXG/oxtfuIrOUrF9WyM37bOZgVnssEZZMDpDKXZT1ssSnV7TgSj6agAiv
	v9y/6o/gNTds7P7AceP96eOowXmaNaGeunxO6NqH91whNrK5zfWgU1Eh+jlsYl2qM3VpG0cfodw
	ILAR4xVY7llx0akfZ0n58f5gRgrn9ibZuNUskOY6igMcyMbb7rZ5AoA+AGn+moY6nBvuJRBbQy9
	thKPT0cG68rtGm8bip
X-Received: by 2002:a05:6a00:10c7:b0:8f2:2638:b7ad with SMTP id d2e1a72fcca58-8f274dc27d7mr11415805b3a.14.1798530127550;
        Mon, 28 Dec 2026 23:42:07 -0800 (PST)
X-Received: by 2002:a05:6a00:10c7:b0:8f2:2638:b7ad with SMTP id d2e1a72fcca58-8f274dc27d7mr11415786b3a.14.1798530126952;
        Mon, 28 Dec 2026 23:42:06 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm22274831b3a.44.2026.12.28.23.41.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:42:06 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 15:41:47 +0800
Subject: [PATCH net v10 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-stmmac-safety-fixes-v10-1-c83c5d9a2db0@oss.qualcomm.com>
References: <20261229-stmmac-safety-fixes-v10-0-c83c5d9a2db0@oss.qualcomm.com>
In-Reply-To: <20261229-stmmac-safety-fixes-v10-0-c83c5d9a2db0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798530110; l=5583;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=JK94NhtHY4Gw+3qb5E3XqQLRhvdLAIZMss3EzqLoJ/I=;
 b=z3M17pLxhoEzLUbPPoP50H4y4uDZ5c9h6/UKvMKSNmP+XDpgD7sqJCuffb8F6PiA2S2y1vCEy
 Ptc/X5L3ge4CKbGUJAbXn8xXjChi76faQFjTbK34N9P4dyJWMUW4lW4
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b336450 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=eiKkAcUCDHOdLUrZml4A:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: 9_RzJIP2MkByn3PkT_BrmenSaKlTS-TJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAzMCBTYWx0ZWRfX9exhZkT/gOE8
 g9lbR4EUYQzOFIwFD4ZFQkKTSdRzYHO489VFPRyAYEvLUCX3UJ7Rda4OhNGC9sJVdgod+vKUtmm
 qsl1nS20+DH+1+Y/vr59SqckGQ2KEkIIPc342VVWnzSn3nSQpJf6Lvu5qMuriAlVEzhiCjg1IXY
 X92joyLng7avWDJGAr/SFonzWKDmSH4LngXPs43Lm+s59lgVNeONNIys9icOt3OjyjNjrI+1QL/
 Zhlf1iUxX02zRbHKktzo8UdSofLRfJGsvdRso/rVXXGSOxFuNUGLfQHcBQOpMbJSixvGQ+L8V97
 YMBQxtQg5cojxtBbe6u4clBNOpCLYfkG53WTHPuyt4o+U9qc1xOg0Fx2UH5j7TbNZKHMmMKHY8v
 nklm5iSFcddRnjNTORNHpTc0dGx9c5rUKEP6uPM0u42nIu88y7S7OS2rrpufNeJCffwDOul1GAS
 Dlm3YwlpIdvBbkeYAmg==
X-Proofpoint-GUID: 9_RzJIP2MkByn3PkT_BrmenSaKlTS-TJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAzMCBTYWx0ZWRfXzCMvbsZpKSg5
 inu/Lpnni+ab1CDs2mQPMRzNAZd/pZJlnE1CTd90PZydSd0JSHAMI0jl5ne+KKcj3JOz6Ni2Oas
 5VWtsjgG/yEovVACtbOFC/XLXVNkBjs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290030
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_234208_921363_D38C7C7B 
X-CRM114-Status: GOOD (  24.38  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After a functional safety error (TXUES), stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset fails.

Commit 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback
during DMA reset on sa8775p-ride-r3") fixed the DMA reset timeout seen
when the PHY gives no RX clock at reset time, by enabling the SGMII
TX-to-RX loopback before the DMA reset on needs_sgmii_loopback
platforms. However, it only enables the loopback at probe and on
runtime resume, through ethqos_clks_config(true). It does not cover a
dev_close()/dev_open() sequence with only a short gap in between, which
is what the safety error recovery does.

In the safety error recovery path, dev_close() and dev_open() run back to
back. stmmac_release() calls pm_runtime_put(), which only queues the
runtime suspend. stmmac_open() then calls pm_runtime_resume_and_get()
before that suspend has run, so the device is still active and the
resume callback is not invoked. The loopback therefore stays disabled
from the last mac_finish, and stmmac_reset() runs with neither the PHY
RX clock nor the loopback. The DMA reset bit never self-clears and the
reset times out. Any other path that reaches stmmac_reset() without a
runtime resume first while the PHY gives no RX clock is affected the same
way.

Add a new pre_reset hook to plat_stmmacenet_data. stmmac_reset() calls it
right before the DMA soft reset. The Qualcomm ETHQOS glue driver uses it
to enable the SGMII loopback and RGMII_CONFIG_FUNC_CLK_EN. The loopback
is still only enabled on needs_sgmii_loopback platforms in SGMII or
2500BASE-X mode, and ethqos_mac_finish_serdes() disables it again once
the link is configured. On the other compatibles the hook only sets
RGMII_CONFIG_FUNC_CLK_EN again. That bit is already set after probe and
nothing clears it, so this is harmless.

Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback during DMA reset on sa8775p-ride-r3")
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 18 ++++++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/hwif.c             |  3 +++
 include/linux/stmmac.h                                 |  1 +
 3 files changed, 22 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..7968b6445292 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -632,6 +632,23 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
 	ethqos_pcs_set_inband(ethqos, interface == PHY_INTERFACE_MODE_SGMII);
 }
 
+/* The DMA soft reset needs an RX clock. When the external PHY provides
+ * none (e.g. CDR not yet locked right after serdes_powerup()),
+ * needs_sgmii_loopback platforms rely on the SGMII TX-to-RX loopback.
+ * ethqos_mac_finish_serdes() disables the loopback and only a runtime
+ * resume enables it again, which a quick close/open does not go through.
+ * Enable it, together with the functional clock, before every DMA reset.
+ * On other platforms this only sets RGMII_CONFIG_FUNC_CLK_EN again.
+ */
+static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
+{
+	struct plat_stmmacenet_data *plat = priv->plat;
+	struct qcom_ethqos *ethqos = plat->bsp_priv;
+
+	qcom_ethqos_set_sgmii_loopback(ethqos, true);
+	ethqos_set_func_clk_en(ethqos);
+}
+
 static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
 {
 	struct qcom_ethqos *ethqos = priv;
@@ -951,6 +968,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	plat_dat->pre_reset = qcom_ethqos_dma_pre_reset;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index c0560109c90a..072358966460 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
@@ -102,6 +102,9 @@ int stmmac_reset(struct stmmac_priv *priv)
 	struct plat_stmmacenet_data *plat = priv->plat;
 	void __iomem *ioaddr = priv->ioaddr;
 
+	if (plat && plat->pre_reset)
+		plat->pre_reset(priv);
+
 	if (plat && plat->fix_soc_reset)
 		return plat->fix_soc_reset(priv);
 
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index a67f1f71eb28..d01ab35bc712 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -280,6 +280,7 @@ struct plat_stmmacenet_data {
 	void (*fix_mac_speed)(void *priv, phy_interface_t interface,
 			      int speed, unsigned int mode);
 	int (*fix_soc_reset)(struct stmmac_priv *priv);
+	void (*pre_reset)(struct stmmac_priv *priv);
 	int (*serdes_powerup)(struct net_device *ndev, void *priv);
 	void (*serdes_powerdown)(struct net_device *ndev, void *priv);
 	int (*mac_finish)(struct net_device *ndev,

-- 
2.34.1


