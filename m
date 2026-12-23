Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC1E606A337
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 13:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3ezMjKM/;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d2iXSLwL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VbrvXqPZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aJ5tEozKqZ4pAIISEO1EIvxzkaoM7QY63k1HPq3Ilec=; b=3ezMjKM/uEk5v4dECsTUj+7Caw
	j9tYY8g4E6p+cTPho7BZ8xVw7xLwA8qHmM/3VXZx/aSEqOd9gg3Ry3fXgTZ9oGoO6bIH6aJRoOFTv
	T8QIGYBaBaoAcLWYgYGofKcGBTnde7VvVhzc9NhE+kiFJju1yuFjZSGgnkAK6PPkhagfex94qr2W7
	fhP/LYlIjJW+VWiCrTpQ82y5JJWPYtRh4DhV7ZHPIN337a/D32N1oYP6TLz0ee/H17dbkwAiJVJn2
	zfF4oFvZl+lAv23dVjOnD+ROp/M6Oviwt5RBC4o544zqZmC3c1w1zjp3cmWia5uzYY178mCcnuaIP
	yRyPxsCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLwg-0000000DPhK-2GSq;
	Wed, 23 Dec 2026 12:59:54 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLwc-0000000DPeP-1H7U
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 12:59:51 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCarFq1521243
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 12:59:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=aJ5tEozKqZ4pAIISEO1EIv
	xzkaoM7QY63k1HPq3Ilec=; b=d2iXSLwLKwhf+jp9kZR3Q4FsRS1LUaoD77hzqq
	/rZqNXdDRZgMqVbrShe5hnf47WFnWb2U1oSdB6PrCDy2ptnIT09IObCoNm7iDDMb
	XalV74n0S/Rpeaq9AHUYXNxPDfy9223WOYnRq83c1QREKqJdKbRziaRRrliSOYHj
	Ej01D7dEKe/HgM2A5hPfI8qWvtWStWoETNtAhn5CIIO1NVypHytXmujchePiX5Cu
	cf9XED9rm+EftkurJva/PTGH9kwvjfkEZLr8HVx4oyOYAzGPVoYQZZHU12WfV5Zz
	E5f3sAxOrIW6nHa5cqlQcD3q+mNAu7vClhnnbuNPbk8TWl5A==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj4852-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 12:59:48 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-926551e1f83so7192386d6.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 04:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798030788; x=1798635588; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aJ5tEozKqZ4pAIISEO1EIvxzkaoM7QY63k1HPq3Ilec=;
        b=VbrvXqPZSu2DT16xihHmIVrliBhufcWr11tN/NB12l0paQassxBrPFvn0EM7pcSMzK
         9xDFbGQ3GfRTbO6m1OpiGSs0k4qNaT85pOanMkEtX55n1wpPHH5jeaHF4OnN2hyEaoAy
         lwYcISU9brV2NuHyQj/+Vq8wnuWCPIBYZ+kHEXajaVRGsxcBlLvxd6RZzCAoHOk57BkG
         ZH4OYcfssNQ1G2nZIzM+LbjvIwWS4XX5k/OjDPc89xxJitq65W3wgUpJ0+qbkQc4xGvh
         +2CMnJj9fyyqO3+BVy2PPuvPrfNIvylnfSSg4TGTv3DtitmHAvXT3xejR31+NOOqTTRZ
         jJRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030788; x=1798635588;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aJ5tEozKqZ4pAIISEO1EIvxzkaoM7QY63k1HPq3Ilec=;
        b=YYPTIa3KYk/ABqPFpw0AX6w/xCkuB43prUkyFKvpO3X4GWYHHkQTw+fROKUt8B7gDy
         bvm1aYJJS0N6ZV2/Xa2y/Nld06jkfLwiLu1Zb8B+FRkUY5NqFTr1nKeHwhRwI+0DYfzL
         Pv9Og0SQNS0BlU0nMYr0Wk4kT/g3YH8NZK8E3ipi7fbcGL5n45x1DN/c3weL3nujSs1q
         HY5+zspML0KMyE2cYbJeg3NfZgoVDC/ihs4EgtgJIDKnrwa5b+qUW00cGcyoXBz6w4Le
         O3GSF+R6k1DB5AyJEzqrgpsgW5FnNBZhPigXnYjGXNSq0S15/akrrit+50kmhLztgE40
         +W/A==
