Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D38606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xl+Q1u9Q;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hAxGYn6W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OO3YEEYF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xa8DA/uFh0DhbhRvqKjfiKfqZogFzWpppY/EKvwcyl8=; b=Xl+Q1u9Q5YgrZ/SCYKIjpiRzD+
	umKPC3nF8RFivjJWaHcgUEGZDTHd88wSe823zfNHn4DSdAfsxAaM6mA82zsiM5nKHusPGW/ziBJAD
	OljyDp+1FRJ8vcBELZJWL9ii6ekdXjB8cq8t7QMTZ0i3fWazYvE7W6kej3PjF0x18SzlGKk7ofpM+
	+DT+S5/n4iDjCNVFLL29n+9GuRjNHQrvtL+HDrSGfb1G4uWrFwlqEgQEU9zujihlpj5syeYZUE4bo
	Ag6QDawNfnijM5ErDKFsRG8YJ4q9ieOgQFiH94Ac4kRiZaty/+ZNGtSTn1ZDtr/NOPJQIMPMM7tmC
	ZZsV4VhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhKY-0000000G2W3-3pgd;
	Thu, 10 Dec 2026 16:49:18 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhKW-0000000G2VD-0imI
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:49:17 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAG6GiT2667645
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 16:49:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xa8DA/uFh0DhbhRvqKjfiK
	fqZogFzWpppY/EKvwcyl8=; b=hAxGYn6WIpmL7fG0meG3SHKQxx6WhIoHkAAanp
	Zwluvb7BaUHXQ4QK7MmQp7vRq41xcXomCjyuVdyYSla2swXm8Np9x8qKk81RKXCO
	VUs7TQ/DvjuyeTaULYYHrS0k52xQPNitwDVR/DnCGhtTJWf28+Jug3M7gxqIfV/H
	ooZ7sC9N0JpbX/H3EQQ3yV4qqUj3PVPZ2nk60pG0a9opJpRlrexvPsMOU4COutow
	WexTLuoOp1H5BMWEBgvp7XKMUlyts9AloKCaVbZqeQ0egriuCTyAYDhC5/k2XTaP
	VjmOGdLO76w7T1ha4+fwJIZWkcM3jwVRA0DWsV0+R3yL+3Sw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s1pxu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 16:49:15 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2deae0bbcso18624137.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 08:49:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796921354; x=1797526154; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xa8DA/uFh0DhbhRvqKjfiKfqZogFzWpppY/EKvwcyl8=;
        b=OO3YEEYFS6fqwLnZkHHIOmycVcuEApT1h/cPuQnbUuxow3rL2ZxbyrRSrQ1ykJAPfA
         naYbRPhZFqI5TIicc3OLNiYIi9mRo+GWERxqFoV6kkmTUmtWMAfb2+JPI1J55d4Y02Uk
         KDxjzp1OKVhqoeMlvngp46rfG6dl3vM5GAwtqQoYOxJfnaNFk61UVUquFDMoKFVlGTB0
         hHE1Z34rMvu2QvaW0HYTNHB2BtzExO+EsNSsPDhRShT9+aVmf2GD/t7ZQoG92jxCMmW3
         dnnb4Ylqz0vCow6Pz2yzV224fkjFwy0f3pStDaOu0da9IHgfDbXFrSMyH3Mb98UZVKSw
         q1aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921354; x=1797526154;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xa8DA/uFh0DhbhRvqKjfiKfqZogFzWpppY/EKvwcyl8=;
        b=KnApter4Y2egcjSWzp9hJM7LBu5DhHvm72+WghjPkbutQJALVA0MraGjMwpQCbLyz+
         UZcYT+MIrStrH5wFlpdDjrBWVKygdhOCN0l0OQrZB9mr+gGvpS74HvriX1MKDFe1MPVZ
         USlqPBo8d7h/WRnOTDfYm+h0TUyZDtGymiGoJzgOWcfdMh3pjA1lJX7av+Vm/MXhpg7g
         3nAGVldM0cyGqJrY4xHABz8Xi4nyx+ROF+FAH/zqZ3RFKj6tFdifCQ4bpU0e6bDKoGDy
         ymnrBjRJcq5G4eZLsy3lFoNSKtxgZrL92tTP8BiqKPAQEq/RawKuJxrHleKjNmCZcf5A
         3Cdg==
