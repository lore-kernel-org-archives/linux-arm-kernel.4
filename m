Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21096606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 08:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lECBxLZw;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OWiozThH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CXbFi0rp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6XXEE0wrDcetqV7OAM55joEH/KgGH1y7OFeRYyTTlao=; b=lECBxLZwU8JxG/9DxJat+vupoj
	QhI9WMFN+OUaljfXVqpvIlnfXQV8nYx6Stm/10QjwKqIi50qKGVDd+7nQkp/vBrHP3ZWKxlrlXvVX
	3jNFR2+43/4z6fNRM/XQkrAnY/Idt9qy8MxCnSPxD6hzAevwsO6LGKZlPdTDZcwkh+lGvNo36pi04
	2x7nfsZ7mSwwR1pGlPRzReXquWXsDzwa70+corNCzi0olsjaiQ6wEvmQ458Y71UfGI2RYB7qftH+V
	2YXtS9s3DNZepqCWu0rcaPFcnWdef70D9SWmBoCkKIFeNWWE+wHUBD3uqOLWg1VSr7s3nYNsTmKCu
	QuUCBFNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh19S-0000000G9zp-4Aq9;
	Fri, 25 Dec 2026 08:59:51 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh19P-0000000G9yp-41tl
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 08:59:49 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP86Fsa4171792
	for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 08:59:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=6XXEE0wrDcetqV7OAM55jo
	EH/KgGH1y7OFeRYyTTlao=; b=OWiozThHLyJbrYv64kw/Sq17rLb455jt3aR+cr
	/XVcNgL4DwPLWALUrMNJFyeeqf6Kn5JYaGCzwtFVs4wbtNaoQI8874vK6kWC1Icy
	fEFmKZl4b+qjcGWNjHB3S2kFJk+4fWGl81VARpx4p0g0XshIaMvvlow0931sgaJY
	TxGe2h9rfg2UCVAdRDVavDH3iovGHcQF7BQ7zxirHZClVdm+rKPMwf3tT852L/1t
	7FmYew60RiKehRfa1ewusQp+rv+ipftgtjerilC3yOt9FmDiphnL+NC3WN7b9p/+
	4YEGjQO4Tfm3HQUfRF99en9dHRWTbSwt3i1eYcjaLlkhIoJw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js86b9qjj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 08:59:46 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8ea828e2415so1976438b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 00:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798189186; x=1798793986; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6XXEE0wrDcetqV7OAM55joEH/KgGH1y7OFeRYyTTlao=;
        b=CXbFi0rpFcrN0NPJIiJ2+u21E6hnYe2lTEIi+10gkW/AobJN9tz9kTL2vCBBBCcW8l
         +dk/2WI/SA1A3/f+jatorQyua9/tHDE13hb3+AmyY+Vny50FCVHT5XNWqs68NPxT6DcF
         oOT/mwsLyxHa4cznHcfob3lWjoZWRtc6LcCx1THzZ9wv2sCF0MTxrZ2ozswmQ8+PRw07
         q5OsKsw5N5Hpx407STmnV9VjHj4HuRkOp2k735WxIlwqML9hHqsBUcJnNlAP6P1T0+3m
         8OBmoXIaq16+X66RNOmbh9BgAr3Syf5aRBlDKuTpRHhkbMg/L/KPjQG6LSz+2LkXYamr
         XDnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798189186; x=1798793986;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6XXEE0wrDcetqV7OAM55joEH/KgGH1y7OFeRYyTTlao=;
        b=bWY9oeFtusAgSB1+Pw29MlOZp6CqV7yzJZpkh9Pf5Zw3mR2AE+/QuKJ4fhMlv5Av7m
         uDToA6WtgkJcakAIDYLJI3i9zhsTO7/ZlotFAJITJgWtWNWEJv4ZErDpMK0s2Fat3KWh
         BaLUl/qTh9APMhBHR/ZiDbu1DhJc3y1FIOfgXHXzJRgSQfJ1XC1rQI5vwto064EMmd2q
         UkTND0laLRv72iGXQxvgOLzMhiKxALmxv4dJKvBbvHop7LWt35Jtpf1rBsQ6QtNv1hCg
         QdaslaB2koqNGR+c6MCSZUcYuMTpb7BpIsSf1YIgsxDaZARt/feE5bOEwLlwVuEpljMu
         lQ7Q==
