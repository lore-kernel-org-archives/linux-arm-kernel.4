Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017BC606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 07:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PPHrU0gS;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YCBvHDUa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5Rs0afb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PEN/JE1HRQNiMIzeopZ4OhveL4ZAr2Cl558V6zpk8SA=; b=PPHrU0gSEVnwJO
	Nap/e1iXUQshakwwUpyOGZsvDp9sgXnTfYqeJRjA5H4WD2Ye+mwtqKwZZcskZi2FfSgeCZf6ycmqM
	oV0cEjyh2xPQXzZLg8QBVplLvo+JbqcuVE8XdFsj57XED4CyH5oSMJ9N/3X4ixd5aAnsFvNggYslu
	hvbCFcuIuvGz4BCpr7zaqh+m/cJKgmUQSsUbUFORCzAgSpd5xADVJiGfcJMrXlpb64zrwv6PkAdVE
	H/qmQs0JUfCFJImDuUOTOcZSnNOZlsDY5+VaRcjjEGva/o2oqdSxyYu8ewtVeKu3xVOum3zcYfGYc
	j6cjrbCZyvGoU8jIXSRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfY9J-00000007NlC-2b9M;
	Mon, 21 Dec 2026 07:49:37 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfY9A-00000007NjJ-30zx
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 07:49:30 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4ak7R951618
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 07:49:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PEN/JE1HRQNiMIzeopZ4OhveL4ZAr2Cl558V6zpk8SA=; b=YCBvHDUavV8RcPvM
	aQNqWdKaOgefu1GP9NLf3rv1baSzaXz6Ip9In0TxomDRwXy2c8MxPFutThe4y1H2
	5yuOV0+EDo/hSYkjvaB2ALMFxjQxju8f0ScniroT+JuP6VnKoBVcAp7JrTQQIoPu
	XIrzHjrrTmoPeqHzS9+nzPbNL11ohjcCND+vsYClWu+fdZKMU9u4vEpAzJckY7pu
	ncq/o6RXjg52fW99tknLX6C6V5rd+NATeciLl47qNd8tXl+xRw+Q8rnnYJfq/h87
	HITVocTkKrtY1OwJvYJlFCTooUU2D95KoCVCPRJ7l/2pZ2n66OCc5j13jRT+Y/tn
	o7L8Ew==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8n3cs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 07:49:27 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f53b32627eso59482755ad.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 23:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797839366; x=1798444166; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PEN/JE1HRQNiMIzeopZ4OhveL4ZAr2Cl558V6zpk8SA=;
        b=N5Rs0afbQ3uUVmn3Ej28h3dHOFTr2R2/xjwHJJhVIK4JaH3LQxBdoWU7YmCNmJ0FmE
         UBijjbeXb9ZBrv87QnbVYo/ecLrRPY2owrL3o9vBFpJGIZxI+FIWfsAbhcRwYRNOE3Cs
         eMeFVsoi+f8pw6uYxWf5qYEH/aPFHnzvXC7qTW6aVxnDHehL619fDcnvBvr70VaQgwO4
         Y46s/X6S4ervPR3vU+uGG3NEXTU+GuVTha4TQURYe3nUcZaQHiMExrFxosN3YYZRlgTO
         FsCBITqvf+Jg/OfUFshDyJjVN6QJnOw5oIyCzCacwiDQ8ixZvCZPhe+1NDMusTtoGW6a
         qmMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839366; x=1798444166;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PEN/JE1HRQNiMIzeopZ4OhveL4ZAr2Cl558V6zpk8SA=;
        b=xyI3ImMZH1UuMn2JxwCXTxQXu8kelpoiKcnXKiXxxyS9yEXPF+NINo3qIGWAn6QuYS
         4hdqcfKpBK+VwdXfJs7WcV5cWx5Z1zVvD62I0tws+mXXPVrFc0SOTSzBuDQDhprXyYh7
         HZUdKxuTNJFsxJI48QZgSqn6IJhNoVa8ZYuL1tPFyYLPEdZSTyo43yYL3/GI3wCR4Uzt
         WeuFNR2CquNlPP5xHRm2jWRa6IbgBeb2129MqQ/2L+IT4l3AOlPPLJVpXj5i3dYQI1nb
         05X4TQmDOFrGENmWwYc1iV0LAPlrfXlXExTPrJ0xAoQsPBgKsiQuKFLbm8KUkzThTurJ
         N+Xg==
