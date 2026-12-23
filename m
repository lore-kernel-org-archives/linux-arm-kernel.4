Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3995606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 13:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vLUYhAy7;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ASC81szV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SBeatYeN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pdqZhCveBKwOn8qbz7qlWSqvqKUKP+/WnbWCw51cGf4=; b=vLUYhAy7UBdc38cJameA4BWGup
	K9c+Uz9w4ruBE/WWnF79uGlgZe1v9jpzE3cL6YJCXbCwZkIANSYphJPtcT3Cim+2imETq2RT4aJcp
	5a7Skk1i+ugVVWlozRvDhVZEu0r9KZMmnHcYCpzuHeACTqZR3+c3w5bTywGOFxX2TcBCwq4WJjDVL
	GElLRXUS+5DZYEqrsNtRHIXhS3OB7EL16VjTzAofUIX3X1oAZgTF+aUq0qXsUK4FDmQ0g49lMLMPg
	QxWSiCBBou/1QO/pKoNgy2aUZ/OlL8YPMG5xEv1ab+4eQwcVttAnxUF84KshIwa5xs96rUWHig6pw
	EREY+vTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMFN-0000000DSN7-0zvk;
	Wed, 23 Dec 2026 13:19:13 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMFL-0000000DSMY-0Q1s
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 13:19:12 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCae8t1662545
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 13:19:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=pdqZhCveBKwOn8qbz7qlWS
	qvqKUKP+/WnbWCw51cGf4=; b=ASC81szVVRii/NisJqayYvWp3WNHN2LHzKNJfp
	D4ZNF8OFXzubqNQaVm7BQhk/rIMXcfnkIXGynjL0de7W5Qms4lrXYDKrpmE8Uj9C
	Yx0wKgV/u5qgzR5g1/NosT3NRSqShHI5+zKp3/idqgKNZxw3RTrC77cSuCyTKdBF
	EoZ81gE7VRVMis12reelAYK+zcySiqYmXQG/zMIQO1Y3yuNAtWErF5Pg4Fc1zssd
	rvzCzxKVvQqS5qB+XbDvOSQ89lgcQizcZvSPEj5SrIIKL6gwURSUOAg8jHDtWZQ/
	Ksd+LxPx0srdCa6ETTy/kdbSUTehzzhXvb5B9S6WhsFFH5gA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1sdvv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 13:19:09 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95370f75e01so258471985a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 05:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798031949; x=1798636749; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pdqZhCveBKwOn8qbz7qlWSqvqKUKP+/WnbWCw51cGf4=;
        b=SBeatYeNbtFWfEhzsYJcMLm1sXb1KypYAcb6R7dhBS2J+NONDn+iHhIYgT7k6+o8bu
         Jk5hFctLlouVN9D3i7EeE4U7uoqeLqCMpJHJkE3XBNk+TTYIJH8DdxSbidksn9RbKmez
         htRuGkAXXQFHaFwl4g9lXAqlMUT7iXqeS65u2xkexbsfH+qq1VECdDePHjyIpdAkKiyX
         fB3+Wx1OgRW7/dAVHy7Af1LZcb+60Vb03X2d2pHAernzD4Ju7Un/hV0wZzxNFtUFbFoT
         YsN1ED21MAD6HPGte54QMIqgio5pXjLeYG6t9mZwstcSqqM7FB3Pu7vup/CoeBIjHGGs
         +mMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031949; x=1798636749;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pdqZhCveBKwOn8qbz7qlWSqvqKUKP+/WnbWCw51cGf4=;
        b=eCE2kqJ8RllbQUSxtIOPCAlm3sIuBDKN5m4Gyhn68ZdV/E8FQUQWdkgRxBVwOujnfz
         tEsxGwBsSHpcdIRRX2yulTEcfXxHquu5z5I4HBDEofWn6oSoRXYeJQm48wONfRniUm1x
         Ejk5ekOMkmqm8VvW75qwDd7O6+ef/7GzPTHB1S3GmqKmi1u3Oe+Q4xeJE4XbFeDfb+iy
         vE90iM7YGjjFEhOpslJwOqNhP2SZeDVl9VXfxSsM/5Jg33ApgulpTQkgLvFqyNdYFDLO
         YolWdW7OHAxdtx5A/fhuwR3ID6kUYdmUHEzqPA+xy6xpIIcaPK31XsUeQtpEJQCvqBi9
         WeEg==