X-Forwarded-Encrypted: i=1; AL+hErHaH7XND3dRsJ6lrehAa5vzXaVUlA6SnZIsDbc6oyajDtQbC++t8EWCqxfRP9QCIHGK17jToBdYPVpB2Y2/knwY@lists.infradead.org
X-Gm-Message-State: AB4q+uF9U3SeWgt1NsRLWC0P2WhqASRj5RzlSA4t7ofzscBYMgIzUXgf
	n1lmSf8FcaSk8ZtxsfIOsT3woI3Q+7fvPFDuq3MVNxunRc+6GwxLe+9Ek3d8XI8mdKLtQYaqbIs
	faWE3kH8gEz0pFaBLlGOEGORpRL0Oky/SPJ5ovrw75xAwnQjG4ai3PrV23OP7l9BGVBsd0f5DxB
	pnmQ==
X-Gm-Gg: AZFdTZeZ5SbzWdA4Mc0gYfNzHfiqspBBda47Vn1JQHRgb595VehTddhvu3L4OtijPli
	FRrX1lnH0CaSsLRXqWnCqjZOQkwuJQC2t0frg1WxTNt3I1nGcfFbthJ9UTLPuuTChWO/+unX0fq
	8J4JxN+HpvmfS5u428xEeQeVKxlLpp+8EKyBH1sI25C0W9ZpqIXYVrRfkjRjgTaXurymqgZNEJ4
	tsK6VY5gf3C8uJGNBTv6qWKchhVKpvNfEaawuc6DFUiJRxMQiOZNkOpFt5HtS5yIDlA87dPmNH9
	H3cFVGx63Ysc7eKGYM5avyz2Imk7gaAOvbIK4QqhA+BHzqd4SkWuld97ChtYOcJA4M3A9Z7427f
	YpZpC1JAcqjaT6SfFEnEGdbn5tMCfuraCk/64EAcf3aw45x1wKjxwyB5vkN1Pm/Q=
X-Received: by 2002:a05:6102:6058:b0:7db:d7c:d5da with SMTP id ada2fe7eead31-7db48adaaf8mr3708861137.4.1796921354072;
        Thu, 10 Dec 2026 08:49:14 -0800 (PST)
X-Received: by 2002:a05:6102:6058:b0:7db:d7c:d5da with SMTP id ada2fe7eead31-7db48adaaf8mr3708831137.4.1796921353396;
        Thu, 10 Dec 2026 08:49:13 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14529852f8f.17.2026.12.10.08.49.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:49:12 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:48:58 +0100
Subject: [PATCH net v2] net: stmmac: bound XDP and XSK TX buffers to the
 descriptor length limits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-stmmac_xdp_tx_unmap_fix-v2-1-d0f3cd5d5ebe@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4XN0QqDIBSA4VeRc52hrhnrau8xQkxtOzC1qYUje
 vdBL7DrH75/h+wSugwD2SG5DTPGAAMRDQHz0uHpKFoYCAgmJBesp7l4r42qdlGlqjV4vagZKzX
 9pGd5ubGJX6EhsCQ3Yz3lBwRXYGwIvDCXmL7nbeNn+gtvnHLKJO9FZ20nRXePObefVb9N9L410
 cN4HMcPa1FmVcoAAAA=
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
        Ong Boon Leong <boon.leong.ong@intel.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        bpf@vger.kernel.org
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NiBTYWx0ZWRfX2tUHynKpFr/B
 2+1wLbPPFxAd+6FflpFpmRtEw4XsNGHOqhAbGSgaAZBURc6CyO6abtTWY5mdQqdP6MYupaCMgzq
 fW2zsr8llNS34kdIShTWL3E+GCOispMIB5BspDgvILwhk39bJ35KM8k8iOgDwdr7NSYiLMq2jj0
 p/XWwAi1OlZa2zXSzM/8v9N+kIUP5CR9/AQi0jry+pintJ8+CXVvMirXEHRB4XdARcZM7ghmOiK
 HP+qwKQ2YU9jo66QKjvZ9oI0jmyhBDZsdGyNejFU0t2gI0j5YKB+dZy54wx9TfGw6yfCe5094qh
 Lz43GxOBDDkJEsNno0QiujZRyismyFQ+ZTTtEQ49zLFlZh5FsBU8pK6cHZB9vVftF7PB3oKiXBi
 LExisqIYkAj94rdaP9GnRxPujpScoTHV9jq9jqUhOmMrG6BfitbjxwgzgamEtOw5wnzvyYZl5Hv
 s86mIjx8B3h2P5m/uqA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NiBTYWx0ZWRfX1hyD0VIJWdif
 bZa7LoFSpC+5PgkWsEzWXYkKma/Xpcr5idiaW9KpKRliUld+aSAqC1n9Hq2saA7nhkS2z3sFtgP
 faLC3zkahMsbBf2Wi5SuiFTWgYmEquw=