X-Forwarded-Encrypted: i=1; AL+hErEY375SYyS+IGX1RPiT3C0XqE2rDZUxI7UpGDpGpnODhubWBd8guMxSMmMdb+vlOjVZih1NInDroYpRVL5H/UVn@lists.infradead.org
X-Gm-Message-State: AB4q+uH1CmHPcqFMXmJjDj8YGFHo/vjtvWAjrh0IX4cC2PSmTeNdDe0w
	N9jGgoRhZ7JF9gMVY6LORteUvVR7POFJKtTfe9KKppzlFXn+edolTTC1UqzpJvgupeMCu5nTkd4
	2ztUMcYZD/GfbIikQYgn9KJbyWVF59TO40I/8LtpKLG1y3AttuGp3j+8/+H9v+efD0RQ0ugotA0
	5IvQ==
X-Gm-Gg: AZFdTZeyEumSFqlHP25GEoMjRjtY9kNcx1TM6ti0OGJKE8DflAZEFcsr5ks0gNL7DqA
	167g7NR9F9FbiAUwKPaDY0JrJgCtzx3xOy/qd+Zvu2S7Vor0Aw28XFR2bFGcEf3O4UINdzyGRWB
	PqiKIzywUJWb3+LICFZXUZDDNrGASh700T+T8PF7+vNnamSx3mAeZy9p+J3ESxau4m7zfTqtFfC
	D57wtXJFDVKnCKCtMsMyq/QTf0fTdkWdpIVYe5QQxDqcuuIimXsTfw9px1qeWN6yvw3Ve5JW/+c
	ReW621+gidUERMNpWP/4KRUfzn0aLPdagVzUfU48fxep12yepUeQioZW32T2ZIo17E7k9F5Jsf2
	PuyICVbvhgLylrom0tmJi5cCOXTCbSlT8hJq+AMhQylvA//NlqfuUva8f44/qo3DvKxC7OC019G
	aF4/moaKLmc6Isvn+1
X-Received: by 2002:a17:902:cec9:b0:2f7:31f2:4819 with SMTP id d9443c01a7336-2f731f24b8fmr17416685ad.14.1797839366187;
        Sun, 20 Dec 2026 23:49:26 -0800 (PST)
X-Received: by 2002:a17:902:cec9:b0:2f7:31f2:4819 with SMTP id d9443c01a7336-2f731f24b8fmr17416475ad.14.1797839365614;
        Sun, 20 Dec 2026 23:49:25 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f712e37061sm25892895ad.16.2026.12.20.23.49.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:49:25 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:49:07 +0800
Subject: [PATCH 1/2] net: stmmac: add FuSa error detection and uevent
 reporting infrastructure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-1-bdf8ec3767a5@oss.qualcomm.com>