X-Forwarded-Encrypted: i=1; AL+hErEKLY3OBXjq35Cl6rNXhAuBFG6pWxBjAPVmTJ4vMU7Tuul0pMmLBe2iK5CJ38zwawZCW/u8KtzMRlvAgGl9A8QD@lists.infradead.org
X-Gm-Message-State: AB4q+uG7Y9mZEHygpa6rNf+Ocv/uOdXT2VpQ//TifNsylYPHECoLXl07
	Rpg/qaXMhn7Bpawl7YcZ+Ck956E5k8rSPewe+ruSbGnxO75oIm5/j17j3oEbbVwwHpeII8xOBb+
	Zx2wzvAYwG/py3woEWKBg9fuYfZa8vwOnLZMZPPsfo45HJUyHPY9D7dAEDCdlPGmF7bgkII7r5P
	kdyw==
X-Gm-Gg: AZFdTZdjaMZUZaNUtfms6YziZ/inrbfPI1N5dn52DHebSJ5vHBQTJfABC2GQ0jfXUuX
	ld3dtYFwodZuU6BvPycZ7SOfpvptIlkgUXgUDlM0Z8zFWnYiVc0tP31uNxHf0/LJSY20RoVZaYu
	BKjuJz2tOIzW5P9etMX9CJC8bukidWHEB5mwVJl52eRCHsiKqmNAIkZF5dARrSWEaJG6M8dkTsH
	DkwzlxFpFm5fXJdpaMitCjkB3RGvMWcl4u6G7rYA/+AMc9bnOt/jMNy98hKa9GndvgD7iDcS4jx
	K4gTA3yg2ylFV5Q2SjhMu0xU4w+t6PSHtU8rvSk1+n0mxa8lPNjxu/F7sX8z8slWmFeWK70xq+3
	rZCG0a2z5nzE+CHWDnnetRzjAYR6pGWyvp2bvOlrMLOxsKhWRZx1XBX9EQS8fcG8D3uW9eS2hIO
	s=
X-Received: by 2002:a05:620a:410e:b0:953:35d7:8ab8 with SMTP id af79cd13be357-9562cf91738mr983758085a.67.1798030787414;
        Wed, 23 Dec 2026 04:59:47 -0800 (PST)
X-Received: by 2002:a05:620a:410e:b0:953:35d7:8ab8 with SMTP id af79cd13be357-9562cf91738mr983751485a.67.1798030786697;
        Wed, 23 Dec 2026 04:59:46 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm300581615e9.11.2026.12.23.04.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:59:45 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 13:59:27 +0100