X-Forwarded-Encrypted: i=1; AL+hErHwoRq5xlmElMFXLMluE2WUciJ24UCmxzZJCCx48h51wP8eNFlHwOiPvYJ4lZLIeKi8xqmPLUvcI++fHhY3nShN@lists.infradead.org
X-Gm-Message-State: AB4q+uHtD8hXmdHOng41G8PNEdYcxYmdn4Hi0C4FSxGqtc7H3mRDRQiT
	JTT3wvXTawb/W0Pz6ffhCfpM2eIOa0VYojCieCpIT24lgxakiaxJLBpg+lg5vOLD+67eYuDA8VP
	53QY59BVLJHNOyFlNjLuvoGT9KzWygCoa0aJ3x8blJB22eQC939I9BMXWoTf71wFh8mPoJzoOyt
	0Kww==
X-Gm-Gg: AZFdTZevnb5TaE/6JZNoRk3zuaEpCkVesex43TbQw05myGjzWSgJECBIGTJGIZ7pdca
	hhyhh8CLRxSTURz25qk1pTVHvdPGiEpxBxhxaqm9lAIoM5gROmtQCyFaa5qtb9HUCZQTLF0SYgI
	pNhTUmu0an7YvI2hIQK0vDq7ptViiQfoNEugmo/I6WEaBWEPMpVSfmdg3QRaOo7+psu5QG8VpfS
	ZebrKSReb/22mNJ0OU5a+dBG6mozmMWUm2cI6RuYoTrBw26/8eFGAV/N1E7IdcVBY4hCebcTMqg
	FGV7uBDgajD7tlaPQF484KXNsqzqMHrBNAD4+KzO8hq0WOa1gVCQQnhlOjomGjXgOGZbzNgl9qe
	uu4r4A8ZtLrrglPCqm5gKp5S7x60sgGKEbPzz8kiMLl3D7zIaTbQyPwyoYagOyCnz5GY0sAzfCA
	U=
X-Received: by 2002:a05:620a:450b:b0:94d:5ad3:f737 with SMTP id af79cd13be357-9562d1841bamr969559085a.25.1798031949126;
        Wed, 23 Dec 2026 05:19:09 -0800 (PST)
X-Received: by 2002:a05:620a:450b:b0:94d:5ad3:f737 with SMTP id af79cd13be357-9562d1841bamr969552785a.25.1798031948541;
        Wed, 23 Dec 2026 05:19:08 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm8215406f8f.52.2026.12.23.05.19.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:19:07 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 14:18:46 +0100
Subject: [PATCH net] net: stmmac: restore xmac RX checksum depth limit for
 DWXLGMAC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-stmmac-fix-vlan-coe-dwxlgmac-v1-1-f02b13b92346@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MTQqDMBAG0KuEb+2ATouUXKV0kZ+JDmgsidiAe
 PfSbt/inahSVCqsOVHk0KpbhjVDZxBmlychjbAG3PM4MN+o7uvqAiVtdCwuU9iE4qct00/5nvr
 ovXtw8ugM3kWStn//RJYdr+v6Ak7lmVRzAAAA
