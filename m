Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A5FF606A6B6
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 15:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BDMwzSvh;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bN0G+yOy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b3fTR3CA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/7eC+IbDpX5noZ9ipWOreAFlrwpFQkIfTD3rjtATCsE=; b=BDMwzSvhAhePcL5xaAkqT4YE8o
	ji1VRXwQjHAMRhwa1lsz6KrQcgebmkBWbUrI3CRKeaCep+hiVLC670wsgVzQ5WBRCuIegiaOt7gpE
	PNmPOyvgJYZsNH0UDovIAc4vMGZr7cdfMJJAFJj04zYfXOA9lSUwBhKdxYyQ+CJgX/cXRevwv3PDY
	F3HdO9bGAWAzKHwfqZaJq4mynbs3mET+k/urK4syD1uNGqiQZZH7Se+4tHDCY//ByaRDKM8lssXPj
	8TuoQVEXa/JKR9k1XYYJVIjqJMNvnFymdNDEyv+77USj26p76zYxadMOFvvpbHHBSpdw9tomgwN2r
	QGNj6b6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk14N-00000002fnh-10Hw;
	Sat, 02 Jan 2027 15:30:59 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk14K-00000002fmE-1cDt
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 15:30:57 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 702FQEW62186288
	for <linux-arm-kernel@lists.infradead.org>; Sat, 2 Jan 2027 15:30:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=/7eC+IbDpX5noZ9ipWOreA
	FlrwpFQkIfTD3rjtATCsE=; b=bN0G+yOyoTRaECZe/EvyiBLceqkuon2XlRhfRA
	rFhUc8pSil8k33lChH0LUrNx7FLwAslBckI/n/IYRpef0tIvSgnz3roHxnqC9q3c
	ACCZSwQSBOOV0ZFT/uMZd0Wx2E/PR8dtEUEWPk95KMVLzqzmD1l8+EUkiR32MRIW
	0f8v8azK95juHuK0MIpsaV4hKkO8ZbjzPIh6/t2JjH++SXnHrzP7s3W4IrC3LV1N
	ejsgk4fpVSpFhnzR4iqNEzxiObn5QRdXrBcjlK2OY9ymHtfpcshflNyEnKp+gZWS
	d4BSOUbXbWwfNlNRYvrrcCQ0yafajbwlj0Ba0GVkN1DMmp1Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxsf311fm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 15:30:54 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9538d0fc59aso1866980885a.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 07:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798903854; x=1799508654; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/7eC+IbDpX5noZ9ipWOreAFlrwpFQkIfTD3rjtATCsE=;
        b=b3fTR3CA9Ron21TaIbhQOD/L7VWUHAdQhzpl20zEfd63G0yuHUfRXP61Zzwqzcadis
         +EJETYRP3vgpNJw9SeAV4Ox2sl3fPmOTOrTCir41ts6Gubm1/16fWKHEhdv4nlqJdc9O
         MDqKawMih98Ku3XUngV/oTQZKX3BNhfn2VEK/t0E6h4P1kVGvAJjKyrtLWr8BLURCH26
         ni8GJHLFPtkQVimCbnhox+eOonYVTIxJzy4kj8eXjq0+fbmkRSu8L059+0Lz2CDGloxF
         BGp7lxeVIWXd57ALAVBZaUHBi1rhDDW4eSM1TG6T8QnRXbqyGZJjh2RyrV+u19Z4gmnc
         DNqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798903854; x=1799508654;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/7eC+IbDpX5noZ9ipWOreAFlrwpFQkIfTD3rjtATCsE=;
        b=qknIlxYZsuEFInV5EP1TKpb+6T0wEnGPNmZ8F9OzOfQg7m44ap7rV1tvtE1KL/Dz8E
         N5NSWDjBRZJzHo2VLkXDwJ/OG9oM3Jx/4EZ/PuyeHd+WZprYe1hVMauLLSRY0IrdpKdB
         i1OTkaB4joenmWuYUoywG8toMNSmVOIXY+Qqs9v0l5EYM188CCZ20e0s3pJC9FqdxmQG
         9tSCEmiEO1mOPunN+FhbKRTQ4pJM+rTehqEgYwHSsBjGsjexw2uXvBMTlsg3OqHWDQAV
         F/vIPQU/v2sXz8j9X3YlxBFyTs7CXwDcBoDZ2w4HfPVcE6jvU2gSHoMie21XlkEXwwna
         8ihw==
