Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33AC9606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PsPxRZHK;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jy8mI2I5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W/yu7esU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=; b=PsPxRZHKRA+qtd
	bH2yYJ9dWfONvBW7CyvNebY2QbzP592TGRDyRffAKk7rjjHeFhPyPSwL1Y3D+BsL1BJiwjLR8aSpb
	UdDdc3+QHrdd/5K+wbw66GTS6laMh07Sf+/xYbvlZK9FI5efADgtFE2kYrWPA+M3j038LIF/94ZLV
	jnwT65YWjur0aQaog5egs4AQa3PxslmEhCry5WIdwA6N2tn7qnJ2/fwenYk5+oTfYLke5CQ0jmGhY
	F5bNC8jdNeBkp03d6m+ZSTD24tlEEz4du5cVBKpT1SZjS6LdE7BZtnA4sCAnLgGhNS/XBYYehuNLy
	1cTpCCTEPs4voxL++mpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQn4-000000001Hz-2xPC;
	Fri, 04 Dec 2026 10:45:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQmx-000000001CA-3p66
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:45:20 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GZrN233131
	for <linux-arm-kernel@lists.infradead.org>; Fri, 4 Dec 2026 10:45:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=; b=jy8mI2I5b0udjshe
	/wVsnso3vQXRO71OGC/txGsHg+oph9+Jxxs4ZOBpBugfw/G2ZNsLGi5DI9E/SWjx
	L9CENYsjr4L5gp+alamctKZ4DzAca3Rhx4SBTcUUJrVDwY6b8+mEPYyNOl7a4EX4
	8JxhWEPTUU6lA1mHbCuPZPftIz0Xrwkjgf/CSwgsCKKzHNZi6/YIVZTUUEawBcGu
	FWrVflB9UtqM5CR19yFPVXltj6wRN+eOPgGPQn3iGRthOJZmtGzVIX0extxr+jfZ
	ujGkTTcR1VskGFYcTHvNd9jqea4Vjdj7ei7hl+Mh6hKBA0GogRnQEwDMtAuxfwaY
	sWAq0Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r0xdx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 10:45:15 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a37bdbae0so104552285a.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796381114; x=1796985914; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=;
        b=W/yu7esUYpGLxHuGpn4cz169vcTioV4udEwNxgsKyVxSuNvak1dyhbXLngRJrvY1V8
         2jRcIrbij49fSFeu+6UOJ36LJYvzacM8DxEHg8t5opOelC6PCWndeAFnu5CTTXbcb6cf
         W29Rh1HKkcawOMzYOxPEmgE9gXGvZkBDR5J515P3N2MyWXi23iCv2G8isw2Z8Vh412wG
         2dFaUSv+Iw1Y/QSF+HHpBprpuvMzbVL4XmxVSOyfsk0q9ntAf4akXuYhYwKz1zlhu7KY
         cZ4ec3FCbPx9Pyl/ZWyHxPj3rETkpsX8sBSc4LkEZCPV4fw7uteS7sV9bH9ZTNtuXEY+
         qM3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381114; x=1796985914;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=;
        b=mlPsxHty+kQ2ajkBJN9iVF5K6xJKmIWA0dgNJRuGMUa+uui6ut8zyGIUf5yTquhqrD
         JZkn90YbGPIECWouhsm4vH/NGLP1uOKOiuq+koyxp1tG+QqrZ3K1wWyD5IDC1wcyu0RW
         W1qsjBCNj5OZm2EivqEW6vFdJzzLeCVpy6lrLJkVKeM+xHckPDKlaAy0diPD7c4vuJ7d
         rYcCIsJ1O2CQyKk9kNxHHNGxb9r9qTVBn8qnh6+l7+ridSMdOQiumN+jrScRbKVS+QIm
         mhF+6R2doNca5FuluJCcXZF9d4RqK3kSNlNdvMdHmRHtTw8qUbEaD9mfBCSQMiz14zku
         6/mg==
X-Forwarded-Encrypted: i=1; AL+hErGoylyk/4aKZloFxBvBI2+3Tt/hnIwM05BONnKu5ueDzPmNzVf4zyvu90OSCMbSIHOyl9i+NGWyW3BBoPRJUr/F@lists.infradead.org
X-Gm-Message-State: APuU4Z+bm8GvNyJZhkvhj4Vrj5qpKO+aw567wW8q3CHyYafvUlFJBauq
	6S9T6zNXRXcz/A3mdZWG0YYWFoEUjd5cWm55NlIZ8w7MNkEBRmY0YV2AlMWfqIhZgUtOsESq8bx
	TSq4RILmjzTDFnCLiUCZmiyobPkzzytNF4oeLMQW5KDivmUmyJIhdCEn7Q5wtTh5MbpFQRLk1yY
	cUiQ==
