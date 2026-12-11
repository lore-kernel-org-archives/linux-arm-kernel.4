Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD9D606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jHSspT8q;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dJNSY6is;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cdPxAk4p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/PBcTcilGVK+3Io3MjgskvLUQ/nLjky4LHp7KXoquXk=; b=jHSspT8q/lcTvfN0V+D54vqYsM
	3XfdpDVWJZL47qZpVUdfLSsBTsLnwXfFmaFUEIabyL3j6p2XOzCe3iH45PmbKVafDcyS6h8BWjTCF
	k3jvFm2ZKUWbTdxGOoU+v/IcNf6cNHXow9JWPJVIxT0qeKwtcM+O80IRFd+idDxiT0IioL2BPxVnG
	YNh82v6Y9aoeoGTp8HwnbFEN9WI1PGrFa6VqreYeGCO286hgN3DvCyXUwczFvpypeJBIkuI8ktmxm
	GVXlVmmN+GXtY1Dpq5zpcZ6v4FISwMA9YQQSOh67hbBNcFqQnhlx1nicP/HLYG+lnLTp9XB5o+PCa
	aKtDnr6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxqr-00000000Pz2-1OTc;
	Fri, 11 Dec 2026 10:27:45 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxqo-00000000PyR-40Xy
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 10:27:44 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVTH3513026
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:27:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=/PBcTcilGVK+3Io3Mjgskv
	LUQ/nLjky4LHp7KXoquXk=; b=dJNSY6isCTN3GKSWpJonEHPCs1gea3NkYVGbME
	vQB05sNmpE19y7IFbwQtbD3c/eobQFMAz+0hVcA7hIaOLKP+xbH61JdUNo/+m/GN
	RUF5YAempRr690iBbZzMv65lBtYb+cGPbKilmpjMF+r770O8z4ZFOa23lkjVAfKz
	kkNAxj2HEql8fhAIJjFPL2DbX4lzJdFAxoLrb5GLeq/BU7bB/cjRMkqOk+6uEYeY
	Dpm6YDVCCKgD3QDPLN6i9pOySTKnIecTPh5tEmdvaKfYRl20Pm6IV92Wz0FTAj7v
	gr8Y5+U5o76UQRrgQLoB5XfY0LEPK5E8MEYEYc3hdLPLGfaQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdav6q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:27:41 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923e8c7d8ebso4332576d6.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 02:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984861; x=1797589661; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/PBcTcilGVK+3Io3MjgskvLUQ/nLjky4LHp7KXoquXk=;
        b=cdPxAk4piJc3psmZGQujgwvKoLje/yKCCM1lo+8yxtd5+fV1432OM0fKJeKOKVsppZ
         2LlX9X5s22MqxOv9owqdH4dw40y0bYYGQwc0ReIPDQhm5L4yAVic/jbCkt7eFfsz1Vby
         SbBV68wPAhh94GTeY0KZCQgI0fJVrj4gDtudHF1ftccmRKOzz6NKWMtLMY2j72pZPbug
         TOb3Gv7GUQtUIgS7cHPxDad0dOQBihZRF6NML2gvPv2gpJOMPUokHnlbyns2Ix7zS+ir
         3WUhD+k3x3Nr4kMxs0frlmRYja/fwsk2XBVSFXiP1Llq4a+Wc2OjStiGVCqnZorPh0tr
         6GtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984861; x=1797589661;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/PBcTcilGVK+3Io3MjgskvLUQ/nLjky4LHp7KXoquXk=;
        b=GanpDtl+JfBJTx8B56aOGll7A1/Wl3rGPtJ6hd6P7xKQ/w02aDCz8iywLBrWokIEYZ
         plMeCcOO2Wgr9vhj4hLd+x4ITjZchdqcKKNdrEbzCdA2USXUynedOs6c/WkU9ZME3myJ
         ODeBXT/ntQMsbl/6Ivi8PGUaCft6V3MK6/XxuMCnwZcbENzcjyoqIeOJ7xh/BJozh1mF
         e5J94EtlC06gDkTa6iRF4KhLPYp0BkbeWiNmjHNLeWX/2GlKpchTjwo+sDtlSxZUUBRu
         a+fGePaismCxlm2k9FIYG0TerdilqqbqFQafGBiRpmFZKbg5V++06SkqpPSpr7eQkn5m
         1+Ag==
