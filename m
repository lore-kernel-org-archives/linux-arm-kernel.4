Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F6E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 19:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T8fMqTQz;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jyyPfeex;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cPsTO2gU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DKQ5+9hnnsoPej6oz0LhKVDyGYf9scAHRWsYwsYORCY=; b=T8fMqTQzGsil2D
	L9LXxU68uWgs5pwKbzfk0VbDOcfX/KjlSGsura52fP+xTdT5sdVi8ylZ67chI/Ew3HH691U425gJo
	C5kQq2MJIk+TwpzrMHlDna1lwRaLkENSqK6n+jFruVanzbTKQiXT0ZE9QYgCVI7yvfpSLmSMH355g
	pDRr4vCpQQb+KcAcPI3q4I9+k1Z74Dsfa7gaixm7YOAKEAlQrSTdhwNnZ71wLrJ1uoa0hLj283CE6
	FKmw7msIlrliz3QNaixtfJURnhAQca/bRA5nIP1KN2i7fdIZB7oDw39TFiiKPRnwdvBZy8r/0oamT
	swv0qG5ltt8VrGKMbgrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbN4v-0000000D36M-1TPf;
	Wed, 09 Dec 2026 19:11:49 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbN4s-0000000D360-0gJx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 19:11:47 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FspIq3042978
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 19:11:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DKQ5+9hnnsoPej6oz0LhKVDyGYf9scAHRWsYwsYORCY=; b=jyyPfeexAdulC2FF
	t+UArB/OYYFHUfQwdIDxE3pI+xZbVx8G2j0Kh621yb4U98sfOknJC68zqS4um5RF
	KE5zNMbG36PG1cbhbgqHOPQuP5WNy5pakNHml2/u7kfVjJMVel6WVZ6AosaL1BvS
	CkjJJD0c8F98mLhCQ2Y3NaN+cHkjFTq8lV8Bd0un5IGQleNw1R8uBfiWlZl97nN1
	pSN77G3aqDS+BL2tO3FW7swHgQaeu4XfWHx6fchl8EAQ8tvYPl3dYhHXLJ0vTGro
	4W5bkU7p2Vvpv/lmwgsC/yTXXOlnQxPCo165WPJkfgnXSimGgDFJ5NmVEdW9hedg
	ECx3sg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amk3yh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 19:11:44 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5ebd4f4so2894689c88.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 11:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796843504; x=1797448304; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DKQ5+9hnnsoPej6oz0LhKVDyGYf9scAHRWsYwsYORCY=;
        b=cPsTO2gURwg/pDgTG+KSDNRdlDLSrGJK8zgSy16Oi3L3Gcn1Ol9/xn9OeRZP9Cbp3T
         5MKTIvaTCrw6vkYOcvW5idUHgYhsfL8Hz4+f5g33qAxGC0ZkYAfxzRFIO8Lu3xuRzHeU
         AXbbXGmKyzJs/yYU/h0lndzCF7EtzK2JwEa9iubKH8ShsnDauo2u7TrdMfdZHuUN0whx
         WQIoGKGaK4yRz53/SUbh0jZiJQbYYfKiFycqb3X6En9sBPuU2mPaXd5yZPcEk34SWYMr
         zfnsmbc4TIdW9SYltlSFPWbjvjEvW9/jEAelkjff/pgF0TdEkLhk3MzAki6Mo2DIpnVj
         k8TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843504; x=1797448304;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DKQ5+9hnnsoPej6oz0LhKVDyGYf9scAHRWsYwsYORCY=;
        b=qrvdpmcD2ryDi1c+JbJ8DVXd6OpabnNj0nQFD6BJb9DFUUssXiVKwqmEFdbTRYoU+t
         3gvESPbqYTXlg/Z8rXDS1MXGsoiLIepSAOcPNwgJYzhXPkI+lzZ7FdlXmuXxtV5gTURu
         uEtpqAkq6eOUXnqPOFLlMXiJoZmvrGKAdLupzHs0CPJdvuzNL0fYjmwCs8u6aQukmQIg
         969GrwqAj83JQKtJJSOMlNmk6ZlaUvz6w9A7+ZnpqU3F/VUH0Ez8Uwo7Zz+zv+5Nvjz8
         7Zj1UVxSb7z5iO3WGgu5HOz8NdU9cETAU06FKDg1p0/cJ9tyN/5wadmKKHmg7vIpZadJ
         l//w==
X-Forwarded-Encrypted: i=1; AL+hErF5vdHo34R+R8ZUrsK80NEXcWTTXoNe/x0tyynlpLPPI14sVBH3ep8LqEwZfDyrZyPBoezKf6GSGj6GCA+bntau@lists.infradead.org
X-Gm-Message-State: APuU4Z80v1cFjR5fkGEoMS501es9fr7msHNuK7cAeDe/7pHE8wy0OhNq
	KjrYQ+rou01sssE7wxGbOiKIwXKHNpNG2sm3OXtEp+SaXaEsX4dNgRYP6LEN5PWPoDWdD/FN1m9
	SzlvteM6dGPule3ppV/r+XfKsmPMuKJ7HQxt0OF6I5x2YcocDhsgjOTs9TtO7IS/6NQBUjG0qL6
	EY1Q==
