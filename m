Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F757606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 08:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v2AHdFSV;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kiYPIt9U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h8lLzkR/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DTOlYo1BuyQtIF+c12CNBonoExMoovz2fOT1Uvg69fc=; b=v2AHdFSVaOQIxdBnK2rhPFvXZg
	j/zPGBcqPBXbdyYKPkc4IxO4nsxCqhKn/hZB7H/NsbktmKi6wa9YIBM5bJUB9q2P0ZNbCKDTFoIOX
	uuXqeQF/06V33yPoT0DmleU31y7lLYrecIVK7exgQeXX3/2+mUyNxjx7RsaQliLno9n83KG0qi4/2
	GAdLHIl5E+MfypOU31a144PFX1E8Omte8yp6FG2nJbG9LNxuY44+00F6UXMSpSoTY6jeW/KBtU8Dm
	IPDlKGaPetPJBLn+XesIyKG9zaRPrPDkrwrBy12hcdSMUFFLkR83AKxXa+4P+y1HrntjUVrf/oVDt
	vJ4qjUJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOBX-00000009wUb-0QMq;
	Tue, 15 Dec 2026 08:46:59 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOBU-00000009wTa-3M0t
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 08:46:58 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53qOg145788
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 08:46:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=DTOlYo1BuyQtIF+c12CNBo
	noExMoovz2fOT1Uvg69fc=; b=kiYPIt9UiNg3zDCMrawDJqk3hH9RG+2f/2fFmz
	M6T+n8n/YWt/6CDM6Q0QkpTvKlw9xC84nWJeKyvzJzD5iGK4WL76PJxHx1UMto0B
	tVTcp3mYM3JUEVBojTXtMQyiGAIGUidnzggpnw/OT2fju0qb4xNn9Ksmgj9dRlGa
	8eJLSMJ/fXloH/B1NeXWzmJh4BAraiQTHwXPGJcNfF7S/DwdLvcI7bQhVJpZHC1r
	MHVhiLJUVez2yc0IdIVU+c4cUNVal/++yLkd42GkZq1F1oQQwzoSIWWHZ9zZjvRe
	P8rPI84qJwargcK3StpWYUKOSIesANDqzF5YJXmFXlH2o09g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mgtv7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 08:46:53 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5602505b32aso4485351cf.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 00:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324412; x=1797929212; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DTOlYo1BuyQtIF+c12CNBonoExMoovz2fOT1Uvg69fc=;
        b=h8lLzkR/J8VTPm/t8BZcmMY5YC3u475kgple2UjogyJcYFayHfzbXFozB1WuDxXqXo
         tmbtcTKMT4pRhZlCDCsi7+D5q+cCDym8D8Hg2lLONC6U5E8wqPe52iBLRi/EW2D8iU5h
         Q/OsMYJnEjuW2cfbxUz1YKz8+/luR4vtF1Ag0HImJvj4ZFq219VSctil3mU/gO2TZKIU
         A0W8QuJYEKMKrikJbfNbSsahDwIc7U4M67j3EEUSxawvKj5TSADJ95VEenXzrl5Qb/yi
         zPpf7SlXAsw7/YcjhdBm6IT/0tsBre5ep8m3ek93RJcvpAUeaPOF3E19eBZXoIDKWo/n
         f+ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324412; x=1797929212;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DTOlYo1BuyQtIF+c12CNBonoExMoovz2fOT1Uvg69fc=;
        b=IBMT9EJQ9ffhFvGCarxasD9j8rqf/iuKF5mvLg3xHHHOtxL8k6qUnt2OnSyxd0CpC0
         KmaTHuDvpByXADhp2LxAt2RWgH5TynxcTFji5jmztv+moN+mONYTOY6xp77thzbrEBan
         +Xn8mmVDvtyE0pOq8vsKqGN0GMFMNvPD1JrsrK9fWRFVvvcU8m5qtvoaa8GdKudz7Rw2
         msiMsYkAcOQoSHDxlpncArjRFtcjdJFhE3sg5kAgjgIkRHCKcJD4MmJd5MACKBDp05FH
         xLsfJFkHplSiP2pozbp4W7gGAayzvf3NEoYoml5o/r6sOrx36T+QjZaQSLRcGIZvR/qE
         KRdg==
X-Forwarded-Encrypted: i=1; AL+hErEqAwEgkRWbQRWUnMSNVzrOzW9qdy0VJU8vJ+1tOMnt+3TlOMAf5eAb4rV9n4y3q+ETuvoEDQujlPfc9+hj+h6B@lists.infradead.org
X-Gm-Message-State: APuU4Z/O39kf0iLcjJZOeuKrrF5m0FSyorKp+UScoJLbbeRzb5BJR3JX
	btEBFPVP93P+SxdHh1mxscX6Jbkl+JHyToZZ3pB+U+NigJZD6Ga1EsCzlvvRJVNB9oQFwfFXyyX
	mQuVerMM46aOkp9nBghFXM8t0v/LEjp6vK/r83ScHv1LzmLXmZhrLkhNoCGWoCJPOQ7y1eV5tyu
	pHFUgEnWBtcA==
