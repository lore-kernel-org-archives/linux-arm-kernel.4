Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7322606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 20:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VSv3E8F9;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pgjcyJnr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CbkKLVJv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nk3nCvwCPyrVVwuFQprZVUjWcr9JqzFiBEUth8gA6Sc=; b=VSv3E8F9zZK4QS
	P859zubj+mECLsltjRFuL8PrS4byIOVKHmWLc9GKIAhw3RA47iqfFGJ9M79aarslieupdVlwfpjai
	LeRM4zzHd7Heu9vhLrQyslj2JC0rxUmXvIWk5ZSaQVYCenW2ppYrERtpJrtZtlYmWWInQIlQL7nq1
	wmlfp0pa35luxDgMw1Y+w0PpcpLuw0s4680QbNf86Koz19KTkLMd7QGVJGFBOoOA9rUTwJ77BfQBl
	eY3RauIzz56xCcq+SSEd+HCusSvpzEz3pwHtdS8J8jRVkdPLoM1QlAcmzK3l/jEym1W0RjQljQD9y
	15Aj01Z+YsSkONbvfHww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYU9W-00000009IZO-2auy;
	Tue, 01 Dec 2026 20:08:38 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYU9T-00000009IYp-3OMe
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 20:08:37 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1J1SOJ820372
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 20:08:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nk3nCvwCPyrVVwuFQprZVUjWcr9JqzFiBEUth8gA6Sc=; b=pgjcyJnr6acQqt8l
	wCQFa9EWNVGgVm/Fvy4Koea0T44rEvZU/rC/0jS4caKhhLTC2SMo0Ct3ydJpQrfa
	0Pn33nII6stLXyCk7xYTZAWfWAgBUhXKfmi0FyvS+95os6oDDQ8ZpCpmRW018BvG
	dYrxp73eVx20NRWZQCjolYAwrAE+Ftl6Aw9OVykuewtewjksHRPIO4ECWuGMVlPJ
	Bwi7ftjkROOFH9R0oB/d45HzsuZZq4I6JerEgp66Xccu82hOv4gDZeAihhnTO9IA
	C44SNkg+uL3QrqE7AVgSlGWeraXoBz5MHsGP+mbpSXZQOEH6tyX3a/cIw1TBj18Y
	kXjDbA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng337h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 20:08:35 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b592e9841bso11418382c88.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 12:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796155714; x=1796760514; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nk3nCvwCPyrVVwuFQprZVUjWcr9JqzFiBEUth8gA6Sc=;
        b=CbkKLVJvTt2M8ewcWl//vNG9J1lncVhFc7IthzWqBowG+c0ZWV7ODpWqdaZK+S/7Wc
         QjTq6s+QpOip3kGSMbvscXVX8AkTv9pNFwcXj/rTuZM+g+cZqSNn9yiwKqO1wVOnIshA
         OmCvvfwpzCO9zEhArkXqShD4ISElxEYeGyj8pLo3LPKSLJvGTWp32bEIW7ZS0GdrL9tB
         bmEir+XTs3o7hixbOZ8np4LrX/OCpNwiNNpIsKuA6YjCB97D0Uu4iT0ujhkgBmVVj+/i
         UPVEYp5T9Xm09ahcVnHRilBdbZVwCp2Dlw+A9LfALZfCe94/xP8V5ZxBFz0YlfmEUH7k
         DxZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155714; x=1796760514;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nk3nCvwCPyrVVwuFQprZVUjWcr9JqzFiBEUth8gA6Sc=;
        b=b28/UPdihTipC6kHpCxqVwVg40bdjKnO7IhUJTfIRdSwBKDfzcL7D7YTonaCxhfUIR
         jT3qsONUL7r0O6j/oqbGikC9UD4jjeoaw13B4UuDn9qdBu1ICgZj7UXcS/lUuyV0RaMb
         sl6OOs3bETlsLq98XfDTeCyZ+5FRSIsKgI01SMCmDfrmuZbz6fzgE6cyww9p99wH/L4t
         g3vY0PhyWGUxpq+oZr6daNYMF8lLNAhT/s7KnWc9/gw3FXmYl4W8iKrT3cx4iziE9xrn
         H+yA+hW41u2S93GPNiC5mHZB9c61P1yCa1UhQhY4PYuV7iLNjFTSA7b+IvmMhlJ92qJZ
         eqhA==