X-Forwarded-Encrypted: i=1; AL+hErEBRAoSVX4LGUbEIeIWVSbdwkBPYAoXjvm3mOvRy6qR6e+gkiLtCdPE8ydRPvnI+v33N79Q8QyrpPw+Ik27keHf@lists.infradead.org
X-Gm-Message-State: AB4q+uHZdjqNQMIl3x15E5QE/txEeUchoSMB8CvY5RO6NcbbyOhdHH0T
	Ju5rvS5MsgwY5YPg+oalJe0s4TCGZQ3RlZguVjvb4Jn5jcxMGWF8UIHlC3WsdU9Zq37vdteqTW7
	Q17+2oiJBOJu2t7z1K0QSVyIkLypX5wJj6jactopItV0cJRVK4mFphYBQi9wyRfKq1IUGxXrR1P
	u8Yw==
X-Gm-Gg: AZFdTZdRQ2iCcBjZDHh5zgfhTbjMVpMYbOCGNQhJ4+eRePQL+Kp5pSaEH80YxPO5nFQ
	2n+kj3gj9kjlBEHyzvalrxytyoNL5oJZpQqYJZ1gt33P+QlqICFB04kNfHlFPPyyiml+LiopzQt
	j7ExVpBOnU+eMUnfT8xvlXABsLsgdn6YKc8sh+z+H2bKqlap1+73KI63wsYpmrPhvESAStJN7RJ
	3MSOqtT94jFo9wKKivYjXl+ITAraVzhTIy4dmifwDnMThixb+xe84IfDh1cmfLa9cWXAGnneUNF
	V2YUjDq2+wn+5gMTzjhsCAqFrscgwLZ/PCLp5R7crL2i62I/dtBnI/3dx7zH181F8Dz+4YeAoeg
	hAP7o2/Ss5rUJepzXFRx+RPGonZSNdDOB5pu7X6Zy1eDofMyBfKeVIh4BNVivjA8ebLH3vov3Y2
	BJdc8HxRd7hT3ZPQIl
X-Received: by 2002:a05:6a00:2ea3:b0:8e0:b503:ad94 with SMTP id d2e1a72fcca58-8f274ba1d02mr9633750b3a.1.1798189185943;
        Fri, 25 Dec 2026 00:59:45 -0800 (PST)
X-Received: by 2002:a05:6a00:2ea3:b0:8e0:b503:ad94 with SMTP id d2e1a72fcca58-8f274ba1d02mr9633732b3a.1.1798189185445;
        Fri, 25 Dec 2026 00:59:45 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm14546611b3a.12.2026.12.25.00.59.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 00:59:45 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 16:59:22 +0800
Subject: [PATCH net] net: stmmac: xgmac: add missing dma_rmb() after RX
 descriptor OWN check
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-stmmac-fix-dma-own-v1-1-d09d20abf9f2@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGkwLmsC/yWMyw6CMBBFf4XM2klkDA34K8ZFH6OMSYvpFDAh/
 DtVl+fenLOBchZWuDYbZF5EZUoV2lMDfrTpySihMtCZTEtEqCVG6/EhHwzR4rQm9GYIjs3g+u4
 CVXxnrvcveoPEBe7/UWf3Yl++Odj3AwiIlzF7AAAA
X-Change-ID: 20261222-stmmac-fix-dma-own-c69dbe69b853
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
        Rohan G Thomas <rohan.g.thomas@altera.com>,
        Jacob Keller <jacob.e.keller@intel.com>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, hongmei.xu@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        abhishek.chauhan@oss.qualcomm.com, stable@vger.kernel.org,
        Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798189179; l=2614;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=wIVqQONSFAjTq25fqTMmRwKz9CeFnZSLB7gulU7CEGI=;
 b=oMKTaHA/B3oRKLf8NNwWDgFXw08CWeA7Zv42sKq6PSIizEABRsr0npgQ81kNGuNPTqn94Hu1L
 VrN1XWg+fBVBtA/LH5PVt8EebeAeoJBzHny7Gc7vlbRCT6H1mJf8hMH
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzNSBTYWx0ZWRfX/2yrTjDynH0N
 6DbEBcBa9Ygn0v/aPxIxqJkQr5Kp131gKqwcESoH10z1T/QJmFCOQOqNPx7gixThFzuBCAqSRv4
 cH6QSJCuS6Ymzfg35QuNoSCMQV6kGos=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzNSBTYWx0ZWRfX8zNOFUGyc1Ic
 D/6FiZ+dCaAnkqy0IbDOM7/HNeNRG90UVdkAOCwhkCHAM3XVQF8lL/BJBI1hTj4kmrV9Ei+2+aK
 lHkBweeJJ/1TrqlsOCvg4ABZHaLg9DDfO/lgsvVxWVixqc0oxK4kUpRhe7tSWCJvI210QgHCP+T
 BEkoUxV+O0K1xDH451gdBkC01T90cbJbjq1fFs+aE+vaeDCwDajdBjgY/dNMidvAh/jp7DFFwcP
 BOS+MzaFYNrpc9bZgV/QXMlY6JrKZkXyfJizbrbZsQJGkoK1nDUQpsAKjxurqS8yVzOv1rSxBOq
 iAucShnIV81P3l4dV8sTsIdmNYD6eNr8oW6Vbmm6mgjuM0T0WCKWeDe4eRQ+uH7+kp1s1JyXh99
 UjJQEg+7/yDC9GUVuBqE/UHvz+vKisJTa4r9H1edApIKkNUAS1QvDLIRvpn9FBgULhwZinBXj+k
 GKXpAZMYZXO04PkmYNQ==
