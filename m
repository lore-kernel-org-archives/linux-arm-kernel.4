Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC5A606A338
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 10:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O/gwHZvd;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FA8F3YM2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SfQKiBqR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=55sWu633cmlljfSmd9uWNuqDQhbVYGAZ+DsnrZQ+dtA=; b=O/gwHZvdINaARI
	uCN5++Sc07IgVnoZbYVVN0dlwMSvnXzoffJUyBrrif5w2ZDFArZXpBOiaFvLXtX+eE/HO52h1l1i7
	8vH7WqBQ9PD8VqAA2ne0nkQRL70JKFpA0Gt4mVg8yXDZ7F+TH7x32ENRnt3Wda9BIJDI3YwT/XPlT
	R/F3dtA5K/4cBwZsSO2DKdH8Kgk03kcFyHmWoeRK+maAu5Wtqdxwkdw+pnNR1Ds4THa7poeil0PH8
	InPJgXESaXIw+7OPjD93ErDySLoZCssFy+GmIRQOZ7xCCSIENRPvPMbW3QBJY2/aacQsP3uG+m3Lx
	Mf1EU/7smhjNrzJysbNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUqz-00000001xWw-0Lbo;
	Fri, 18 Dec 2026 10:06:21 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUqW-00000001xK4-2Ot9
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 10:06:03 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QenR3767983
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 10:05:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	55sWu633cmlljfSmd9uWNuqDQhbVYGAZ+DsnrZQ+dtA=; b=FA8F3YM2611TSw2R
	U++BvikVsRfgOqe2hlz2A0rFz+9Qd8u6fqygaJMMguc5Lq+LP1A13O+mIoOjX3w+
	b7BDmrCP4GDoaWy7LRfqIRjcKwmcp8FhvbTevVbKH6rrBsRZhqpekPNY/1mkD8Zl
	niI5J3KjFBajClEB/TdOgRqsTrCr+BOh/s5rNZUSHD64qoPm9H6RorTT357hzREH
	li0Ua+uTwCSzRSnhHw/dbnNs9ERbNgy6NR9KhlmPVpFs2LBOj7HoH9TedBwg0mTa
	3IfWIfkP7Yd3yBDZmPL+6bs24BloS3IjSoaYkduzrio/QuaGE6jeqUhI6I5Ev4W8
	O2jBQQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90v6tv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 10:05:51 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f03a63cf46so454198e0c.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 02:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588351; x=1798193151; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=55sWu633cmlljfSmd9uWNuqDQhbVYGAZ+DsnrZQ+dtA=;
        b=SfQKiBqRqwe1WtTkYcIF2P2hA19aLwJM79Bo0V8iAGH4lOF91enJgOBtRoCV+gs+Mt
         bN5A6rNBM5x36nr2p2/OhOIVL4fkCKxwautA0MPn9lOJXDBfHy3IemM4KEOpcGBDsb/T
         d647IQHWxZ8vsEAESOmmKFpHUWPPPjVFkZbL4HFUgxOMR8yXg4g+4XBvlOpn51YCf6j6
         aihH9kMkofBYZaLAWWSme905MrxLEe1DvxOn9DS7RgbKXp0mGoFpKeEzsx0KvHfJA5tk
         nVV0yqfG71m8RptHnd+6QFKpPFpXuyheS308rSB6xnUzCRR2NzuIJfmch0JzA9bVwetD
         Homw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588351; x=1798193151;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=55sWu633cmlljfSmd9uWNuqDQhbVYGAZ+DsnrZQ+dtA=;
        b=yFAocozOfTwKHy30DR/0kln/ciuXKuO6WwkvfYpYn87CGtp946t2kBAuJ8EmkbGIKJ
         l4kipSPLnJVeC6642bhv7V5ltYnjGBVoM2b/flUT28523wx3s0QGtvAsDA0KF/WRzXWE
         oj1rgEi5Bm29mnxAixAUmMBlAnAi7dk7Fn7aiJXWnIQSDVE+QCZfNQs5MqC9BnT7pTsq
         gjlkZSdLWwGCg30IHPN4hy7XAGDgTqNrhzjhZEew2CSSUTsaQD9PuQuNunT6G2iPf3Hr
         Y59CansIRQInKGhTKnxYNsc/rlCW02ftzbJjcsecH/GG/sYBfjA8cfOxK7xfS5bAYVUj
         qNFA==
