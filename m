Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF25606A330
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=td5qaw2L;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KpuY8Nbv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WsnGYVeK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mgbz1q3pRQfasFEpJPo6OtDPcbe+iIlfZGZWozfAZ8A=; b=td5qaw2LTYWuiJ
	JC6omV1r7tTo3Kc+4YGsM+omwfoYVo3BpNL3HvkrwvgC2iZLVPFbfVh4KyoxX7xXRreDeR+8amHDh
	8z12YmQiv43cZkVOfHiPXdSKX9FMaiEV9AzwzyPTI9rO08+lWzYuXJK9sVCcYsaiHZnKF7olwjJ1o
	GpDZ4cgIaGFc0DO7mhRiZxHlGtVpR/bxXgcXzA4EpV+nx39odhPWjLUe/hCm5wu4asKNT8hO2N9OI
	JmusrvsFcSmcmjRh1yPNKCUt9exfeJ63452jxWFPlnlT23PhsicTxrfM8qqMenZ3qr4SsMAH39UTO
	FOwX0lc4are/NpL7WjHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQn4-000000001IF-49Ro;
	Fri, 04 Dec 2026 10:45:25 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQmt-0000000019E-2qPj
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:45:20 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45KFnI3656376
	for <linux-arm-kernel@lists.infradead.org>; Fri, 4 Dec 2026 10:45:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mgbz1q3pRQfasFEpJPo6OtDPcbe+iIlfZGZWozfAZ8A=; b=KpuY8NbvSt99tLRp
	ouXwo8LbMo3zjjGYlhNNBhMW5HpH7zGDjj3edl8w1hrSd11AtqTqrMxxqwtyiA8g
	aN0E+yTYxl4izOw6COf1A5jz+YCCCht4kHV0Hlnz7nkZARPE5VK8szZ8UdJrV+/3
	SmkB0Z4pz1Mf24089N7dnQBYlEVM1O4QTXPzC6CARQylaiI59AhNU8VOBdxtP6cS
	9YZCguhda5q/N/yGHUQ6wpCXEljig9F/B/CMUE7de1z9VrzCMZ8eol03hzsM+Aoq
	0IBEFc1ybGL516oWSbO2wZy70OL5KjdrRquqCPnQFikInkiz+rbywVyIwiRseXAM
	av/A0A==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w8ywx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 10:45:10 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7b206156cc6so547129137.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:45:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796381110; x=1796985910; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mgbz1q3pRQfasFEpJPo6OtDPcbe+iIlfZGZWozfAZ8A=;
        b=WsnGYVeKFdk2tQxl67SKFltLRI9Tn1aCCC6NDAY0zAx0NelN8CUiqCv1CSioLdlf7P
         0Rc4UamwcsKyJVD/ZeqtAFVK/RCbDzabVzH4bj7mHg+vojgJ5WtLcWPQoxCJkbj/mzxx
         RnfT7JXMBUw0nFZ1BCS9NSNBQPAO+jbJiEXJoEzNUSNA+ZbJ0osjOY771hkTjHLy/TYy
         g+4WJpe4O1PutoeU7YEJphgq/IYlNmezavD0oT9Y912dHibnYoNTSrivTgc/PF0lKUc4
         uey6LUDftjH/5Rdz7VwEBQti7TeKMvhFCU2EbMWB7egKo2Ez7XrG3+nqcXNBLrascYOb
         oTdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381110; x=1796985910;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mgbz1q3pRQfasFEpJPo6OtDPcbe+iIlfZGZWozfAZ8A=;
        b=ne9D5q87FGLcWI7+hl4A5pFsEjeDjD7ubdUKzAFSvFB8xfomrgpYKE7Mjph0NzetSh
         ePB+fB8bV9TAk0th/K5I12GqufUU+r6wyysG4gHx9BQ842yx5wvbDx0eMODlzLkWmBYT
         o8Lmj+cvUjjuzmUFkbnAtRiSEW3nw+JFJjnPRsoQ+zgwpp0+Ij5qfjV6JIqqH9l/sZei
         9dsTo6fKCjol7UTzrM89MBdDAQpbZLiAwugxdeGoSCmFHqkah29drghKvq6kBfT3xiEB
         rvcKnXT4I23J3ltyetcS01KQVBHkaumPLmPoR75YpSnmxcecD93ulWjvr95WIAg5MzRp
         Loww==