X-Proofpoint-ORIG-GUID: fU1J0ZRX3ZIAYdXPef8BuCyyQU-hlwQk
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1ad80b cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QOtmx2Evqy8FXZpvLoEA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: fU1J0ZRX3ZIAYdXPef8BuCyyQU-hlwQk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100066
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_084916_227690_59780379 
X-CRM114-Status: GOOD (  28.35  )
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

The XDP TX paths program each buffer into a single TX descriptor and
store its length in the buffer1 length field. The width of that field,
and whether a second buffer is usable, depends on the descriptor type and
DMA mode:

 - GMAC4/XGMAC use a 14-bit B1L; the driver caps it at BUF_SIZE_16KiB.
 - Legacy enhanced descriptors use 13 bits in chain mode, capped at
   BUF_SIZE_8KiB. In ring mode a buffer larger than BUF_SIZE_4KiB is split
   into buffer1/buffer2, but the XDP paths never program des3 (the buffer2
   DMA address), so the DMA would read buffer2 from a stale or zero
   address.
 - Legacy normal descriptors only have 11 bits (BUF_SIZE_2KiB - 1), and
   ring mode has the same buffer2 problem.

Neither TX path enforces these limits. Lengths that are too large are
silently truncated (chain mode, GMAC4/XGMAC) or misprogrammed (ring mode):

 - stmmac_xdp_xmit_xdpf(): an XDP_TX program can grow a frame with
   bpf_xdp_adjust_tail() up to the RX page size, which exceeds the
   normal-descriptor limit with 4K pages and every limit with 64K pages.
   A devmap egress program can grow the head of a redirected frame the
   same way, up to the source device's frame size, after the MTU check
   in xdp_ok_fwd_dev() has already run.
 - stmmac_xdp_xmit_zc(): the length comes from the userspace XSK
   descriptor, which the XSK core only bounds by the UMEM chunk size
   (up to PAGE_SIZE).

In stmmac_xdp_xmit_xdpf(), check the head and every fragment against the
maximum buffer length for the current descriptor setup. If one does not
fit, drop the frame and roll back the descriptors already programmed. On
GMAC4/XGMAC, also reject frames whose total length does not fit in the
15-bit TDES3 packet-size field, as a defensive check.

For AF_XDP zero-copy, dropping single descriptors in the TX loop would
desynchronize the in-order XSK completion accounting. Instead, refuse in
stmmac_xdp_enable_pool() any pool whose chunk size is larger than the
maximum buffer length. Binding then fails with -EOPNOTSUPP, for example
with 4K chunks on normal descriptors.

Fixes: be8b38a722e6 ("net: stmmac: Add support for XDP_TX action")
Fixes: 132c32ee5bc0 ("net: stmmac: Add TX via XDP zero-copy socket")
Fixes: 74c553648fb8 ("net: stmmac: add XDP multi-buff support for TX side")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
Changes in v2:
- Add missing TX max buffer length check in AF_XDP path.
- Link to v1: https://lore.kernel.org/r/20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com
---
 drivers/net/ethernet/stmicro/stmmac/common.h      |  3 +++
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 33 ++++++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.c  | 10 +++++++
 drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.h  |  1 +
 4 files changed, 44 insertions(+), 3 deletions(-)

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
index 39a65e9753ab..e446a289480c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5294,19 +5294,31 @@ static unsigned int stmmac_rx_buf2_len(struct stmmac_priv *priv,
 	return plen > len ? plen - len : 0;
 }
 