X-Forwarded-Encrypted: i=1; AL+hErHilRymROsThfmmN0wwXw65S+Thp5ygB3Em7MEjk4Bz9JeTUqHWaVQp6igoBbaNjadcj+O6AdpAO81ulXsZXz7N@lists.infradead.org
X-Gm-Message-State: AB4q+uGhYPT07jnx2sbLB98tXyplIe2/AyyOGrzdVoCMamk+jOBQn80h
	r9+cwIsV7zFkO6aaSF86gXjGXgksaZXHXrvhCUA/Ub+rRt6XJhSq2ZxFTDUzaDjPcz8OSsbeIRS
	3MDXkPzuROE3wa8Q72RNRBvxezwQCJhRDvRaH8ezhiH12+Vty+NTFsfL/STH8OCQTq6vSOGTX3T
	mM8Q==
X-Gm-Gg: AZFdTZfY/aRmc+EMkze/EV7DbBB5SaXau+G8YjJwCST1X8427VlPjPPrCWC/NyHZEvc
	qXSIFpbvRIKsh8zv0FRo4R9RAmrU4nOv3K1gePynzWPAqdpbP8FYNBAmtGOLPXatj0xnHKBmSGi
	kWX6IY6MoI3Fzxs9BQOuPhNmZawTg+eKG77MPivYHv/xUlVTUQdHaaCo8SICr4+hnTEe2diGI7x
	WdiibcJBk4MushrDCs5wvzNioTOUaK51T6rvzRM6wB4UUJD4FZsCG+bvQGi9QpM7lwDpoPp/8Vo
	BlWfGSJ+ZunCU9ZBtxBh6WkAQiA6oqZfo1uNzjuUcG7ITbLc7a0isuplhkI0PSPS8Vs5hFUnIE/
	zw3fBvQRcQ7kCocEXLrvGJcJ37zTn6REpXKzKHu4ucaSwCY4YJG4WeVcsPpNcTSuXfyUJXw==
X-Received: by 2002:a05:620a:2a12:b0:949:8106:3ee3 with SMTP id af79cd13be357-9562c4d96efmr6202395485a.69.1798903853700;
        Sat, 02 Jan 2027 07:30:53 -0800 (PST)
X-Received: by 2002:a05:620a:2a12:b0:949:8106:3ee3 with SMTP id af79cd13be357-9562c4d96efmr6202386285a.69.1798903852941;
        Sat, 02 Jan 2027 07:30:52 -0800 (PST)
Received: from localhost ([5.30.7.13])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6e0988b0b9csm3604042a12.20.2027.01.02.07.30.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 07:30:52 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 16:30:23 +0100
Subject: [PATCH net] net: airoha: hold flow_offload_mutex in
 airoha_ppe_set_xmit_frame_size()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-airoha-ppe-mtu-mtx-v1-1-1567c3670c33@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AkloCuUrpYtBRZ2EMSVoE8
 e6FvgO8C02raUOiC1W/1uzISOQHwrRJXpVtRiIEF6LzLrBYPTbhUpT3/uG9nyx+iv7xFBnjgoF
 Qqi52/tMXsna87/sHS42pB2kAAAA=
