Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7C3606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZyUS1LdY;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FTR1elGD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gnlZsOqu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PzLnO6Lu+q73T6gfL07DG/mPzjhM0v8r2TKqSXCdycE=; b=ZyUS1LdYeEe7pZhatuaA5FZRHM
	ls8YMU1LDWkoGiDPJDmN/RakX3JxbAyMPVjfjhd0q5ByPUnAJ10pXB6C8/VIV3SOwObf0KSXGREJt
	+yANtICt78qxg0gaMQsfgwEBLxjpn1XLirO3eHzOSD/mH2REDRvSvf1s10gua7yZ0nFUMjtuzwWxl
	vpS1+CU81AK3GK7RVSFRYUPdgwiPtLyKSgImyThTNOwLgvYFw3lehHUAX3GYgVQi8gnLw75BET0oR
	QYatc2vagXK0bLF2m/HGg9BJoTkuYUzlPjecfKRkmk+lKvz4vBSAstimrn1djlhyKySZvsZ2xlP1a
	j7jS5j+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQU-00000005VHY-3DdD;
	Mon, 07 Dec 2026 12:02:38 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQO-00000005V7N-2hLl
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:37 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR7O5840444
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 12:02:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=PzLnO6Lu+q73T6gfL07DG/
	mPzjhM0v8r2TKqSXCdycE=; b=FTR1elGDwMXskPlp+I3AR1Dlf6Tmxy3ZmTWB1B
	hmzbqKAkVVs2rl1qy9DmwOUyvDO/S7Mli8owYwMHGKpx9Yanj50pf82M4KXU65QI
	qQc8xWvBwb0+4PFFUY+9cIo0vqmQgnRxKTynT8sRE+GXkUPGPjB0HTdsUeOHQ0oq
	00NO0tONPe1bSXgATNhgsrxLgSCpDRYYXhecseSBaP0fRE1DTC6El10CRzl8uNmb
	5CtAo2k6tOlo3IrbX/vEgzMMYdZDmHd4GMPZSsFnfU+AghGfD5R8SsQYrRFKlUde
	7JxpeQVWcN5T4tqX5Uoph7PuXR/8F6eWW/7Okl+u29K05cHA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9hcn9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:02:31 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2ec691518so3431008137.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 04:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796644950; x=1797249750; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PzLnO6Lu+q73T6gfL07DG/mPzjhM0v8r2TKqSXCdycE=;
        b=gnlZsOquV8/BSq83/OzYTzoXqmp+El6/q2KQY9hyhHVEZsNeRCHsytCH9bAItLTonP
         HxIn3CpKh9pepJex1TIoqKufXjJq/xYUxQ2xxIBNWoLsuznU5zRIzG6YREMVAShEEiiE
         4I+iUa5dMs/ZILvCX1l+i153j0MIFPuUCXDMhL7pf3ASMWJPSMM7ztYcHLT+Rgxi7uJv
         srABdYdplSKUj1na67Bww3ilJXf4ZMNOtwvxZgUw+bp/gIckD9WzxE5wT7zKaYtp0Wwz
         PqvewVYmJr/pcidYMfV19ot1y+MGk5XY+jXk5agLP67LwfF/vQviUZO1tFX+Pe+nVTr/
         ToOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644950; x=1797249750;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PzLnO6Lu+q73T6gfL07DG/mPzjhM0v8r2TKqSXCdycE=;
        b=IBDBPb0rUPezVAZ5sgO1f+drHOhO1U3AC/o3zdpBd05D4MyUIJWqkmPnsWl+8Fn23O
         0jp/0sUl6+zcfrgc5NBYGFv9X4AFfkWu6N4zBQRaazh27TNvWtfdUp5epYJ0H+NMeLBr
         aIU1U3/M9fE8Tgsop3rLZoDSHk08i3zWYEoa1sSiz9G8T4/jELtiruN1jhk96Xg5pYRr
         jJA3fh/EzqsLCtE8+whGddChNMsWcTcu4H/EvhFlSbAb00eKFdhqtJxmbgFQxkX26UPN
         aKy4YHehM1LgRVnsXcuwq+o5YLdTy5apDnXqBJpVaDBJU7VpAB4DtggzALjpPpUdVQ9/
         +euA==
X-Forwarded-Encrypted: i=1; AL+hErFHCmlAwzcV3r2qYgHNlzOO9Gunpzy6BVkpsJxmFrx5WzFErg1k6zYHkBSRbiLTgAWHY8W92tKsBK0ARMf5/vdX@lists.infradead.org
X-Gm-Message-State: AB4q+uEyxF1Ffx0nq68yfK/79LzP+Gg4w6ghKzlgUOXF53X0s2HeAFIx
	Q+KX7tVfY3iSSIPTzCH4TP/VWG/W+HbMwYW4slUO2NzNErjyHFWoXmhXAPr81Ww8aZtB35Fuirc
	fIrTo74CB2J7ttnSrzeh8cGPu0p9wo+V51yf3TybbGuE9yvoSVkg8pdnMBTYaBJiga6VKVVrm+u
	cfBg==
