Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB96606A335
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 08:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iqJy//xz;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KJYvpWCs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ce2bvKpe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FeNgMvCt9DVTIRaSWRUOsA8/yIzWTvkXIcgiC8EfzK8=; b=iqJy//xz5IwaYi
	imlFuw5E8+eFgcwxoOWTbEZwzJd49qlBsjczQ+zUa1LFoiPK3q2qh6Wvs2esXxbrFwUZ0atx01z9v
	g5yzH9PSUWDqappfZ2LS/qJQAqFMht7KlpiAjgztHVsHsrVCyztEUm1gFhvVOCeparNZtqfs02i8w
	BTwsG/L3UdEC/aQ8igby1tU5uxsla/W4a7wdjtDlYGswwKYbYxvdfBXonY7pcJ99/x5i3dfxl0lZs
	GhBCVJ38r8fKJvpDOKhdWgQ/kwctAoEe5+ZHeXrBryxL87WoWLjPKxvTtjOvmulpYhmkvZs5sLaFt
	CbDvfJ3SO9+bWLSWGpZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xip9X-00000005EFY-2Akq;
	Wed, 30 Dec 2026 08:35:23 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xip9Q-00000005ECT-0JPO
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 08:35:17 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6ajeG3308051
	for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 08:35:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FeNgMvCt9DVTIRaSWRUOsA8/yIzWTvkXIcgiC8EfzK8=; b=KJYvpWCslkSlxErp
	D2S6KKL3g6F4+EQtbMqWKIxVyqsE7SGMpgCAuZNiyyMQU8rFdVJE6LaytNydRFjG
	vZkFduxObp9mbKT19cqqISkQnmclo5IoRH1UbdqIelKhM/EvEPFclfeNWDIm/onZ
	q8b0lxwZRLEpsonceR8m9no90NSv6jUeg0hGVckoq6/MjsUnmSGqt5EPL7GYena0
	VNyiWFxqDqO5z2EIrj0wEUkVcUxjkXwxD3Jlzn5clMHRT4EGn7kpXICO9rGYBcRm
	wjVwn5L5c7nzBbAEP0i/eWIngICrDTsU5foeKnNJKfKlDmDIapOJRnR6xNnZ/jCI
	Rlt3oQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevt2my-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 08:35:15 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f2299aeab4so3482911b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 00:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798619715; x=1799224515; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FeNgMvCt9DVTIRaSWRUOsA8/yIzWTvkXIcgiC8EfzK8=;
        b=ce2bvKpeR0JSpZiBXT4y/d5mYytzKTauULj3XOUkIIM2RYsyQLKvR5OHQ3hzpJLlyD
         +3Dq1lFmGwxGVAT4jUv87/Nzuh4ijbIwvYC0rlho70N4PoVCBsiONbR7e5bSBOKZPgbS
         JkejHXACgbzS0eBKgYue3NfKQDB2cEX0T0Ncwf7dXHCPH3WHy3CacxRhd5RB3ShiLaPT
         xc3ekdrKmwoJsxgQhGw+OP9dOjUj3lQ3y8R9KqD2epbVAK+thqtvfZeUi+FijOrxaeg/
         pC7vRYa94V5K98D++ORdaEjhqNfFSbP190Q69zf3/D/vkkyMegzQ2sC37bg5gav5gwqx
         BzVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619715; x=1799224515;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FeNgMvCt9DVTIRaSWRUOsA8/yIzWTvkXIcgiC8EfzK8=;
        b=HD26ToHMxIFwGrcRv/QtK9CLs/y925E6dSgscIo8XEmslEHdk/3loMJtc2uZy0b+1s
         kPPzavZMJbBltdyVhx5dhjVmAj2QIUNpjrAXyG5W8njMyyai89dnL5iHcvkOHcVHjFlT
         u0KYaqgrgnqcvkfq3wv6faVG9VMH+dYS+1Ls6QQngVdNj5EYQTlxNVpc4c0YbdH8G8JT
         GHdPGUU9NUB0X5kYn/52I3UZFT5O2I2trSXfvohuzyNrOWCkX3fAwz/5I7TmT44cSj8W
         6SgpvpM1zhn44NVvak2iy1pFmU8oPgqMPsf+rCtTRIzI9QklnSS0VI3FbmJfy2eFBroJ
         YVOg==
X-Forwarded-Encrypted: i=1; AL+hErFOs1OV13xZNjP7a7646kPdk4XMqZGAANV+SlYcRNzUhfduvlaHQ+48s9hgJzYXN8CuzhPIYhK03dhbx6BlBEtP@lists.infradead.org
X-Gm-Message-State: AB4q+uGkrIPj4ECNJWasvPDyLapipAA9kiGtcX/sPXB0iJuox/O5pPYH
	A1b+UitYrZPQ2csRmyITkxxlFUe2pJ5F+7CcOWdLDp1ZJh8t9hiDk5xEMiKYbWjg1Z5BOiU7uSq
	M0dq1GigZPDKqvuvXnZQ9Dj6hjS/BzgaoyJJJaPoikVODN69/s28F05egRjbMKkOrQ7JMkMxf/I
	S+AA==
