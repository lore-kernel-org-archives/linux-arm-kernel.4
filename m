Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1148606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 20:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=42e/93hu;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WwBRG/x4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DFzlfThs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nElaHhMznIlfBeFquhH7de6mzRiNPl1JSs6o8aaUC8k=; b=42e/93huFtKRTD
	4yudnnTV/hGhlJYKg+h9XahxdSQ0bTyOVLNwiHAW9Z5TZFCzSLpwXjwfaFBFXZi1uj2KKg+Xz8rMJ
	tw7ZXyb1VliVNa3P3UoaHgjPmL07qZRJC8zYPDPOsxHrL9y6aQNM5FMzW6zA7HwdAPhDvy4a1qcT0
	cEL5U2pDYzQZjvH/XniEYi7+uO2FhYDSmY5JlBTp0+rMW/xtxZNkySln2OcoyZ+B8ptsjmCunV5ri
	rAuwPfWefWKTlbBuDvCNGCqA4nasL6XRtsfUqasIcFJ34o9hhIRR0KEKjOSMogj+88VZ1IuhVFh7f
	xg1OQAwvSJxmIRUfm+LQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY841-00000005o03-1bKM;
	Mon, 30 Nov 2026 20:33:29 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY83y-00000005nzg-3NK1
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 20:33:28 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQ9T43326881
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 20:33:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nElaHhMznIlfBeFquhH7de6mzRiNPl1JSs6o8aaUC8k=; b=WwBRG/x46EmnwKTu
	9/RP/5AT5+H+2Th8Porafpi4BFBQ88UjPSYS2PJHrmys3phkoQzRw5XvA5u/F5IO
	F+vjbxtuNjBy+YP40+r+v+rdkwptIsLdxXSF/nDMeENn2YLuAd2IpOi/nfv3K9+H
	C6l7NRyuWrmB+uO5rtOdj2pzHQFtAAN7wJxi+t4s29gpGdVqKx1ER3ano7XwBg+x
	S8Irfu6iXSuIjiuo5ZdAlg/BmQ+vpzOd58QyA6kSVz6d6tJn7kNOQKDFnu2kLX3i
	gf9w3vdAdDMxLZ70JnwODeRuFhnCwNPrMwJHhOfbwgeTkkX8Yz60fa7p4w/nvvBJ
	vWahEg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793jh9w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 20:33:23 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b56c696405so2351171c88.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 12:33:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796070803; x=1796675603; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nElaHhMznIlfBeFquhH7de6mzRiNPl1JSs6o8aaUC8k=;
        b=DFzlfThs1/hJFXcqA8WFJaxWSZ1i9xivvWqYb4cRNkJz08ik4bV9lqC8/4q+gYeqsW
         XyyczVOG1TWO9mT6Q9QTPSjLitkuQDPxFRJZuv9Awn/dfEZAEWUMiw+X+JJs9i+aoOuH
         wy14sCfc7E3CisqaTTWdUhsH26M5c3qoL/WMWKr7aZK3CHJeziuK6wwQb4IcgCRtXKCo
         zlSRGcQKATWU8BTT2mH+pBEI5CRFJv75TQXgVpPMBp1vGT5b24qji27+HXzLbomZ5L3p
         9uIkZN7p79r3fpxe6+CpUIfzFNMSZj+yocWTZ0jm8irdo5FaLFwRVUSr+2tzuJxCMi0z
         0Vtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796070803; x=1796675603;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nElaHhMznIlfBeFquhH7de6mzRiNPl1JSs6o8aaUC8k=;
        b=BZ5PefvshjCr7OaklnxAC0tnuyWyCTmfzRpe1zJR4z4rqn/CD+pdSWYijr+8bzmn9s
         hV0qYBTrRV3ewTdIk5dVaY2LkARstybHg+WiMxYb5E+qSUZ5AOXOunH2zJ6VLGGkyUa/
         kZPFt3WB+mUbo3FSc1Ki2VQu1iN1rWkrhJEB1ginLySa45Q/LsAvlSPpXkiK+jlFHRUz
         153wqbCheoRTb5VeIP6rJnIUVLvG/oAE+vqVJCzCVPxAsNaexDl1Tkd2vIOQDOG29cRI
         raa1sefizfL2sSdC4LxmrV0QQ8hClm0Ts4CUO64e/GetwTnomRMrhERU0d9V/7whbFys
         w9Xw==
X-Forwarded-Encrypted: i=1; AL+hErGZzRYh1r6piFgYiSM5qIW57bf7tvNVLFu+cXkuZUwLbFdEVVAfUVZBlrzDRRgiIbD4F4+9NcJ8Fl+lhJ8hVeHO@lists.infradead.org
X-Gm-Message-State: APuU4Z/pPOUv4UG0MCdmk9yKPVFtk76p3OIkL2uMTbdShy8sIktlTCOn
	9lL1mhs1mBj+mYHqlpIbD8UUUNIFHvoSZarh6XPEpPRkABcyAnQG85Jvboz4x1J94X4gwuWUP//
	6nHS4gb22/Y/XKsBC/s2I886cDryQbDGTcJxMtiHLoAL4aXyJSUSsKubQpbMAUDj0D6OGbTdm2U
	M3PA==