X-Gm-Gg: AZFdTZd7mGAUWCCKbElaTI8QKqWFKtauG37Zvh5iomDCIwlw1l8tDf8itmgfVH+CYoJ
	UWbjYYlT+hAC2U2Su/mMlhlNbFtg5MgvTcIj2Nt+GQ20JVKQZWQJU1Y4KaZ6gKIxWfTLqLNN8XI
	2tgK8Soql53nLTPDvwewrt/f66y5eid6lXred+rivV1OBYgoGIk5FS+pHkA7MtkAI7taia+p5t0
	yqjRQupnAH1KB+SioRdvKwm1ZhpaJN9ijfILaaaof4ERYaJQFhh/jo3NML6+n6UmZAR7tFdsVxE
	dV5a1fEIfwSToEUBtynPFcl8MKC4JJE3mpreA+3ls/5eE2WxWhPxWIZKZbHIsJ6M/wIcSPH1SuN
	LKO7SR5tXYY+P4jSZF8ol8OMHUhLWoVWl2GeufFijwWf1gBy+QYa2qZI1xViLI14=
X-Received: by 2002:a05:6102:1608:b0:7db:14ec:f6f3 with SMTP id ada2fe7eead31-7db14ed0d1emr2338841137.19.1796644950310;
        Mon, 07 Dec 2026 04:02:30 -0800 (PST)
X-Received: by 2002:a05:6102:1608:b0:7db:14ec:f6f3 with SMTP id ada2fe7eead31-7db14ed0d1emr2338793137.19.1796644949505;
        Mon, 07 Dec 2026 04:02:29 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8aadsm24238310f8f.18.2026.12.07.04.02.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:28 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 13:02:09 +0100
Subject: [PATCH net] net: stmmac: reject XDP TX frames exceeding descriptor
 limits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQrDIBAF0KvIX0dQSxLqVUoRY8Z2FlpRW4SQu
 xfyDvAONKpMDVYcqPTjxp8MK/QkEN4+v0jyDitglFm0UatsPSUf3NiL68N9c/LFRR4yrJuPy+2
 uNj1jEiiVIo9rfiBTx/M8/6BHiQRuAAAA
X-Change-ID: 20261207-stmmac_xdp_tx_unmap_fix-c7baf6390b15
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Ong Boon Leong <boon.leong.ong@intel.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        bpf@vger.kernel.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNyBTYWx0ZWRfXzWObpB+kaWXf
 hIgc+db+o5d1Wme4gMyuGDn3OdODufEAFe76Fud3nWlcLRXv5TbN460ZS10YgPI8u0Fd6voQpcT
 LYFNlfQ115/rXDCWRJEjRljHRIWC0upxeLzqp8vXHyPWvYfMRgICxyCEoeAZKIbwLc97285L+QQ
 Ao3JtjP0S2inYZ71eg0QY9ACguwmB4mcQK5FYPbLqn84y7JFK+uoTc59LrK3BZspmpC50t0DUcf
 +P2myQh9bvNzB2ElkzhDsJIvcI3ebUUaa7PgU459pUBmGpg7TSEtPHrPf1a3dSQ5NMif657pvYI
 53iSFCsUQ3xbXi+XlERZtCFIq8lQ1Q9uQJwklsCh02y27GcXWE0kRQmTltQ2Vh14aBy1q8fWdwM
 tycwZR7Nnbljd/O0/FjAzQkMSnIYoIQg5G7XfkDf9CYROuMLViWfFsO0pdFVgVnaI895217ycKQ
 qiX/ZGrWj9jk90uGJRA==
X-Proofpoint-ORIG-GUID: 5hUCa6MwEiEhzf_Zf3KR_afmluRl-TnQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNyBTYWx0ZWRfX4VCSh7GlxWyH
 OxwsANo7+0Zrg0bqk0ugy9i0N4hXbKilltP1YN8BBwQ15WmAz8qBiWJo9WoXsaK/fwkI5DPOp+S
 s1O3OQveZY42wbt/5gKJfBQJC7vjRwA=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16a057 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=nokd3mTk8RsuPNLMIUAA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: 5hUCa6MwEiEhzf_Zf3KR_afmluRl-TnQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040232_827353_3C4EC0CB 
