Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C36FD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tu4jg7mX;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mZJGlPQe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H620EikR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=; b=Tu4jg7mXzfA7TB
	7zWoWxx3DDpO6nhkahCdU4im1WBph/Qv+n8giDLpZPj4jB1HQTClpd9gOGpFUZdXI6aruDWNJcGxC
	ZtZZWc+tbQas858MHkRhotscjZdYzP17OXCtmWKnPl/1fhDfGlrJJpieNTT7l9QnjNi5/DzlOjtOt
	+vXpca7pY+0fjIh47z0tEM0cAEtbFvZgYqNN61FvaGCnrzCJMfEI9C8OXNq+z8l8lwztjmOOIw7ki
	Q6EE1BIaIcwSTUb/7Eq3RZ8LdxGa53fyjymbSYiyJQEubwTM/navxoWe7A2l0AUofViZhsxd0AQkr
	Zlms723738gCQul3o0Yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxr9-00000000Q9q-1Fcm;
	Fri, 11 Dec 2026 10:28:03 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxqv-00000000Q0t-1J3t
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 10:27:50 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pomo904609
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:27:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=; b=mZJGlPQe8g/S1GKp
	QxUtiglmRqxc6kloVrmKxwzEOg6/SWHQiVRE6Ui1BcRHDJQ+WTNgbmaR8QUKe8dS
	AXONDodO/f8OWd0D2Gk7xCLKjHfB0sTP31ZmJ1mRqmmeSlSLnAsf+Hx0wKccbqYr
	uSnz8bl3aPK3NU6sNxDFGy99mXBCdegOO1GuuW9JARKTY6XMBBsjUb5/0luZyzsB
	nO/EarL/FTmg8lt/IXQZva8OumVMq62V5jENH7HX+zvLUfuwtxMnLwyxuSi/96Bz
	gu3jnt5HPkAHRF64bQIizoGHHGl9DmzpToRAieAe+bIc1PExWqPdMFu5iNdQWrpR
	CNcaeQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpa0ur-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:27:48 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921dd972129so8415866d6.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 02:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984867; x=1797589667; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=;
        b=H620EikRyu0eaiUuIyiGXoklOWvMxGbpX2G1486ZqD4vxx824c/qmjAHJeGgw/W+/f
         sZCPiE8OaUNraJoT3DSiMpIQ5TbMR4jNWnmY23KtTowwJiil4xHgiWDe7guuR8A2kqzR
         jec0SIGiag5nh4/BfQ2zf2VB5wJIB4SzOmiXBnlbfeDVKWFbwgMDg7VHJxKtSFbLVr9C
         DbqPqdaYPfbYqIXoaBumgUPAg5vhVSRp7tiYpE2Y4f3t1Dxao7hSCksWiQdPok8Ji5RV
         03HWjdY0Vm2QybFjvIemBTpO1ueAQFWCb0dHYRh0+3gB5Pzy6Acs2ohPw4U3FbJxf/17
         Ohpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984867; x=1797589667;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=;
        b=uWs9ovpar0AxKLg0FaI/PX3JTEIVebifLiOLA9h2L/TOvxXkgtwTT1HaOmIfQ7L5AC
         fh2lG0+6OO4YA0OkQsDxWPxh1LDG3ZT3EjoHnSKDlGtCaWK6IIPaSkNFg3/ks9HZ2VO/
         Wc0YyDM27YzJs2+ZYgKAegDE18ifPY2PX8sczHUxpyj6Ki3ye8PvidPySYUgH/66B0tj
         p3LPlgRpWscp5KIZYFjXuXX64SPBk9FEtmqqXK5i6Zw4eUJKZU6xS85uYtj7wqboF103
         zp+NmPxFBPJTXFLSttGVr0/liz6GIMmrwp9ofskIHDeTQa+ZDsBcGN09CpiS2Mks1qqO
         38oQ==