X-Gm-Gg: AZFdTZdDJUtQ1/qGjM+ZWTYxw2e69T11f3ZJCNsUJCBjvafckznRHZXYhEaQAAcLmvC
	4jvlyeFzmM7sVCT5wzJNXzEjaQENqWMOQNT9LhdFVYxO8sydSLlqzNSGNmF9JS1NGNYxsC29NgR
	JNoDfp9iUbW05Xciih00xvajsZby2hOIlC2pCRTgKBxr6/lnsZF4n+Jx0ySKu9A6+ZWbMU2Q1Sh
	wFQQDZYlE9QNLg131fK64DTq0sTwo9BEOrBe2yHWevA89pTWQyuKRgNJVelObo4BKyYzbJdJEP3
	mVzZXN+LwTtWwJvHMyQFKPGKaKWF/ySkHM7QJJ0sdTLL0vrAKNQFOvktLLKY0/mlKBJPdn9jWmN
	B9ruBv7gYFrysnaiw3hXzIXsStT3FOD4DOrCHmfDCN9X30X/Lp+HSqrlfEK5CvkO+x8/RVLfwXb
	Sx+8jvdORmiXM7C9mc
X-Received: by 2002:a05:6a00:238b:b0:8df:dd76:648 with SMTP id d2e1a72fcca58-8f274dfc5c8mr21066843b3a.52.1798619714688;
        Wed, 30 Dec 2026 00:35:14 -0800 (PST)
X-Received: by 2002:a05:6a00:238b:b0:8df:dd76:648 with SMTP id d2e1a72fcca58-8f274dfc5c8mr21066824b3a.52.1798619714197;
        Wed, 30 Dec 2026 00:35:14 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm24186756b3a.49.2026.12.30.00.35.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:35:13 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 16:34:55 +0800
Subject: [PATCH net v11 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-stmmac-safety-fixes-v11-1-d6d144db9c69@oss.qualcomm.com>
References: <20261230-stmmac-safety-fixes-v11-0-d6d144db9c69@oss.qualcomm.com>
In-Reply-To: <20261230-stmmac-safety-fixes-v11-0-d6d144db9c69@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798619699; l=6674;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=k6YQOfb/JxaV1ib3Ei/eYN7JZgNlBbEqjmwc8lDkrx0=;
 b=jQDn6CbH5FMEWNTjFn7BvHUTuKxApIz9qxpa6sk2t3LVmYUK8AZvqOj0toCo7qafMSJPluTZ6
 buDLDVVSFC8D3L4snmMPpuPPj0gTybkQK8UBOGfyXdqfoGv1xcO875e
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMSBTYWx0ZWRfXxi5MOd6uNJah
 xbu+Mb27Vl+SpmwO6SVFF1OHvfasTa4Raqv/oMgoJ3KT4xJ7luLBnTvctYD6VuMD0Afhf5+LIpW
 r+PcFDHu/QU5EHisZjq8iCaE7Y1m9cA=
X-Proofpoint-ORIG-GUID: E9dZk0-m9XTQQhRCy4gCKiv3cvPynv4v
X-Proofpoint-GUID: E9dZk0-m9XTQQhRCy4gCKiv3cvPynv4v
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b34c243 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=i8fJuL6xZ0dS4bqoJMgA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMSBTYWx0ZWRfX5X32oAuNSspP
 2d8s3I+yiuvFOZPKqH3wr84NXrZNwiO2ajqRz7Qztp3E97gbia9H5ktECVKjE15V2enUF8GvKgq
 lXVeacqJ0zcpF88qR2O6eY6fKwJKp6qvM6UdLgzZAeAceOH6VZSLW28Ken0JSWxSFFUPQcBu3gq
 RfQs9Ebth4FRYVQBGwkYCyZAZcYow9W4w3hjDVi+8L6T/4JzSZu/m5/9O/OQUIVcOQT+DUuFVOl
 18gKuFK23URE2aRIXDgqBmK48LK4IRleLpqAZyKY1brpHrpA1EEswXAKHZJVpIjAJ3CAzfZ4W/X
 JiaMYeox0NjbE9ZfoKZx5o1AFeoEyXo2A+QNFsJuMi3wercoLbU2WX53763VkomI4gbdbl7jKAP
 h3JODPj1i3Oqbkg0d0vSOpqsQ1ssssaAWvmDDDbnhqwSPT5m7Y/4r+bM3JHPO4ei+9ovcRY1+Lx
 TqaOKVrb6704KniUy/w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300031
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_003516_150782_5ECAF23A 
X-CRM114-Status: GOOD (  29.15  )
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
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 26 ++++++++++++++++++++--
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |  3 +++
 include/linux/stmmac.h                             |  1 +
 3 files changed, 28 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..48633e0a36e9 100644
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
@@ -706,7 +723,9 @@ static int ethqos_clks_config(void *priv, bool enabled)
 		/* Enable functional clock to prevent DMA reset to timeout due
 		 * to lacking PHY clock after the hardware block has been power
 		 * cycled. The actual configuration will be adjusted once
-		 * ethqos' fix_mac_speed() method is invoked.
+		 * ethqos' fix_mac_speed() method is invoked. The same bits are
+		 * set again by qcom_ethqos_dma_pre_reset() before every DMA
+		 * reset.
 		 */
 		qcom_ethqos_set_sgmii_loopback(ethqos, true);
 		ethqos_set_func_clk_en(ethqos);
@@ -841,7 +860,9 @@ static int ethqos_scmi_setup(struct qcom_ethqos *ethqos,
 	 * whether the device has already gone through one real suspend/resume
 	 * cycle in the meantime. Call it here explicitly so the wrapper is
 	 * always configured before the first DMA reset regardless of that
-	 * timing.
+	 * timing. Later resets that are not preceded by a runtime resume,
+	 * such as a quick close/open, are covered by
+	 * qcom_ethqos_dma_pre_reset().
 	 */
 	plat_dat->clks_config = ethqos_clks_config;
 
@@ -951,6 +972,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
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


