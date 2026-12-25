Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F16606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 10:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u8RX64es;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fMMk7Yzg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HXWY8OHD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FpdTOrNCMt01n2a9evuuSD8VO6Zy+505yDBZr1eSD8A=; b=u8RX64esGCJLagP+9t1R2clz6a
	hrW/ZlcQDY3ISvaLf5P6ceBSo7JePFmbpWpmmd4SAQQJBcrwilHX4YNFOByufL/4NTIM+o+jgaYnW
	E9wtbjnesPKHFsaj+EI4jxF+Z96YpoxSB4f7aMg467G2DrLrhm6jnRnDD6uz2BYF/l+iTu4W+ulEO
	U6D5GgPLmVOEva7K7FJw7DtwhUk8+yalXcEz2JcR+Evn8j+PyeC153ZV1oMx95RHqCANmHVYKVP6A
	alst0AQmbjprOYg+pSqkQa7rCJOrR5U/tUUpu1J1Y/mRd27QWQA4cMEcvRCVD8DlnuTrSrf2pWgnh
	lhqssoIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh2WA-0000000GE5A-2MWL;
	Fri, 25 Dec 2026 10:27:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh2W8-0000000GE4b-0ggy
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 10:27:21 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP861Gv2015682
	for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 10:27:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=FpdTOrNCMt01n2a9evuuSD
	8VO6Zy+505yDBZr1eSD8A=; b=fMMk7YzgTqSqkfNpRcQG9rBSA9BoAH3GqkDGy3
	M5ddV3BCQXNzFx/jyVWTI8dbrNQrKIaclSWdAu6LZU2ns2OGqsH6PLvJJvduQC3T
	ZQEnRPWQOIRUhLcjfGfcL9yuPiHsL5V7mKL1jafVRCjS6b/mhCFDI7lzjC0PB99H
	o7M8KmB2Hr50D+p8DAVIXeZkhKDI+yM4uTwowBC1euvFCN+oTM7/es2ndsC6wLjR
	1FTJBnDK91Snku3u14aLV/EbwBgvldKZYimAhwofHxwYx6vDCEt8evkf5IidaTRl
	BR1SOrqFgns1E4KDPpvKRH0x5yWnJuOmdqooR7EXjAPf3doQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js992sqas-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 10:27:19 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc3799ae1bso416553a91.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 02:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798194439; x=1798799239; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FpdTOrNCMt01n2a9evuuSD8VO6Zy+505yDBZr1eSD8A=;
        b=HXWY8OHDC8xfzlXj1L/0GEvGznNnl1ulyQWxLaCcMnsUAj9Js2lGI+s/BJ3/29rPW/
         X37TowWgHXUWI5E1pbhE0kCWgwi0yQ9cbVpp46apqoxzVxS4UEO9o1x41JfqBXyAGUy6
         LBl8xJO7NMVYudYxD18KEOS8RrXMdi9b/50D2dn0xoCrXD4JNJOhWvfESiVGLwhmoEIp
         ALrqiO6wZvlcLaAb1nuYbz7ea0uXqtEkL2dGtbkB9S3zVUgkMBOYyayvt3IT96g629Iu
         X0fefS+dU3X0kTHgphQiOmKsTGXzblxYZWOZZtKDRCQN6nt8PbSVWLWgNkTVtqAcW8LS
         BIGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194439; x=1798799239;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FpdTOrNCMt01n2a9evuuSD8VO6Zy+505yDBZr1eSD8A=;
        b=2rFKOrsUTmw7zI+w9k8VHXXj+Towim2Uk3ik5fSNEwNaTgfgeSzvGJbCYzm15t7d2K
         d/+I5/yrSfEciwJxQo9vpGEphQzmGZa0zxPDcZFtRxhPJhIT734E0RIBKTaOixBzsoXu
         f5lRYWSV3IBsGDxQceZR9qHGA9oqhPHs3QpGIOgyUFbFyx2wDgQ4KcqHU22Ls3D4HHCh
         wOPDykbtcCYiqaI85lMze/dwcqJjggkPDu/YIBz9GmKXvWilCoCpoGVrLt9/RqDYSGG3
         cGmK9pXYwyZBQpQIFbuot0eh9F6C7YC5uW2LnH0fKAtyZYYio97V/i/v+sBe2ZsUY1O7
         Pdqg==
X-Forwarded-Encrypted: i=1; AL+hErHQvHXi7/KiIQLd+5dNc0Cgo6Dt7UZghQZi2Gsdyy/adj+LBm3MXLe2tU1kolMS2y43eGNDaAPGvW/GSQZuOPEJ@lists.infradead.org
X-Gm-Message-State: AB4q+uGOl+NEXblxHXWqTLwMYYvqD6vnLFUDRozDpOBtvKdI9cyOaut5
	rXwcNN003pnUmNy2DfmeOuXqVP3N+Q2E5WNEumevur/F5S2hqQ8ecSjmDA2cKwJqo1/IpNzdIhh
	P0x10aE0mu72BLGM6RaSMTjie0bhNXB4w0VxC57igmAZ2KwuP292CPPbQsM4wijYP76iTHsvfC4
	gAQg==