X-Forwarded-Encrypted: i=1; AL+hErFo/8q5LlE0BvH53qSPjgQQMzGTeUtCwfYY595vEDGAe/S0j2HNIZHe0Tp+fMyWTQglX/QIBGv4d3qhrYmmzPpG@lists.infradead.org
X-Gm-Message-State: APuU4Z+KK4C4EeTl30CTHvDEoSBGxGFQXL4jR1TYgj1wqogcXxDtgBSO
	ZAYYwtbwV8GYPDPfHlkRXU8gmss1LQVrd3dircP0aXxcgwLGh9rHU/o6vjsgR20SfO3gdOpR3eJ
	WvSj5lqfP3NY/w4tO4aT1J1i9HSCzsN+W+hyJ7Xm8r6Xh+80KaTnRn6HdVUTlbd6BSOrH4FXDC4
	y1Gg==
X-Gm-Gg: AZFdTZdUiwg6byv4iveK49WPwi3RGMiQi8hNbEKPllpFqhFA8/OHQILzGcdDN6ExOwV
	9X6S/hHmXT9cUJxSzZvClmcjXvMGwyH9rwOPYOX6NDjR7awFfH+2BqaBNEuKB7ifVueh9uvCs96
	m5kSiZ/QtDJM+efX+r2dr5KBOOYT8EKF4x7LebyL6hOqdlJDuCvWshHmYYTmXSpd1/LG6bNK2V7
	H9/I5WzKGYw8fJy9DfQNM61gVSwyyHrWFqSCJfCZQ2bJRVsz4zpyTADNNM1nkomKrDndHVZ48vA
	23/7kAAw6Lpb8Q9lkbjxPCXYZIdlnkgRDfRnPzfsNAatgy3T725kmglpp0GIQAT6b+kWEitRa1I
	zaehb1OVwWoFN2Wc6F91wmsGVRA9jQCoO/9PL/oFztHkCpeJKVY0sTthWsyVT80c=
X-Received: by 2002:a05:622a:316:b0:535:a5fa:ee02 with SMTP id d75a77b69052e-55e9913a36amr36814781cf.66.1796984860999;
        Fri, 11 Dec 2026 02:27:40 -0800 (PST)
X-Received: by 2002:a05:622a:316:b0:535:a5fa:ee02 with SMTP id d75a77b69052e-55e9913a36amr36814161cf.66.1796984860333;
        Fri, 11 Dec 2026 02:27:40 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342fc23f8sm4904770f8f.51.2026.12.11.02.27.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:27:39 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH net-next v15 0/5] net: stmmac: introduce XDP rx multi-buff
 support
Date: Fri, 11 Dec 2026 11:27:24 +0100
Message-Id: <20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XSz27bMAwG8FcxdA4Lkvpn5dT3KHaQJWo1MMebn
 QUZirz7kBxaQanOBH6UPn4fapdtll0dhw+1yWXe5/WkjgPZw6DSezz9FJizOg6KkR0GGmE/L0t
 MsF1hmYCccSGyJyNRHQb1e5MyXx/emzrJGU5yPasfh0G9z/t53f49Fl3oMf+evBAQ4GQs+WzQx
 PK67vvLn7/xV1qX5SWty8O7cGUwNQYDgZORnVApGl3H0J8GIZrG0IBgsUTyFEuQ1DFMbbjGMIA
 gJZoUgzeic8ewtREawwJC0mOJRmIkPXYMVxnEjeEAgZktWgxkE3UMXxttHv6eR+bssaDl1PvLW
 Bvtbce7UeyYcGI7mtAxwpdBT5kGIEgYQgqsnTNTxyCskKdACAEh64xmcja5qXddolrxrUKAEEq
 0SRspbGxP4Up5KisxIOgoXPSUhLzpKbpWbKvc+4rFTTFZLWPuvqUqLD+Vnu6NtRadD65kHeQb5
 Xa7/QehodBjOAQAAA==