X-Forwarded-Encrypted: i=1; AL+hErHGp6UdOJAxoajERFyZJp4Oj4J3Mr6Ao72a9p685IW7amT0fQ9lOOykarmpnqpm9qcFRgy84Mpcsx73c10fSjAX@lists.infradead.org
X-Gm-Message-State: APuU4Z9rfxqlF4kbhJoXZw0sonhA1Q0PtFxDj2c0G5C/3eauBUl0U8AG
	z6D891gJlP8SGjVsUpjqUbW2VDlXIf//Kts38uAaciBStddKmHaRaZ+81SFFDwK9q6McZv/iLMd
	xAhY/4Mm0w9bZW0zgQ0sWl+xlTlBcvZDRWYlbxRYxIr3RC95cxqeV/w6j3B1oJfuvt8Bf3Qf6uv
	jWaw==
X-Gm-Gg: AZFdTZcvRRC8oODhnbmLWIGGX3E5F6JFxtqQ1xasY2eh60LnpAe9evZmcwg0D6C8irx
	HKj+U6HvpMmKYVkm+1/e/RQEm09yXS9Lfu1rihsrkhxvV3eyUiw6O/XbMT7hzySS8bHmOM2Ksfk
	odDXQkIINZfPaGbvh3Y02Mow5N5aBI4r30lQNvKBkYsik2fFRHpCgeakWyptMmqdbSyJksPUctB
	SQ687Fg7KE9QBmvkMPQMWdY8HAqPeFKnYsy4GTHrIoP6Zy95Rv6pXzSO/YuNS+S9ua75KjBSTk9
	YB0hMWu6cVZZZFnCIHJJgTV0qsbrFOxlJbDoRfH5D6e0Do2wTWNn639MVGOYKT0wBKau+3Ww+TP
	abUbbmQ+CMaGEdxO6aainbTGBbJ1dSzLH1sX4k72kLMi8iSc1N5S16Vkil3LyV0YUKT11zyJhmv
	83fM/9QdWGmar8/Ma0/ugmc+dl/uqIDFuHZUtg
X-Received: by 2002:a05:701b:2504:b0:1b5:b252:cd68 with SMTP id a92af1059eb24-1b5b252cfe1mr7522266c88.15.1796155714327;
        Tue, 01 Dec 2026 12:08:34 -0800 (PST)
X-Received: by 2002:a05:701b:2504:b0:1b5:b252:cd68 with SMTP id a92af1059eb24-1b5b252cfe1mr7522251c88.15.1796155713803;
        Tue, 01 Dec 2026 12:08:33 -0800 (PST)
Received: from [10.71.45.247] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm79555087c88.11.2026.12.01.12.08.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 12:08:33 -0800 (PST)
Message-ID: <298724c9-749a-46b7-94ae-4896d1df4609@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:08:31 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2 1/3] net: stmmac: separate the TC count from
 the queue count on XGMAC
To: netdev-bot+sashiko@kernel.org
Cc: j.raczynski@samsung.com, maxime.chevallier@bootlin.com,
        andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
        alexandre.torgue@foss.st.com, netdev@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, cs0617.lee@samsung.com,
        k.domagalski@samsung.com, k.tegowski@samsung.com,
        abhishek.chauhan@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        sarosh.hasan@oss.qualcomm.com, hongmei.xu@oss.qualcomm.com
References: <20261124000415.4067701-2-sagar.cheluvegowda@oss.qualcomm.com>
 <179556536060.3135.11757028491068273686@kernel.org>