X-Forwarded-Encrypted: i=1; AL+hErGahOlVjwe1nFYkUMZoPL2F+0CnE49j8cKFRzrmzAmKCu4k1YdF46rrpsLrpSkMFLpJN0Jh2o2m6/P+pbPtl61I@lists.infradead.org
X-Gm-Message-State: APuU4Z+b7amr7FWoQN2DsQLfU/chypdkmxaDV/Ljd/qlLjfz1q+Mb3OA
	Zpqlg0NNX8WIscVx6FcNsLFdgbxUNmuNYXm8uqQGs20DwT9h7rG6Rmaktfql4YFkLLF6N7Dtlo9
	J/VqT2PrATKJ1vYPO6CkbZHEHPi8iLx/mYWYxbzq4pPjbviR5V0M0WhEh6PfVdoyypSpI7HHXkx
	3HBw==
X-Gm-Gg: AZFdTZcr5YahTh8D5y1MgcwA/LPjzpF4cTOewBuoK96DDN8Gs1WHt3fh+E0pY5B4fuh
	JUhIErzwUnqQcdnJ74t+HNSUddme/nRdeM5cjXEiX1xiqiAwJfS+mpAyAypRWpE8BQ5RK4knU5N
	GElSI4tWxMH1sQqcyNUuib74KQ/4WDV2ZBtfl7NAl0MKGOo1UCT/x6fCJOrsllLhQn+obUyBAF3
	bkE0knGd35gq5MSvNrZQtXiHsa0ZtblkCnebFND2+hn+ZFshlFxwHz4gBhUvAyXh3aW2lfZ+PDe
	kuj/lmNh3kg12kuVtJVBjrg1XFxGxrVWHr7nU8toym7IKIePl+1NiPXRCJMC6P2JChgw/IoV+F8
	Kama6Y82UN3VMs/agUkPFTbox3q30npt53KdP6ygp2XWasRxdg+9pl7R5R2SXBtc=
X-Received: by 2002:a05:6102:1a1a:b0:7cc:828b:421b with SMTP id ada2fe7eead31-7daec79ceb9mr878668137.6.1796381109409;
        Fri, 04 Dec 2026 02:45:09 -0800 (PST)
X-Received: by 2002:a05:6102:1a1a:b0:7cc:828b:421b with SMTP id ada2fe7eead31-7daec79ceb9mr878644137.6.1796381108845;
        Fri, 04 Dec 2026 02:45:08 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2e8886eb1sm1301917f8f.1.2026.12.04.02.45.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:45:06 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:44:45 +0100