References: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-0-bdf8ec3767a5@oss.qualcomm.com>
In-Reply-To: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-0-bdf8ec3767a5@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839356; l=19524;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=ui0uyH+umOzJM+cFuETxT2Nw55R7AAIrCr6jbkCziNg=;
 b=Mu+9kYV0kRY4M7xCa8xrNCE2rnYxh4M20St9ZVjy/UATCxpfWlzFyVZ4RNhilmrE7MbE2UM49
 t9xp19R3DLZBmd2c0x9bRGP+vWAFj5RaI9KRS7BF8BXKjZOFF7o+ro8
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-ORIG-GUID: S_b9-BiMdt086yrlZws0Cfg9TrahGvSR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMSBTYWx0ZWRfXzY1GS77iL/Zk
 cbZGRqTXkS7/I/XOENu3w3yU7DwUeRO/ZK9IrW9BVj36xySl6b7ai4hN1vLJ+LVvmHXLXzs0Vxk
 K8//jls1cQDYsC1wY4rk21axM4+CDUs=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b28da07 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=MN3RhX33HjW__QZ-NBIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: S_b9-BiMdt086yrlZws0Cfg9TrahGvSR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMSBTYWx0ZWRfX4eC2OLtO8aYa
 WnzeP0WiZW6uUFoLat7B8jVWF6y3EBegGPs0pmyogeMykZ9dbli/zD+V+3HEViTT1poT0jJEvxs
 onMyXO+n81+1XEEPir6rkbNIhSN+sU41xtuYZggppLsd0XHTXZV99sLoSIQqpI/2aRN6A+DChp3
 dH8YhWDmGQ1ugdRkY6VoJu8bjtuTz9De8lKXoEVA2GIsOrCIzXoL+14E7MTyGH9c1H6Sjiu1xqu
 ESGre0QJbKRkT2Z2fmkjnoYZYFaqjzVv8TTTSK0YV1+CzCSQyLDAsQfErnBFxlx8axkWMNZPViR
 XkRIdDTyMyC1EtXBeJPcBYPxR+SpZ1q6yRu1WHKqzSI1j2beEeVx9RWv5OwPFaz5dyS3ey13Bjc
 ucpWGdQo4QptBk0GQ1mz+6gQFhhPVn91j3kIZPubrYlRqmVEoX1qcCvcvWEmdo2qnWipA1ON0Av
 WTdeIHtDNDQw/zoaU7Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210021
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_234928_879548_4E07283E 
X-CRM114-Status: GOOD (  22.39  )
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Functional Safety (FuSa) applications need asynchronous notification of
hardware errors and a way to request a synchronous full-device reset.

The existing safety_feat_irq_status() return convention uses a single
boolean (!corr) that cannot represent correctable and uncorrectable
errors simultaneously.  Replace it with two independent bit flags:

  STMMAC_SAFETY_UNCORR  BIT(0)  — at least one uncorrectable error seen
  STMMAC_SAFETY_CORR    BIT(1)  — at least one correctable error seen

The reset policy is unchanged: stmmac_safety_feat_interrupt() triggers
a device reset only when STMMAC_SAFETY_UNCORR is set.

Add STMMAC_FLAG_HAS_ERROR_UEVENT to opt a platform into the FuSa
reporting path.  When set, stmmac_uevent_task() sends a KOBJ_CHANGE
uevent with SAFETY_EVENT=FUSA_ERROR on the platform device kobject
so safety monitors can receive error notifications without polling.

Add dwxgmac2_check_rx_err_status(), exposed through a new
check_rx_err_status hwif callback, to decode the ET_LT field from RDES3
bits[19:16] and increment per-class error counters (CRC, IP checksum,
FIFO overflow).  When a counter crosses a multiple of
XGMAC_RX_ERR_THRESHOLD (16), a uevent is queued. Both stmmac_rx() and
stmmac_rx_zc() invoke this callback inside the discard_frame path when
the flag is set.

For platforms with STMMAC_FLAG_HAS_ERROR_UEVENT:
- Enable XGMAC_FBE in dma_init_chan() to catch fatal bus errors.
  XGMAC_TXSE is enabled in dma_start_tx() after TX DMA starts and
  the XGMAC_TPS sticky bit is cleared, to avoid spurious interrupts.
- Set FEF | DIS_TCP_EF in MTL RXQ OPMODE to forward errored frames
  so the ET_LT field in RDES3 is populated.
- Queue uevent work from TPS and FBE interrupt handlers.
- Queue uevent work from stmmac_safety_feat_interrupt() on correctable
  or uncorrectable errors; trigger a reset only on STMMAC_SAFETY_UNCORR.

