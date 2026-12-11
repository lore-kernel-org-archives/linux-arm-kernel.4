Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11146606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EbHewv0O;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f6ud6Tz+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FeqyQ24a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YsTZp2ucExa3Ad1S0aSGjF7JJspShkwdNVMjdn9WUEI=; b=EbHewv0O19O3DQ
	UlysldFsAOHPcqgipBgJpwISnLHyA33fyMkjVJf2IEY/7OnaCEFfzmAECJ5VYOsK72ilF/W2+1gTy
	zXHPgn06SZ1pv4v+mnqbTzCB8EoD69cezCt66W4n/XOspqnOL9YyZZX1wLQhKQHawQVsO+Vt8VFPt
	DY8jfOTbgxjaJZHYKXL3O0kHrrBDOrgAReiIYBpF3sdArLikGYx1BDOBHe2kLZswBXacVgeOLCgTs
	fMwAxjJhoIVhuoO1pBbLus1l/B8z4lelZ48l0ZukZ2AiEvQwKoTGsNJeRm8/KGRbaRCm+GLtCdjfU
	F2hb5xV4WfngIqV5XiYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxqw-00000000Q1l-2Fc8;
	Fri, 11 Dec 2026 10:27:50 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxqq-00000000Pyi-1OLO
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 10:27:45 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pdb02019862
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:27:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YsTZp2ucExa3Ad1S0aSGjF7JJspShkwdNVMjdn9WUEI=; b=f6ud6Tz+eKoDd+dX
	GG5NcsrNFeAG0fszCKjvlChRen07S3jGGgeiF11VB4Edw+7dredk/EgUUG83hBLI
	sgcdzcJaarka9KYvPAIqN/IjARsg0HAh6Wb2xbv9bweooouJF9RKYLHYooTO2u6w
	hhviv2mvdwa35bWiWXGLspAsN6JB7T51fSM13/t3t+sg/GeF6fIom6ojyXE7beA3
	4OScPZFxgf14T/YE5dhPgfYRmkCGdYOofDF5VGdepp2/DgbkxbyJh6K9itfsfVUQ
	OrriOhmRVPijOOLzk1knk9/4febyER11HoBt+xDZ4wnASwrMkw9GJOEJJ+DdLPCL
	Wxthzw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1twha-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:27:43 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e6eed6e76so20478171cf.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 02:27:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984862; x=1797589662; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YsTZp2ucExa3Ad1S0aSGjF7JJspShkwdNVMjdn9WUEI=;
        b=FeqyQ24asiA8C6e0QsKikeRLuqGOUrUBPpfhCNmg3UcpgcnjYPF2cctTYOVvF+CF1L
         O8S4B7pexYrKsTj/hHL8RKr4GX35Kuf7CcRPbXPu0MJPKkRx7m1lIULmJ2NU6Ag1b0If
         eMG/EvRdfA6gFAyHK7koTZTj28KNvaWPl3H4Zha8N4/qtoh3vtETH8uCpzaTDva2lXXV
         qEmgY+buD/P+bAY3HUJw4eT+h7WlEg05KGmI8oGiD8tVB0rOx4FWfMZAB5wynxYKQ6Z5
         sJpKwRkiGm1dTdmMtx4qBg5jNEuC7aYmP4FTW3Du3Zxe0JglLdChY2HHFPmH+wCYT/qB
         +rfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984862; x=1797589662;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YsTZp2ucExa3Ad1S0aSGjF7JJspShkwdNVMjdn9WUEI=;
        b=HjMRg0kCUXqxRAEI4fJADUm5MPavhHXsCd7S6p3NHcOMikbtknskggE6+Cd8Pl5obk
         /7XXrb6qszYlaZEa5dwiDnuTVPv0aJnI3CBs/I++5vvM0LSSVVLfryJFXzByBA/z4Niv
         DrIOLxsRATRN0gZ1Uz7r+MW3tPoWU/lN5TWduuihxqwfDdgRNnDINFyGrUcoZ8Jmu/qt
         naJ2XHqcGD274VXSl7hYPxP20YlTmwLSeUjFHyme+Wmjsg4UCB0lIr5YtJfg1G2NWC2k
         o50nx3pQnCmfY0RoBEM2q/M2DTzW8R0CGyCS88aleABvL9t0lnO7TMhlAK8b0aBMr+VA
         k2Vg==
