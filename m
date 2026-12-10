Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91C0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 22:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q8LIlfni;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=efTZxwdH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K5YHtYBE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=j/+Rq4QyhhFCzAUB2BpPrZqNZYPNqShWzcMLIuZ2Wfs=; b=Q8LIlfni+DUElS
	mLcwU/FwhsJgTODa4w/QkOUv5HxAxreiZY3/l3Py1zoGGG4vE4Qr4KlLLN9DwXDN/4HIjJeCuVMqn
	CjIaExpjXTsPqiIcUWF199M4VqrliDCxEgHFCcyFfm8XBIkCBu8MuwWZvbRbWc9xyeNa517tOWQdZ
	1ebEuTmd8+z2CF5ypx75DpFYtZ3ZOzGFF9hFch1Kg821Y1okXp2Bh2+08XgBQtDGp9Q/RkWHCa4h/
	eGIBQ4khftyu+0VuzsNB8cg2Yw8RxxBAor4X5VPm6OllDtBgthK1pCGVq/wOs4zMU66g71nyYc2fG
	vJr8rlY+ckR3tVezkvqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbmqg-0000000GnhE-2mhQ;
	Thu, 10 Dec 2026 22:42:50 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbmqe-0000000Gngn-1ijt
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 22:42:49 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAIVVAU1282407
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 22:42:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j/+Rq4QyhhFCzAUB2BpPrZqNZYPNqShWzcMLIuZ2Wfs=; b=efTZxwdHacuTTQEg
	PsgDr7HqIM5vtUPnAI+hnADNIl28ntO4dpPJSJEkagREUXDhM8JnVU6xyc8NtPEP
	jgkcbLKADrQe915V+pOOcRrmKGdO0ul2+CgOXUgqTqC/7YRYi/3OmU+u2IxKjfl8
	2jDbmDB/dIj4KFsBKKh3dW3cOpIj9ZueWXbva5RACru6Lx18l7rEKbPK3IhoHduA
	pnXh4V5K/dXkZRB1HU49fykNNJcTEc781p6lzz68PZkdK81xNw/61qvPi0uxtqwC
	At6tCN/BmU3RpwiYt8a3CFiP3FuxemuajLsTXBNxF1oL/vVJoEaDESPQjpdNzAdl
	32PHuw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw16an9p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 22:42:47 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so428334eec.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796942567; x=1797547367; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j/+Rq4QyhhFCzAUB2BpPrZqNZYPNqShWzcMLIuZ2Wfs=;
        b=K5YHtYBEOvPNM1EzDtVxKHv2AlSepkN6gZqEFzsBLINu/C+dQ80R5diRlxDdBE3gj1
         wh/1D6QEhHOPrr9XxMeJjx33EaPmXib52VzEghZxsqjwdtvJUIgKkY6fqQDjci8uxxOE
         67UKT8Fpjl5pwhRWkaG1Qz8POnxuDpTchxVEfGNdYOn8RG/M1Tg3lMmj4T1ct5ocxFaQ
         KbUL7tXIOmDHYkjPMxMB7Q+c0UXmcHV4JK8KxAQshXgckTvZV6c5NDQE9h80eZCdALEp
         YhI6BnrNEPT3uY/lBBnJwRRimKgjsh76MarNzyfHsv+3brjGeraK0K3O5DFkHporjKZm
         L7Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942567; x=1797547367;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j/+Rq4QyhhFCzAUB2BpPrZqNZYPNqShWzcMLIuZ2Wfs=;
        b=boA3czOAm3x0hYCi6hrWOYnwKZowQsSZBghAu+flHZ73TNlX9B6r/fIyzG/Ix8u2vq
         cvfp6cmsWVejuNACBZ5tQ0LrAVx2ke8vsYY6uwGsY7A6QwNp/5gXg+mCdU2LEEuwIbZF
         cuFHyJgf+1kXBVx6pqcNf5icYmUf+x37xfLnjoWZlz62WWIH8ua55Fzj0hE4TPTdO2jd
         ch96G+aSMJhAfs/D39qQCAJVLSb7tqJNkNZugUCKvsvBrzsxuzPEp8N+eKR8fHuvUT17
         ffHN3f8+g/hWsaUx2EoR4oXuJp5glOvLXpz/QZ/1P5xtdr2Vr2Q51SFP157k+d1mOUhi
         m31g==