X-Gm-Gg: AZFdTZcozcM61yFXGxGXK6q39fFNEd/zq9a9ZaAi+oDrN7CiGHCTcPIjr0wu28FQ802
	Tb947iCi3MFV+PGB51ZRZncooE47JaZ6aQjhlmiuYHP52HMZK23d188C94CXXCNp/p16KRASwiZ
	OA9I/laxoWczrK6oU6P4ERMvnbaEEfB60RhqEd1k/fI0XFXIgFdNOghaP6VRhqIug9FFI2wBXrF
	KL+tGqTxO8xaty8IbN9T9uHp4mmV06P+N0BY7rq69Qvhua3W2I0YfcV64ScOZtBJhwno+YYkw5n
	mR9n1wscq2YFgqw3J6dbpK/qg0KN41S6jGW/aWnaQD/YdAuYrhaGwOVpnhpvSziJa3Y/dU/eFuH
	z96KmrTbYlQF9GZ09FPYxIDwY4eHkrDIJ1rYTcKfVB8he2xEHZft7BRO/cRnabz1STHUhqDHYEp
	tjv9TVJR460JM0Ciyx
X-Received: by 2002:a17:90a:d448:b0:3bb:b96d:c09e with SMTP id 98e67ed59e1d1-3bbbaea0d6bmr12115158a91.7.1798194438344;
        Fri, 25 Dec 2026 02:27:18 -0800 (PST)
X-Received: by 2002:a17:90a:d448:b0:3bb:b96d:c09e with SMTP id 98e67ed59e1d1-3bbbaea0d6bmr12115123a91.7.1798194437772;
        Fri, 25 Dec 2026 02:27:17 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm18888483a91.8.2026.12.25.02.27.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:27:17 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH net v9 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
Date: Fri, 25 Dec 2026 18:27:04 +0800
Message-Id: <20261225-stmmac-safety-fixes-v9-0-5545d6eacf21@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPhELmsC/33NSw6CMBAG4KuYrq1hipTWlfcwLko71RoBZSrRE
 O5uwY0LdDPJvL5/YIRdQGK71cA67AOFtkmNXq+YPZvmhDy41DORCQkCSk6xro3lZDzGF/fhicT
 LSgN60JUEYOnz1uG8SI8H1mBkx8+QHtUFbZy86ewcKLbda87u5Xz8N6aXPOPeGECntsIL3LdEm
 /vDXG1b15tU5qC+/KbUMlUmKlfaqqxweY7wg1JflBDLlEpUlSSQhXaucAvUOI5vAUu1bmoBAAA
 =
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798194429; l=8462;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=12YKsR3hrElJv6hmS2SpQPuNguzwc0eU66NxfmZmwTE=;
 b=jSSCiOirNz7kfcYj7rC0TrzrQnQ/ijj8ny2/Me6pN1flb8U+ajqboV8jxhRaZYWP/dCDa7iU5
 YVr6LOYRPOuAF/4XhgSVr3BI1AnHKc4eyc7cLoNlFVtodZ7U64sie0s
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-ORIG-GUID: mfOUkFfK2atYQNkOwHcIydw5cdgJQIbz
X-Authority-Analysis: v=2.4 cv=cdtHPXDM c=1 sm=1 tr=0 ts=6b2e4507 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=LtNQtNUC7mCDWoePgDUA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA0MSBTYWx0ZWRfX2Tf6HZ/2/GpN
 /qFHJYSklERb2yS9KBE3l7rG/ejT7lyhlmbVsRHpclfFUU/BL5saKTfzVdGTvOQOpKbG/ijGQmG
 iamKqzJSdNc9ugbBMJ4L8JnXWpo4yb8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA0MSBTYWx0ZWRfX1R9PisBfwAOo
 laSLkoe5p8jU5NNhpAXM8bA/Xi6ksAURECAgxcNROvetD6SelPF0X8J0+EXGxt4OqeHip252Vwv
 DeampGkB6tOeLz1SUva2B2w6ecbThCg8PkQq/K7CKghokhioi1Oeiz3zDzQYp+CBNqSHN4iU94S
 +JS47MRsjvbyRPsWGw9TF6Rpdu31jT6Y0EnYKBaKoN0MlznmbX/nfDqsJpLCh7zfBA/LDn6wL7X
 m+X6XY5aOP650svsGeYheXSv/ZBUmQYct7W58qkxXpQBTQ/TZTOVPgBuN8dVK6nuTLn6N8nlKu3
 0NVDUIh/rD8Vkg63P1mMFQZyrlgXp/uIzhzaMdjgFlH8FVOCFYxSBsVKZFpjtIFJDt8NPB9jfUE
 u2APNupkpr4AlNtAPcv5NpZ4GC+gRb8LsHJwlB9dC9dCBVmCcNCBxhTnDb8Axy460zWqzmaxtbf
 C80b6evDSzMkEx7hXcA==
X-Proofpoint-GUID: mfOUkFfK2atYQNkOwHcIydw5cdgJQIbz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_022720_221178_560E9F65 
X-CRM114-Status: GOOD (  24.68  )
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
intent of commit 5ac712dcdfef, but I don't have Intel hardware to test.
Vee Khee, Yong Liang, could you confirm this is fine?

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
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

 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    |  18 ++++
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  39 ++++++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |   8 ++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 118 ++++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |   3 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  63 ++++++-----
 include/linux/stmmac.h                             |  21 ++--
 7 files changed, 219 insertions(+), 51 deletions(-)
---
base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
change-id: 20261217-stmmac-safety-fixes-7b91ef19b611

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>