X-Forwarded-Encrypted: i=1; AL+hErG9HUWh+Vq3x+xjJk6DSOwk9ucfEWCdqoem3mOOod1roc69vNc0ecm5l2k0jDBVeVjOveSMtYAcjqqwAgtiniwg@lists.infradead.org
X-Gm-Message-State: APuU4Z/59qBhHvCxI/HA7r+Bkmox8GbzPCdICEllEb5n+L3bqY7FC3ie
	T+bryotnLaM3oGUZVOSgkll1dMwSqizB0o0SW+aN6uQyqb/lBE1liNWKezZ0BBm1qNfvaFsNgOR
	hekgP31SiiQyBeJUMBi9TYLS7eSoQV/nAnpcoFtvn8PZAZlXs5Y+8ACPnTutDa2TqbOxqEuz+T8
	fdhA==
X-Gm-Gg: AZFdTZcI7U2nOM+/l4bLHSNOaL4BMFUsYvxWr+qrlKxk6X7ujh71G/mpzBRh74fQz/X
	eTosIHVRHfdkcIWZg1fys/et07YKUnc+z6ZlUMQpPluLQ63+4hY4FxcLf7gPK2fhWguhOcgIzmh
	n4rqeJGn1p8qYhAy1XC7cWeiRvuEKKumzJYd7iXaAw6IV5AyHOEk+vRTbnsKpOyXpCOG0FCuUoR
	E47ymKhX1SLqK91ooXzjjxSfk5E6HTEKytnS/uKNXVzRWFE483jB6rU2AvUmQT1w7hgWyJ+jx1y
	IPJcM6guZ93u69jG5W8iogAD43nxPNubVII9xZ39Vz4I1o7oxMfeISYNgx8W8SHS1UGqhjqmkom
	JytawxCbaPxWrPHZX9hqGlVlNQYtgipAqdJl4rEAOJ56hgr6VgGN2kfImfVOeev8=
X-Received: by 2002:ac8:5f89:0:b0:533:340e:7483 with SMTP id d75a77b69052e-55e98fa6422mr38351141cf.5.1796984862364;
        Fri, 11 Dec 2026 02:27:42 -0800 (PST)
X-Received: by 2002:ac8:5f89:0:b0:533:340e:7483 with SMTP id d75a77b69052e-55e98fa6422mr38350901cf.5.1796984861862;
        Fri, 11 Dec 2026 02:27:41 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ad69fesm29398465e9.2.2026.12.11.02.27.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:27:41 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:27:25 +0100
Subject: [PATCH net-next v15 1/5] net: stmmac: selftests: Prevent RXC from
 being disabled in LPI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-stmmac-rx-mb-v15-1-ab1c157583c7@oss.qualcomm.com>
References: <20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com>
In-Reply-To: <20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX0d9EWkfuBn+R
 yx4g9DJZjuExmi+PcWl1MuFGPcAfOooKCUazRtdgJngtooUaD++SV+iq3lMl/JfDfJIiLtUnjHg
 ZFbHspar79GFIUPg90Mq3csReKBOvNYFs6V5nykM4EBdG4VzaiJiPGb9DLMImBCigR1On2SgZwT
 8nXuzh7OrPtXrh350stAFd3cMgbjSyNDxBZ6JKpktyTKr+nCGAhQPkzeTBtkAA5KMi1hCr309iD
 ial9BpTxgd9RbmdP2fe5bvs/4q2zhBWIXFXeiairzyL0kecWirfp00Ert63Dnap87xxRPzCawLX
 /lFw/yI/zdPnUaJsxZgSQqBaR3GkdTxvsWNB91lvjlnoL2hk9mFT3I8Mf41q+wQLgW2/s7vbg31
 0P32ssTPzmlBjvePT14gDtxfY1QV8eqa2S52ZsJHZ3LbsIBVmcEVp8n+qNIZQPE0zE3XsLCqx+p
 60jmYHE8iHyvED2T8zg==
X-Proofpoint-GUID: OcACxTbXyoOD-4jkncBK4dbzLKMnhTF3
X-Proofpoint-ORIG-GUID: OcACxTbXyoOD-4jkncBK4dbzLKMnhTF3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX1kq9rLxcEarB
 1CqcCLy5WPegZNX27olDO+MRiGl2P+n2UKH9lAHD0IOWm6Li+5dwh20CCQM2JQgUt/WekRXyR+u
 uB85ZvWJBWL7c2dGrtFh0FVslSox7Mk=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bd01f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=P-IC7800AAAA:8 a=1RTuLK3dAAAA:8 a=EUspDBNiAAAA:8 a=n0w8uDsaLExeM0EjpvwA:9
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=kRpfLKi8w9umh8uBmg1i:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_022744_385476_048CF038 
X-CRM114-Status: GOOD (  14.40  )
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


