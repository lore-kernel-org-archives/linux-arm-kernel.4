Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05259606A686
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 02:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EEVdwUe0;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ICeEwAlS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UeK/8Y1l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9AjneztVTzdwJMTop1GLTGXfHeYPQB7YlgwFSifTgLY=; b=EEVdwUe0S6bFBo
	XmTJ7jLhSKFIdSUBKX11JUA1WCvRYv/iKiHGfBrvX1+FEhBqaB3zG5JVgBgYxOTINIMHMsImApW6N
	qVy2pnH3ufd/RjDm2PnryEkM+pg2HOMtm7H2dXwLVfVHaObT89a5xCXm8QUWLthzn/OM3X66a7otz
	+6FPzISrxNXLKU0E63PiDI3Q/2x1kB54jSzobEFHiVZKVSzsL3Yed2m0V0+c61HweAeze6cVkE83C
	f7OY0f5NIVoviFQTB8W8SFD5uWZ9AUh+uFniSEtL/C7jGJT80bb+tYejaKAVO5nI7INhrEsYwu63J
	xJoMzbo6eWjnJdbYPHYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xal0j-00000007z7d-0MXP;
	Tue, 08 Dec 2026 02:32:57 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xal0f-00000007z7D-3Rlj
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 02:32:55 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDOS9956263
	for <linux-arm-kernel@lists.infradead.org>; Tue, 8 Dec 2026 02:32:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9AjneztVTzdwJMTop1GLTGXfHeYPQB7YlgwFSifTgLY=; b=ICeEwAlSBo0x1UMM
	7YuOZK/C6exXsPcNU99y3xz5eeTFHyHBrVTA3YKnKhw9LqLggBgomj4aY8Iq7H0C
	4qTInf+AuicPLrJNLdKMkw7n70BigDnqeXdnZ0cVau0P0LUFtghjeG3ISDrxqNYk
	i8sHxcfKatVWBCQNYs5s8C3XPuEHExYFOZ39TiyOPmXjee6le1vQqVRfkQzAI0b+
	Odi/ciRQw6Ju52p5dUI79aD2T3Cwjv4oF5EFb7B/r+3jDKgfDzgC/Sa1uTYSTFo7
	faJkAqI4/Ozf4pNBA78dSQYst6v2AnnHG6MquoDRLEqUOaoF9LIYSv502Z/NQbz8
	szoosA==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcrxfm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 02:32:52 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67e05bd44faso5965316d50.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 18:32:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796697172; cv=none;
        d=google.com; s=arc-20260327;
        b=fWrosWTVbx/rmG25g4zuGSFvOlN3K9/7e9jl6mDEXck0YFt06WerarEODOq6voVeA9
         J+dMsKHUdnT2mLZpm76MB80u49uZEXav0BNopDGxOYZfAGYs9/BePFis2BG4VDfe267v
         aeceOP8iyE3KAee+zcEm5vgoWiVltW6voiPvUpNlA1AmIxZRpDKB3fs19ozOzbL0Otrg
         uGSFPL3qYorMRaa5SUVaM2x8Qdez+/DYsAa9UuXst6rkInK6G/STBYBoKcskvALWc/YD
         UxYiae3/BL3QBBe48Fs9eGajVo3xictodT+hLdedxPPsRZ+pa0eWTiD329c7JpqJgMV9
         W5wA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9AjneztVTzdwJMTop1GLTGXfHeYPQB7YlgwFSifTgLY=;
        fh=bXpnLO+lZ4KDluEsF1UHomRBMDXIvTFcsvh2g/U6bM0=;
        b=KVttN/QD1c/Qpuw7zRrxnPZGYRTgKbgvdySUTMgOa3kmGI2NkNlukz9EvbW2FPldcK
         Y+vl3ndQDwg6gG53E2mpI1Q5UVdVDYZf+0eh3oovjnbilQcbSv5it2gDDF0UTaHQdKpd
         jyxgBsHT0aVTMudyx9g5IMlRo/GHPWodYqRq4flnRp8quA6ptAQeCoe13LwVCK0tblhP
         wFtQJBNIMD31J/ft45MoCtGt0GFkMGSMv3WoN2XUJ28RNczdBxv7XRRLpP0qIDetA22i
         cz+xL//FVpBURcpzq+6iVg85xqPiWa2CoiSkLXTXRuyNiKOmramVNqcJhAM5/tPbFLKi
         11Bw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796697172; x=1797301972; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9AjneztVTzdwJMTop1GLTGXfHeYPQB7YlgwFSifTgLY=;
        b=UeK/8Y1lg7rKWEWieZh9WgNELmJMFpUtnHyh8R3U5ePE/TgjWKbk29sB71psOvs1CB
         pA7oJkc6Dh/FGaY7QwkOA1S0rbikyWw6n6AlTi6K7HWa9qdYvTbRJ7Vv33xL9DEILhaT
         jZdvUdkT1E73r5vCVPT1d6gmQrgTj/cKjquca0KMUfdbnHjQtiyS80T7Z1NrwbR+Uf8+
         lb6202afCh4ixpeFdWy/e8rcFq8fttZ7QbgD74KZQVrLnyzngL3EEmWbpHtwTDTfN3Dn
         1p78r7P4YkwO5NR8vphqudfTR7hQYaPkQVodieIb3Ke+jPT59o+2Rxx0vIKevkm+Uovk
         2yCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796697172; x=1797301972;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9AjneztVTzdwJMTop1GLTGXfHeYPQB7YlgwFSifTgLY=;
        b=a2tHGeILSa4Op80yfTJFDXWXx6Xz+D5nDoD+GmOHhmD6W8mrRMjhWoPg+qJUwjW4H4
         HRbX39PnFCNYrfFcP36ElZifPT12zNUgYzdQNy5FbHOX0IlQ2qfAXeJ0X39Ab6TkdRwG
         hEjQBYxx/wBHQUxEhe1AIdyRAqVsZulB7DT0kuglW7WC7GgurdgxSk4TElrWXWhYoNEy
         ToNGmgQtJqTB/KtKWzdHkzG31nrIy8s2QcxBgwRwZgwU9RO8570gH5UWVSv9yUefpPTa
         P7OsFH05QLAtuKWcwAwT2pKIuzgkKH48c68/tjYzr32Wj0sr7w8TOLcG3MPW5+RS31IC
         GxwQ==