X-Proofpoint-ORIG-GUID: EL44E-d6ImMkp0hjSQx19a4oX_Vi_Zrj
X-Authority-Analysis: v=2.4 cv=Cr8q4X4D c=1 sm=1 tr=0 ts=6b2e3082 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=FSO4RzhUsW31MTrQ83wA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: EL44E-d6ImMkp0hjSQx19a4oX_Vi_Zrj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 clxscore=1011 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250035
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_005948_014942_06C5E2E4 
X-CRM114-Status: GOOD (  17.58  )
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

dwxgmac2_get_rx_status() checks the OWN bit in RDES3 with no dma_rmb()
after it, and since commit 903db046d557 ("net: stmmac: xgmac: report
L3/L4 filter match count in ethtool stats") it also reads RDES2 before
the check. stmmac_rx() and stmmac_rx_zc() then read more words of the
descriptor, such as RDES1 and RDES2, and the packet data in the RX
buffer, without a dma_rmb() in between. Documentation/memory-barriers.txt
says "do not read data until we own descriptor", so these reads can
return stale data.

On SA8797P, IEEE 1722 audio stream tests showed corrupted frames that
were longer than expected on the receiver in about 1 out of 50 runs.
PCAPs on both ends showed that the frames were sent correctly and were
corrupted on the receive path.

Add a dma_rmb() after the OWN check and move the RDES2 read after it.
This also orders the reads done by the callers.

Tested on SA8797P with a downstream kernel, where the same dma_rmb()
fixed the corruption.

Fixes: 874dfb65a484 ("net: stmmac: Add descriptor related callbacks for XGMAC2")
Fixes: 903db046d557 ("net: stmmac: xgmac: report L3/L4 filter match count in ethtool stats")
Cc: stable@vger.kernel.org
Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c
index c9231948dc33..f9dd0d2e667f 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c
@@ -27,10 +27,14 @@ static int dwxgmac2_get_rx_status(struct stmmac_extra_stats *x,
 				  struct dma_desc *p)
 {
 	u32 rdes3 = le32_to_cpu(p->des3);
-	u32 rdes2 = le32_to_cpu(p->des2);
+	u32 rdes2;
 
 	if (unlikely(rdes3 & XGMAC_RDES3_OWN))
 		return dma_own;
+
+	/* Make sure the other descriptor fields are read after the OWN bit. */
+	dma_rmb();
+
 	if (unlikely(rdes3 & XGMAC_RDES3_CTXT))
 		return discard_frame;
 	if (likely(!(rdes3 & XGMAC_RDES3_LD)))
@@ -38,6 +42,7 @@ static int dwxgmac2_get_rx_status(struct stmmac_extra_stats *x,
 	if (unlikely((rdes3 & XGMAC_RDES3_ES) && (rdes3 & XGMAC_RDES3_LD)))
 		return discard_frame;
 
+	rdes2 = le32_to_cpu(p->des2);
 	if (rdes2 & XGMAC_RDES2_L3FM)
 		x->l3_filter_match++;
 	if (rdes2 & XGMAC_RDES2_L4FM)

---
base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
change-id: 20261222-stmmac-fix-dma-own-c69dbe69b853

Best regards,
--  
Jichao Zhu <jichao.zhu@oss.qualcomm.com>


