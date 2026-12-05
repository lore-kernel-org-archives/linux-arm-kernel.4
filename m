Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 903D8606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 17:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W7SKhP57;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eHSk3cbd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C0BTH6Hg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=M0BTTaYx2P2jLHlzg6rtghDfNc0LeT7e+66YmceAZM8=; b=W7SKhP578usR86Z6iYReYs0Tvn
	HqBjqSEEPgpuu3fs1SGMQ6xE5uU1k0QvXizSBuxh9rP+u0wrAOxXIb5iqHKNfilVFmz3xWJZNWPlO
	Hm1jzyit04V5BO9NqC8sMWU4qBZvhlnxXyULk9U0kaLlAi+sYTJAi3yn0Npod3cPq2EQ2dQUpocaA
	sbDuapcNrSmUJcqxHZ7LdDlxDtFgeBKxpKy/WaFTKIwW4Pz/9GImHhZQdA7aVKcaO903RwQ4NB/vL
	4Q29hr9ruHKqtCj4G93baY82pTaGdqKuyuBHTUMAmVT9daJvo3kzo48lNcCQLYZddDD6PxVyWwPut
	tqAwoPfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtX4-00000002iRS-1gOM;
	Sat, 05 Dec 2026 17:26:46 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtX1-00000002iQv-3Pgn
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 17:26:45 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5GmnJ72277529
	for <linux-arm-kernel@lists.infradead.org>; Sat, 5 Dec 2026 17:26:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=M0BTTaYx2P2jLHlzg6rtgh
	DfNc0LeT7e+66YmceAZM8=; b=eHSk3cbdM1lOustx2mtECKDjcUz9R74Q5GuYnK
	OmZ5rmuJ1J4gpzsy07WXrGSs9rlz9K0fH2ZLCIQIYiyZA+pjNbfzxSfczBHCKIK6
	Ed/5+/HPAJwxQFzRimz1fPmB08Itwek+sW2gOF38AZ28bAV89uoKPcYbRh95UMXh
	7Sktsw4QsXBWZznPtkrCdHn9sYBrU9NgPlVDQcS186Lw3Bu14xsBoTkw5XjBGsmG
	2L6ibbfbH0YcegeqncdGFPiD4UgDqlqOWe2aKW2ToIzHxkIUPTbUjwd3Sot8FKh6
	ikGZLh7s0w3ZFk+VTpK6pee7PgaQfCd6hCVbX/2Zf0jSVtPQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk51gpf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 17:26:43 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495dd0f07eso424897685a.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 09:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796491602; x=1797096402; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M0BTTaYx2P2jLHlzg6rtghDfNc0LeT7e+66YmceAZM8=;
        b=C0BTH6HgpVVcp0O/y729eqwiPFOjm46IzjLSwGm7f5qEWsHQpw2IJt3lu/xBfY8jCx
         b5B4AY9Hei1Lv9r0r+g1EjpUa+/sHDLyLEgCDHR+SVnGXRd1cZPKdFY5olOGNs9eMJZM
         sqBNFHwqQQtq6z0PJGvT7s8C0lFjfGoFdGDk8ILviT3r3hghN6EG/Qtn+1iEzp+bdd+K
         qkM2L18ikKoqj3j2ETlHCzy4683pbOWcOdN0OJkROoFUpWIrUke6XjKh6g7aU6Slvgnv
         LRau9zU+z10dz8mvoRhsGFr9tmdf8GQX5JFxpR1sFJr//Q+8Vt6D+gf/9sQ36118SUA5
         SVpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491602; x=1797096402;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=M0BTTaYx2P2jLHlzg6rtghDfNc0LeT7e+66YmceAZM8=;
        b=ZE9O2hY24LOAVEjLBvVycMHxJu5MSis0+1eb6wY8QJZpux+DuFbdbd8RfhReKJ0kJv
         PVnjdfblbU2tmeNF87CepTUS+T4Mt8ZpiCwKQ5MomlSD/X7oshx3ZdgIl1+cqdpl468J
         W1hTPTqOw+y3wuophMlHrF0KS/H8Pz8B2+R9Nlh5+b4bVBnpfHmlTuqYdWVdluV+pSRd
         rLJLvbhh+bIKuuoiBVv9OKzx1ndTrWCwLs5ohErcnx909W1Og+8/l+OVeD9YGCCizwi4
         O8s0ZoJW4z7DaTwx1MJYNNwo80O+X0kHSMmCBzgypjs/vSse0pek4Ad6kWFfD0tCJsbU
         ABWA==