X-Gm-Gg: AZFdTZcVPa1tMu3RIpkiFRXei3HxHdGzJyU9pe7wqAqW3jZAq72qdPKu043GKHhhZuZ
	FaDKNRicfoUV5KEj8Q5xU2XimTgYQaUXbXWQOZllD7XZycUAzY/4eGQ8bzrFSysAwoS8/Te3JSk
	Qo+UpwIkhYtKgK7+vQnNcfHb7AkLFksEXDcVJ4EBAAH0fq37ZbOKpgfM5iPLHqGimVBsNCZxCsK
	Qgw6oaP8jfI6B9mocSrsPZZXkeLnzTI+VZ9tnCGtvucIkwqdSLR3R/b22g8MliuAUMLr/fXNxdW
	ISkwStgETQWOeuQ0tQCOXJlXuf8KTDBvY9ttHrpxhliWnqqWBOobG5VLM60ggYI6FCoYAIJXJ8v
	PDKfaddJSLbuvK2LiUPagbbip8i/wrA/FUmwd03tttPfRxTmYULl/aHtJ8O/C+Wnud1TobMsxyb
	s=
X-Received: by 2002:a05:622a:8c5:b0:560:2aa9:f7c5 with SMTP id d75a77b69052e-5602aa9faf0mr63810601cf.36.1797324412160;
        Tue, 15 Dec 2026 00:46:52 -0800 (PST)
X-Received: by 2002:a05:622a:8c5:b0:560:2aa9:f7c5 with SMTP id d75a77b69052e-5602aa9faf0mr63810351cf.36.1797324411513;
        Tue, 15 Dec 2026 00:46:51 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc69f4sm2176137f8f.34.2026.12.15.00.46.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:46:50 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:46:23 +0100
Subject: [PATCH net v3] net: stmmac: bound XDP TX buffers to the descriptor
 length limits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-stmmac_xdp_tx_unmap_fix-v3-1-31bc456967ff@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4XNSwrDIBRA0a3IG8fgMz+aUfdRihg1rVBjqkZSQ
 vZeyKiDlo4vnLtBNMGaCD3ZIJhso/UT9KQqCKi7nG6GWg09Ac54i5x1NCbnpBKrnkVaxTI5OYv
 RrlR1gxzb6sQGbKAgMAcz2vWQLzCZBNeCwN3G5MPruGU80l84I0XKWux4rXXd8vrsYyyfi3wo7
 1ypvDvozD84ZL85TpFqNlZKN7oxg/nC7fv+BmIS5+AZAQAA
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
X-Proofpoint-GUID: e3ANgESmTwrhjGVvC24616HHoZhwsBFe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX8nf8IxyMgP2G
 s9vcLLGBWY9kvmqtzQB+felVZNzuQgwqE2Voyr19k21n9Z2NXGkcgYu+Cve0IwiZmI4C+xvMEBA
 fgSukJ6uJ+K3NmGRca9Y+mdUDkRwXbd2XmCLV6B3wVF7bNab1djhJ7Q4qhKKJjrLuACVoSsVD7w
 lNCbLTdPwwTZ6F08zww3uS9uhWYd3dscEfaCb19O6IJq5xVkObo48yv7bEHLko/dbAg3Xoz5XD8
 c6bICIkEz+8XHZoFWvhM4V+3HuhiR6cAwRo3m97pvVAs2J3l3qAQXwsUYewhODwy2Nbsnfi86Hw
 vH2F8DBZPo+muoTULojp856njcinxrEYg8p0i4H+g0mtETYKkVZhAOCUppBdN/A8BBvbaT14xup
 5QFvThaEOvFpRISVNQQ7JfKd14MVSzX6hPGw0bY+5HzN1vD9rayEoWkYnTayoLlVUXLmrlDTiK7
 6lgEpOAzdO+lkSEFGkQ==
