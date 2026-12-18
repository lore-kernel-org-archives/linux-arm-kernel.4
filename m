Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4F5606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 10:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tSYybgcO;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WNUPCvKh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAxl7NR4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LcXgkVjXe5pRR9uegUBKU7BoGXKAAaQ0UeLg9KXdiD8=; b=tSYybgcO7gJC3g
	Vli8W9FUruD0kntlNK9EIuj0d9vs+mQ04MRhAFPOS+13GvcOMdXUvfI/Kw6RGclyVCKpfRmTDqT26
	cd8xq1Oy9aBGqntivcqk+AnS54Ia0rfCjjhDWT0N/xiG9BiGPYkSowoxXMwW+40X644K//ybeewn+
	b2FDQw2a/FdJoIV0aUZqEF6QnWJ7GM4rXtng2wuyn5QcIKS8gvUXKlnD4735kEHdUgwHvI8i1injM
	DAYJaudlxbh/h8k8dwgeYqOhRdO1pdIR9HSJW2N38akzvxTrri9MPNhGTiitEbvQwa8/myActOYvt
	qtsD8Uj+nzBxyw4ldzZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUqz-00000001xXB-0y55;
	Fri, 18 Dec 2026 10:06:21 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUqY-00000001xLi-3ZP9
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 10:06:04 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q0h0923019
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 10:05:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LcXgkVjXe5pRR9uegUBKU7BoGXKAAaQ0UeLg9KXdiD8=; b=WNUPCvKhHt2pDnqm
	24dJ7mYFewuSjsaFtoXOzix3hdKA8NdKMjsPG0qkImonfKzPL1Uony6icX876lNP
	L/82KbPkA7dTnEz/po8X54IRNJnY3fsB4KMHHZ9LpmmnZojRT1wAkl/8vLU7/WeQ
	o6lMIvpt5uE/fIW3laX7kaBj6/4mZIeemc0/YwPMKtdQ41MueeULkQO+GFXkYUL4
	Ri6XDzvtbDeeB0z0JKbJxidib7iUIvRpwNjuLttoqVEBxPIcQEBL2fa5Tnp2zM49
	VtX60vWVq3LpUmz3ZTzKxQQCpvjYEdZx7k/f1FUZlo12h6chI1e5DF/k2H6m+L/f
	bFfxFA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hu2k2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 10:05:54 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94c91069873so371153685a.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 02:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588353; x=1798193153; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LcXgkVjXe5pRR9uegUBKU7BoGXKAAaQ0UeLg9KXdiD8=;
        b=KAxl7NR4kil0ae84NpDWGjpVdsRwLm1ZnKAnuJ82A8kOQdGPYeuq3e+n8kIkIHNloG
         m4l3C1dm+Lyj6SJXeTcQ7JhTwykwDPcqZryxxl3TabGCs4mo+2VZOo+tYQ1QtXFTQM1L
         2/j9yR3PnFzLlStngf+BO4hoTLoEY8+HBNpB2xb1zWiyQgPm8dweuwz6xWHde+3qCmRI
         y5/JVuXGrq1yGMHvNorLKxQI9VAOryPRz1l8xtLYFWEBRz3BLClxWxhqIwfdO8URQsmp
         Uu711E/U6PljBxHTLnAhejq+KveO0panAnl6kTs5GEa/GblPn4lNhz0awBQfQFRwDypC
         LICQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588353; x=1798193153;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LcXgkVjXe5pRR9uegUBKU7BoGXKAAaQ0UeLg9KXdiD8=;
        b=cRs36seIWlP6SUx4wwuKEJQ182gL1rvrnMUY5PjDKcMMv1Ijj/TCB3H8k32+o46gLp
         c1jXTxGy7tIz8bj8MORkl+k3QDnSKX+KV9xsBLVxN7ZIcL2IbdWk1k8MWhIsHZFJCKRh
         NyPzDDuDHY9Og69nKbfl02JtfPPnIiuVW4vf/u5YUTX1A/jb4oeURlbgGVd/xIivS8Wr
         PuWHPWz3kcE3Cim0c5R0bfi/sSx+evhG6/aEbiE0gDIB9CbdZchACTbVnA7kAsEpSvSl
         FB6LIg0bpt6VgSQrZPQyfOGYK2RyY2l3TsW4KSLaUXavFUPj0y9RgfSlWcoQUPi5637l
         5+xg==