X-Forwarded-Encrypted: i=1; AL+hErETEz+V/mtIgJDENXbWf/ykTxQ/y+nCcwe+4993ZRPE/1KCpDOVx0VA1QGEQg7vEFr+2HZk2sSVldgJThsUma6i@lists.infradead.org
X-Gm-Message-State: APuU4Z8GhJTzVpbzFWt6m32GVomPD1hOPn9KtSLgmdGfUV7aAbsBNU0R
	5gAxQnu0mR3EIQp0s6pzmrcO7522TerFJsQfQkI+V04vQamfozkN3iqWIAcYctlRTqu9cm5yYSD
	eyarLLNfqg+K24yEHvvrdiiBSiRUYndzBLvWaeFhn1TRrRpqcPCMpvnlrX6S7Bsuo78EQzWkmGR
	bgqg==
X-Gm-Gg: AZFdTZe5Zruwnv1wkcWZnOfA03IvaG3I5ejE7aUT7Wcopxb2l6weZkpd4BXPPfpnfUE
	+rjp2cM33KH+esEircotPSGKO4qAc7/oVFCuih/UTxJTAOdjuU+2T1vTEJ479q7o5ysc7iavhTf
	K7msbrROtSXBpLc3NY0ocJ5AoOu5Od4onANSvkdgjnGVqo7YPEUWdVVFnBF7Qcg3PK/++JqKAHX
	OoNlZaF8RtGVla+E2ZaZybZs8m/XSMly4U6mvhT1xMrxM/68FOYZFTQlMpzvh7fVIgtRFVl97nP
	GnoHGquZbcyWQ9kK/UBpNcVnoVDzqclZMByDOAsiLXcJw3dzE4AJY6gv5Kp3x+p4IxQ01RcP07g
	D/beyCeTxGr7uLyKzYg2+/+B3xxN0edRJ4dFH3MWUVkhpx1T+ormZ/ZY1P0KUdVE=
X-Received: by 2002:ac8:5a54:0:b0:55a:5056:d3c1 with SMTP id d75a77b69052e-55e990ee94dmr42050361cf.13.1796984867423;
        Fri, 11 Dec 2026 02:27:47 -0800 (PST)
X-Received: by 2002:ac8:5a54:0:b0:55a:5056:d3c1 with SMTP id d75a77b69052e-55e990ee94dmr42049901cf.13.1796984866820;
        Fri, 11 Dec 2026 02:27:46 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm4852293f8f.28.2026.12.11.02.27.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:27:45 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:27:28 +0100
Subject: [PATCH net-next v15 4/5] net: xdp: add __xdp_return_buff() helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-stmmac-rx-mb-v15-4-ab1c157583c7@oss.qualcomm.com>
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
        bpf@vger.kernel.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX5AWjZkNe4ra9
 tE+YCibYptWERc1a1mjtfvloJXF3yOc4EpaSr8h+TR3+OyStTpqxMOxmIWdFrcsbfVpGFfV9Tpe
 9QpXBa77DKm9mm5iWiAP/pb7bSqCjuA=
X-Proofpoint-GUID: lMt9WdbtycOiR_rN8P_ygef7pgIpG-dN
X-Proofpoint-ORIG-GUID: lMt9WdbtycOiR_rN8P_ygef7pgIpG-dN
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bd024 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=EPvaxb3vtNQ3FCvCQEgA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX6Rcqkg4EuipV
 TW0v95n8nw4dwLSUSLEBDi+oidXmCQoFJxFEKe+sW6W9j3Be7ClSdRiat9BLasTohcI7I6GsHjy
 P3qyFYK1JEA4ECDt0FkJ2Yq4Y/r6ybQIyNkOJ3nsVAExZb79DrlFgT4e+NwWUSBB9MHL6Tq1FJO
 xmEbXiIO+ddqVfAR9Nq8PzGiLpNZKkz8yuFx9QxrOgtkpfxuqN59D4Sser7B4tHDKV+6ERLso5r
 +p6BVs+R/RCEFORQbcJzXoAGYlJdUdHtNpTkAYrbxZ22KVGbT7YwVw6RIK0wXsuaeI5ZVYl40ek
 1XR06cnfZ63ILiowWm3tglo4PV4qOapVhRW80uCQgjWtMrAzGsKD3O0vYo691ZRbtnCcHbXq4+s
 B+l7uSyM4qafpnjfthIjGAf+YjCL8OyAGk6srllYY1kcfSaElt8UL3/5jRjZ7uLssMoMtNqWdie
 wHJcej2OP2mKIzAlI/Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_022749_496617_841DCD00 
X-CRM114-Status: GOOD (  15.67  )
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


