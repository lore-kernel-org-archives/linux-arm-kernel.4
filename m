Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A478606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RrI5AxTF;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KKjx+pGc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bohYgVsc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lhO3ie7MyS5IbnfBQG50mZt1o4BzJsfDN7FBCdEFYtk=; b=RrI5AxTFd3fB19
	g7Y9m5Ky980P2iJAwFQxqctABhajbp3KQxFmjkDIMeMybmgqpETIob+mYnOCGsjg8MAt0HYqxgf2j
	cRcQhurl0YWEfqeTCsywFlHc5GGwIAZraFzm4lgZpkvImB58kyUG3h2xl6dB2e1Gl2DbKdW/98yQo
	2SK3F9Z6BGAyRIirVnxExr0wKt0/VINjPvFc8yXS2Gzcy3vw4icJOLfG8Fi5ZH/xtH4BeeYpNfPmp
	ToI9reqZ7waXGB9YOCqSZ8HeJY1Bduht/9W8oSvRKQFjr3PApCySLeIVL1gQTYeG0l1xQ0zdpNal3
	DVxW8+6qO1VmLsrIh8uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQmw-000000001BV-26K1;
	Fri, 04 Dec 2026 10:45:14 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQmp-00000000178-1rTC
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:45:09 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GJjW1059700
	for <linux-arm-kernel@lists.infradead.org>; Fri, 4 Dec 2026 10:45:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lhO3ie7MyS5IbnfBQG50mZt1o4BzJsfDN7FBCdEFYtk=; b=KKjx+pGcEFB0Olix
	VWubBTTZ+U1FKwW6MsphglQ8826RQPUENzmRoBGp6wkGVKXWJ2B1ycs2CrDd93yj
	LBlt+Zf+5m++Ou7lz92U5CPKqtRdpXd/AtGwnaMu1VmnHSAucQDpgNG6TPwUPRDk
	t348I5pqN8WW7WE6ipIGMGKh9C5uQesoTsghlJnkfpxIEe4pI2rqohwK7Vlztlu5
	HQ4iOc3x3ucqNqJxYDON0X//hDGWp5b5fzu0stWvgM0sl8FVpUyQA9BBKMjmFpQD
	8fCwHZAIUQg7cj1sUmZlHXtIeJsxrP8g5JJzsGMNtbXaT1WgEvz1rKktqI0UWMfI
	Nk+DLg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7q0xvb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 10:45:06 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-934963b2bc0so128320085a.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796381106; x=1796985906; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lhO3ie7MyS5IbnfBQG50mZt1o4BzJsfDN7FBCdEFYtk=;
        b=bohYgVscxLTbYPJMGmQi/0iY5JmtiIE6CZsq35EgLqzGIBT2YmzhVfInbo6lZZWzfz
         yOPYRrQb/MGpVdCHpJvO9eWIT4ItiK+3xTbjG6rjH7edariBviOkHP4MTqyl8ejGIkYY
         XwCmReEb+LEPVc6lLQ32NVwB/496Sy3e8wHhtNm2wHqHgUP/lFIenje03R9zJ8JKNNZG
         Bcc7qECGO7JcE9rNEpzyvdcs3VQ1Vv72QVdOlFuePRFFm2cvZF2Z5j7UqN6CHOaYa5pz
         CJzY/Ke+952dUaOhtRZJ7dt2kbp4/1z9uLFS+NPZIF6TuMBki3Jn9zuXaBjYMUaASMnD
         /evQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381106; x=1796985906;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lhO3ie7MyS5IbnfBQG50mZt1o4BzJsfDN7FBCdEFYtk=;
        b=hAyUXO8fa/BVsNKm5noLOaWCL/OgAu93T2wVP2S8084S0RCx18CjEc9soTIR2YzOJj
         NL+GdGZsXWhBcidv2Ff2nvtklfGDfdAafPRtBTy474IWJRC/shXgXKf689csF9g0+dEp
         t4BTKM6lNXciDxsw9fOySO6EBJi97p3at+dv5N1klya3uKEOQz8gqtUCkPkLxbcazfSY
         sLiwdfNMRPqnZRugTfmcnSeaOTUpsfBnL1u9FR7d82yW7S2D0VZDuY0KVvkHeQTklj0z
         jnCCsg8rg+TDQv49lGdM8nGOSI89FK9VWTUf4bN5+vk2UT+BZSlPCzkBckuf0Nv/sBnj
         hwvQ==
X-Forwarded-Encrypted: i=1; AL+hErG7eLWxkJqe0jjUxOcacoQ2qcFRs8HmhvRGpErCaAzjvq6oipUGIzVbUdwViCVUyR2+5+cg3h0o8OxV6ntZVe0k@lists.infradead.org
X-Gm-Message-State: APuU4Z+A5rFUqoWckn4Z71liZZp5ERFdLuz8PwQaWO1koYzcPj6LZgeT
	OSoWmLoAszhAGLZmhTpiKNt1PntJdaFoStjxZNpXgc/FzxBwBiFsOTh/NxyobpcRc6PQ3UxHQ/X
	wWK/MU3nc4NfCjO8e1Wwq8GMzWo6q2lkhdW2PKynAZ82IHvTwNhSDn6yXvAFXIlxEcVQkIGS1H6
	RPSA==