Subject: [PATCH net-next v14 2/5] net: stmmac: remove software VLAN tag
 stripping
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-stmmac-rx-mb-v14-2-5506796fd39e@oss.qualcomm.com>
References: <20261204-stmmac-rx-mb-v14-0-5506796fd39e@oss.qualcomm.com>
In-Reply-To: <20261204-stmmac-rx-mb-v14-0-5506796fd39e@oss.qualcomm.com>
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
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Ong Boon Leong <boon.leong.ong@intel.com>,
        Simon Horman <horms@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
        Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>,
        Matthew Gerlach <matthew.gerlach@altera.com>,
        Boon Khai Ng <boon.khai.ng@altera.com>,
        Russell King <linux@armlinux.org.uk>,
        Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        bpf@vger.kernel.org, Peilin He <he.peilin@zte.com.cn>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfX5iv/F1pX0LZ+
 A8sabqBoG2W8y2VporN0n1JQXG/I+KbQJ/Kyl62jsKgEGVvKjiLIsUAiYeeRMelPTnHMCXF7bkg
 FGNzqnbIWeHYmjtpHzZ05zVusq3lc2TS7RAprlib6oRkSKycMgkK3l3mLFzhBO31ncBgcGkkpjG
 tZulHQD5PGnQCdXZkuwlcij8Os2FOo2WY2MYZoOVCU3N56QRF3YWsnwymwQ83Wuci3UwyMyMj4u
 pPT/O8hy3cjzUZNuGYaYr4V7fQOUY1+qpTtgPfS8piIHJ+mRY5A5L8qf4oTWvGq9zAuQajRNN0s
 Ii+dpIGzfrI8FiXxY3Gsv7lfLwAG5AjiBzT1hny/pUg3sq8xaWWoI6AA+JvGbLRj4d1xGb/YjMk
 7KRZS7Gy5esUJaSEfL22Ovv4SBKAYw8iH/vPvAGxLIw34QSadcPicQ97+x2YtZI3H0AUqhRYikD
 0nz/g/PfZbT0oiVRyAg==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b1299b6 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=P-IC7800AAAA:8 a=1RTuLK3dAAAA:8 a=EUspDBNiAAAA:8 a=wRp-JzvFvnaKwdOgAwcA:9
 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=kRpfLKi8w9umh8uBmg1i:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfX9yGZ91wHwnDa
 zfdFxCgnlaHILS+0US86f0hnagj39D4hzlOU2Bi2onx+rc8Bx0LKSQhyl9tPnoqkDgsPrNk6N38
 YWJiftTF553yjMkXMfnkxLgP6UepTJU=
