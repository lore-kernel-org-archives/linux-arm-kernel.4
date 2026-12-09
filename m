Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C975606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FaN6PhR+;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QVUXS6ZB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6MmxzW1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NoBecSJAJN0Qt+h5779okSM9urkh0oLw2q+SNQLLz0s=; b=FaN6PhR+LqF08T
	/OQrCp4XMpFdcsSVGU+D8v/y7zmUQ/EwpN0+yt2ZRoKwj56mrMdsTvcEWhE1vvqHV97mUPlgj/T2k
	T3kfMhAACEJIojs45VnuwT+C3PHJx2GtE4T+I8ZGiSYxhF2EfkVw7XBgxWbd09Qrd1PkFt72x1aN3
	BaDQ5VW7sk91eFJz/qiYH6MJlKz0wAEJtqa0Uq5Oe7ELPc4B8RUX7u1N/kk8WKmOCYoMwL6S1VCDl
	RWf0jX+EKSWYhhJ9ZuqbBKjYnWK/6rYv6atZ2KyjsgazgwmiZdr80wzEP/e1SczFfbcDergIHKHEp
	faj1x/WRIi/NyLFnfrhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE5o-0000000BPdh-1foP;
	Wed, 09 Dec 2026 09:36:08 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE5h-0000000BPbj-1KV4
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 09:36:07 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aGbV1467424
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 09:36:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NoBecSJAJN0Qt+h5779okSM9urkh0oLw2q+SNQLLz0s=; b=QVUXS6ZBue8Sx145
	kunemYUdnNkuyHnNLgdBRe4Cos7NdoWq6gWCQUnJWfr86LOEmzB44DVU8eXTNu+h
	1a6gANM6U8wG8m2OFfEoob0C2GXWwiV9RpmJi1l3u0RAJeAHerg/AeWxuxQgnxoP
	yacuX11vejGl7JZQyTlz659S2df6GDcNkxWfn6TTLhE7Q5um7WFbPB1Vj1KD9tvK
	F8bYGgNI9Ylx3iOfi1AvTM505auszkrKXJ/h1cfK1S0TIjZphf0WgFpAIFbKf/hj
	sSbRhuz891CPDpyVsGdViI2An7Z/M0VlLoCkRrdhP+Hm9dpuBkdbVNfRZ0UALiCU
	nT7wBg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jereraqbb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 09:36:00 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f1f1f2ecfso21094185a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 01:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808960; x=1797413760; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NoBecSJAJN0Qt+h5779okSM9urkh0oLw2q+SNQLLz0s=;
        b=J6MmxzW1bNQ+C7a78qzvNlQbcVIctBcmmZArpp4X/1NFRPD0cpo65iK2EjzCbomvAm
         JrTpKyzsJlMa4RbNt6cNiIR1T+FBPdNJvUrSLRR+LucAXeFoHyBQMh0kRv0rcMruqT/O
         wrVXTjHY8OkSiH7B/Rdr4HscMUZeFo2q6mrNRMTpm+KptdqIDVGS8LqgBtlYQClPJQmL
         JBRWFAk50ZGLHdWrFXWJaQJMQYjLRXbJqvmc3CtCouOmFsMllSKJBMO4eoLcAInPxA48
         901NwOq3K8dEkSWsU68TFK3m4JOgoYteecVwIp4PCarwcu+D2wVQIk+OTAZ1i0ul9c5F
         ubfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808960; x=1797413760;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NoBecSJAJN0Qt+h5779okSM9urkh0oLw2q+SNQLLz0s=;
        b=xQhcf1SpEjn9s5G0qAXHe82pebZuwdwADD9C7OLymo9pc2SG6TogSzl1hqNurlNNoy
         fsJdtihtJow+i+9WQ8nqA6/2RQ7Oqh/f+VUPrHF84pc2FoXCp6XV0hHMDZ3CaWRdOl6K
         k59SrbDF7gGQ9kZxPItyXfjRBbMCr7cWwKGyhRxyIGYp3Zp/zBMcnTpLey3W84Sr7IUz
         4+q/mFZxgXqBGJc/nIeNtO1N9J6UGFFqlw7P3CEeV9d41Mor8pKtVQblIPp6AaX4RSC5
         igniqCM0nqA4RBa36chwyOtm8Vt1RzUtbVvBIOd2bmMpfa7/98Lj76LVi0Tq74qmLNK5
         SKWg==
X-Forwarded-Encrypted: i=1; AL+hErFUkcYxhNqd+5mSq79We1HMyPOyI7ZruCjkcg9BYIykbA+b6hubPW+fM/7G6L3q3VeFvpja0EPZXMdu1fF9+sHt@lists.infradead.org
X-Gm-Message-State: APuU4Z9498Q2A1unc/bEozgxZ2Ma+UBSSyVcyOJeIYRRRYTiu2ycEmIs
	1nnhv/OZnttZDyHuT5rICacE3EKGumyix0cL2qtoWoaP4WxXYl5WqUU1IeGfL0XFViuuRfW2R7c
	ex7OpD6NCrbTv0P/K4/XwA4WC+bjhynZ6EcBN8prJsxe97GcgtnD9X3UsJx2UFBfLiXc0bNa9em
	tOtg==