X-Gm-Gg: AZFdTZeQFgKeaypEwuQHPYXKgGLL/VMOeLBxqyxMHVVTs1htxVdczdVqYCBjbkivchf
	kB0u+1CYMTEb9cpKrR7yDnlx0fgVuDEPqB1pcRKbZyF/vkyzmZCE5PZJv+prw6Kzalsb/ewXTa4
	aMb3SAPp7EGnfi0vyvPD4MlttqzqA0HRgXB69Hqb0fITArUe9lsJJAg6+bmCNUdRfKGjPODDFjA
	R7wqChOUSiRrGDt/ZLMCnXNi8U/K6KWK+W8WAC7NJGDhmHxxHCB5gyHELiF9CK29HQCVUftOmK5
	9xI8ax7i0C+yT8uXqwJ13cf25+OOSzMmCxxSXcVaisOZ/EDCLeofeqWq3X5u20CD8JG0xBjWL9W
	giVNP9EXLfH8ovAt+wUtJuKPy48xBaZRQmTxPWtiqVJXAodDxyZQA+pZL591s5SRzOodwIeORXT
	2ipITT0+qigcs=
X-Received: by 2002:a05:7022:b1e2:10b0:141:5281:8a41 with SMTP id a92af1059eb24-1b5fe8139c4mr2724953c88.9.1796843503812;
        Wed, 09 Dec 2026 11:11:43 -0800 (PST)
X-Received: by 2002:a05:7022:b1e2:10b0:141:5281:8a41 with SMTP id a92af1059eb24-1b5fe8139c4mr2724911c88.9.1796843503142;
        Wed, 09 Dec 2026 11:11:43 -0800 (PST)
Received: from [192.168.1.148] ([68.248.129.193])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6a2b5bsm9689780c88.12.2026.12.09.11.11.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 11:11:42 -0800 (PST)
Message-ID: <340705ac-78c0-45f8-9aed-515bb0eddd86@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:11:41 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: stmmac: xgmac: fix RX split header length on
 multi-descriptor frames
From: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>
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
 <918490e9-21cb-4ca1-88cc-f9e1507d920c@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <918490e9-21cb-4ca1-88cc-f9e1507d920c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: V-DBb_rpv5_RvarcHIeRuj3JVzTDY4EN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfXy/9KV6RTPj29
 dRdUfI8AsEiPENz9q09SCfNJX/ro6QMdZsBqRLEvvotNUI5pRFMhzfga5K0BEuGiSmVzNCAdEKW
 GmLVkvS306vrtPuUG36v4RscBOG2oBDA06bhHc68n2Oizc4q2NEu5QFYqnqm3juIx2B/3qRFhA4
 0mMYn5T3lDepaw9QynFD5QWWaM6u6fLzMhTaqKETXTiJk4VS5MEZB2GyWASNURFfPFUsO8oj8II
 g4KIA/ytIrVPBwE7mJlmeO/FaqwuST7NIKt1QfMu68D4NTg15Hcv7pFGhAcStygNsT51w85Mxmx
 7w8+7W6sRxAj8+tTxPHTR1CQfO28SSuv4QlkJuAft6MUaM4ZBGMkpNYHfacaVi7xRH0zG0fXH4B
 OvRD2p0oZPTpGOyS13WcgjS7npWigo8CFWlmYa8bu5DzV2RqvvwG9U9t8P786YaJl1tDF1x8yCK
 EBJhvT+iy5OWgYRejvQ==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b19a7f0 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=djYDpCgIitZxdph7ACYjJA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=JL5vLYDMviJG9gMARocA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: V-DBb_rpv5_RvarcHIeRuj3JVzTDY4EN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfX5Y3WhynV3DG/
 DK2SQSVEdI75b/K6nsfONmn5UHVzY3eMd2swD1l78ZeFIhaJAKTRJWaHN9M1/TCqfzK16Ze6tYA
 NjCb660m7ezO6f2BqzryNxQCpRtiYKU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090072
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_111146_212565_F2F99286 
X-CRM114-Status: GOOD (  24.44  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

|On 11/30/2026 12:33 PM, Sagar Cheluvegowda wrote:|

>> A stale read-format des2 is a page-aligned DMA address, so it gives HL=0.
>> That leaves the question of what the hardware writes to HL for frames it
>> does not split. Does the databook guarantee that HL is either zero or
>> accurate in that case?
>>
>>>  		*len = le32_to_cpu(p->des2) & XGMAC_RDES2_HL;
>>>  }
> Yes. The databook description of the RDES2 HL field says: "This field
> contains the length of the header of the packet split by the MAC [...]
> If header length is zero, it implies that the MAC did not identify and
> split the header and both Buffer 1 and Buffer 2 are used for storing
> the packet". So HL is only non-zero for a packet the MAC actually split,
> and then it is the length of the header written to buffer 1.
> For the two examples:
> - Non-IP packets are not split with the L3/L4 split mode used today
>   (table "Header Payload Split Support Depending on the Packet Type":
>   "The DMA does not split the header and payload").
> - For headers larger than the buffer, the SPH bit description in
>   DMA_CH(#i)_Control says: "If the header length exceeds the receive
>   buffer size, the DMA does not split the header and payload".
> In both cases HL is 0 and buffer 1 is counted as dma_buf_sz, as before.
> Commit 96147375d49f added the L34T check because on a single-descriptor
> non-IP frame RDES2[1:0] holds the AVTDP/AVTCP bits and not HL[1:0]. This
> patch keeps that check for FD=1/LD=1. For FD=1/LD=0, the "Header Length
> Availability in RDES2" table says HL is in RDES2[9:0], and L34T is not
> valid on that descriptor, so it can't be used as the condition there.
>
>> [Severity: High]
>>
>> This is a pre-existing issue, but is this des2 read ordered against the
>> OWN check in stmmac_rx()?
>>
> This is pre-existing and independent of this patch, which does not
> change the descriptor read ordering.
>

Hi,

I replied to the AI review above on Nov 30. The first point is
answered from the databook, and the second one is pre-existing and
independent of this fix. Is anything else needed from my side for
this to be applied to net?

Thanks,
Sagar