X-Forwarded-Encrypted: i=1; AL+hErGxuhWTzQPRez5UftiueCyPwojHW0Zm3CFs8OEGIbul9yBWBLmTP4EYy6eQJlI08afLoZD3BJr6pbYY5gIf5m9w@lists.infradead.org
X-Gm-Message-State: AB4q+uH+hoaR5/NyxMYI0+jJcZzLnzR3T+Bzztd9LfcfCh0tiNAJ9qEz
	ByXxuaXgPCdyrkcriYFuvb5phUQapWOOCUL4F6SVpm/leMG1WMi1O5OIYk0kwIyDgS4ixpbXh7q
	n8421So/xUFe5zx1uxQO8yNfBTiJvPlVf1YQA0Oh4bhch5+63MoKjpkmq8lv61G+g6W9iofiG1H
	yAFw==
X-Gm-Gg: AZFdTZensaBVdfLKBKKD0938k+MULJMB381TMnp2GUxD0e2WcTIrQ2SD9W5Wa/gUPCc
	zFABCSTL2BHUbarCWaG8S1D5wPFbxKPJBxZXtOcUDQLJr/riSrwD2T9s34yhlAbwRunY7CqPMiO
	r9MIi/9g8IahDun82RnU4p9g2UYLkdcFcppdw9txH+cbE34f1japrImAYZLilRskav+0caYzOpv
	dKCSdrXfQoTvBgJNbWtz+dY6ZNgtNcuKVlhu4X+AzKUqo3iaUZVpdSRNPZgaqYmcmgE0dkM9Hid
	DYsE0hqLaEtGQ4mobd+vh2wi01Vkzor045mAVHsqTTQ27LnjE6iOGQAn+lE9NeFCtNay0fTZtWw
	/C8hlSo94ZER/uiKX0PnxDTKJ7ugoYxYDv2vTK9c4MnCCi22lT3pzkhr7IDbyEsRMvyLT+hGN7I
	E=
X-Received: by 2002:a67:e7c6:0:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7dd6c18b698mr2264172137.6.1797588350766;
        Fri, 18 Dec 2026 02:05:50 -0800 (PST)
X-Received: by 2002:a67:e7c6:0:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7dd6c18b698mr2264157137.6.1797588350231;
        Fri, 18 Dec 2026 02:05:50 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm17585781f8f.11.2026.12.18.02.05.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:05:49 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:05:39 +0100
Subject: [PATCH net-next v16 3/5] net: xdp: add xdp_buff_shrink_tail()
 helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-stmmac-rx-mb-v16-3-7b4c8bcc18c3@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: _wno35-65pr5O18vFhyouYp5QV4KApTQ
X-Proofpoint-GUID: _wno35-65pr5O18vFhyouYp5QV4KApTQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX5EJxn7+WdYPE
 hQ5jaZadErjTTxGeyv/Mdkb1o44NlraTp8Bho06Hxft0cMGROEZI4sQxUv0lYYR1jNbT2MzFHGk
 Uz9BmqYSZfUm0pd++OVXzjcJ+pclsIfNRoabm1oLk8W2JsjzvVqDE3211yEcTFCfE/2IgmLgahX
 vDeF3R+N7irvxwnwUuu44yEaHrqscqVfqCTUwVObcBFe8ftH2A+RleWcUsJ8e9GKxVvyJCdStcm
 NzKzX4XoWRrpDonpeX0hVeCmTIVMosY5D/Ot3Gctvi2k0wytL/Q3gYeh4Bq5DCATpQTuHrPZ1Tx
 S4axMlicJsc5bR1/nvR5Z1PjcR0KAqduqya/S48qYhoISATFuytKuRQYGC3mxioZ5nUAS/R/8LM
 FIc7Hm7iiAQFqS6AUWiL4HvrcHXLcnb2U2e4pqRj98bLdyYa8A3WWNVII/hSH2l2zHZzamBxC8g
 dW7nhgVwEXMO9GVok8g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX5Tc30JRTLiZ2
 3YY61FpZwuo9RtdhjGXjA2QLORNQwiElVSYDPG+OuzQOcAu/NFl9y9Dq5x1oodx59CpqOU7bza2
 wf9b+DqrXKZhPSbwFQ0HzCoBAWNkw0c=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b250580 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=NV2rGKbi5YIghCh-FX4A:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_020554_024992_F69CDD79 
X-CRM114-Status: GOOD (  24.88  )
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

Move the XDP tail-shrink logic out of bpf_xdp_adjust_tail() into
net/core/xdp.c so it can be shared with drivers. The frag helpers
(bpf_xdp_shrink_data_zc(), bpf_xdp_shrink_data() and
bpf_xdp_frags_shrink_tail()) move along with it and are renamed to
xdp_buff_shrink_data_zc(), xdp_buff_shrink_data() and
xdp_frags_shrink_tail().

Add xdp_buff_shrink_tail(), which handles the linear case too and is
exported with EXPORT_SYMBOL_GPL() for driver use. Unlike
bpf_xdp_adjust_tail(), it takes the number of bytes to remove as a
positive value; bpf_xdp_adjust_tail() keeps its signed offset ABI and
passes -offset for the shrink case. Negative offsets are rejected.