X-Gm-Gg: AZFdTZenf+BpOVO3JZrPpFBgmegDksvx0IJtly6lEt1W6KRuBqlTJ7vCql+EI4tP4kd
	q1vU5/yC8FkfSyAkyaFGkNq+sEiDugdQSv4YHpZag/Vo3qU1N+oHUj3hLjN4B1TWsFjLfoh3nwf
	b/QAOdM3mID+rve9r6M7d6FvtvvhrQqcN72CoX/BFloGnsmK+Ya7FXPFqaIJ02z/1BJE00YfKZO
	saAnZ0ynBzV9Mu+7JgMCE8cwy6fkV8bNs7a53FzGPiGx5cs0jk5zWzszN/AGdNDz0JTVc7dc7X2
	qgtCsOPS38z/p/lSZtvGvQHaWNbPheLObFPt/ZxK8VZci2PaCGfQrOrVcTLa5NvQdyBWqFnYYuF
	e2W2o7Qkliz4sFoD3OtiUzij5aMrt7/+moxWg9dhWSWS4v/O2k/G42Z3VyHzbWv49f0TbuC+Dq+
	32Yznnl0ySw2dkGpO3gEQeOrATT12zfncgFwR8tA==
X-Received: by 2002:a05:7022:3c07:b0:1b3:a22c:7f37 with SMTP id a92af1059eb24-1b556922d5emr28946752c88.39.1796070802282;
        Mon, 30 Nov 2026 12:33:22 -0800 (PST)
X-Received: by 2002:a05:7022:3c07:b0:1b3:a22c:7f37 with SMTP id a92af1059eb24-1b556922d5emr28946716c88.39.1796070801487;
        Mon, 30 Nov 2026 12:33:21 -0800 (PST)
Received: from [10.71.45.247] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm94034365c88.6.2026.11.30.12.33.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 12:33:21 -0800 (PST)
Message-ID: <918490e9-21cb-4ca1-88cc-f9e1507d920c@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:33:19 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: stmmac: xgmac: fix RX split header length on
 multi-descriptor frames
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
        Jose.Abreu@synopsys.com, netdev@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, abhishek.chauhan@oss.qualcomm.com,
        sarosh.hasan@oss.qualcomm.com
References: <20261125192531.1940982-1-sagar.cheluvegowda@oss.qualcomm.com>
 <179572118090.3135.17761933543011019663@kernel.org>
Content-Language: en-US
From: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>
In-Reply-To: <179572118090.3135.17761933543011019663@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfX9NzyCpXDtkN5
 p7S3Z/TKObMPJz/n9qMqvJWFkrUd7q3mX/DFefNXkLnxHcdJXmiIW5tGsbRh8HoP9+BPbJH/sG7
 +1C0bpMA9Kvt1njdApn9q3tc0hyOuek=
X-Proofpoint-ORIG-GUID: VZTRPLvC80iR5wwty-u7920ZsFGxGPOh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfX0BA+TGZhg9Ke
 WQ3BJ5/4nHbteVPwhh+DFixQgpWYqFfo36sog43tlrRjOnyUXmPZwLkbfbeg2R9QNyqkJolmnXR
 SpmFVthxzAnVQMHCX708JfBSnSQ4mpZmr9ld0FLvfbBH+hQXcPxZe+Z9vXvlTSxQeoFOUHV4aFo
 JvWVi5JJRB726bhidD9Ru3C2TTUAHN6Q/pTDQjSiaIYgyPVNb8Fw91oqJpepGTlu/kW2X2OmYle
 1GC841GqlajzY56St+afuw2FOxFTsmOjLmtarJgjq7nevWlE3ECJ9zkUzO8hFFRWFFsXJKeKY8o
 zn/mo1iCUblayOz3PZBzR1qp9Hxo7IvJ6VKqKeGP3zd7R1YV0BX472hy+kb2O3T9aQVkInDh11S
 ODNI6P03sCjWbIUwAsn9wcCLWoavgM9ddyq1tOhOJwtirjMfH2+aSNUtbcn5N/sJnd6B13vQ8aH
 voy8woltM+iG2JEYrFA==