X-Change-ID: 20260918-stmmac-rx-mb-16469a2714ea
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
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Nicolai Buchwitz <nb@tipi-net.de>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: weUMPQ_uf0mmv3ZKp88kBe508UaI9IWS
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bd01d cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=93y8aKn5o8w3FQiO0KoA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: weUMPQ_uf0mmv3ZKp88kBe508UaI9IWS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX6enzki9gZoEl
 kcgrOjeCSe2V/6gLz6bwSjuFZw5ayghj9TTT/z6QDybWsd5867PvP2uLbJkHolrNRyV2pjOw0LC
 /ieA6xj85qQhuPi6N6V7EyeIslropH37v98fUmem+FZCAMizzwehk/Zjr6J4CS6+6ncugth8Gq+
 y46+/cUZexSxb/UoUCMtAI9fB8juWB9iTRIqVQ13o71zlrjb5J89wxbZD0GvALVwrbhrdkUAwqJ
 BFdrz0PkvTX5g0qFpKWEygdptj4XJ3UjFp31ZmJ3TKyualzbTHQZFmp817dNCPQsi99x/LQXLsV
 Iy/U9uysZlIyQ5Le8RmQY2zxTvpCeMoKDlNtp7MvM7fsPRAEzw8z6TYG4zPxaMrIr/e1lHFJTrY
 IQ6fZD93w7irZgtJPsNkJxRjYuumrpfd/Vz+xaSe1bBO/D/hABdJEQN/6zXrQArdl00NegNyr1H
 org++QDpTGgY/camdUg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX+gbUy76fAlOo
 7CTHTRFbmDw9iMsfLp+ThJRc+VWx3qlhcGvx9xxpzBnk/jduo8cvS93ggoLwRRAIiyHmaZcBUNP
 pAGzyck+UcUlqTlMz5Hgu7xyD8X4u8U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_022743_138628_96C04031 