Subject: [PATCH net v4] net: stmmac: bound XDP TX buffers to the descriptor
 length limits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-stmmac_xdp_tx_unmap_fix-v4-1-b0358259cbd8@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4XNy2rDMBBA0V8Rs/YEjV4mXvU/SjGyHo2gslzLM
 Q7B/x7wKouari+c+4Qa5hQqdOwJc1hTTWWEjqmGgbvZ8Ttg8tAxEFwYErzFuuRsXb/5qV+2/j5
 mO/UxbejawUYjr3wgDQ2DaQ4xbYf8CWNY4KthcEt1KfPjuK10pH/hlZCQG2qF8l4ZoT5KrZffu
 /1xJeeLK/mgV/HGET/nBBJ6HqXz2uswhBNOvnP6nJNIKGlwSpuraWP8g9v3/QXlq/wUaAEAAA=
 =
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
Cc: Chen-Yu Tsai <wens@kernel.org>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2bc5c4 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=B-hbbbUf9gRVdXzWTMgA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: KfwA3tCqo6Yk3xaOh4LeU7m4yrlJ0J-x
X-Proofpoint-ORIG-GUID: KfwA3tCqo6Yk3xaOh4LeU7m4yrlJ0J-x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0OSBTYWx0ZWRfX+xDCHNWgEocP
 kHFzuplOuW1DJMNS9odeR1LKCjcr6UWs8VsYAkEQ8DO9hHcxKzhMZ4LVIKLe18xiPIXp5taaJo5
 PSxNubZsDtlO4ozQXZeTx7D7qR6g7so=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0OSBTYWx0ZWRfX+dNUWlGTSiho
 DktisqPA3jHAiYXKY64u/eJsl3YoE9DTm5yeUD7FQK3uHgFH3I3rRbd60gzbPDWknY1Yzmv8pGF
 9WJUmmIA6j2AzuvPpYjbo3dgAvpvNMddxXQff8sPx8r61B0kcAqjSnmrdezLv8jFVQB/WW9Do9W
 QRcVe2cNvGPbeXr+OJuzFO93gjHZr5fbgTHRzE5mZvcsnK/xK02I0vtFr7skGVGtDd0p0xpbHVq
 jfBp7NtmSvCE44VKSiNj3cuDLWXFRK443BknUhz4XSdq/h3GPkJM7tBY7NSywh4p7MXgBDAfxZO
 OlMJlr8ppcfsUbNO9qVTk/kqc2Qte8VLMGRjhpttxBFz4p+jnSpHubgzVrBBU4gEJmNHtnFpeCl
 h0mgP+g01c1LvC3jDjk7wte2yNNpU8d4/uWA3Sm1n9m5Mgaz85J8bezHb/eUXElMtBGlubjULiC
 nKckNE3zhfGUgN+JawQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230049
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_045950_479258_51EDCDB9 
X-CRM114-Status: GOOD (  27.28  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 - Legacy enhanced descriptors use 13 bits (ETDES1_BUFFER1_SIZE_MASK) in
   chain mode. In ring mode a buffer larger than BUF_SIZE_4KiB is split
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
roll back the descriptors already programmed. For normal descriptors,
cap the length at FIELD_MAX(TDES1_BUFFER1_SIZE_MASK), which also matches
the ring-mode buffer1 split threshold, so buffer2 is never used. For
enhanced descriptors, cap it at FIELD_MAX(ETDES1_BUFFER1_SIZE_MASK) in
chain mode and at BUF_SIZE_4KiB in ring mode, so the buffer1/buffer2
split never happens. On GMAC4/XGMAC, also reject frames whose total
length does not fit in the 15-bit TDES3 packet-size field, since the
per-buffer check does not bound the total length of multi-buffer frames.

This patch only fixes the XDP_TX and ndo_xdp_xmit paths handled by
stmmac_xdp_xmit_xdpf() (page_pool backed XDP_TX and redirected
xdp_frames). The AF_XDP zero-copy TX path, stmmac_xdp_xmit_zc(), is not
covered and will be addressed separately.

Fixes: be8b38a722e6 ("net: stmmac: Add support for XDP_TX action")
Fixes: 8b278a5b69a2 ("net: stmmac: Add support for XDP_REDIRECT action")
Fixes: 74c553648fb8 ("net: stmmac: add XDP multi-buff support for TX side")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
Changes in v4:
- Rebase on top of net main branch fixing conflicts
- Use FIELD_MAX() of the descriptor masks for the normal descriptor,
  enhanced descriptor chain mode and TDES3 packet size limits.
- Update the TDES3 total length comment, XDP_TX frames can now be
  multi-buffer.
- Link to v3: https://lore.kernel.org/r/20261215-stmmac_xdp_tx_unmap_fix-v3-1-31bc456967ff@oss.qualcomm.com

Changes in v3:
- Drop XSK fix for the moment.
- Link to v2: https://lore.kernel.org/r/20261210-stmmac_xdp_tx_unmap_fix-v2-1-d0f3cd5d5ebe@oss.qualcomm.com

Changes in v2:
- Add missing TX max buffer length check in AF_XDP path.
- Link to v1: https://lore.kernel.org/r/20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 38 +++++++++++++++++++++--
 1 file changed, 35 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index c311f4e5d2d5..6c208f97f81c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -54,6 +54,7 @@
 #include <linux/reset.h>
 #include <linux/of_mdio.h>
 #include "dwmac1000.h"
+#include "dwmac4_descs.h"
 #include "dwxgmac2.h"
 #include "hwif.h"
 
@@ -5338,18 +5339,36 @@ static unsigned int stmmac_rx_buf2_len(struct stmmac_priv *priv,
 	return plen > len ? plen - len : 0;
 }
 
+static int stmmac_xdp_max_buf_len(struct stmmac_priv *priv)
+{
+	if (dwmac_is_xmac(priv->plat->core_type))
+		return BUF_SIZE_16KiB;
+
+	if (!priv->plat->enh_desc)
+		return FIELD_MAX(TDES1_BUFFER1_SIZE_MASK);
+
+	/* In ring mode enh_set_tx_desc_len_on_ring() splits buffers larger
+	 * than BUF_SIZE_4KiB into buffer1/buffer2, but the XDP path never
+	 * programs the buffer2 address, so stay within buffer1.
+	 */
+	if (priv->descriptor_mode == STMMAC_RING_MODE)
+		return BUF_SIZE_4KiB;
+
+	return FIELD_MAX(ETDES1_BUFFER1_SIZE_MASK);
+}
+
 static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 				struct xdp_frame *xdpf, bool dma_map)
 {
 	struct skb_shared_info *sinfo = xdp_get_shared_info_from_frame(xdpf);
 	struct stmmac_tx_queue *tx_q = &priv->dma_conf.tx_queue[queue];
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
@@ -5364,6 +5383,16 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 		return STMMAC_XDP_CONSUMED;
 	}
 