X-Gm-Gg: AZFdTZdyDSDYChAZGpy1b7r1iZiyzP6A+RDzQqbZgDubg/4mqAbOlk6crYTtnCCAXcD
	KcafKrCw+vL6r2qPSt1Rt6apywedCuFXTHgbnKtJUUlmvlpuXvEZTHAT5bqusxuJkHGgSx38V6b
	2jn4T2YlkRT1vdav+SEZMSil0lz3xAbZivdZXfjNk/MS9bfgjuXRhO6InLqhouEVEIuCOJwERa6
	bJzUEdWoyR/opwbJ8esUl1afn2d6i0jkKc5LlHeVaXu5d9uAea8BbfJT2MXDpXs6Jakaotx48Iv
	4PKGrEy/Y6XAzKWFHw7eET6jZcLhu1FcO/VxlKagSJcfJNOsK+AuLGTWN2JR7A21hL5jGqNDMto
	kCKke2FFnQGWuGZwp9vx6zndbKd3FCEzhz0Mmhe1UZiXRnwEMuKQYYAPBbQmjkMI=
X-Received: by 2002:a05:620a:19a7:b0:93f:5ac:14a0 with SMTP id af79cd13be357-94a82f35fe4mr205392685a.67.1796381105802;
        Fri, 04 Dec 2026 02:45:05 -0800 (PST)
X-Received: by 2002:a05:620a:19a7:b0:93f:5ac:14a0 with SMTP id af79cd13be357-94a82f35fe4mr205388585a.67.1796381105271;
        Fri, 04 Dec 2026 02:45:05 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm85189065e9.1.2026.12.04.02.45.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:45:04 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:44:44 +0100
Subject: [PATCH net-next v14 1/5] net: stmmac: selftests: Prevent RXC from
 being disabled in LPI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-stmmac-rx-mb-v14-1-5506796fd39e@oss.qualcomm.com>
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
        bpf@vger.kernel.org, Peilin He <he.peilin@zte.com.cn>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfX+sZ6KtwCAK0P
 HiEZOyu7310LMIsvo6YdIKi1wPAqaPEHFzOMUC/cBPXVhtzvFW+jru7Hlk6jOoP9TXQbTeP7rZq
 bi0YKXxQDNFpJ6HtjxvotOiYnxkf8iBG7hQ3Eum7EZHm0sYI4oKbE8X9f12NZ6DpsFZNeIis4Yu
 ACp/kb/UpuR75TWGpym6JbOBG1n+4yKCIsz/lnz7f3dRrblqgZ3dGHeaiLxLu9P+muFI9baGot9
 UnQngrj2wu6YmeclnMQZvfzJs6Sj/kBDoZFUIdMcO7FOKBI67v1vxHFr9D0Cn0IwT+BY/IBPy0d
 WpzM828INoAZylUI7Xg3HXkgMXRqfL14YNhVuz7qHDytwP56dXML676+/g8EqV9KO81WC7UjRS5
 0rvpn0wIV9t6UeIocFM1EPR2i086dQiTMfrmxAyErbKIVP2CH/1myW3ue10rTtNBuu/xLgsmQd5
 62RuAHzcRpIyYLg9D8w==
X-Proofpoint-ORIG-GUID: yb9letJFKSw1MHs5PzjEL2hVS1w9igo9
X-Authority-Analysis: v=2.4 cv=HOtWhYtv c=1 sm=1 tr=0 ts=6b1299b2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=P-IC7800AAAA:8 a=1RTuLK3dAAAA:8 a=6E56evKkPzl37l_feFUA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=d3PnA9EDa4IxuAV0gXij:22 a=kRpfLKi8w9umh8uBmg1i:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfX87hc8L9r+EpS
 Q9eMD3YiB9fkulvAkHVU+lOy4ly+Ja83pf/9AH1SZZ1zz+/QUs4lhutM1z6T0EvPTT67otJ4DQm
 3rRLHzmTE7Lw0GWDfhV6+iGgFstJLzA=
X-Proofpoint-GUID: yb9letJFKSw1MHs5PzjEL2hVS1w9igo9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 phishscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_024507_517306_DE716836 
X-CRM114-Status: GOOD (  16.61  )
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

From: Maxime Chevallier <maxime.chevallier@bootlin.com>

RXC is critical to the RX path and some register banks in stmmac, so
it is blocked from being disabled in LPI when we know we're going
to need that clock.

During selftests, we're in MAC loopback so the PHY may enter LPI and
stop its RXC. This will prevent the RX path from properly receiving
the looped-back packets, hence failing the selftests.

As NETIF_F_VLAN_FEATURES may be empty on some platforms once the
software VLAN stripping is removed, the phylink config attribute
'eee_rx_clk_stop_enable' may no longer be unconditionally set to
false, hence allowing RXC to be disabled during LPI on platforms
that don't have any VLAN features. This is already the case for
CONFIG_VLAN_8021Q=n builds.

Fixes: 091810dbded9 ("net: stmmac: Introduce selftests support")
Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Peilin He <he.peilin@zte.com.cn>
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