bpf_xdp_pull_data() keeps using the frag helper under its new name.
Behavior for valid offsets is unchanged.

This lets stmmac use the common helper to strip the Ethernet FCS from
the xdp_buff it accumulates for a multi-descriptor frame.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 include/net/xdp.h |  3 ++
 net/core/filter.c | 80 +++----------------------------------------------
 net/core/xdp.c    | 89 +++++++++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 96 insertions(+), 76 deletions(-)

diff --git a/include/net/xdp.h b/include/net/xdp.h
index d0269a995b16..f01fd13e547d 100644
--- a/include/net/xdp.h
+++ b/include/net/xdp.h
@@ -401,6 +401,9 @@ struct sk_buff *__xdp_build_skb_from_frame(struct xdp_frame *xdpf,
 struct sk_buff *xdp_build_skb_from_frame(struct xdp_frame *xdpf,
 					 struct net_device *dev);
 struct xdp_frame *xdpf_clone(struct xdp_frame *xdpf);
+int xdp_buff_shrink_tail(struct xdp_buff *xdp, int offset);
+bool xdp_buff_shrink_data(struct xdp_buff *xdp, skb_frag_t *frag,
+			  int shrink, bool tail);
 
 static inline
 void xdp_convert_frame_to_buff(const struct xdp_frame *frame,
diff --git a/net/core/filter.c b/net/core/filter.c
index 0b53d44f6f26..752669af2bd2 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -4448,88 +4448,16 @@ static int bpf_xdp_frags_increase_tail(struct xdp_buff *xdp, int offset)
 	return 0;
 }
 
-static struct xdp_buff *bpf_xdp_shrink_data_zc(struct xdp_buff *xdp, int shrink,
-					       bool tail, bool release)
-{
-	struct xdp_buff *zc_frag = tail ? xsk_buff_get_tail(xdp) :
-					  xsk_buff_get_head(xdp);
-
-	if (release) {
-		xsk_buff_del_frag(zc_frag);
-	} else {
-		if (tail)
-			zc_frag->data_end -= shrink;
-		else
-			zc_frag->data += shrink;
-	}
-
-	return zc_frag;
-}
-
-static bool bpf_xdp_shrink_data(struct xdp_buff *xdp, skb_frag_t *frag,
-				int shrink, bool tail)
-{
-	enum xdp_mem_type mem_type = xdp->rxq->mem.type;
-	bool release = skb_frag_size(frag) == shrink;
-	netmem_ref netmem = skb_frag_netmem(frag);
-	struct xdp_buff *zc_frag = NULL;
-
-	if (mem_type == MEM_TYPE_XSK_BUFF_POOL) {
-		netmem = 0;
-		zc_frag = bpf_xdp_shrink_data_zc(xdp, shrink, tail, release);
-	}
-
-	if (release) {
-		__xdp_return(netmem, mem_type, false, zc_frag);
-	} else {
-		if (!tail)
-			skb_frag_off_add(frag, shrink);
-		skb_frag_size_sub(frag, shrink);
-	}
-
-	return release;
-}
-
-static int bpf_xdp_frags_shrink_tail(struct xdp_buff *xdp, int offset)
-{
-	struct skb_shared_info *sinfo = xdp_get_shared_info_from_buff(xdp);
-	int i, n_frags_free = 0, len_free = 0;
-
-	if (unlikely(offset > (int)xdp_get_buff_len(xdp) - ETH_HLEN))
-		return -EINVAL;
-
-	for (i = sinfo->nr_frags - 1; i >= 0 && offset > 0; i--) {
-		skb_frag_t *frag = &sinfo->frags[i];
-		int shrink = min_t(int, offset, skb_frag_size(frag));
-
-		len_free += shrink;
-		offset -= shrink;
-		if (bpf_xdp_shrink_data(xdp, frag, shrink, true))
-			n_frags_free++;
-	}
-	sinfo->nr_frags -= n_frags_free;
-	sinfo->xdp_frags_size -= len_free;
-
-	if (unlikely(!sinfo->nr_frags)) {
-		xdp_buff_clear_frags_flag(xdp);
-		xdp_buff_clear_frag_pfmemalloc(xdp);
-		xdp->data_end -= offset;
-	}
-
-	return 0;
-}
-
 BPF_CALL_2(bpf_xdp_adjust_tail, struct xdp_buff *, xdp, int, offset)
 {
 	void *data_hard_end = xdp_data_hard_end(xdp); /* use xdp->frame_sz */
 	void *data_end = xdp->data_end + offset;
 
-	if (unlikely(xdp_buff_has_frags(xdp))) { /* non-linear xdp buff */
-		if (offset < 0)
-			return bpf_xdp_frags_shrink_tail(xdp, -offset);
+	if (offset < 0)
+		return xdp_buff_shrink_tail(xdp, -offset);
 
+	if (unlikely(xdp_buff_has_frags(xdp))) /* non-linear xdp buff */
 		return bpf_xdp_frags_increase_tail(xdp, offset);
-	}
 
 	/* Notice that xdp_data_hard_end have reserved some tailroom */
 	if (unlikely(data_end > data_hard_end))
@@ -12860,7 +12788,7 @@ __bpf_kfunc int bpf_xdp_pull_data(struct xdp_md *x, u32 len)
 		xdp->data_end += shrink;
 		sinfo->xdp_frags_size -= shrink;
 		delta -= shrink;
-		if (bpf_xdp_shrink_data(xdp, frag, shrink, false))
+		if (xdp_buff_shrink_data(xdp, frag, shrink, false))
 			n_frags_free++;
 	}
 
diff --git a/net/core/xdp.c b/net/core/xdp.c
index 33a6740b411f..7f9f4cb7dbd3 100644
--- a/net/core/xdp.c
+++ b/net/core/xdp.c
@@ -673,6 +673,95 @@ struct sk_buff *xdp_build_skb_from_buff(const struct xdp_buff *xdp)
 }
 EXPORT_SYMBOL_GPL(xdp_build_skb_from_buff);
 