X-Change-ID: 20270102-airoha-ppe-mtu-mtx-a1c7135aa47f
To: Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: Yanghan Ye <yyh94306@gmail.com>, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, netdev@vger.kernel.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: Cu-fmdJxZwSpG0rRwvrJxHpbrg3VrFdx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDA2MSBTYWx0ZWRfXzIGm5XxwU8+x
 tTEdr+ACMDReKtnL2DARFlF0u71SpJxqIHL0QoVS39vVldR7QgVHDO77juSFzU3xu59kdzINzF9
 yfUtWROMWzdq4dIYjFVzsgK8T0xy2ujSq5a3hkfe8NCOH9l23UsQrQei9CEtob4ZYaAgksaQEIh
 y1USot/A2h7l+Hr0ZtaTIwrrzEdStJBTlDJKopTOwdjqhS0m7OCihw+FelRjITCgjdwb+Kd6NmU
 KzhLR+6iVlLumm1Y+Ere3JT2uyIZYsZOPJyxL/wYen2OV4YdvScbNzY4VvGJ8m0xV7vBeX69com
 pa4YHDR/Lyw7W/8bWuVJnWwT2wE7Up84ZvMkiGQ2wWjO3iv04cZHNGq20yquOmjeb7mX1YylCJ0
 9v+JpsNtBNGpd4Q6kYAeOe06LT7Pzg5+qIWBxUODAxsd5LpTAxhslcNJTDnFBYwoGzs1yBX+Y8N
 EdOWbFM1iGXwt7V4o4A==
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDA2MSBTYWx0ZWRfX3X2uLm/3Lycm
 5CS9NZ3grMUjR6BrpujkapCj42yKPQa0QM9iX/JJz8uzYpBqykq+EvFVnurwkWAcXOFXqgjjY7Y
 agq1ud/6o+d0qOH44Wyp8+qL14UK4yg=
X-Authority-Analysis: v=2.4 cv=INSXmQvG c=1 sm=1 tr=0 ts=6b39182f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=V7fhSTsUpYQqxhHPvmxt+Q==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tZ8jdbSLTkposvPx3f4A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: Cu-fmdJxZwSpG0rRwvrJxHpbrg3VrFdx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701020061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_073056_427954_622177B4 
X-CRM114-Status: GOOD (  20.90  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

airoha_ppe_set_xmit_frame_size() does a read-modify-write of the shared
REG_PPE_MTU register. It computes the egress frame size from the MTU and
the running state of every net_device on the same GDM port.
The routine runs from airoha_ppe_hw_init() with flow_offload_mutex held.
That path is the flowtable offload one, and RTNL is not held there. The
routine also runs from ndo_open(), ndo_stop() and ndo_change_mtu(), where
only RTNL is held. So the two paths can race on the REG_PPE_MTU
read-modify-write and program a stale egress MTU for the port.

Fix the issue by always running airoha_ppe_set_xmit_frame_size() with
flow_offload_mutex held. Rename the current implementation to
__airoha_ppe_set_xmit_frame_size(), add a lockdep assertion to it, and
add an airoha_ppe_set_xmit_frame_size() wrapper that takes the mutex.
Do the same for airoha_dev_set_xmit_frame_size(), which also configures
REG_WAN_MTU0. Callers that already hold flow_offload_mutex
(airoha_ppe_hw_init(), airoha_enable_qos_for_gdm34() and
airoha_disable_qos_for_gdm34()) now use the unlocked variants.

The issue has been reported by Sashiko in
https://lore.kernel.org/netdev/179848081444.179043.8055272419892769938@kernel.org/
The fix has been tested on an Airoha AN7581 reference board.

Fixes: a7c6debfec17 ("net: airoha: fix max receive size configuration")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/airoha/airoha_eth.c | 17 +++++++++++++----
 drivers/net/ethernet/airoha/airoha_eth.h |  9 ++++++++-
 drivers/net/ethernet/airoha/airoha_ppe.c |  6 ++++--
 3 files changed, 25 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/airoha/airoha_eth.c b/drivers/net/ethernet/airoha/airoha_eth.c
index 044ad0302ef3..d3f2996d59c3 100644
--- a/drivers/net/ethernet/airoha/airoha_eth.c
+++ b/drivers/net/ethernet/airoha/airoha_eth.c
@@ -2160,17 +2160,26 @@ static void airoha_update_netdev_features(struct airoha_gdm_dev *dev)
 	}
 }
 
-static void airoha_dev_set_xmit_frame_size(struct net_device *netdev)
+static void __airoha_dev_set_xmit_frame_size(struct net_device *netdev)
 {
 	struct airoha_gdm_dev *dev = netdev_priv(netdev);
 
-	airoha_ppe_set_xmit_frame_size(dev);
+	lockdep_assert_held(&flow_offload_mutex);
+
+	__airoha_ppe_set_xmit_frame_size(dev);
 	if (!airoha_is_lan_gdm_dev(dev))
 		airoha_fe_rmw(dev->eth, REG_WAN_MTU0, WAN_MTU0_MASK,
 			      FIELD_PREP(WAN_MTU0_MASK,
 					 VLAN_ETH_HLEN + netdev->mtu));
 }
 