X-Change-ID: 20261223-stmmac-fix-vlan-coe-dwxlgmac-24f0dbba82fb
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Peilin He <he.peilin@zte.com.cn>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: DPJxz61nnAUCg6ZZ80hp3WirQ-Yvd_jB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1MCBTYWx0ZWRfX53ya6w2aO+04
 Prm2XGUr61M3mL/sSl0IubBB/myZm7fQK4l+QsjXIgQHDc6VtHCZUTKKRgsuHLLPzeia1Se02RS
 dZAyYl4QqBfLwPd6E9dfvyXyFeaVVb4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1MCBTYWx0ZWRfX01KZtfeWo7wE
 xsYpHJyFNvBOEt/xhQGXNPUoLaMg+iO/+1OpOcfRT24iEBnZNITvTBG1xiH2WIJtTTgSGqUkbSZ
 UbOJ3l4nbttuDkV089lW3DtOWGNbL80l+DSOp4Wr3EuB8bKN7I1wU3dgcapfvV1rNYRqYaSi/ig
 bfXlZUI8dgoxu/IkQlLtArLx8Xv/9Sp3MGOITnuqOiXijsiBbPWSnMJivEqqPoVbHZ63UyQDhKg
 HzngPTJW6XmzlX40NQa7F7SPrw4onPuZy5N0Oh+nSBvjGQP0zPM9UCpon8aQf7zALmNkduffpT5
 x6CuleBjk5PhUr5EHwng2tpcNmodX1/rJN7yGy9V0NjB9GLXySf/B/4T+reSeUEHAD3qyoJEg5z
 VGnKS2pUIih+QL1Scnlf/Mr9876TWHHod7XeePicvSXelps9sX2EEgJ9DJPqpP+GUc3e6grYz6s
 R5hwzmRZHPBkzX7Zj9g==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2bca4d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=fXESOCN4lWBVtjTX2VEA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: DPJxz61nnAUCg6ZZ80hp3WirQ-Yvd_jB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_051911_289073_F6FF033B 
X-CRM114-Status: GOOD (  16.50  )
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

Commit 5fdf704fbde9 ("net: stmmac: remove software VLAN tag stripping")
made stmmac_has_ip_ethertype() trust the RX checksum engine for a single
in-payload C-tag (VLAN_ETH_HLEN) on every core without RX VLAN offload,
as reported by stmmac_rx_8021q_offload(). The intent was to keep the
previous behaviour, where only MAC100/GMAC, which used to strip the
C-tag in software before this check, accepted such frames.

The two conditions are not equivalent on DWXLGMAC. It is an xmac core
(DWMAC_CORE_XGMAC), but dwxlgmac2_vlan_ops has no .rx_hw_vlan, so
stmmac_rx_8021q_offload() returns false. The tag is never stripped and
is always in the payload, so C-tagged IPv4/IPv6 frames are now reported
as CHECKSUM_UNNECESSARY. The XGMAC RX descriptor status cannot report
that the checksum engine skipped a frame (dwxgmac2_get_rx_status()
never returns csum_none), so nothing catches a frame whose checksum was
not verified. Before that commit these frames fell back to software
checksum.

Base the RX limit on dwmac_is_xmac() again, so xmac cores keep the
ETH_HLEN limit and only MAC100/GMAC trust a single in-payload C-tag.
GMAC4 and DWXGMAC provide RX VLAN offload, so nothing changes for them,
nor for MAC100/GMAC or the TX path.

Fixes: 5fdf704fbde9 ("net: stmmac: remove software VLAN tag stripping")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index c311f4e5d2d5..1deb94d9daa0 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -4915,8 +4915,8 @@ static bool stmmac_has_ip_ethertype(struct stmmac_priv *priv,
 	proto = vlan_get_protocol_offset_inline(skb, h_proto,
 						skb_mac_offset(skb), &depth);
 
-	max_l2_hlen = xmit || stmmac_rx_8021q_offload(priv) ? ETH_HLEN
-							    : VLAN_ETH_HLEN;
+	max_l2_hlen = xmit || dwmac_is_xmac(priv->plat->core_type)
+		      ? ETH_HLEN : VLAN_ETH_HLEN;
 	return depth <= max_l2_hlen &&
 	       (proto == htons(ETH_P_IP) || proto == htons(ETH_P_IPV6));
 }

---
base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
change-id: 20261223-stmmac-fix-vlan-coe-dwxlgmac-24f0dbba82fb

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>