X-Forwarded-Encrypted: i=1; AL+hErHab7H136ZpVE0i2LzhPh+7zaajyWnT2CDUyoaHVsDlql0NKtQKppbx5FL5J+HmjdTa1ppFAdv7NSvRBEYRJmQb@lists.infradead.org
X-Gm-Message-State: AB4q+uHk06MqEvsY5tQTGMwmXlUOFrRVRcR9V+J4Bf+cYLReGHK0JTH0
	pMp3qwA5WQNqZS/os0fvMLCmQUpvYW+cPGDJSKpJhZT0POuh0OFu4oK6TWs86Ju0FLunK5cEh+C
	+aaFTATtErZGj11X9Ng4HXbch0Rq1PfF1Ea8YneY29+p17FRz10aSgRQEXdhkaFMlogN0ajVmoO
	rWRw==
X-Gm-Gg: AZFdTZfEVcWj7xvzuPfX9vAbwbITAsv7wdM/XjN/skuwIP0n0EH/JIZ+juGlaWw6Gex
	sW6TlZRN9MHwhqufEzmpIlpLRjcyCXi1wpZZY2L7x2zLVHFOSZyHEz8oIoteIqtMDkQ8fpTEo/W
	pieLNpleI42Bi7z0VPlxVEJa0rK2LkFJhRTN62yxdWEH/R1Fkd+A7cPbtc0CjpHempDfydLQmbb
	DeAFdKtItD5t2YMFJui3Krxiw6on+36XtvHvk61EOKXqluWKtIJ58W008Sk0QMxLBXzPMvQJC5M
	3TuNlPvdE5VtzZkf85dmCqx1lrp49j32AJIH5BUu6xRvURDx8CaBtBE2ja3nuhe9B0mQADRYzkw
	ourWTZTN5fhzHd16Xen+5Yl4Bd/9Hs7A+8Vy7zI/HRV1N7ztQhB8Ilb9KUSbg2Arzp3Jn51k1cB
	MDe3iy7riFVk/ffWLV5w7+/N/WFPTxArs1F4SQtA==
X-Received: by 2002:a05:7300:8191:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-389e35db7damr632832eec.6.1796942566883;
        Thu, 10 Dec 2026 14:42:46 -0800 (PST)
X-Received: by 2002:a05:7300:8191:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-389e35db7damr632788eec.6.1796942566227;
        Thu, 10 Dec 2026 14:42:46 -0800 (PST)
Received: from [10.71.45.247] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46e6cd6sm1019291eec.25.2026.12.10.14.42.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:42:45 -0800 (PST)
Message-ID: <cbf026c1-899a-497a-8861-e0cdb9493c41@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:42:44 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 0/8] net: stmmac: Add support for the dcbnl
 interface
To: Daniel Thompson <daniel@riscstar.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        James Hilliard <james.hilliard1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Jakub Raczynski <j.raczynski@samsung.com>, netdev@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Alex Elder <elder@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        mohd.anwar@oss.qualcomm.com
References: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
 <1eab8ca2-d010-4312-bcf3-b5b674e669bf@bootlin.com>
 <axmEHndFqdMIrDTk@aspen.lan>