+static struct xdp_buff *xdp_buff_shrink_data_zc(struct xdp_buff *xdp,
+						int shrink, bool tail,
+						bool release)
+{
+	struct xdp_buff *zc_frag = tail ? xsk_buff_get_tail(xdp) :
+					  xsk_buff_get_head(xdp);
+
+	if (release) {
+		xsk_buff_del_frag(zc_frag);
+	} else {
+		if (tail)
+			zc_frag->data_end -= shrink;
+		else
+			zc_frag->data += shrink;
+	}
+
+	return zc_frag;
+}
+
+bool xdp_buff_shrink_data(struct xdp_buff *xdp, skb_frag_t *frag,
+			  int shrink, bool tail)
+{
+	enum xdp_mem_type mem_type = xdp->rxq->mem.type;
+	bool release = skb_frag_size(frag) == shrink;
+	netmem_ref netmem = skb_frag_netmem(frag);
+	struct xdp_buff *zc_frag = NULL;
+
+	if (mem_type == MEM_TYPE_XSK_BUFF_POOL) {
+		netmem = 0;
+		zc_frag = xdp_buff_shrink_data_zc(xdp, shrink, tail, release);
+	}
+
+	if (release) {
+		__xdp_return(netmem, mem_type, false, zc_frag);
+	} else {
+		if (!tail)
+			skb_frag_off_add(frag, shrink);
+		skb_frag_size_sub(frag, shrink);
+	}
+
+	return release;
+}
+
+static int xdp_frags_shrink_tail(struct xdp_buff *xdp, int offset)
+{
+	struct skb_shared_info *sinfo = xdp_get_shared_info_from_buff(xdp);
+	int i, n_frags_free = 0, len_free = 0;
+
+	if (unlikely(offset > (int)xdp_get_buff_len(xdp) - ETH_HLEN))
+		return -EINVAL;
+
+	for (i = sinfo->nr_frags - 1; i >= 0 && offset > 0; i--) {
+		skb_frag_t *frag = &sinfo->frags[i];
+		int shrink = min_t(int, offset, skb_frag_size(frag));
+
+		len_free += shrink;
+		offset -= shrink;
+		if (xdp_buff_shrink_data(xdp, frag, shrink, true))
+			n_frags_free++;
+	}
+	sinfo->nr_frags -= n_frags_free;
+	sinfo->xdp_frags_size -= len_free;
+
+	if (unlikely(!sinfo->nr_frags)) {
+		xdp_buff_clear_frags_flag(xdp);
+		xdp_buff_clear_frag_pfmemalloc(xdp);
+		xdp->data_end -= offset;
+	}
+
+	return 0;
+}
+
+int xdp_buff_shrink_tail(struct xdp_buff *xdp, int offset)
+{
+	if (unlikely(offset < 0))
+		return -EINVAL;
+
+	if (unlikely(xdp_buff_has_frags(xdp))) /* non-linear xdp buff */
+		return xdp_frags_shrink_tail(xdp, offset);
+
+	if (unlikely(offset > xdp->data_end - xdp->data - ETH_HLEN))
+		return -EINVAL;
+
+	xdp->data_end = xdp->data_end - offset;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(xdp_buff_shrink_tail);
+
 /**
  * xdp_copy_frags_from_zc - copy frags from XSk buff to skb
  * @skb: skb to copy frags to

-- 
2.56.1