X-Gm-Gg: AZFdTZczuemRB7ieKhPam4a0M/BvvZZit+ZVhAif2uPubBuZjkJunzKmW8RnwuMgD8d
	KIOH241RaxFTMIdZUZb1hVCXU0AA8429JWO49eY77bxBVlDBUqjbPPK/SdjkZ5oQt4s6xYJmMlB
	JbzDwOK04Olg3Ag8dZ58VqK5Lf+KPawOIt8Jxlc5wi20r7IpPJycSUadPLrDoubvxTS3VIXUgx8
	JeRKXgogY7pYFTYtBnxJmD1zuLHlzWg80/2OogmsPe7s2cOrYUYOyPca98sVQUhxU+zUbS11tFQ
	jW0e475oU6USHt7jXxv23dt5UPXu2RSIcm5jpFyFnMBKfvrlq4HU1EMWo2khAalJzCHfEJ/6/+V
	0GNpauv06UeMDx/8J8xOspvIAzrZOEl3ZRnpePeYXmc2E/a5iOeGY+ncclo/1WZc=
X-Received: by 2002:a05:620a:4503:b0:93f:2eaf:64cd with SMTP id af79cd13be357-94a82e06d1emr203213385a.50.1796381114092;
        Fri, 04 Dec 2026 02:45:14 -0800 (PST)
X-Received: by 2002:a05:620a:4503:b0:93f:2eaf:64cd with SMTP id af79cd13be357-94a82e06d1emr203208185a.50.1796381113619;
        Fri, 04 Dec 2026 02:45:13 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6fb7casm27451495e9.4.2026.12.04.02.45.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:45:12 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:44:47 +0100
Subject: [PATCH net-next v14 4/5] net: xdp: add __xdp_return_buff() helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-stmmac-rx-mb-v14-4-5506796fd39e@oss.qualcomm.com>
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
        bpf@vger.kernel.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfX7yJauJsXJ9/m
 BZUe+NVi/yQxX/REWsDtevXVNl3gufzlr2oLTEVeAcjTBreZDTqF9rezn4/oagLgdIKwyxfHTz9
 moj25Bl09N4dsN/WiIFUbPuG/VjhiBU=
X-Authority-Analysis: v=2.4 cv=bIaDs/+Z c=1 sm=1 tr=0 ts=6b1299bb cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=EPvaxb3vtNQ3FCvCQEgA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: CVboCddaG485pP08B2doHox1Dx1T8Wfx
X-Proofpoint-GUID: CVboCddaG485pP08B2doHox1Dx1T8Wfx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfXxk7DPqnSWMfR
 BEstdPNo+KtkBbtgpxJcJUG1+bmSQ4sccVKF3Vjx0wQZXDbSsOYxhVb+doacIo5jVqZMRXpGOLM
 2ymusfpUjWeYRa1XW4EZv3iC5J+3Wp+c0hE34e3EDbxeYXQFvIWhSlSmjpf2g/1xMHNsVQ7axc1
 Xu6KCJl4pWgbSf3ildO509QFI0tR2/WLaR2jSq1FIuCs8vzeLGZODIjiUNL4nLSZfmeODDkLOQh
 J6MRiSFOBZf97G1uh0nlg00ZBVowUujAiMdKnc41qcqj+eKyIgXJwi/v654XNTSqIVfumyDVPlR
 tzb3yn4mDLCU7wXpz0acp9ZilTyj6Iz01sm0Pp5Atqu3OAgUP0ATafou5+tKPqaHPPCDYF/ptxc
 TBiYsqviFalNe7lg8R3emWIKIlQtmKsmDUMFmBmGcdqWaAx5R78bdzV5nZ1WFEjOycLFS8baX4/
 5HnEIDoGWz2iR/AVkgg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 impostorscore=0 malwarescore=0 clxscore=1015 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_024517_585049_9298A50F 
X-CRM114-Status: GOOD (  15.83  )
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
index 02289028044c..f0946500c487 100644
--- a/include/net/xdp.h
+++ b/include/net/xdp.h
@@ -457,7 +457,12 @@ void __xdp_return(netmem_ref netmem, enum xdp_mem_type mem_type,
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
index 055931263413..f35ae7e118f5 100644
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