+	/* On GMAC4/XGMAC the total frame length is stored in the 15-bit
+	 * TDES3 packet-size field (TDES3_PACKET_SIZE_MASK/XGMAC_TDES3_FL).
+	 * The per-buffer check below does not bound the total length of
+	 * multi-buffer frames, e.g. XDP_TX of a multi-buffer RX frame grown
+	 * with bpf_xdp_adjust_tail(), so drop frames that do not fit.
+	 */
+	if (dwmac_is_xmac(priv->plat->core_type) &&
+	    xdp_get_frame_len(xdpf) > FIELD_MAX(TDES3_PACKET_SIZE_MASK))
+		return STMMAC_XDP_CONSUMED;
+
 	while (true) {
 		skb_frag_t *frag = i ? &sinfo->frags[i - 1] : NULL;
 		int len = frag ? skb_frag_size(frag) : xdpf->len;
@@ -5371,6 +5400,9 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 		enum stmmac_txbuf_type buf_type;
 		dma_addr_t dma_addr;
 
+		if (len > max_buf_len)
+			goto error_drop;
+
 		desc = stmmac_get_tx_desc(priv, tx_q, entry);
 		if (dma_map) {
 			if (frag)
@@ -5382,7 +5414,7 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 							  xdpf->data, len,
 							  DMA_TO_DEVICE);
 			if (dma_mapping_error(priv->device, dma_addr))
-				goto error_dma_unmap;
+				goto error_drop;
 
 			buf_type = STMMAC_TXBUF_T_XDP_NDO;
 		} else {
@@ -5442,7 +5474,7 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
 
 	return STMMAC_XDP_TX;
 
-error_dma_unmap:
+error_drop:
 	while (first_entry != entry) {
 		desc = stmmac_get_tx_desc(priv, tx_q, first_entry);
 		stmmac_release_tx_desc(priv, desc, priv->descriptor_mode);

---
base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
change-id: 20261207-stmmac_xdp_tx_unmap_fix-c7baf6390b15

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>