Content-Language: en-US
From: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>
In-Reply-To: <axmEHndFqdMIrDTk@aspen.lan>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5MCBTYWx0ZWRfX/DZsllgx/pt2
 pZ1UZW/5AQRAJ6uxll3BJnB+4CJ40Ke10ctoy8sz1apuXidKVtGMahhlxLVUpJKouPZTdSZGuCc
 bIvZw1Z9vwGT5lrxHYncSFl7CT/Kq98=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5MCBTYWx0ZWRfX1QhmiYbvZ8oE
 Nlc3vWLd7MmTW1r4YjOOVgeiv1fgSMYH1uGYKw221iXpP+Kcsp1tJ6m4IaPEbThEv7lnZkmLpXh
 W4g5s/b6aT+QL8nseaSmRliJsEQMSCGdL7zGNZR1yaZ7+GErVut1wKnQ/cNX1uyuJNBeV2NFXl7
 38yaE8bweraM1OHJiH4HHNg9B29enFFJyM9iRjot/cHkaf8qBHLpjKXK1tqETGYZDUeZatHDXMn
 hJH3s0K7MYgdGDCDs4WNSnKefrek3mJ8xskQTRFOkTjwhO4vLQcmiBgouMiihnXiGjr7JC+BmXz
 geXosrYg1m/Dl1618qEzqI8AGFSMejcNa+15q0m7NVRJ9hxbZP+92O7vo5wQUVYPRjYCMMC6OU/
 VJdf+Ijufz2QsapiP7siWApy0VRMjQKsMTiyaoAlVCKG+c+B2f4BBRbYWrH1KMEcN3isAdwf2KN
 PU3+ymVMjlxkaxgvJ7g==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1b2ae7 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MrQRnQ5VlPFXM1QLsK4A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: bS_RruEUlzWhK0K4tM7vc1TDAN6S_KuI
X-Proofpoint-ORIG-GUID: bS_RruEUlzWhK0K4tM7vc1TDAN6S_KuI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100090
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_144248_474600_A461BAEE 
X-CRM114-Status: GOOD (  30.46  )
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


On 12/9/2026 8:38 AM, Daniel Thompson wrote:
> On Wed, Dec 09, 2026 at 02:20:48PM +0100, Maxime Chevallier wrote:
>> Hi Daniel,
>>
>> + Sagar and Jakub R.
>>
>> On 12/9/26 13:18, Daniel Thompson wrote:
>>> This series provides support for the dcbnl interface. It is motivated
>>> by PFC. However since the PFC interfaces are not standalone a lot of
>>> additional infrastructure had to be added.
>>>
>>> As a result this patchset is larger than I'd like but I've arrange
>>> it to introduce things gradually. In fact I think it could be partially
>>> applied anywhere in the patchset and still offer some improvements
>>> (especially patch #1 which is bug fix for something queued for the next
>>> kernel).
>>>
>>> The first three patches are foundational fixes, although admitedly
>>> these fixes also make it easier to add dcbnl support on top. For
>>> these patches I hope the individual commit messages are sufficient
>>> to justify each change even if it was not laying foundations for
>>> the dcbnl code.
>> Thanks for this work :)
>>
>> It seems some of it conflicts a bit with Sagar's ongoing work on
>> multi-queue support :
>>
>> https://lore.kernel.org/r/20261124000415.4067701-1-sagar.cheluvegowda@oss.qualcomm.com
>>
>> Mainly it seems your series has assumptions on the 1:1 mapping between
>> the queues and TCs, but it also will likely conflict a lot.
>>
>> Sagar, do you plan to send a new iteration soon so that Daniel can base
>> his work on ? Or maybe Daniel you can pick these up ?
> Thanks for the heads up. I'll take a look at this work and see if I can
> see how best to align with it.
>
> Is that Sagar's patchset likely to move this kernel cycle or the next?

|Hi Daniel, Maxime, My multi-queue work is on hold while I sort out the queue-to-TC mapping on 25GMAC, so it won't make this cycle. Please don't wait for it. Whichever series lands first, the other can rebase. On the 1:1 queue/TC assumption Maxime mentioned: in patch 4 it is netdev_set_tc_queue(ndev, i, 1, i), the prio_tc[p] == queue comparisons and ets_cap = min(tx, rx queues). That is correct for everything upstream today. It stops holding once HDMA support for 25GMAC is added, where the netdev TX queue is a VDMA channel, the VDMA to TC map is a platform property, and several VDMAs can share a TC. On our board, for example, TC0 covers queues 0-3 and TC1 is queue 4. HDMA is not in the driver yet, so I don't think Daniel needs to solve this now. Maxime, would you prefer to: a) take the series as is, and I add the TC to queue mapping when the HDMA support goes in, or b) have Daniel keep that lookup behind a small helper now (identity for now), to make the later change smaller?
I'm fine with either. My preference is (a), unless (b) is nearly free. Regards, Sagar|