Content-Language: en-US
From: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>
In-Reply-To: <179556536060.3135.11757028491068273686@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: deuyFzCsD5IKxIhVTUC_oyCc0f3AyRTM
X-Proofpoint-GUID: deuyFzCsD5IKxIhVTUC_oyCc0f3AyRTM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4MCBTYWx0ZWRfX6e0DvsyFNdBZ
 84ywyJW600Kv+4IULZuued6t0xDpiK59dNcPx+XqKMSc58JOsJVs82hevVuSaF9oURwSfEmrZMY
 sCZ6/HMWpraCjc97WhjHVtDh/CqdjX903UjrrILVds5pBwlyyvBzied4tur/kWxii9E96QHiDBy
 XXCYNbXEcamH3JUux0BisIxTob00I8iBcqI4NuY2El+yl6Nd4vYtEWyxRQZuraS9abwDoBLDm75
 vK1UpZFPqMRL3T4zVOHqSxi6STd+DbG/P5YterAaV8fno8eRvfR7Z5KMIuURzU0xln5dEnXKlTu
 MY0gWAhpEQyZ8J2+vHot4eVsWqIGhZUB9k6WIC5/OB76jdeuJkXQIThoAZctoFsru13FkhfIIvb
 8h0Kkk86OZuKwHffHJpKpPCW8EitCN8fP3arSmKaPdvfuPKCkN405LQkOrMzo0Mr7MeChr+OZ2l
 HFqJdG1A0OHBF/BBc2Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4MCBTYWx0ZWRfX56D+3nPQmKer
 +doMz7E+J/wC0GBnSqmNbzGPGdFWPtivA5KNslyMGmFEHJOU3L+6eZr1rLGERWE+RkUs8yb/NvA
 YX67W7zDSL2k2ACZSaHxW+y/dTREO5g=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0f2943 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=Q-fNiiVtAAAA:8 a=4RCeGqM3aLfek5yyp6AA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010080
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_120835_876865_15A53307 
X-CRM114-Status: GOOD (  21.97  )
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


On 11/24/2026 4:09 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 · High: 2 · Medium: 1 · Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [High] The patch limits the CBS replay in stmmac_configure_cbs()
>   (stmmac_main.c:3560) to stmmac_num_tc().
> - [High] The patch limits stmmac_mac_config_tx_queues_prio()
>   (stmmac_main.c:3622) to stmmac_num_tc() because TC_PRTY (PSTC) is per…
> - [Medium] The patch is meant to stop the driver assuming one TC per
>   queue on XGMAC, but the register that actually assigns a queue to a TC…
>
Hi,

Thanks for the reviews of all three patches. I went through the Medium
and High findings against the code and agree with them. This one reply
covers the reviews of 1/3, 2/3 and 3/3.
They share a single root cause: on this hardware there can be more
queues than traffic classes (for example 12 queues and 8 TCs), while the
driver assumes that queue N is TC N. Raising the queue macros in 3/3
exposes that assumption in the CBS, mqprio, TC priority and queue to TC
map code.

CBS shows it most clearly. The shaper parameters (send and idle slope,
high and low credit) are written to per-TC registers, while the queue
mode (AVB or DCB) is a per-queue setting. With more queues than TCs,
several queues can end up on the same TC. The user names a queue in the
cbs qdisc, so the driver has to work out from that which TC owns the
shaper registers to program, and which of the queues that share the TC
have to be switched to AVB mode. Today the driver only has the
identity mapping (queue N is TC N), so it can program a queue's TC
correctly only when the queue number is below the TC count. Beyond that
it would write TC registers that do not exist.

Fixing this properly needs a defined mapping from queues to TCs. On
Hyper-DMA (DW25GMAC) parts, virtual DMA channels, physical DMA channels
and traffic classes are separate objects that are mapped by the
platform, and several channels can share one TC. The Hyper-DMA support
in the BCM8958x series from Broadcom (v9) uses a 1:1 mapping, so it does
not cover that case:

  https://lore.kernel.org/netdev/20260402213629.1996133-1-jitendra.vegiraju@broadcom.com/

Rejecting only what does not fit would add checks that get replaced once
a mapping exists, and the series would stay half done. So I am not
going to respin it as it stands. I will rework the series with the
queue to TC mapping designed in, fold in the smaller items from the
reviews and repost.

pw-bot: cr

Regards,
Sagar