+int stmmac_xdp_max_buf_len(struct stmmac_priv *priv)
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
@@ -5321,6 +5333,18 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 		return STMMAC_XDP_CONSUMED;
 	}
 
+	/* On GMAC4/XGMAC the total frame length is stored in the 15-bit
+	 * TDES3 packet-size field (TDES3_PACKET_SIZE_MASK/XGMAC_TDES3_FL).
+	 * This cannot overflow today: XDP_TX frames are linear and the frags
+	 * of redirected frames are bounded by the MTU in xdp_ok_fwd_dev(),
+	 * so with the head capped by the per-buffer check below the total
+	 * always fits. Keep it as a defensive check in case larger
+	 * multi-buffer frames become possible.
+	 */
+	if (dwmac_is_xmac(priv->plat->core_type) &&
+	    xdp_get_frame_len(xdpf) > STMMAC_TX_MAX_FRAME_LEN)
+		return STMMAC_XDP_CONSUMED;
+
 	/* Disable TX checksum offload for jumbo frames on cores where
 	 * checksum insertion is broken for oversized frames, matching the
 	 * stmmac_fix_features() workaround used by the skb path.
@@ -5336,6 +5360,9 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 		enum stmmac_txbuf_type buf_type;
 		dma_addr_t dma_addr;
 
+		if (len > max_buf_len)
+			goto error_drop;
+
 		desc = stmmac_get_tx_desc(priv, tx_q, entry);
 		if (dma_map) {
 			if (frag)
@@ -5347,7 +5374,7 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 							  xdpf->data, len,
 							  DMA_TO_DEVICE);
 			if (dma_mapping_error(priv->device, dma_addr))
-				goto error_dma_unmap;
+				goto error_drop;
 
 			buf_type = STMMAC_TXBUF_T_XDP_NDO;
 		} else {
@@ -5407,7 +5434,7 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 
 	return STMMAC_XDP_TX;
 
-error_dma_unmap:
+error_drop:
 	while (first_entry != entry) {
 		desc = stmmac_get_tx_desc(priv, tx_q, first_entry);
 		stmmac_release_tx_desc(priv, desc, priv->descriptor_mode);
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.c
index 9af9e0cb366c..eef424b3fdf6 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.c
@@ -25,6 +25,16 @@ static int stmmac_xdp_enable_pool(struct stmmac_priv *priv,
 	if (frame_size < ETH_FRAME_LEN + VLAN_HLEN * 2)
 		return -EOPNOTSUPP;
 
+	/* stmmac_xdp_xmit_zc() programs each XSK TX descriptor into a single
+	 * DMA buffer, and the XSK core only bounds the descriptor length by
+	 * the chunk size. Make sure a full chunk fits in the descriptor
+	 * buffer1 length field, otherwise the length would be truncated
+	 * (chain mode, GMAC4/XGMAC) or spill into an unprogrammed buffer2
+	 * (ring mode).
+	 */
+	if (xsk_pool_get_chunk_size(pool) > stmmac_xdp_max_buf_len(priv))
+		return -EOPNOTSUPP;
+
 	err = xsk_pool_dma_map(pool, priv->device, STMMAC_RX_DMA_ATTR);
 	if (err) {
 		netdev_err(priv->dev, "Failed to map xsk pool\n");
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.h b/drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.h
index 77ce8cfbe976..d6d4d3559be9 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.h
@@ -6,6 +6,7 @@
 
 #define STMMAC_RX_DMA_ATTR	(DMA_ATTR_SKIP_CPU_SYNC | DMA_ATTR_WEAK_ORDERING)
 
+int stmmac_xdp_max_buf_len(struct stmmac_priv *priv);
 int stmmac_xdp_setup_pool(struct stmmac_priv *priv, struct xsk_buff_pool *pool,
 			  u16 queue);
 int stmmac_xdp_set_prog(struct stmmac_priv *priv, struct bpf_prog *prog,

---
base-commit: b2292484e3e5faa832291f2fe3153690decf2869
change-id: 20261207-stmmac_xdp_tx_unmap_fix-c7baf6390b15

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>