X-Forwarded-Encrypted: i=1; AL+hErFWFx/yKIksfTt006rTZnpsQGIjk03DLMA8Q64pwBm9PLMeZgYUFoSUYpHj6uHlujFRS3RFBxfTAz1JM+u4XNEc@lists.infradead.org
X-Gm-Message-State: AB4q+uGuWLOEC98QskoAhWY0PRyX144tFhtp8dP+01Zyxp5vrSo9TalM
	eM64ucs33prF+txf1uiUR06Gb0xIcPxZN0/+SuKTSA6V1oI0sPPgxEwu86vLlnEmp8wz6Y0jHhS
	v6C9+bFh8Ze3qR/RxTlm+HrYnLrETUIhomv10+iWMUkTW/Q8tnH2J9FVOf6elFaTFZBrlVV7A23
	jiag==
X-Gm-Gg: AZFdTZcIAqmG+E0vTFOd0bvQ8DFJ75hhbe1C8EXyvjnWCdFy2SqrWyh9HjjMJiTUHtw
	JOwxusN+QHfIhgbolvJg2oX4BkK5+53ObSUVr6ixLUsVuUGxMxS7NMOTjhO30t/gNYA1hLbBLgC
	giLktRxt4wLXgvW5BnNlGxmIkaECQqxiWT9czf+UZzYnW8virirM1mactN+xOzArW5epsCV0Wi8
	VzS62PjS466foH0LCqvAWsNoQwOXcTbuXDn4B47ml2od3+Q7qXhsOEIqFNpfxdCWsny3nHkAQfS
	V63F7e+9LaJAdwCKY4qlxxsGWec/cbhNnvg9G+ZOkeq6Z3cr17xJAIYsA2iYpcNFmRfj71p/qlO
	m1yQhjW65cqvQ3rdThMhIM8IKrG5XlZUYL9/v8cjkLyocdo/1sRSBc8jSLBQHu4cxlFrrI6UIn1
	M=
X-Received: by 2002:a05:620a:448c:b0:94d:91ed:ef1c with SMTP id af79cd13be357-9504d8f8625mr323074885a.22.1797588353226;
        Fri, 18 Dec 2026 02:05:53 -0800 (PST)
X-Received: by 2002:a05:620a:448c:b0:94d:91ed:ef1c with SMTP id af79cd13be357-9504d8f8625mr323069685a.22.1797588352506;
        Fri, 18 Dec 2026 02:05:52 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm30320635e9.2.2026.12.18.02.05.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:05:51 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:05:40 +0100
Subject: [PATCH net-next v16 4/5] net: xdp: add __xdp_return_buff() helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-stmmac-rx-mb-v16-4-7b4c8bcc18c3@oss.qualcomm.com>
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
        bpf@vger.kernel.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b250582 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=EPvaxb3vtNQ3FCvCQEgA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: s4ahIDliFosHRSXKklxDEFCenWi90Nux
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX4nZjGGHrow89
 73NZzviG2nukzn2QOGXwJwWsAI6jIrYm72ybpdnUfkyZdds65YVk8Ajnp7B2zbGXVF+f5xWn2Vf
 hjOb72op401usMUP1v9QZOUDSg5dhnZwNJEnNPM79LlDKQhHtSnceyfaIcnB/w2n6IyxIzJGVBP
 R2sU7KRcxfDEqs5vhSLywExkiWnGBNtrSUsmEedAurIFPgHbjglzhi5TlN5DSJyqexmuul0vJ12
 IcMECMI5ccqJZQIKb9iKv8lwqPcSX31//XhntcYJLe4xIMFa1gaLclB8TLlFtQS+87Jdjh/ExMe
 tCXvYhGCoUt0hjhQh0Z19uQOcFrMcRgjWvOulQAyZ68MCmlsY24CRACVNVcRgDBA1Cyj+Ea9epo
 BBNdAQih+7gUbdsqiqYWZOPu5zXdZU0mxIG/l0bMv4ivfIYLgIdPYFHFwnA0MQeVYIMCuzSwIhU
 Qct9zCi5bCay30Afjvw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX9O+ngwM/Ee3v
 soXegkO2noVTXOHHN+hAdMOZULpQ48HSlPLv67oWQwXh0MLpxd5FNCA15FleY3oU338S0VDPU0U
 Eqv5PjIfhkkR/q58GXUaj4Uw2wnqyCA=
