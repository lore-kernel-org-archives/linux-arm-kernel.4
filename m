Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA37606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 10:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EM6WYizW;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AxFtvHq7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dLaVlyGL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YsTZp2ucExa3Ad1S0aSGjF7JJspShkwdNVMjdn9WUEI=; b=EM6WYizWw0m40N
	fMn/jE0w/QeeHodMnxLBD0WciGjcywajrHYa/alUSsS0eg/SQBC58bM49TCJAornvTXZSm5a6jcMM
	cQqdi2LD7RXeVaqkrN1zl4+lvdMUxCl8YvCu2aFB5DGZKCgUw/PU13S2HpqVuT2BE7xiCl7EQglZI
	svwRqKM6xpTJaTNHqBg2saqLitCxmOfaudl8Bpqge0Ps8Qro6n2yUbLlcSFdm5Fm8AdEQ43KqdCwN
	qBo96vFu2j8Z1w/0EYdwaXzUXZf01yk4NGBpjBBlBAGDj+7/Ewlqrj7PMMsvKe6Y8exmGvnBb3oiD
	LnsLg1bhUd4xiEZmSFCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUqc-00000001xNG-0wkN;
	Fri, 18 Dec 2026 10:05:58 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUqT-00000001xJv-20P6
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 10:05:56 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIA4msV3006464
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 10:05:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YsTZp2ucExa3Ad1S0aSGjF7JJspShkwdNVMjdn9WUEI=; b=AxFtvHq7I9h9KyQN
	ngCom2Wj7Pa7pPX+s2Xc0xNvSGkPaFVud8uvi2aFWGn7aeXfDav9TuvIqSdGkSv+
	PJMHAqs3rzkrRQ0wthIOnjMAtpBY0aejCc25i8ybdWYSDvGOFVvvURepEo/duYu6
	r0ut+QPJH1OlVMIEwXkE4S1ZLRaFygDljkv+KoNnOFoA8Mz1ZXj9wRW8QC4HMups
	38lhmbChYWMR6EUNPOV0ZsH+OnuCfjV7v21G2q947ZWT4dVGQbIIW6iseLNrKPVM
	G/nRh7ZEThmQgytfdFLKf0uJc8db/MbmWHAAchAbLy6/65s5Jl2uNdXNRh4MOQdf
	CUXCsg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryg056-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 10:05:48 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a18d4e2bcdso1040850241.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 02:05:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588348; x=1798193148; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YsTZp2ucExa3Ad1S0aSGjF7JJspShkwdNVMjdn9WUEI=;
        b=dLaVlyGLhRGP6KeTZfThkMI2f1f/Hg6uTSe8Hg2KbHbGflbp87Gf/sYkL+J/fE8aG+
         Nk++/OTzO8AZFK8u7lG+H/mtwaVPt3TxDM6BqTfhhrwQafkbX2nnTXZ3pPzbRqXNU5++
         Db5O2H3vfjN+Tkf/bH14f3C497v/FzXpGa9hXFHqq659eg/nDyx4eM2c1GFuwBqI0WlB
         8cP1TGTrYy0oBoGhje0LJ6UaIV/+cWK2Oso+6QENPtu5rMWWEp7RPWJFDRhWaWwmnGfL
         NKgTfr7WoeXdOXab7qlnD7XUqsD4C+tc12tF8+ZSzoYrsWQZQJy4tsiPhyBYiQ0NHYW1
         V25w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588348; x=1798193148;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YsTZp2ucExa3Ad1S0aSGjF7JJspShkwdNVMjdn9WUEI=;
        b=BL0oOYCmGTlDBEBMlSGMBc/vmB6RfsD8+dYjy85+DR00m+lTqimmyBIkKm+enkcVG+
         O9VI6Jnnajhasy9tDzuOTj0m+RDbnUUN7anhakuLbhek9Gg1y4l6j69m+VdnsxXcTdzG
         v13HxuuBZS4H297w9ZM1D3n9b8iax+GOuLgOpENXnVkkIJdtCCtZmICoZxT4XsjQhEs9
         GxdISZQLczIUFdpzmCbkx3zQSOy/GepMiUpnqUup8hfRjPj0ByU8+zG6AWWPirZPtU+s
         /441CAK2mepdBIK0vGG45C/hw3QMwB3Vo+BbKOSVOJEWiqrarJXPheq0Z4cEvAkh37M7
         Q2ZQ==
X-Forwarded-Encrypted: i=1; AL+hErFSiOgLUuyO9yAHXSzgNhQDF7K5jsWxCDz3FYzohsu8pprbe4OSa1qZYe9BvAZbtRL30Gknm31AuGqnPGb0pMPf@lists.infradead.org
X-Gm-Message-State: AB4q+uGXa4rAIc1797nBsW4VB8eZKhR1+Ollz7827KupgFxrX1TVF91i
	Y6lI3QBNNKK9KIcYGksQmFV2Fq1Se06VwEdFmUaey2RTaK5M6GnMbfW+D4Q1f+QxoPn5UeA0M3X
	D88Ji9ozFu5rxmfIosk07jEZDqS6lHkZphLoBNURPTkWekra03ipbAKoNETCuDxRF6bnKI9+VIL
	Q+8A==