+static void airoha_dev_set_xmit_frame_size(struct net_device *netdev)
+{
+	mutex_lock(&flow_offload_mutex);
+	__airoha_dev_set_xmit_frame_size(netdev);
+	mutex_unlock(&flow_offload_mutex);
+}
+
 static int airoha_dev_open(struct net_device *netdev)
 {
 	struct airoha_gdm_dev *dev = netdev_priv(netdev);
@@ -3525,7 +3534,7 @@ static void airoha_disable_qos_for_gdm34(struct net_device *netdev)
 	airoha_dev_set_qdma(dev);
 
 	airoha_set_macaddr(dev, netdev->dev_addr);
-	airoha_ppe_set_xmit_frame_size(dev);
+	__airoha_ppe_set_xmit_frame_size(dev);
 
 	if (netif_running(netdev))
 		airoha_set_gdm_port_fwd_cfg(dev->eth,
@@ -3574,7 +3583,7 @@ static int airoha_enable_qos_for_gdm34(struct net_device *netdev,
 	if (err)
 		goto error_disable_loopback;
 
-	airoha_dev_set_xmit_frame_size(netdev);
+	__airoha_dev_set_xmit_frame_size(netdev);
 	if (netif_running(netdev)) {
 		u32 pse_port;
 
diff --git a/drivers/net/ethernet/airoha/airoha_eth.h b/drivers/net/ethernet/airoha/airoha_eth.h
index d270729e22ff..b40c12238954 100644
--- a/drivers/net/ethernet/airoha/airoha_eth.h
+++ b/drivers/net/ethernet/airoha/airoha_eth.h
@@ -757,7 +757,14 @@ airoha_qdma_deref(struct airoha_gdm_dev *dev)
 					 lockdep_is_held(&flow_offload_mutex));
 }
 
-void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev);
+void __airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev);
+static inline void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
+{
+	mutex_lock(&flow_offload_mutex);
+	__airoha_ppe_set_xmit_frame_size(dev);
+	mutex_unlock(&flow_offload_mutex);
+}
+
 void airoha_ppe_set_cpu_port(struct airoha_gdm_dev *dev, u8 ppe_id, u8 fport);
 bool airoha_ppe_is_enabled(struct airoha_eth *eth, int index);
 void airoha_ppe_check_skb(struct airoha_ppe_dev *dev, struct sk_buff *skb,
diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ethernet/airoha/airoha_ppe.c
index e1f7a90ec560..13430c03fa3e 100644
--- a/drivers/net/ethernet/airoha/airoha_ppe.c
+++ b/drivers/net/ethernet/airoha/airoha_ppe.c
@@ -100,13 +100,15 @@ void airoha_ppe_set_cpu_port(struct airoha_gdm_dev *dev, u8 ppe_id, u8 fport)
 		      __field_prep(DFT_CPORT_MASK(fport), fe_cpu_port));
 }
 
-void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
+void __airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
 {
 	struct airoha_gdm_port *port = dev->port;
 	struct airoha_eth *eth = dev->eth;
 	int i, ppe_id, index;
 	u32 len = 0;
 
+	lockdep_assert_held(&flow_offload_mutex);
+
 	for (i = 0; i < ARRAY_SIZE(port->devs); i++) {
 		struct airoha_gdm_dev *d = port->devs[i];
 		struct net_device *netdev;
@@ -215,7 +217,7 @@ static void airoha_ppe_hw_init(struct airoha_ppe *ppe)
 				 airoha_ppe_is_enabled(eth, 1);
 			fport = airoha_get_fe_port(dev);
 			airoha_ppe_set_cpu_port(dev, ppe_id, fport);
-			airoha_ppe_set_xmit_frame_size(dev);
+			__airoha_ppe_set_xmit_frame_size(dev);
 		}
 	}
 }

---
base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
change-id: 20270102-airoha-ppe-mtu-mtx-a1c7135aa47f

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>