X-Proofpoint-GUID: s4ahIDliFosHRSXKklxDEFCenWi90Nux
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_020554_934052_90ED0D9F 
X-CRM114-Status: GOOD (  15.19  )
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

xdp_return_buff() always releases the fragments and the head with
napi_direct = true, which is only valid when the caller runs in the NAPI
context that owns the page pool. Drivers also need to release an
xdp_buff while tearing down or resetting a queue, where NAPI is not
running and direct recycling must be disabled.

Split the implementation into __xdp_return_buff(), which takes the
napi_direct argument and is exported for drivers, and keep
xdp_return_buff() as an inline wrapper that passes true, preserving the
behavior of the existing callers.

This lets stmmac use the common helper with napi_direct = false on the
teardown paths.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 include/net/xdp.h | 7 ++++++-
 net/core/xdp.c    | 9 +++++----
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/include/net/xdp.h b/include/net/xdp.h
index f01fd13e547d..66458e3789a9 100644
--- a/include/net/xdp.h
+++ b/include/net/xdp.h
@@ -470,7 +470,12 @@ void __xdp_return(netmem_ref netmem, enum xdp_mem_type mem_type,
 		  bool napi_direct, struct xdp_buff *xdp);
 void xdp_return_frame(struct xdp_frame *xdpf);
 void xdp_return_frame_rx_napi(struct xdp_frame *xdpf);
-void xdp_return_buff(struct xdp_buff *xdp);
+void __xdp_return_buff(struct xdp_buff *xdp, bool napi_direct);
+static inline void xdp_return_buff(struct xdp_buff *xdp)
+{
+	__xdp_return_buff(xdp, true);
+}
+
 void xdp_return_frame_bulk(struct xdp_frame *xdpf,
 			   struct xdp_frame_bulk *bq);
 
diff --git a/net/core/xdp.c b/net/core/xdp.c
index 7f9f4cb7dbd3..8b4cf859658a 100644
--- a/net/core/xdp.c
+++ b/net/core/xdp.c
@@ -546,7 +546,7 @@ void xdp_return_frag(netmem_ref netmem, const struct xdp_buff *xdp)
 }
 EXPORT_SYMBOL_GPL(xdp_return_frag);
 
-void xdp_return_buff(struct xdp_buff *xdp)
+void __xdp_return_buff(struct xdp_buff *xdp, bool napi_direct)
 {
 	struct skb_shared_info *sinfo;
 
@@ -556,12 +556,13 @@ void xdp_return_buff(struct xdp_buff *xdp)
 	sinfo = xdp_get_shared_info_from_buff(xdp);
 	for (u32 i = 0; i < sinfo->nr_frags; i++)
 		__xdp_return(skb_frag_netmem(&sinfo->frags[i]),
-			     xdp->rxq->mem.type, true, xdp);
+			     xdp->rxq->mem.type, napi_direct, xdp);
 
 out:
-	__xdp_return(virt_to_netmem(xdp->data), xdp->rxq->mem.type, true, xdp);
+	__xdp_return(virt_to_netmem(xdp->data), xdp->rxq->mem.type,
+		     napi_direct, xdp);
 }
-EXPORT_SYMBOL_GPL(xdp_return_buff);
+EXPORT_SYMBOL_GPL(__xdp_return_buff);
 
 void xdp_attachment_setup(struct xdp_attachment_info *info,
 			  struct netdev_bpf *bpf)

-- 
2.56.1