X-Forwarded-Encrypted: i=1; AL+hErEOAxz4HLFLjLtFoxMBR71r3tM49htjVoPLfiLh7OLdjVeODmV9tTGKt6XQD3bj9XVxDM6ZB/8lffN7xY06UtK9@lists.infradead.org
X-Gm-Message-State: APuU4Z+tFrATJW2Bqxyp2qDz5ffbwSDswfSvlJE5S0F0Gr3mlIxIhjwI
	wxSZSY9OxJFGn871bpL6mhPFCnJjaAqugec9kiXTNPEMlq2wZF79N25HZB76MhYFtkNgNRDnjIc
	bxPclj/jsEJ/wShIBxTBZ2jMQol1ItiA/8QvpvyLNu585U/ZbLV0+PwxKhMuHk9wo0D3uNPPvw6
	i0jUKo7ExVMA==
X-Gm-Gg: AZFdTZekhNRqUQHnNxTk6j5keuirGsJwAbzxP4xkCJsI/j9Y2CHA7FrWYDJ8fBKNsH+
	PCS0g93xXtUi2qUlB3xBdK9t+iwl7aGdTjTVJwPBb5Nt9l/QRMJtknj0qMdMYtEU9W1+E3lbSIP
	nqgXSeA1Jwyk8yifnu9sXn0aDMWxbfw+wHQ/NmclaQK2Gtnl/gp9yZSFjNilqllZsTNw+6ljFfg
	/qWTXb9RRHkry4vVW+xhdnpcobIxJDbOWqfnDLLPqZBgAoB1iQXe2lgwWlXooUezX5fUXhnMisL
	sEA9W+7uaH95G9kSF6oFCJj9ezyS578WQyQ6Z+yKQIBx1Kax8Mzke5lCjIBusDiscefweQQvDWX
	6iCXkrN2xTyxikFml8F9icJayBD+sRp7j/RnkaZ320VSFrkJjKHT+bYnhUXHyRZ8=
X-Received: by 2002:a05:620a:44d6:b0:93f:11ee:ba5f with SMTP id af79cd13be357-94a82f410a2mr896375085a.79.1796491602021;
        Sat, 05 Dec 2026 09:26:42 -0800 (PST)
X-Received: by 2002:a05:620a:44d6:b0:93f:11ee:ba5f with SMTP id af79cd13be357-94a82f410a2mr896372185a.79.1796491601483;
        Sat, 05 Dec 2026 09:26:41 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890bcsm230502835e9.7.2026.12.05.09.26.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:26:40 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Sat, 05 Dec 2026 18:26:11 +0100
Subject: [PATCH net] net: stmmac: do not toggle RX VLAN offload while
 running
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-stmmac-do-not-flip-vlan-offload-v1-1-5b3fa52c306b@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3NUQrDIAwA0KtIvhuolgrzKmMfmcYtYE1RKYXSu
 w/2LvAu6NyEOwRzQeNDumiFYOxkIH6pfhglQTDgZuetm1fsY9soYlKsOjAX2fEoVFFzLkoJvV3
 oESn5ZX3DZGBvnOX8D0+oPOB13z+WMtsrdgAAAA==
X-Change-ID: 20261205-stmmac-do-not-flip-vlan-offload-613a9cad635b
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Lai Peter Jun Ann <jun.ann.lai@intel.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA2OSBTYWx0ZWRfXwQ7V+3KtYr3o
 HF/K0tplsurC/ZRJd1Ub3WanRkZbMioonORK8e9zdRmR0x/YEQBMet/ylKpN8JHUYoyUNYKc2Am
 M2By95atw/bhjjPjT4gBai2OGUfMMKo=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b144953 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=RN5EJlvXaMzx-Mg2h5AA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: 8auGPfWR4pRWrKAXaFU6v0OYtU5NrRiM