X-Proofpoint-GUID: VZTRPLvC80iR5wwty-u7920ZsFGxGPOh
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0ddd93 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=jICAXkmuo7qv66S7xwAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1011 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300081
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_123327_023065_C04CC700 
X-CRM114-Status: GOOD (  36.89  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> [Severity: Medium]
>
> Can this trust HL for frames the MAC did not actually split?
>
> Commit 96147375d49f added the L34T gate on purpose. Its message says
> "Split Header length is only available when L34T ...". After this change,
> every FD=1/LD=0 descriptor uses RDES2.HL no matter what L34T says.
>
> Suppose the XGMAC writes a non-zero HL on the first descriptor of a
> multi-descriptor frame it did not split, and that HL is smaller than what
> buffer 1 really holds. Examples are a large non-IP frame, or a frame whose
> headers exceed HDSMS. GPSL=16368 accepts both. stmmac_rx_buf1_len() then
> returns hlen without any check:
>
>     if (priv->sph_active && hlen) {
>         priv->xstats.rx_split_hdr_pkt_n++;
>         return hlen;
>     }
>
> Later descriptors count buf1 as 0 and buf2 as dma_buf_sz, so the running
> len ends up too low. On the last descriptor, stmmac_rx_buf2_len() has a
> floor but no dma_buf_sz cap:
>
>     return plen > len ? plen - len : 0;
>
> stmmac_rx() then uses that value directly:
>
>     dma_sync_single_for_cpu(priv->device, buf->sec_addr,
>                             buf2_len, dma_dir);
>     skb_add_rx_frag(skb, skb_shinfo(skb)->nr_frags,
>                     buf->sec_page, 0, buf2_len,
>                     priv->dma_conf.dma_buf_sz);
>
> Could buf2_len then be larger than what the DMA wrote into sec_page? That
> would put stale page_pool bytes into the skb. When dma_buf_sz is close to
> the page size, it would read past the end of the page.
>
> Before this patch, the FD && !LD case was mostly gated off by L34T. It
> fell back to counting buffer 1 as a full dma_buf_sz, which under-counts
> but never over-reads.
>
> A stale read-format des2 is a page-aligned DMA address, so it gives HL=0.
> That leaves the question of what the hardware writes to HL for frames it
> does not split. Does the databook guarantee that HL is either zero or
> accurate in that case?
>
>>  		*len = le32_to_cpu(p->des2) & XGMAC_RDES2_HL;
>>  }

Yes. The databook description of the RDES2 HL field says: "This field
contains the length of the header of the packet split by the MAC [...]
If header length is zero, it implies that the MAC did not identify and
split the header and both Buffer 1 and Buffer 2 are used for storing
the packet". So HL is only non-zero for a packet the MAC actually split,
and then it is the length of the header written to buffer 1.
For the two examples:
- Non-IP packets are not split with the L3/L4 split mode used today
  (table "Header Payload Split Support Depending on the Packet Type":
  "The DMA does not split the header and payload").
- For headers larger than the buffer, the SPH bit description in
  DMA_CH(#i)_Control says: "If the header length exceeds the receive
  buffer size, the DMA does not split the header and payload".
In both cases HL is 0 and buffer 1 is counted as dma_buf_sz, as before.
Commit 96147375d49f added the L34T check because on a single-descriptor
non-IP frame RDES2[1:0] holds the AVTDP/AVTCP bits and not HL[1:0]. This
patch keeps that check for FD=1/LD=1. For FD=1/LD=0, the "Header Length
Availability in RDES2" table says HL is in RDES2[9:0], and L34T is not
valid on that descriptor, so it can't be used as the condition there.

> [Severity: High]
>
> This is a pre-existing issue, but is this des2 read ordered against the
> OWN check in stmmac_rx()?
>
> In stmmac_rx(), the only dma_rmb() after the OWN check is behind
> extend_desc:
>
>     status = stmmac_rx_status(priv, &priv->xstats, p);
>     /* check if managed by the DMA otherwise go ahead */
>     if (unlikely(status & dma_own))
>         break;
>     ...
>     if (priv->extend_desc) {
>         /* Read the extended status after the own bit */
>         dma_rmb();
>
> extend_desc is only set in stmmac_dwmac1_quirks(), for dwmac1 enhanced
> descriptors, so XGMAC and GMAC4 never get this barrier. stmmac_rx_zc()
> has the same gap.
>
> On weakly ordered CPUs such as arm64, the des2 load in
> stmmac_rx()->stmmac_rx_buf1_len()->dwxgmac2_get_rx_header_len() can be
> satisfied before the des3 load that saw OWN clear. In that case des2
> still holds the read-format value written by stmmac_rx_refill() through
> dwxgmac2_set_sec_addr(). That value is a page-aligned address, so HL
> reads as 0.
>
> On an FD && !LD descriptor, this gives the same buf1_len = dma_buf_sz
> misaccounting that this patch fixes. On a single-descriptor split frame,
> buf2_len becomes 0. The skb then carries the header plus stale buffer 1
> bytes instead of the payload in buffer 2, and the frame is still marked
> CHECKSUM_UNNECESSARY. The RSS hash (des1) and VLAN (des0) reads have the
> same exposure.
>
> Documentation/memory-barriers.txt calls for dma_rmb() after checking the
> descriptor ownership bit and before reading the other fields. Should
> there be an unconditional dma_rmb() after the OWN check for these cores?

This is pre-existing and independent of this patch, which does not
change the descriptor read ordering.

Regards,
Sagar