X-Gm-Gg: AZFdTZeOKZkAUgEI3UTgmoRDeskTKDVqTUKYUsLdfFlXlt030NXOV+CFr7yVBMiFZ4/
	t6/rhN/BIdQbLez1vXM0BMVnNVTTYlWzyFZHpvCKtJO5Qban252vJYgIHfzpcRWdhMP3AjQIxrD
	Y0/VEsvwxjuavyyYK3bW0AFlUuBF7icdl5kCudyWa1C2CS0Qjpn5dBgNSCeipTF7LbmL9qyqGH5
	+yOZzaWmvh8ljjnETxa4vjwuSZg6ENPs6A8F+XlLLmVlSGmpkCxTnrbUHJUPBuh5fKW5KnoG2op
	Q6yRUSR9s6cDMaA8ftQ8wzZ9d2/oO3Q6rCnx7iric9+qVjMDNYvs4GTq44/QJBZTc4bAXkGgWWs
	UQf9Q/pN2wNQ9KJ8iOMz9cDwtACjGTz1OFuKuafI1epqq6MHxmC6mRXqb/QZBCMYPX6mzOv+7W4
	g=
X-Received: by 2002:a05:6102:238e:b0:7dd:7673:d2f8 with SMTP id ada2fe7eead31-7dd7673d472mr1577659137.2.1797588347682;
        Fri, 18 Dec 2026 02:05:47 -0800 (PST)
X-Received: by 2002:a05:6102:238e:b0:7dd:7673:d2f8 with SMTP id ada2fe7eead31-7dd7673d472mr1577644137.2.1797588347230;
        Fri, 18 Dec 2026 02:05:47 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm18608961f8f.30.2026.12.18.02.05.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:05:46 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:05:37 +0100
Subject: [PATCH net-next v16 1/5] net: stmmac: selftests: Prevent RXC from
 being disabled in LPI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-stmmac-rx-mb-v16-1-7b4c8bcc18c3@oss.qualcomm.com>
References: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
In-Reply-To: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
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
X-Proofpoint-GUID: cf_CGj6Hhl2SkONqIFIbIEU6U9qe_ee2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX3lmE2forJ1DI
 PfyCgObYeHX/NqE86MW1sZOxaXzQUuP81Y7dTVEyKCaArh5AXNfyeF+uL3U7FXISRfiNJlqiqxg
 BbRYtUGPImAeUzZXzTz/z5J22JeKl+GEUDCnaj6MTSjhbSx5pGzDqNAGuIEUh0WvUx/8+3wJnoE
 Brwrl+grigFgIksoEfjbo+5Y/8ncqKug67dCvpHatHrDs0q9m6BCcoR5YcfH4SNcOqzvgv75qAy
 d5DJt0fHgrBj0J6NhVV9Y2iJPPBQqlgSMJk8zHHBpuEFU8r0K/9bB1ReFYWOtJ8rEX7h9CGFjUm
 uhb5GRnRNy02aFlopyUbEFKHFA6Dk363t9Fklw8iPaVasAEeDW5b44v/sdY8dvf87vNgVCRfmoe
 ERNaVPr7HEDnvl+Fijd/rWWKiuOG2j50Gse7zFt07tXz3sZeqMXZXJetV77+sHVir3UDHHHGaWz
 XeXPvLAkUeRDpPtAgqA==
X-Proofpoint-ORIG-GUID: cf_CGj6Hhl2SkONqIFIbIEU6U9qe_ee2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXxFuJ4NIUtJTr
 BbHHooD63V6RedCRxnEPEral0mhYe5U/v2yGfFcFIQJL9HYGFQY5HIKdOpDjgQcP0cVJwnGKh2q
 294NPJWERnEt2pr+ddWVEwc59tAP5LY=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25057c cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=P-IC7800AAAA:8 a=1RTuLK3dAAAA:8 a=EUspDBNiAAAA:8 a=n0w8uDsaLExeM0EjpvwA:9
 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=kRpfLKi8w9umh8uBmg1i:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_020553_897197_31DBF957 
X-CRM114-Status: GOOD (  15.58  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Maxime Chevallier <maxime.chevallier@bootlin.com>

RXC is critical to the RX path and some register banks in stmmac, so
it is blocked from being disabled in LPI when we know we're going
to need that clock.

During selftests, we're in MAC loopback so the PHY may enter LPI and
stop its RXC. This will prevent the RX path from properly receiving
the looped-back packets, hence failing the selftests.

This happens whenever the phylink config attribute
'eee_rx_clk_stop_enable' is set, e.g. on CONFIG_VLAN_8021Q=n builds
on platforms without STMMAC_FLAG_RX_CLK_RUNS_IN_LPI.

Fixes: 091810dbded9 ("net: stmmac: Introduce selftests support")
Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Peilin He <he.peilin@zte.com.cn>
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
index df696e2c1528..41a8493cf9dd 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
@@ -1940,12 +1940,14 @@ void stmmac_selftest_run(struct net_device *dev,
 		return;
 	}
 
+	phylink_rx_clk_stop_block(priv->phylink);
 	for (i = 0; i < count; i++) {
 		ret = stmmac_selftests[i].fn(priv);
 		if (ret && (ret != -EOPNOTSUPP))
 			etest->flags |= ETH_TEST_FL_FAILED;
 		buf[i] = ret;
 	}
+	phylink_rx_clk_stop_unblock(priv->phylink);
 
 	stmmac_set_mac_loopback(priv, priv->ioaddr, false);
 }

-- 
2.56.1