X-CRM114-Status: GOOD (  24.45  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

stmmac_xdp_xmit_xdpf() maps the frame head and every fragment to its own
TX descriptor and stores the buffer length in the descriptor's buffer1
length field. The width of that field, and whether a second buffer is
available, depends on the descriptor type and DMA mode:

 - GMAC4/XGMAC use a 14-bit B1L; the driver caps it at BUF_SIZE_16KiB.
 - Legacy enhanced descriptors use 13 bits in chain mode, capped at
   BUF_SIZE_8KiB. In ring mode a buffer larger than BUF_SIZE_4KiB is split
   into buffer1/buffer2, but the XDP path never programs des3 (the buffer2
   DMA address), so the DMA would read buffer2 from a stale or zero
   address.
 - Legacy normal descriptors only have 11 bits (BUF_SIZE_2KiB - 1).

Frames received through XDP redirect can exceed these limits because they
carry the source device's buffers, and the excess is silently truncated
(chain mode, GMAC4/XGMAC) or misprogrammed (ring mode).

Validate the head and each fragment against the maximum buffer length for
the current descriptor setup and drop the frame when one does not fit,
rolling back the descriptors that were already programmed.

On GMAC4/XGMAC the total frame length is additionally encoded in the
15-bit TDES3 packet-size field, which the per-buffer checks cannot bound.
Reject frames whose total length does not fit in that field as well.

Fixes: 8b278a5b69a2298055b99895ddc5b5f4ab430df5 ("net: stmmac: Add support for XDP_REDIRECT action")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/common.h      |  3 +++
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 31 ++++++++++++++++++++---
 2 files changed, 31 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index a972bee66504..d7eea0629806 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -525,6 +525,9 @@ struct dma_features {
 #define BUF_SIZE_4KiB 4096
 #define BUF_SIZE_2KiB 2048
 
+/* Maximum frame length encoded in the TDES3 packet size field (GMAC4/XGMAC) */
+#define STMMAC_TX_MAX_FRAME_LEN	GENMASK(14, 0)
+
 /* Power Down and WOL */
 #define PMT_NOT_SUPPORTED 0
 #define PMT_SUPPORTED 1
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 39a65e9753ab..7b30914702b6 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5294,19 +5294,31 @@ static unsigned int stmmac_rx_buf2_len(struct stmmac_priv *priv,
 	return plen > len ? plen - len : 0;
 }
 
+static int stmmac_xdp_max_buf_len(struct stmmac_priv *priv)
+{
+	if (dwmac_is_xmac(priv->plat->core_type))
+		return BUF_SIZE_16KiB;
+
+	if (!priv->plat->enh_desc)
+		return BUF_SIZE_2KiB - 1;
+
+	return priv->descriptor_mode == STMMAC_RING_MODE ? BUF_SIZE_4KiB
+							 : BUF_SIZE_8KiB;
+}
+
 static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 				struct xdp_frame *xdpf, bool dma_map)
 {
 	struct skb_shared_info *sinfo = xdp_get_shared_info_from_frame(xdpf);
 	struct stmmac_tx_queue *tx_q = &priv->dma_conf.tx_queue[queue];
 	bool csum = !priv->plat->tx_queues_cfg[queue].coe_unsupported;
+	int i = 0, max_buf_len = stmmac_xdp_max_buf_len(priv);
 	unsigned int txq_thr = STMMAC_TX_THRESH(priv);
 	unsigned int first_entry = tx_q->cur_tx;
 	unsigned int entry = tx_q->cur_tx;
 	unsigned int num_frames = 1;
 	struct dma_desc *desc;
 	u32 tx_coal;
-	int i = 0;
 
 	if (unlikely(xdp_frame_has_frags(xdpf)))
 		num_frames += sinfo->nr_frags;
@@ -5321,6 +5333,16 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 		return STMMAC_XDP_CONSUMED;
 	}
 
+	/* On GMAC4/XGMAC the total frame length is stored in the 15-bit
+	 * TDES3 packet-size field (TDES3_PACKET_SIZE_MASK/XGMAC_TDES3_FL).
+	 * Checking each buffer individually is not enough because their sum
+	 * can still overflow this field, for example for a multi-buffer frame
+	 * received via XDP redirect.
+	 */
+	if (dwmac_is_xmac(priv->plat->core_type) &&
+	    xdp_get_frame_len(xdpf) > STMMAC_TX_MAX_FRAME_LEN)
+		return STMMAC_XDP_CONSUMED;
+
 	/* Disable TX checksum offload for jumbo frames on cores where
 	 * checksum insertion is broken for oversized frames, matching the
 	 * stmmac_fix_features() workaround used by the skb path.
@@ -5336,6 +5358,9 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 		enum stmmac_txbuf_type buf_type;
 		dma_addr_t dma_addr;
 
+		if (len > max_buf_len)
+			goto error_drop;
+
 		desc = stmmac_get_tx_desc(priv, tx_q, entry);
 		if (dma_map) {
 			if (frag)
@@ -5347,7 +5372,7 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 							  xdpf->data, len,
 							  DMA_TO_DEVICE);
 			if (dma_mapping_error(priv->device, dma_addr))
-				goto error_dma_unmap;
+				goto error_drop;
 
 			buf_type = STMMAC_TXBUF_T_XDP_NDO;
 		} else {
@@ -5407,7 +5432,7 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 
 	return STMMAC_XDP_TX;
 
-error_dma_unmap:
+error_drop:
 	while (first_entry != entry) {
 		desc = stmmac_get_tx_desc(priv, tx_q, first_entry);
 		stmmac_release_tx_desc(priv, desc, priv->descriptor_mode);

---
base-commit: 62a62abea3150f4ada4bda942e5b520a3c54dad1
change-id: 20261207-stmmac_xdp_tx_unmap_fix-c7baf6390b15

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>