X-CRM114-Status: GOOD (  18.34  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rework stmmac_rx() to build the xdp_buff from all the descriptors that make
up a frame, so the XDP program runs on the whole (possibly fragmented)
packet instead of the first buffer only. Fix possible rx_q state leaks
when closing/opening the interface.

---
Changes in v15:
- Fix vlan check in stmmac_phylink_setup() in patch 2/5.
- Add missing SoB to patch 1/5.
- Link to v14: https://lore.kernel.org/r/20261204-stmmac-rx-mb-v14-0-5506796fd39e@oss.qualcomm.com

Changes in v14:
- Rebase on top of net-next main branch.
- Link to v13: https://lore.kernel.org/r/20261125-stmmac-rx-mb-v13-0-0f6bac53e8d5@oss.qualcomm.com

Changes in v13:
- Drop __xdp_build_skb_from_buff() utility routine.
- Cherry-pick patch 1/5 and 2/5 to remove sw vlan stripping.
- Drop NETDEV_XDP_ACT_RX_SG XDP feature.
- Link to v12: https://lore.kernel.org/r/20261121-stmmac-rx-mb-v12-0-3ae2f3bce174@oss.qualcomm.com

Changes in v12:
- Rebase on top of net-next main branch.
- Link to v11: https://lore.kernel.org/r/20261117-stmmac-rx-mb-v11-0-9fa5c34ef245@oss.qualcomm.com

Changes in v11:
- Fix kernel-doc for __xdp_build_skb_from_buff().
- Add sanity checks for xdp_buff_shrink_tail().
- Link to v10: https://lore.kernel.org/r/20261112-stmmac-rx-mb-v10-0-d3d04b65c6bc@oss.qualcomm.com

Changes in v10:
- Introduce __xdp_return_buff(), xdp_buff_shrink_tail() and
  __xdp_build_skb_from_buff() helpers.
- Link to v9: https://lore.kernel.org/r/20261106-stmmac-rx-mb-v9-1-c099c923664b@oss.qualcomm.com

Changes in v9:
- Rebase on top of net-next main branch.
- Link to v8: https://lore.kernel.org/r/20261018-stmmac-rx-mb-v8-0-5f58c0b25849@oss.qualcomm.com

Changes in v8:
- Add patch 'net: stmmac: fix VLAN tag stripping on non-linear RX
  frames' to fix sw rx vlan parsing.
- Rebase on top of net-next main branch.
- Link to v7: https://lore.kernel.org/r/20261014-stmmac-rx-mb-v7-0-5d2d70f052cd@oss.qualcomm.com

Changes in v7:
- Take into account the case where buf2_len is not 0 for the single
  descriptor case if the interface is running in xdp mode.
- Report rx_not_ls bit if the packet is splitted over multiple
  descriptors for dwmac100 and dwmac1000 cores.
- Link to v6: https://lore.kernel.org/r/20261012-stmmac-rx-mb-v6-0-2225050915c1@oss.qualcomm.com

Changes in v6:
- Drop patch 'net: stmmac: allow non-linear xdp_buff in XDP mode' since
  it requires some XDP fixes.
- Introduce patch 'net: stmmac: drop split frames on AF_XDP zero-copy
  RX' to always drop XDP multi-buff frames for AF_XDP mode since it not
  yet supported there.
- Introduce patch 'net: stmmac: drop multi-buffer frames in XDP mode' to
  fix pending bugs due to missing XDP multi-buffer support before patch
  'net: stmmac: rework stmmac_rx to support XDP rx multi-buff'
- Link to v5: https://lore.kernel.org/r/20261009-stmmac-rx-mb-v5-0-c38fa4eaa138@oss.qualcomm.com

Changes in v5:
- Fix possible read after bound issue in patch 1/3.
- Do not allow parsing non-linear XDP buffers if the program loaded does
  not support frags.
- Add patch 3/3 to remove MTU constraint for XDP prog.
- Link to v4: https://lore.kernel.org/r/20261006-stmmac-rx-mb-v4-0-efa4ca974e3d@oss.qualcomm.com

Changes in v4:
- Reset in_progress flag when the packet is fully consumed.
- Advetise NETDEV_XDP_ACT_RX_SG capability.
- Link to v3: https://lore.kernel.org/r/20261004-stmmac-rx-mb-v3-0-50fa171af9ec@oss.qualcomm.com

Changes in v3:
- Return secondary page in case of error.
- Introduce stmmac_xdp_shrink_tail() to remove the ethernet FCS.
- Add patch 'net: stmmac: take ownership of saved RX state at poll
  entry' from James.
- Link to v2: https://lore.kernel.org/r/20260921-stmmac-rx-mb-v2-1-6e826e1ff306@oss.qualcomm.com

Changes in v2:
- Rely on xdp_buff_add_frag() to create xdp fragments
- Fix bugs in rx_q state recording
- Fix the corner case where we receive more than MAX_SKB_FRAGS fragments
- Cosmetics
- Link to v1: https://lore.kernel.org/r/20260918-stmmac-rx-mb-v1-1-0b4517d404af@oss.qualcomm.com

---
Lorenzo Bianconi (4):
      net: stmmac: remove software VLAN tag stripping
      net: xdp: add xdp_buff_shrink_tail() helper
      net: xdp: add __xdp_return_buff() helper
      net: stmmac: rework stmmac_rx to support XDP rx multi-buff

Maxime Chevallier (1):
      net: stmmac: selftests: Prevent RXC from being disabled in LPI

 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |  15 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 324 +++++++++------------
 .../net/ethernet/stmicro/stmmac/stmmac_selftests.c |   2 +
 include/net/xdp.h                                  |  10 +-
 net/core/filter.c                                  |  80 +----
 net/core/xdp.c                                     |  98 ++++++-
 6 files changed, 264 insertions(+), 265 deletions(-)
---
base-commit: f1c42c4dd54f1c80f9f0398af73185b2c08fb691
change-id: 20260918-stmmac-rx-mb-16469a2714ea

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>