X-Proofpoint-ORIG-GUID: 8auGPfWR4pRWrKAXaFU6v0OYtU5NrRiM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA2OSBTYWx0ZWRfX6OGRXJzJ7KMD
 s3eB6NAFrfEijp9uKOy+/mNoKvF7u1LiwiiOid03954lrwkBSvwgxWL26+GmwbcZt8r+gUeHedF
 9RX8601Ev42h6mB0Tgpn9K1yTlMOaTfQkmciyXXmnrfeX1P9rkezSso+Jg0k+GZFc0UZ40RQPee
 xZp1hvGDDSFVUk+lJBmqDiTBaOKouDz+nfvym5v06hrF4oC6Di02QLZFwha+oWTjQbMIbMhPtqu
 hfqDC6gwqCgS+9eFKeAVL/rCgndJaiGbJSi78+ipqipeiCEZvesKBCET6apD0PVwBDNgCyelPft
 IKzfdlrm7PrMGHVHiehK0N3bv7XoGHGwz7sIKiLNzCvDcDwBiJoh/TcLG4yaMLDDjOSKr7MMXXp
 mG7Wr3TiCC0vhfObn0GqpjhbmWWKdxfz0gu5geIvzyFk3kjj1/hdmswGPO6V4sXu5ohfTSWHQAc
 kAycP61B2TpdkAVeFAg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050069
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092643_998752_F1AB1DC9 
X-CRM114-Status: GOOD (  19.48  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RX VLAN offload mode is consumed by the receive path: stmmac_rx()
and stmmac_dispatch_skb_zc() use hw_vlan_en to decide whether to take
the VLAN tag from the RX descriptor, and the software stripping path
uses the advertised RX VLAN feature bits.

stmmac_set_features() changes that state at runtime, while RX NAPI can
run concurrently. A frame received with one setting can therefore be
processed after the setting has changed, which may lose a tag that was
stripped or duplicate a tag that is still in the frame. The MAC register
update also cannot be made atomic with respect to frames already in
flight without stopping RX DMA and flushing the descriptor rings.

Since this is an RX offload mode change and there is no cheap way to
synchronize it with the receive path, only allow it while the interface
is down. Mask the RX VLAN feature bits back to their currently advertised
state in stmmac_fix_features() when the device is running, so
ndo_set_features() never changes the mode under a live RX path. A request
made while the interface is running is ignored and is not deferred to the
next open; userspace must bring the interface down to change the RX VLAN
offload.

Fixes: 750011e239a5 ("net: stmmac: Add support for HW-accelerated VLAN stripping")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index d32d3e7b1b8c..b978e64399d4 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -6371,6 +6371,8 @@ static netdev_features_t stmmac_fix_features(struct net_device *dev,
 					     netdev_features_t features)
 {
 	struct stmmac_priv *priv = netdev_priv(dev);
+	netdev_features_t vlan_rx = NETIF_F_HW_VLAN_CTAG_RX |
+				    NETIF_F_HW_VLAN_STAG_RX;
 
 	if (priv->plat->rx_coe == STMMAC_RX_COE_NONE)
 		features &= ~NETIF_F_RXCSUM;
@@ -6393,6 +6395,15 @@ static netdev_features_t stmmac_fix_features(struct net_device *dev,
 			features &= ~NETIF_F_HW_VLAN_STAG_RX;
 	}
 
+	/* The RX VLAN mode cannot be changed while RX is running: frames
+	 * received under the old mode might otherwise be processed with the
+	 * new one. Keep the current mode and defer the change until the
+	 * interface is down.
+	 */
+	if (netif_running(dev) &&
+	    (features & vlan_rx) != (dev->features & vlan_rx))
+		features = (features & ~vlan_rx) | (dev->features & vlan_rx);
+
 	return features;
 }
 

---
base-commit: e9d78fc6741ac06d438cf64e314c28e57014432a
change-id: 20261205-stmmac-do-not-flip-vlan-offload-613a9cad635b

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>