Add stmmac_fusa_reset() as the ethtool .reset callback. It accepts
only ETH_RESET_DEDICATED (returns -EOPNOTSUPP otherwise) and returns
-ENETDOWN if the interface is not running. The implementation calls
stmmac_release() / stmmac_open() directly, consistent with the pattern
used by stmmac_reinit_queues() and stmmac_reinit_ringparam().

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/common.h       |  5 ++
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       | 12 +++--
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  8 ++++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 12 +++--
 .../net/ethernet/stmicro/stmmac/dwxgmac2_descs.c   | 34 ++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c | 37 ++++++++++++++-
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  5 ++
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |  2 +
 .../net/ethernet/stmicro/stmmac/stmmac_ethtool.c   |  1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 54 +++++++++++++++++++++-
 include/linux/stmmac.h                             |  1 +
 11 files changed, 163 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index 17cc0dc7e79d..9bcd280a75ed 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -255,6 +255,10 @@ struct stmmac_safety_stats {
 #define STMMAC_SAFETY_FEAT_SIZE	\
 	(sizeof(struct stmmac_safety_stats) / sizeof(unsigned long))
 
+/* Return bits for safety_feat_irq_status() */
+#define STMMAC_SAFETY_UNCORR	BIT(0)	/* uncorrectable error: reset needed */
+#define STMMAC_SAFETY_CORR	BIT(1)	/* correctable error: report only */
+
 /* CSR Frequency Access Defines*/
 #define CSR_F_20M	20000000
 #define CSR_F_35M	35000000
@@ -372,6 +376,7 @@ enum rx_frame_status {
 	llc_snap = 0x4,
 	dma_own = 0x8,
 	rx_not_ls = 0x10,
+	rx_pkt_error = 0x20,
 };
 
 /* Tx status */
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
index 37e70b82c8b5..aa981ab4afd5 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
@@ -297,21 +297,27 @@ int dwmac5_safety_feat_irq_status(struct net_device *ndev,
 	corr = false;
 	if (err) {
 		dwmac5_handle_mac_err(ndev, ioaddr, corr, stats);
-		ret |= !corr;
+		ret |= STMMAC_SAFETY_UNCORR;
 	}
 
 	err = (mtl & (MEUIS | MECIS)) || (dma & (MSUIS | MSCIS));
 	corr = (mtl & MECIS) || (dma & MSCIS);
 	if (err) {
 		dwmac5_handle_mtl_err(ndev, ioaddr, corr, stats);
-		ret |= !corr;
+		if ((mtl & MEUIS) || (dma & MSUIS))
+			ret |= STMMAC_SAFETY_UNCORR;
+		if (corr)
+			ret |= STMMAC_SAFETY_CORR;
 	}
 
 	err = dma & (DEUIS | DECIS);
 	corr = dma & DECIS;
 	if (err) {
 		dwmac5_handle_dma_err(ndev, ioaddr, corr, stats);
-		ret |= !corr;
+		if (dma & DEUIS)
+			ret |= STMMAC_SAFETY_UNCORR;
+		if (corr)
+			ret |= STMMAC_SAFETY_CORR;
 	}
 
 	return ret;
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
index 0107c15e1d39..575b33c67711 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
@@ -11,6 +11,7 @@
 
 /* Misc */
 #define XGMAC_JUMBO_LEN			16368
+#define XGMAC_RX_ERR_THRESHOLD		16
 
 /* MAC Registers */
 #define XGMAC_TX_CONFIG			0x00000000
@@ -309,7 +310,9 @@
 #define XGMAC_MTL_RXQ_OPMODE(x)		(0x00001140 + (0x80 * (x)))
 #define XGMAC_RQS			GENMASK(25, 16)
 #define XGMAC_EHFC			BIT(7)
+#define XGMAC_DIS_TCP_EF		BIT(6)
 #define XGMAC_RSF			BIT(5)
+#define XGMAC_FEF			BIT(4)
 #define XGMAC_RTC			GENMASK(1, 0)
 #define XGMAC_MTL_RXQ_FLOW_CONTROL(x)	(0x00001150 + (0x80 * (x)))
 #define XGMAC_RFD			GENMASK(31, 17)
@@ -385,6 +388,7 @@
 #define XGMAC_RBUE			BIT(7)
 #define XGMAC_RIE			BIT(6)
 #define XGMAC_TBUE			BIT(2)
+#define XGMAC_TXSE			BIT(1)
 #define XGMAC_TIE			BIT(0)
 #define XGMAC_DMA_INT_DEFAULT_EN	(XGMAC_NIE | XGMAC_AIE | \
 					XGMAC_RIE | XGMAC_TIE)
@@ -448,6 +452,10 @@
 #define XGMAC_RDES3_RSV			BIT(26)
 #define XGMAC_RDES3_L34T		GENMASK(23, 20)
 #define XGMAC_RDES3_ET_LT		GENMASK(19, 16)
+#define XGMAC_RDES3_CRC_ERR		0x3
+#define XGMAC_RDES3_IPHD_CSUM_ERR	0x5
+#define XGMAC_RDES3_IPPD_CSUM_ERR	0x6
+#define XGMAC_RDES3_OVERFLOW	0x7
 #define XGMAC_L34T_IP4TCP		0x1
 #define XGMAC_L34T_IP4UDP		0x2
 #define XGMAC_L34T_IP6TCP		0x9
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index d458bb177bba..1b97fcd8aa1c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -922,7 +922,7 @@ static int dwxgmac3_safety_feat_irq_status(struct net_device *ndev,
 	corr = false;
 	if (err) {
 		dwxgmac3_handle_mac_err(ndev, ioaddr, corr, stats);
-		ret |= !corr;
+		ret |= STMMAC_SAFETY_UNCORR;
 	}
 
 	err = (mtl & (XGMAC_MEUIS | XGMAC_MECIS)) ||
@@ -930,7 +930,10 @@ static int dwxgmac3_safety_feat_irq_status(struct net_device *ndev,
 	corr = (mtl & XGMAC_MECIS) || (dma & XGMAC_MSCIS);
 	if (err) {
 		dwxgmac3_handle_mtl_err(ndev, ioaddr, corr, stats);
-		ret |= !corr;
+		if ((mtl & XGMAC_MEUIS) || (dma & XGMAC_MSUIS))
+			ret |= STMMAC_SAFETY_UNCORR;
+		if (corr)
+			ret |= STMMAC_SAFETY_CORR;
 	}
 
 	/* DMA_DPP_Interrupt_Status is indicated by MCSIS bit in
@@ -941,7 +944,10 @@ static int dwxgmac3_safety_feat_irq_status(struct net_device *ndev,
 	corr = dma & XGMAC_DECIS;
 	if (err) {
 		dwxgmac3_handle_dma_err(ndev, ioaddr, corr, stats);
-		ret |= !corr;
+		if (dma & (XGMAC_DEUIS | XGMAC_MCSIS))
+			ret |= STMMAC_SAFETY_UNCORR;
+		if (corr)
+			ret |= STMMAC_SAFETY_CORR;
 	}
 
 	return ret;
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c
index c9231948dc33..d2db8ce28b00 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c
@@ -46,6 +46,39 @@ static int dwxgmac2_get_rx_status(struct stmmac_extra_stats *x,
 	return good_frame;
 }
 
+static int dwxgmac2_check_rx_err_status(struct stmmac_extra_stats *x,
+					struct dma_desc *p)
+{
+	unsigned int rdes3 = le32_to_cpu(p->des3);
+
+	if (unlikely(rdes3 & XGMAC_RDES3_CTXT))
+		return good_frame;
+
+	if (likely(!((rdes3 & XGMAC_RDES3_ES) && (rdes3 & XGMAC_RDES3_LD))))
+		return good_frame;
+
+	switch (FIELD_GET(XGMAC_RDES3_ET_LT, rdes3)) {
+	case XGMAC_RDES3_CRC_ERR:
+		x->rx_crc_errors++;
+		if (x->rx_crc_errors % XGMAC_RX_ERR_THRESHOLD == 0)
+			return rx_pkt_error;
+		break;
+	case XGMAC_RDES3_IPHD_CSUM_ERR:
+	case XGMAC_RDES3_IPPD_CSUM_ERR:
+		x->ipc_csum_error++;
+		if (x->ipc_csum_error % XGMAC_RX_ERR_THRESHOLD == 0)
+			return rx_pkt_error;
+		break;
+	case XGMAC_RDES3_OVERFLOW:
+		x->rx_gmac_overflow++;
+		if (x->rx_gmac_overflow % XGMAC_RX_ERR_THRESHOLD == 0)
+			return rx_pkt_error;
+		break;
+	}
+
+	return discard_frame;
+}
+
 static void dwxgmac2_set_tx_owner(struct dma_desc *p)
 {
 	p->des3 |= cpu_to_le32(XGMAC_TDES3_OWN);
@@ -367,6 +400,7 @@ static void dwxgmac2_set_tbs(struct dma_edesc *p, u32 sec, u32 nsec)
 const struct stmmac_desc_ops dwxgmac210_desc_ops = {
 	.tx_status = dwxgmac2_get_tx_status,
 	.rx_status = dwxgmac2_get_rx_status,
+	.check_rx_err_status = dwxgmac2_check_rx_err_status,
 	.set_tx_owner = dwxgmac2_set_tx_owner,
 	.set_rx_owner = dwxgmac2_set_rx_owner,
 	.get_rx_vlan_tci = dwxgmac2_wrback_get_rx_vlan_tci,
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c
index 0a6e82a155c0..74be396693e8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c
@@ -53,7 +53,13 @@ static void dwxgmac2_dma_init_chan(struct stmmac_priv *priv,
 		value |= XGMAC_PBLx8;
 
 	writel(value, ioaddr + XGMAC_DMA_CH_CONTROL(chan));
-	writel(XGMAC_DMA_INT_DEFAULT_EN, ioaddr + XGMAC_DMA_CH_INT_EN(chan));
+
+	value = XGMAC_DMA_INT_DEFAULT_EN;
+
+	if (priv->plat->flags & STMMAC_FLAG_HAS_ERROR_UEVENT)
+		value |= XGMAC_FBE;
+
+	writel(value, ioaddr + XGMAC_DMA_CH_INT_EN(chan));
 }
 
 static void dwxgmac2_dma_init_rx_chan(struct stmmac_priv *priv,
@@ -181,6 +187,9 @@ static void dwxgmac2_dma_rx_mode(struct stmmac_priv *priv, void __iomem *ioaddr,
 		writel(flow, ioaddr + XGMAC_MTL_RXQ_FLOW_CONTROL(channel));
 	}
 
+	if (priv->plat->flags & STMMAC_FLAG_HAS_ERROR_UEVENT)
+		value |= XGMAC_DIS_TCP_EF | XGMAC_FEF;
+
 	writel(value, ioaddr + XGMAC_MTL_RXQ_OPMODE(channel));
 }
 
@@ -268,6 +277,17 @@ static void dwxgmac2_dma_start_tx(struct stmmac_priv *priv,
 	value = readl(ioaddr + XGMAC_TX_CONFIG);
 	value |= XGMAC_CONFIG_TE;
 	writel(value, ioaddr + XGMAC_TX_CONFIG);
+
+	if (priv->plat->flags & STMMAC_FLAG_HAS_ERROR_UEVENT) {
+		struct stmmac_channel *ch = &priv->channel[chan];
+		unsigned long flags;
+
+		writel(XGMAC_TPS, ioaddr + XGMAC_DMA_CH_STATUS(chan));
+		spin_lock_irqsave(&ch->lock, flags);
+		value = readl(ioaddr + XGMAC_DMA_CH_INT_EN(chan));
+		writel(value | XGMAC_TXSE, ioaddr + XGMAC_DMA_CH_INT_EN(chan));
+		spin_unlock_irqrestore(&ch->lock, flags);
+	}
 }
 
 static void dwxgmac2_dma_stop_tx(struct stmmac_priv *priv, void __iomem *ioaddr,
@@ -275,6 +295,16 @@ static void dwxgmac2_dma_stop_tx(struct stmmac_priv *priv, void __iomem *ioaddr,
 {
 	u32 value;
 
+	if (priv->plat->flags & STMMAC_FLAG_HAS_ERROR_UEVENT) {
+		struct stmmac_channel *ch = &priv->channel[chan];
+		unsigned long flags;
+
+		spin_lock_irqsave(&ch->lock, flags);
+		value = readl(ioaddr + XGMAC_DMA_CH_INT_EN(chan));
+		writel(value & ~XGMAC_TXSE, ioaddr + XGMAC_DMA_CH_INT_EN(chan));
+		spin_unlock_irqrestore(&ch->lock, flags);
+	}
+
 	value = readl(ioaddr + XGMAC_DMA_CH_TX_CONTROL(chan));
 	value &= ~XGMAC_TXST;
 	writel(value, ioaddr + XGMAC_DMA_CH_TX_CONTROL(chan));
@@ -331,10 +361,15 @@ static int dwxgmac2_dma_interrupt(struct stmmac_priv *priv,
 		}
 		if (unlikely(intr_status & XGMAC_TPS)) {
 			x->tx_process_stopped_irq++;
+			if ((priv->plat->flags & STMMAC_FLAG_HAS_ERROR_UEVENT) &&
+			    (intr_en & XGMAC_TXSE))
+				queue_work(priv->wq, &priv->uevent_work);
 			ret |= tx_hard_error;
 		}
 		if (unlikely(intr_status & XGMAC_FBE)) {
 			x->fatal_bus_error_irq++;
+			if (priv->plat->flags & STMMAC_FLAG_HAS_ERROR_UEVENT)
+				queue_work(priv->wq, &priv->uevent_work);
 			ret |= tx_hard_error;
 		}
 	}
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index 6895ae21f918..87c6d75ed2fe 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -72,6 +72,9 @@ struct stmmac_desc_ops {
 	/* Return the reception status looking at the RDES1 */
 	int (*rx_status)(struct stmmac_extra_stats *x,
 			 struct dma_desc *p);
+	/* Check CRC/CSUM/overflow error counters against threshold (FuSa) */
+	int (*check_rx_err_status)(struct stmmac_extra_stats *x,
+				   struct dma_desc *p);
 	int (*rx_extended_status)(struct stmmac_extra_stats *x,
 				  struct dma_extended_desc *p, int status);
 	/* Set tx timestamp enable bit */
@@ -129,6 +132,8 @@ struct stmmac_desc_ops {
 	stmmac_do_callback(__priv, desc, get_rx_frame_len, __args)
 #define stmmac_rx_status(__priv, __args...) \
 	stmmac_do_callback(__priv, desc, rx_status, __args)
+#define stmmac_check_rx_err_status(__priv, __args...) \
+	stmmac_do_callback(__priv, desc, check_rx_err_status, __args)
 #define stmmac_rx_extended_status(__priv, __args...) \
 	stmmac_do_callback(__priv, desc, rx_extended_status, __args)
 #define stmmac_enable_tx_timestamp(__priv, __args...) \
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index db5d144adbc9..7cbff8a945bc 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -371,6 +371,7 @@ struct stmmac_priv {
 	unsigned long state;
 	struct workqueue_struct *wq;
 	struct work_struct service_task;
+	struct work_struct uevent_work;
 
 	/* Frame Preemption feature (FPE) */
 	struct stmmac_fpe_cfg fpe_cfg;
@@ -430,6 +431,7 @@ int stmmac_dvr_probe(struct device *device,
 		     struct stmmac_resources *res);
 int stmmac_reinit_queues(struct net_device *dev, u8 rx_cnt, u8 tx_cnt);
 int stmmac_reinit_ringparam(struct net_device *dev, u32 rx_size, u32 tx_size);
+int stmmac_fusa_reset(struct net_device *dev, u32 *flags);
 int stmmac_set_clk_tx_rate(void *bsp_priv, struct clk *clk_tx_i,
 			   phy_interface_t interface, int speed);
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_ethtool.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_ethtool.c
index c616a1c95e5d..fe893fdf6b50 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_ethtool.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_ethtool.c
@@ -1130,6 +1130,7 @@ static const struct ethtool_ops stmmac_ethtool_ops = {
 	.get_mm = stmmac_get_mm,
 	.set_mm = stmmac_set_mm,
 	.get_mm_stats = stmmac_get_mm_stats,
+	.reset = stmmac_fusa_reset,
 };
 
 void stmmac_set_ethtool_ops(struct net_device *netdev)
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 889e3975fe1c..759a97ca08de 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -3153,7 +3153,13 @@ static bool stmmac_safety_feat_interrupt(struct stmmac_priv *priv)
 
 	ret = stmmac_safety_feat_irq_status(priv, priv->dev,
 			priv->ioaddr, priv->dma_cap.asp, &priv->sstats);
-	if (ret && (ret != -EINVAL)) {
+	if (ret < 0)
+		return false;
+
+	if (ret && (priv->plat->flags & STMMAC_FLAG_HAS_ERROR_UEVENT))
+		queue_work(priv->wq, &priv->uevent_work);
+
+	if (ret & STMMAC_SAFETY_UNCORR) {
 		stmmac_global_err(priv);
 		return true;
 	}
@@ -4424,6 +4430,26 @@ static int stmmac_release(struct net_device *dev)
 	return 0;
 }
 
+int stmmac_fusa_reset(struct net_device *dev, u32 *flags)
+{
+	int ret;
+
+	if (*flags != ETH_RESET_DEDICATED)
+		return -EOPNOTSUPP;
+
+	if (!netif_running(dev))
+		return -ENETDOWN;
+
+	stmmac_release(dev);
+	ret = stmmac_open(dev);
+	if (ret)
+		return ret;
+
+	*flags &= ~ETH_RESET_DEDICATED;
+
+	return 0;
+}
+
 static bool stmmac_vlan_insert(struct stmmac_priv *priv, struct sk_buff *skb,
 			       struct stmmac_tx_queue *tx_q)
 {
@@ -5728,6 +5754,7 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
 	struct bpf_prog *prog;
 	bool failure = false;
 	int xdp_status = 0;
+	int err_status = 0;
 
 	if (netif_msg_rx_status(priv)) {
 		void *rx_head = stmmac_get_rx_desc(priv, rx_q, 0);
@@ -5805,6 +5832,13 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
 							   status);
 		}
 
+		if (unlikely((status & discard_frame) &&
+			     (priv->plat->flags & STMMAC_FLAG_HAS_ERROR_UEVENT))) {
+			err_status = stmmac_check_rx_err_status(priv, &priv->xstats, p);
+			if (unlikely(err_status == rx_pkt_error))
+				queue_work(priv->wq, &priv->uevent_work);
+		}
+
 		if (unlikely(!error && (status & discard_frame))) {
 			error = 1;
 			if (!priv->hwts_rx_en)
@@ -5929,6 +5963,7 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 	struct stmmac_xdp_buff ctx;
 	bool fcs_stripped = false;
 	int xdp_status = 0;
+	int err_status = 0;
 	int bufsz;
 
 	dma_dir = page_pool_get_dma_dir(rx_q->page_pool);
@@ -6003,6 +6038,13 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 							   status);
 		}
 
+		if (unlikely((status & discard_frame) &&
+			     (priv->plat->flags & STMMAC_FLAG_HAS_ERROR_UEVENT))) {
+			err_status = stmmac_check_rx_err_status(priv, &priv->xstats, p);
+			if (unlikely(err_status == rx_pkt_error))
+				queue_work(priv->wq, &priv->uevent_work);
+		}
+
 		if (unlikely(!error && (status & discard_frame))) {
 			error = 1;
 			if (!priv->hwts_rx_en)
@@ -7588,6 +7630,15 @@ static const struct net_device_ops stmmac_netdev_ops = {
 	.ndo_hwtstamp_set = stmmac_hwtstamp_set,
 };
 
+static void stmmac_uevent_task(struct work_struct *work)
+{
+	struct stmmac_priv *priv = container_of(work, struct stmmac_priv,
+			uevent_work);
+	char *envp[] = { "SAFETY_EVENT=FUSA_ERROR", NULL };
+
+	kobject_uevent_env(&priv->device->kobj, KOBJ_CHANGE, envp);
+}
+
 static void stmmac_reset_subtask(struct stmmac_priv *priv)
 {
 	if (!test_and_clear_bit(STMMAC_RESET_REQUESTED, &priv->state))
@@ -8164,6 +8215,7 @@ static int __stmmac_dvr_probe(struct device *device,
 	}
 
 	INIT_WORK(&priv->service_task, stmmac_service_task);
+	INIT_WORK(&priv->uevent_work, stmmac_uevent_task);
 
 	timer_setup(&priv->eee_ctrl_timer, stmmac_eee_ctrl_timer, 0);
 
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index a67f1f71eb28..a491a9114fd3 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -211,6 +211,7 @@ enum dwmac_core_type {
 #define STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY	BIT(14)
 #define STMMAC_FLAG_KEEP_PREAMBLE_BEFORE_SFD	BIT(15)
 #define STMMAC_FLAG_SERDES_SUPPORTS_2500M	BIT(16)
+#define STMMAC_FLAG_HAS_ERROR_UEVENT		BIT(17)
 
 struct mac_device_info;
 

-- 
2.34.1