X-Proofpoint-ORIG-GUID: e3ANgESmTwrhjGVvC24616HHoZhwsBFe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX25j2hWqeOqA7
 B0k0A51WXUfaWib0MdybnB9Q0ZlrY+Hm6uZBjR3ylud05TNuYuluqqyriE96rUbD5+PD3i9z/Mg
 fOCqeYTPfRXd5MLE0EQ8Cgfnc/qWJas=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b20fe7d cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=B-hbbbUf9gRVdXzWTMgA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150034
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_004657_001644_407EC727 
X-CRM114-Status: GOOD (  26.01  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The XDP TX path programs each buffer into a single TX descriptor and
stores its length in the buffer1 length field. The width of that field,
and whether a second buffer is usable, depends on the descriptor type and
DMA mode:

 - GMAC4/XGMAC use a 14-bit B1L; the driver caps it at BUF_SIZE_16KiB.
 - Legacy enhanced descriptors use 13 bits in chain mode, capped at
   BUF_SIZE_8KiB. In ring mode a buffer larger than BUF_SIZE_4KiB is split
   into buffer1/buffer2, but the XDP path never programs des3 (the buffer2
   DMA address), so the DMA would read buffer2 from a stale or zero
   address.
 - Legacy normal descriptors only have 11 bits (TDES1_BUFFER1_SIZE_MASK),
   and ring mode has the same buffer2 problem.

stmmac_xdp_xmit_xdpf() does not enforce these limits, so lengths that are
too large are silently truncated (chain mode, GMAC4/XGMAC) or
misprogrammed (ring mode). An XDP_TX program can grow a frame with
bpf_xdp_adjust_tail() up to the RX page size, which exceeds the
normal-descriptor limit with 4K pages and every limit with 64K pages.
A devmap egress program can grow the head of a redirected frame the same
way, up to the source device's frame size, after the MTU check in
xdp_ok_fwd_dev() has already run.

Check the head and every fragment against the maximum buffer length for
the current descriptor setup. If one does not fit, drop the frame and
roll back the descriptors already programmed. For normal descriptors, cap
the length at min(BUF_SIZE_2KiB, TDES1_BUFFER1_SIZE_MASK), so the limit
stays within the field and the ring-mode buffer1 split threshold whether
or not BUF_SIZE_2KiB is aligned to the bus width. On GMAC4/XGMAC, also
reject frames whose total length does not fit in the 15-bit TDES3
packet-size field, as a defensive check.

This patch only fixes the XDP_TX and ndo_xdp_xmit paths handled by
stmmac_xdp_xmit_xdpf() (page_pool backed XDP_TX and redirected
xdp_frames). The AF_XDP zero-copy TX path, stmmac_xdp_xmit_zc(), is not
covered and will be addressed separately.

Fixes: be8b38a722e6 ("net: stmmac: Add support for XDP_TX action")
Fixes: 8b278a5b69a2 ("net: stmmac: Add support for XDP_REDIRECT action")
Fixes: 74c553648fb8 ("net: stmmac: add XDP multi-buff support for TX side")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
Changes in v3:
- Drop XSK fix for the moment.
- Link to v2: https://lore.kernel.org/r/20261210-stmmac_xdp_tx_unmap_fix-v2-1-d0f3cd5d5ebe@oss.qualcomm.com

Changes in v2:
- Add missing TX max buffer length check in AF_XDP path.
- Link to v1: https://lore.kernel.org/r/20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 36 +++++++++++++++++++++--
 1 file changed, 33 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 39a65e9753ab..150be5492e39 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -82,6 +82,9 @@ MODULE_PARM_DESC(phyaddr, "Physical device address");
 
 #define STMMAC_TX_THRESH(x)	((x)->dma_conf.dma_tx_size / 4)
 
+/* Maximum frame length encoded in the TDES3 packet size field (GMAC4/XGMAC) */
+#define STMMAC_TX_MAX_FRAME_LEN	GENMASK(14, 0)
+
 /* Limit to make sure XDP TX and slow path can coexist */
 #define STMMAC_XSK_TX_BUDGET_MAX	256
 #define STMMAC_TX_XSK_AVAIL		16
@@ -5294,19 +5297,31 @@ static unsigned int stmmac_rx_buf2_len(struct stmmac_priv *priv,
 	return plen > len ? plen - len : 0;
 }
 
+static int stmmac_xdp_max_buf_len(struct stmmac_priv *priv)
+{
+	if (dwmac_is_xmac(priv->plat->core_type))
+		return BUF_SIZE_16KiB;
+
+	if (!priv->plat->enh_desc)
+		return min_t(int, BUF_SIZE_2KiB, TDES1_BUFFER1_SIZE_MASK);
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
@@ -5321,6 +5336,18 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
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
@@ -5336,6 +5363,9 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 		enum stmmac_txbuf_type buf_type;
 		dma_addr_t dma_addr;
 
+		if (len > max_buf_len)
+			goto error_drop;
+
 		desc = stmmac_get_tx_desc(priv, tx_q, entry);
 		if (dma_map) {
 			if (frag)
@@ -5347,7 +5377,7 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 							  xdpf->data, len,
 							  DMA_TO_DEVICE);
 			if (dma_mapping_error(priv->device, dma_addr))
-				goto error_dma_unmap;
+				goto error_drop;
 
 			buf_type = STMMAC_TXBUF_T_XDP_NDO;
 		} else {
@@ -5407,7 +5437,7 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 
 	return STMMAC_XDP_TX;
 
-error_dma_unmap:
+error_drop:
 	while (first_entry != entry) {
 		desc = stmmac_get_tx_desc(priv, tx_q, first_entry);
 		stmmac_release_tx_desc(priv, desc, priv->descriptor_mode);

---
base-commit: 4f5fcf28ef40d1da0e6d7fd8334500a1d96b9165
change-id: 20261207-stmmac_xdp_tx_unmap_fix-c7baf6390b15

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>