X-Proofpoint-GUID: Z4EzcypAAz1Ox2wuFkq5qt9Y60O81rmF
X-Proofpoint-ORIG-GUID: Z4EzcypAAz1Ox2wuFkq5qt9Y60O81rmF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_024513_609407_89C41BB3 
X-CRM114-Status: GOOD (  25.61  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The software VLAN stripping logic in stmmac_rx_vlan() was originally
introduced in 2014 by 'commit b93819854d6e ("stmmac: Add vlan rx for
better GRO performance.")' as a workaround to improve GRO performance,
since at that time GRO could not handle frames with VLAN tags. However,
this limitation was resolved in 2015 by 'commit 66e5133f19e9 ("vlan: Add
GRO support for non hardware accelerated vlan")', which added GRO support
for non-hardware-accelerated VLAN frames. Keeping a software fallback
path for VLAN stripping is no longer necessary and only adds complexity.

After removing it, VLAN tags remain in the packet, so
stmmac_has_ip_ethertype() has to keep recognising IPv4/IPv6 behind a
single in-payload VLAN tag. On RX the helper runs after eth_type_trans(),
which has already pulled the Ethernet header, so walk the tag chain with
skb_mac_offset() instead of __vlan_get_protocol(), which assumes the MAC
header still sits at skb->data. On TX the helper still runs before the
header is pulled.

Make the tolerated L2 depth explicit:
- on RX allow a single in-payload C-tag while the MAC is not stripping
  tags (VLAN_ETH_HLEN); when HW stripping is active the payload must be
  tag-free, so keep the ETH_HLEN limit and reject any tag that is still
  there;
- in-payload S-tags are always rejected, as only an S-tag that the
  hardware stripped (and whose type is reported through
  get_rx_vlan_proto) is known to have been parsed by the checksum engine;
- on TX keep the old ETH_HLEN limit, so DSA-tagged frames that the
  checksum engine ignores (see commit c2945c435c99 ("net: stmmac:
  Prevent DSA tags from breaking COE")) remain excluded from hardware
  checksum and TSO.

This intentionally changes the advertised features:
- dwmac100/dwmac1000 no longer advertise NETIF_F_HW_VLAN_CTAG_RX;
  they have no hardware VLAN stripping.
- On xmac cores NETIF_F_HW_VLAN_CTAG_RX is advertised only when the
  VLAN ops provide .set_hw_vlan_mode and .rx_hw_vlan, so DWXLGMAC no
  longer falsely advertises RX VLAN offload.
- NETIF_F_HW_VLAN_STAG_RX is advertised only on cores that provide
  hardware RX VLAN offload and whose descriptor ops report the stripped
  tag protocol (get_rx_vlan_proto), i.e. DWXGMAC. DWXLGMAC loses it
  because it has no RX VLAN offload, while cores without
  get_rx_vlan_proto report stripped S-tags as C-tags.

The DWXLGMAC mis-advertisement was introduced by 'commit 534df0c1724b
("net: stmmac: dwxgmac2: Add support for HW-accelerated VLAN stripping"),
which widened the RX VLAN offload gate from GMAC4 to all xmac cores but
only added .rx_hw_vlan to dwxgmac210_vlan_ops. DWXLGMAC is also
DWMAC_CORE_XGMAC, and dwxlgmac2_vlan_ops has no .rx_hw_vlan, so it ended
up advertising RX VLAN offload while neither hardware nor software
stripped the tag. Tag the fix accordingly.

With NETIF_F_VLAN_FEATURES possibly empty, stmmac_phylink_setup() may
now allow the PHY to stop the RX clock in LPI on cores that no longer
advertise any VLAN feature, for example dwmac1000 with EEE and DWXLGMAC
without vlhash/vlins. The MAC needs RXC running for some register
accesses, including the MAC address and filter registers written by
stmmac_set_rx_mode(). That callback runs with bottom halves disabled and
cannot use phylink_rx_clk_stop_block(), so a multicast, unicast or
promiscuous update could be lost while the clock is stopped.

This is not a new failure mode: the same window already exists with
CONFIG_VLAN_8021Q=n and existed before 'commit c171e679ee66 ("net: stmmac:
Disable EEE RX clock stop when VLAN is enabled"), whose VLAN feature
check only guarded it incidentally. dwmac100 is unaffected because it
has no EEE.

This will be addressed by a dedicated follow-up patch that decouples the
EEE RX clock-stop policy from the advertised VLAN features and makes the
atomic register accesses safe. The preceding selftests patch already
blocks RX clock stop while the ethtool selftests run.

This depends on the preceding selftests fix.

Fixes: 534df0c1724b ("net: stmmac: dwxgmac2: Add support for HW-accelerated VLAN stripping")
Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Co-developed-by: Peilin He <he.peilin@zte.com.cn>
Signed-off-by: Peilin He <he.peilin@zte.com.cn>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac.h      | 12 ++++
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 87 ++++++++---------------
 2 files changed, 42 insertions(+), 57 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index fcc395321816..fa9ef4212982 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -478,4 +478,16 @@ static inline int stmmac_selftest_get_count(struct stmmac_priv *priv)
 }
 #endif /* CONFIG_STMMAC_SELFTESTS */
 
+static inline bool stmmac_rx_8021q_offload(struct stmmac_priv *priv)
+{
+	return priv->hw->vlan && priv->hw->vlan->set_hw_vlan_mode &&
+	       priv->hw->vlan->rx_hw_vlan;
+}
+
+static inline bool stmmac_rx_8021ad_offload(struct stmmac_priv *priv)
+{
+	return stmmac_rx_8021q_offload(priv) &&
+	       priv->hw->desc->get_rx_vlan_proto;
+}
+
 #endif /* __STMMAC_H__ */
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index b3524d46863d..c429cb9e1ccb 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -4885,7 +4885,9 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff *skb, struct net_device *dev)
 
 /**
  * stmmac_has_ip_ethertype() - Check if packet has IP ethertype
+ * @priv: driver private structure
  * @skb: socket buffer to check
+ * @xmit: transmit path
  *
  * Check if a packet has an ethertype that will trigger the IP header checks
  * and IP/TCP checksum engine of the stmmac core.
@@ -4893,16 +4895,25 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff *skb, struct net_device *dev)
  * Return: true if the ethertype can trigger the checksum engine, false
  * otherwise
  */
-static bool stmmac_has_ip_ethertype(struct sk_buff *skb)
+static bool stmmac_has_ip_ethertype(struct stmmac_priv *priv,
+				    struct sk_buff *skb, bool xmit)
 {
-	int depth = 0;
-	__be16 proto;
+	__be16 proto, h_proto = eth_header_parse_protocol(skb);
+	int max_l2_hlen, depth = 0;
+
+	/* An S-tag still in the payload may not have been parsed by the
+	 * checksum engine; only trust it when the hardware stripped it, in
+	 * which case h_proto is no longer ETH_P_8021AD.
+	 */
+	if (h_proto == htons(ETH_P_8021AD))
+		return false;
 
-	proto = __vlan_get_protocol(skb, eth_header_parse_protocol(skb),
-				    &depth);
+	proto = vlan_get_protocol_offset_inline(skb, h_proto,
+						skb_mac_offset(skb), &depth);
 
-	return (depth <= ETH_HLEN) &&
-		(proto == htons(ETH_P_IP) || proto == htons(ETH_P_IPV6));
+	max_l2_hlen = xmit || priv->hw->hw_vlan_en ? ETH_HLEN : VLAN_ETH_HLEN;
+	return depth <= max_l2_hlen &&
+	       (proto == htons(ETH_P_IP) || proto == htons(ETH_P_IPV6));
 }
 
 /**
@@ -5159,7 +5170,7 @@ static netdev_features_t stmmac_features_check(struct sk_buff *skb,
 	 * harmonize_features() in net/core/dev.c
 	 */
 	if (priv->plat->tx_queues_cfg[queue].coe_unsupported ||
-	    !stmmac_has_ip_ethertype(skb))
+	    !stmmac_has_ip_ethertype(priv, skb, true))
 		features &= ~(NETIF_F_IP_CSUM | NETIF_F_IPV6_CSUM);
 
 	if (skb_is_gso(skb)) {
@@ -5181,37 +5192,6 @@ static netdev_features_t stmmac_features_check(struct sk_buff *skb,
 	return vlan_features_check(skb, features);
 }
 
-static int stmmac_rx_vlan(struct net_device *dev, struct sk_buff *skb)
-{
-	struct vlan_ethhdr *veth;
-
-	if (!pskb_may_pull(skb, ETH_HLEN))
-		return -EINVAL;
-
-	veth = skb_vlan_eth_hdr(skb);
-	if ((veth->h_vlan_proto == htons(ETH_P_8021Q) &&
-	     dev->features & NETIF_F_HW_VLAN_CTAG_RX) ||
-	    (veth->h_vlan_proto == htons(ETH_P_8021AD) &&
-	     dev->features & NETIF_F_HW_VLAN_STAG_RX)) {
-		__be16 vlan_proto = veth->h_vlan_proto;
-		u8 meta_len = skb_metadata_len(skb);
-		u16 vlanid;
-
-		/* pop the vlan tag */
-		if (!pskb_may_pull(skb, VLAN_ETH_HLEN))
-			return -EINVAL;
-
-		veth = skb_vlan_eth_hdr(skb);
-		vlanid = ntohs(veth->h_vlan_TCI);
-		memmove(skb->data - meta_len + VLAN_HLEN,
-			skb->data - meta_len, meta_len + ETH_ALEN * 2);
-		skb_pull(skb, VLAN_HLEN);
-		__vlan_hwaccel_put_tag(skb, vlan_proto, vlanid);
-	}
-
-	return 0;
-}
-
 static bool stmmac_rx_need_ic(struct stmmac_priv *priv,
 			      struct stmmac_rx_queue *rx_q, u32 queue)
 {
@@ -5632,15 +5612,11 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
 	if (priv->hw->hw_vlan_en) {
 		/* MAC level stripping. */
 		stmmac_rx_hw_vlan(priv, priv->hw, p, skb);
-	} else if (stmmac_rx_vlan(priv->dev, skb)) {
-		dev_kfree_skb_any(skb);
-		priv->xstats.rx_dropped++;
-		return;
 	}
 
 	skb->protocol = eth_type_trans(skb, priv->dev);
 
-	if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
+	if (unlikely(!coe) || !stmmac_has_ip_ethertype(priv, skb, false) ||
 	    (status & csum_none))
 		skb_checksum_none_assert(skb);
 	else
@@ -6148,15 +6124,12 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		if (priv->hw->hw_vlan_en) {
 			/* MAC level stripping. */
 			stmmac_rx_hw_vlan(priv, priv->hw, p, skb);
-		} else if (stmmac_rx_vlan(priv->dev, skb)) {
-			dev_kfree_skb_any(skb);
-			rx_dropped++;
-			goto next;
 		}
 
 		skb->protocol = eth_type_trans(skb, priv->dev);
 
-		if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
+		if (unlikely(!coe) ||
+		    !stmmac_has_ip_ethertype(priv, skb, false) ||
 		    (status & csum_none))
 			skb_checksum_none_assert(skb);
 		else
@@ -6435,7 +6408,7 @@ static netdev_features_t stmmac_fix_features(struct net_device *dev,
 	if (priv->plat->bugged_jumbo && (dev->mtu > ETH_DATA_LEN))
 		features &= ~NETIF_F_CSUM_MASK;
 
-	if (priv->plat->core_type == DWMAC_CORE_XGMAC) {
+	if (stmmac_rx_8021ad_offload(priv)) {
 		if (features & NETIF_F_HW_VLAN_CTAG_RX)
 			features |= NETIF_F_HW_VLAN_STAG_RX;
 		else
@@ -6468,7 +6441,7 @@ static int stmmac_set_features(struct net_device *netdev,
 			stmmac_enable_sph(priv, priv->ioaddr, sph_en, chan);
 	}
 
-	if (features & NETIF_F_HW_VLAN_CTAG_RX)
+	if (features & (NETIF_F_HW_VLAN_CTAG_RX | NETIF_F_HW_VLAN_STAG_RX))
 		priv->hw->hw_vlan_en = true;
 	else
 		priv->hw->hw_vlan_en = false;
@@ -8282,15 +8255,15 @@ static int __stmmac_dvr_probe(struct device *device,
 	ndev->features |= ndev->hw_features | NETIF_F_HIGHDMA;
 	ndev->watchdog_timeo = msecs_to_jiffies(watchdog);
 #ifdef STMMAC_VLAN_TAG_USED
-	/* Both mac100 and gmac support receive VLAN tag detection */
-	ndev->features |= NETIF_F_HW_VLAN_CTAG_RX;
-	if (priv->plat->core_type == DWMAC_CORE_XGMAC)
-		ndev->features |= NETIF_F_HW_VLAN_STAG_RX;
-
-	if (dwmac_is_xmac(priv->plat->core_type)) {
+	if (stmmac_rx_8021q_offload(priv)) {
+		ndev->features |= NETIF_F_HW_VLAN_CTAG_RX;
 		ndev->hw_features |= NETIF_F_HW_VLAN_CTAG_RX;
 		priv->hw->hw_vlan_en = true;
 	}
+
+	if (stmmac_rx_8021ad_offload(priv))
+		ndev->features |= NETIF_F_HW_VLAN_STAG_RX;
+
 	if (priv->dma_cap.vlhash) {
 		ndev->features |= NETIF_F_HW_VLAN_CTAG_FILTER;
 		if (priv->plat->core_type == DWMAC_CORE_XGMAC)

-- 
2.56.1