X-Forwarded-Encrypted: i=1; AL+hErFstBNASnCgpeOQKe/vjvo1ubqO73xFEuZGcGT1bOveuR6suO5tNX242elCUqgMSu7GPC+Hjk3OA/HaO73aHid2@lists.infradead.org
X-Gm-Message-State: AB4q+uGf1l3wZJ8WcO0jzLhgQXPC5yaO7Yxpqo9OEfgCpGFTAsCUGMjA
	gmBvDilgM7YRxqHMVGcn9EJQggdWbW86Ng8dVGLzW8dxuS7pIhtDdcwibZSB80dkAV4hxQqUNMJ
	HRJijLYtOlmKHAJQyVUn2xHIbn2a91cwMW+GqlcTdsBF19Hdf6qVCKabpEFzatMtxoCGiNSsgut
	omXUd6DWETVapjdzN3vpjZTgoVuEZnutjJoebGr/fDpmDj5BnfvY+n
X-Gm-Gg: AZFdTZeJYdgUKhNCr0R8baErl7YG/+dOdaRb8ClJWe2CHgintWtQQ6v9EBiIy067t2r
	xKoICzYavFomkjCHm61GClRXahCqtcEkPnjHGMbA7UZAWIqkrU514cWjWKI4ry130+qU5IeLHxG
	TQFnArmSO5VhhZcMGU+J/YNX6/ebJiqimo5xKW6T5uhZc3Mc6wPaphrKJJ1w==
X-Received: by 2002:a05:690e:1508:b0:67d:b0df:9090 with SMTP id 956f58d0204a3-67f7244c606mr4174088d50.93.1796697171996;
        Mon, 07 Dec 2026 18:32:51 -0800 (PST)
X-Received: by 2002:a05:690e:1508:b0:67d:b0df:9090 with SMTP id
 956f58d0204a3-67f7244c606mr4174068d50.93.1796697171507; Mon, 07 Dec 2026
 18:32:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com> <179664591192.3307.9932457537290365759@kernel.org>
In-Reply-To: <179664591192.3307.9932457537290365759@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 10:32:40 +0800
X-Gm-Features: Aa3M54o7-9odkulgQrKmR8C4bFcB42ajkxj267otww2p6vl2XPAup_63B87eITw
Message-ID: <CAPTcHHScMvdevHmj0iRavm3Fs754HLcd41oEJ7rhNJ9EyEtszw@mail.gmail.com>
Subject: Re: [PATCH net 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
To: netdev-bot+sinfo@kernel.org
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b176c54 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=5gh2P14Abs8el6nbJ3QA:9
 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-ORIG-GUID: 5gtXnDG-x7MtQT-WqO8Orr1nH5Mn4xVf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAwOSBTYWx0ZWRfX6FUAvxLwjjZ8
 G/u2D7NOI4lNtjT7pEDJiBbcSN7WI8+EbUHN8fSSt+UFiPOXru/icG2DSKwSUpqd67HiHVnQrzz
 1cDgXTpw/kuPjtE/z6oqE+JYdPGlQpFyEgJynTK/RYmUDp3lzNvrRyTbZ4iWINIkZuJ3t38wiv0
 4jQZxKRJp1KyQgoeEnoomQVldFRrLVkDXYgSH6vcvtE5Wd0xK+S5Nm0yYkX/4+0sqsrtDXSuDUN
 Ujg/61WXjOdmjb9p3yWuNqKAxT7pDjuMwmCKXbD8lXlsBbiFWnEoFpt5IQKao16UNIlT1sytRWo
 nVuHSWATfPOTnljsX1Gb84dFEkJp/43Mwma7REYZGAI0dAZoeGMKXZq2bRtqiwkmZZS8YcvYthC
 2pLuTTtEvQLRLL9kJfQ2RpIkuQBziNCe6MAxOPWLTOru6OM0XfGx0syrCIVhvdpskvTOQO3VRM/
 oV9zgOkvM+eptmbcJZQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAwOSBTYWx0ZWRfXxEpay/p2WY6S
 qiqkYTyvZvUgiilLhij4ectpI3zTS20qC/XHDL0fcOdKUcnwMnfuigejFV1R5IymBdS3c73Aq3e
 SHk99ZSH4jSNbxpTs8Jk6TAK3a9cN7Q=
X-Proofpoint-GUID: 5gtXnDG-x7MtQT-WqO8Orr1nH5Mn4xVf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080009
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_183253_999518_FC5A5161 
X-CRM114-Status: GOOD (  22.79  )
X-Spam-Score: -1.5 (-)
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 8:18=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

This change was tested on qualcomm SA8797 soc, the issue is a random
issue, it can be reproduced in 1 out of 500 power cycle loop.
With this fix, 1000 loops passed.

Best Regards,
Hongmei Xu