X-Gm-Gg: AZFdTZeBO7Z0zvTvDaZA9UHNfqYOhcVJIcdS+QCKbVxGcc0SEGlu0jfhL7ECYg6AfpR
	tgGiZgHtfWvRf6Xd5WNV5+y1MGFsdUuw9hi/IBJY1DDTs52FIazm4i2/5v5yTK3X4sfXUoEDxuP
	mLq1IuMCc8uDHMs32kwqPC3vS68vrYL71eywl8/b7zZaGSD9btM4EiAiMH+yPxc2TLQK8aBpToq
	5Dr44JHWi5FcNZ5XjvGsS0FskBr2DcYe009njfuCWsfFU4kF+Nn43s66hkSgmdV2B4O6AMQ4sd6
	aFCoAcAYcoNyS21BsGlfiHy/8EEOyg3SeSdZ+lcxMT+VlpbMyUK6VlhnK+GRPjJhOdnQxKa2Ptl
	XSXP8LY2Ko9tzQg4IhwzT6olS8pbu5jhHcdeC62nCYrfWr8UGg9Ab/rYTKzDuKrBLqrAuqg==
X-Received: by 2002:a05:620a:241c:20b0:949:7642:6de7 with SMTP id af79cd13be357-94ac9340c0bmr97229385a.2.1796808959771;
        Wed, 09 Dec 2026 01:35:59 -0800 (PST)
X-Received: by 2002:a05:620a:241c:20b0:949:7642:6de7 with SMTP id af79cd13be357-94ac9340c0bmr97225785a.2.1796808959313;
        Wed, 09 Dec 2026 01:35:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665c58fsm518956a12.22.2026.12.09.01.35.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:35:57 -0800 (PST)
Message-ID: <a16ecc1d-5b95-4f29-b173-ada503c22b60@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:35:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 12/14] thunderbolt: Increase the lane adapter link-up
 timeout value
To: Chunfeng Yun <chunfeng.yun@mediatek.com>,
        Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>, Sven Peter <sven@kernel.org>,
        Yehezkel Bernat <YehezkelShB@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-13-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-13-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfXz4Qb+AOB1QZk
 qTgebEon/O6k2dKrmU2ecKPK5WjScSMtMQ/+WQHpwwfMUzN8n/2PZv1YmXw993aGWNTk2sT046z
 4uLMTZI1YQdnurloxz4smZVSHtbfzyhkjq3ebVitjt+PnSvvq9rTjyEDcW2WzQ0Aenm1Z4rtDX1
 cuM8UGY2QXyNKXP/RqxtjknGGdJ47gTzOGFrr+TjkiOvEcrb+drMoDX/oJ84r+EQy0CMj2/C8U7
 82DNsJsDepfYNcRZpREdFT4Wu44aGqeBlJT2O/i2kiObeSnIkDzwMhZ/nxWSBHh4WIZa+2LNwt9
 A8GMh+lH3OLAmTJ1OdyJqHVdwSVx2sGh1eN6eNwCzs6DHgmQ07PA04FFzYnqgGVDu5PJ9uAuvtP
 cgcIVcVAu/RjC1MYNOeI736bLkF0snSg85xUBz4v25UGDnKkO3GM9al8+rHyf4Sq4vyEDilGcqD
 csvsA/vYC/J+iqW/hXQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX3iqyCqnzvXqU
 VC5gS7oUusg4l4G+8E9CZC5nQwVBGwzzccSumGmQhjfjVXnSEpqpL4VOjmwkVUVF236X1aLMKGr
 2NAYC4LVlPUg3Z0wHA0dc6Lf9JxJZlg=
X-Proofpoint-ORIG-GUID: fPF7nwlsRcHtxy_8HXJgkU5tbEylQUf9
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b192100 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=mpaa-ttXAAAA:8 a=EUspDBNiAAAA:8 a=s7ejEvQg8AGIjrOnqhAA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: fPF7nwlsRcHtxy_8HXJgkU5tbEylQUf9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090035
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_013606_130238_A03BE269 
X-CRM114-Status: GOOD (  13.25  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> when plug into a USB3 device into USB4 hub's downstream facing port
> to trigger USB4 driver wakeup, encounter the lane link up timeout
> issue, then cause USB3 hub disconnect:
> 
> thunderbolt NVDA8100:00: 0:1: failed to reach state TB_PORT_UP. Ignoring port...
> thunderbolt NVDA8100:00: 0:1: lost during suspend, disconnecting
> thunderbolt NVDA8100:00: 0:4 <-> 1:16 (USB3): deactivating
> thunderbolt NVDA8100:00: deactivating USB3 Down path from 0:4 to 1:16
> thunderbolt NVDA8100:00: deactivating USB3 Up path from 1:16 to 0:4
> thunderbolt NVDA8100:00: 0: TMU: mode change off -> bi-directional, HiFi requested
> thunderbolt NVDA8100:00: 0: TMU: mode set to: bi-directional, HiFi
> thunderbolt NVDA8100:00: 0:5: DP IN resource available after hotplug
> thunderbolt NVDA8100:00: looking for DP IN <-> DP OUT pairs:
> ...
> thunderbolt 0-0:1.1: retimer disconnected
> thunderbolt 0-1:1.1: retimer disconnected
> thunderbolt 0-1: device disconnected
> usb 2-1: USB disconnect, device number 5
> 
> Completes link training at ~1.48s (with two retimer) and transitions
> to TB_PORT_UP after change the timeout to 2s;
> 
> In the USB4 spec, Phase 5 (Link Equalization) alone is allowed up to
> 1000 ms. When add tPhase2~4 (200 ms), and retimer transaction delays
> (tCmdResponse = 50 ms), the physical link is allowed by spec to take
> 1200 ms to 1500 ms+ to complete initialization.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

