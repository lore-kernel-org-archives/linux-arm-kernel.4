Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9D6606A339
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EP3c6YcD;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpyPWq6O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S8qobrJg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=; b=EP3c6YcD3Fe2l5
	l/ygJof+5MbgcCEDfTXaAwIgMp9flKFBflyxW4B2pe0GWGmLd8/oPFlp0lS88NEWiefmnSEkpNkUS
	dL8OkFUz7pjRw/oS/c5yut/VPDVlWfVU1ZapZ+kdsrACFMvnTUcaxelzV3IEK9uGQYcP3wfFkODhh
	bAv/OsC0B7+YskzTjWHBkJ6VgZIz2O1t6kh989J0ZDZWMcHjaUHvOHEvJszUrS4rHbR+PFG1p6iyu
	ti5geKE4o3xeBAVlzdSZE6p/DBbfLSwEo+qQX5k0BLWZ4NuhlBBvejtla82mUr4cDvqwSnD6hKZT5
	Vkc6FdTX5yGtr2zlP7jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2gr-00000001BXx-1b4F;
	Fri, 11 Dec 2026 15:37:45 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2gp-00000001BX2-0vdQ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:37:44 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvMhv026573
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 15:37:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=; b=cpyPWq6OzRocmPHm
	f8dOW0E6nnRaKjFfCVBCXNM0qD/lhmjpE+obxToGeLYSIiZTqQqmhK7RD65dlptF
	WC/BonX+duqKDVXil3HzBkFYGX/78utTEZQCAvrRa87YNmtPL6OEmL1MtnvnZVBM
	JX4KYdaYSReq+ngPWM1Iuy9/9EpP4r7WiZgdlIXD0rCjYOIfL9zoyQ/3gQFC/s9Z
	Lh4I9mLVwVNq4NkLhbrse3RISmMJbaB3EsrcI2r7mvYdNWXYbabQhr6oSPUA3PjG
	t7H//+phanLXf2zGGSc+o2S2U/dx1j6AmhCViLSRZFzJxYw15pngLACee3vV6MRf
	9skjew==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbb4q8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 15:37:42 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso885400a91.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 07:37:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003462; cv=none;
        d=google.com; s=arc-20260327;
        b=OqtSIx4EaOPdBgdMUPJCFkeuADUGHGL2d2Qa/KIiu32sgiglEAD1O8AndTOT/vHPQ7
         g0aVEGlBJRAIvDWl0RlZD4GdQdsGDH0FSZbB/bki9TY1QhbLp48pSImEIYvXiVZHGOYP
         rEctVbAPDXPzCqvjTY3V/wPHEAvIIgpt1T/XC4pKNzNrufWIfE5Eji5k2PmqVZ47iQny
         fMMGBaCRI7pXmairPcvgtTeIa8WLLvFYQhQ5cZwN3t8aQ3iwLnRYpG61MoJiMrC3dURp
         8bAgQyX/2r79w9UNaNVZlpbaJBxt7QKU2zG1dkKYgyryteeZgD8T8YFSW1U38u+SHIO/
         4nJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
        fh=MvYpVDSuqBH9tXqUVPRnvSFkUnJsp/3BgkACT4QkvnU=;
        b=n9AFSbnPLEqNAve+F5D6/bEm7PsPQqRakZTwnSOSOOr2XVDA9CfCtWgtE0F7YsUD7D
         2gPMemxV5PVkVDrB4uAFuQNeZ4PWEdHpw3bKVT9lLj9W8gXJJPztlEGhJmntpy8zU+Wi
         HIg04Stagi76MD/8Jzd2JaloS8ufMsmrkH6EybQ6RUu68yfTn8R+h4OSMmlm5wLnoqn9
         JqFjWIgnfAG9FXdNRZRrGYH8+IJzHLL2Xtel2D8L+BKylwdvZ83XOLimRv217G+3XskB
         FGyQbe8bSp/TUTh9+QPIAghb2bMBoB91Webw7AuqWC0B2A7rxAEPVXUVhVRHJVkuZ32T
         dstA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003462; x=1797608262; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
        b=S8qobrJglwdPb2U2FNfSxp8SSacG5fpjCsyWzrd2ism0S+KcTAan8F1He6ZTUIl4RD
         2vmGeoAXV4IYQFaGXXIShj1QyDj5yCnTxCLCbniomjjO2vzHqWYeRcbboPz1HAqLMJyp
         Y6RrhYe9tB7x68XsclI1i+c/q5QqxXlbHfRkB9NYx0BIsLE5OjJycP3uYkIe7/7o4v1K
         /1G5ZvhvpX45460bK+6mUuj7hNcm8sHj9ZwCFRtGPsYh3BYLB0hmEX57mSa//RGnrAER
         57K8oe29EPsaUIqWVq73fFiKgp0Wf2PPfq6/akOS8F+Vw8ETQEMCQjT4lulkrd8Zohns
         YSgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003462; x=1797608262;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
        b=Jpm248lSFBE/3k36KmWwElkYXDy2zH/OusNQUPFhbTMxkI5NMjZdoME0+5RSBX1Ih4
         l8bKYvhC3KBgbhpOSPMzsx/leKH/UD4naBrRCWj7FchxnnSIDew2AlKnwLj8k/FGQGpe
         H7fUX4TG7W+rn1lTIlZ2ky1WMemSE8Up8GFJcR9pAq2jx3/FdOA7G+ZAjmtIQPtn4K0C
         564D9lnJk+iQ7py9PPTHflvE0di87ckWAIxEOe7Ttd+7RkmFoF+INIWUoW+lbYfm07yb
         KoiCbNhLFuDE24xnWjQhp9aZ8owR1xkxgsqf96qY+HecIfDVqnKs7IgDK2xeBQdHV6bc
         Cjbg==
X-Forwarded-Encrypted: i=1; AL+hErFxtR1t7GsUy5uB00r4xUjJ5tfElbZl/VJ+9fJ8Dz9Z4tcRcr2Nwk1s6ldnczlFMUlqKmZYn1BkP8hhCECgctur@lists.infradead.org
X-Gm-Message-State: AB4q+uES5+lzzxyw1EqUtAVju9uBdauWrOY56/ICMr+vpBBupFVNyu0q
	vT5hfP7n+oO9BxC6wM3Gl/kUojK/kB8zcEG373IDvylxRuVWtlP7Y+CsCk4nnGJP6z/Ok/hiTLM
	2QSfo9uvzsP6s9O94LDFcO38X+R2ONTlsnb/+RFmhojDTjVK2Qjxaj2xDI6y1Kkrr9yfEnJ8CZ+
	GApUpnH3naI0HrIFhlRpssdlasTAqEb8zGxjfT2PEvmH3gwMtGanYb
X-Gm-Gg: AZFdTZdblyjPZrEKLHfv56WKAtsUuB8PASx4tCjfjedjNLVQ4P3IGlhiy6CA0IU/iW3
	2GCaTjvsOR5Oh71caR51PtYSeGn3bSeTgvQK9kGGf6TOeLOMWQ+O+YZfNKaPY4MDcDkmvz3FCId
	p8h5uXX/tA1iiQGO5OXJO4EIVSSc2JbRmfCpoLgVEnLfy0RsOanCQMu2Q9mMRF0fdmyPCL
X-Received: by 2002:a17:90b:58f0:b0:3ac:9176:e837 with SMTP id 98e67ed59e1d1-3b8ba8527efmr2584138a91.50.1797003461712;
        Fri, 11 Dec 2026 07:37:41 -0800 (PST)
X-Received: by 2002:a17:90b:58f0:b0:3ac:9176:e837 with SMTP id
 98e67ed59e1d1-3b8ba8527efmr2584096a91.50.1797003461242; Fri, 11 Dec 2026
 07:37:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
 <20261211090722.GH49569@kernel.org> <CAPx+jO_QBusehuKJ8WJHxBZwHLW-ev+41SQkUTToF-UsbfTBgQ@mail.gmail.com>
 <CAD++jLkAAPt5Zjc8FjaFrKwVXmo-GfsK_5gJpT0PeUPwMqs5DA@mail.gmail.com>
In-Reply-To: <CAD++jLkAAPt5Zjc8FjaFrKwVXmo-GfsK_5gJpT0PeUPwMqs5DA@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:37:29 +0100
X-Gm-Features: Aa3M54pyy00VIG7Y2cKn9TuzNCWjxpPZGp1q9qAG1GTSkrMOyi6ZdcQPE69UbO8
Message-ID: <CAPx+jO8yNPnn3CHRj-+_FeSivOk44Vd-DEzgTE9P98vAKRaxMw@mail.gmail.com>
Subject: Re: [GIT PULL] Immutable branch between MFD, Clk, HWMON, PM Domain
 and Reset due for the v7.5 merge window
To: Linus Walleij <linusw@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        William Zhang <william.zhang@broadcom.com>,
        Anand Gore <anand.gore@broadcom.com>,
        Kursad Oney <kursad.oney@broadcom.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Rafal Milecki <rafal@milecki.pl>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Guenter Roeck <linux@roeck-us.net>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
        Ulf Hansson <ulfh@kernel.org>,
        Benjamin Larsson <benjamin.larsson@genexis.eu>, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-clk@vger.kernel.org, linux-hwmon@vger.kernel.org,
        linux-pm@vger.kernel.org, Brian Masney <masneyb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: ximAoSdvHpHMJr-u9VKguODBb3c4P53a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX3BJYecs47EX1
 HrDN10Z2nptoFvhdHAjbo30tvAXCahbtkea4dv4NH0h060Keyr5iQHdtm8UD7saunMCc0Y6j7p2
 IpzrTd07lXLPTkAb7LsznaF0T7pwwzY8rNFbyhWkEMp3LlEKoa+sMtW7dXE0BZHr4VXCtGHBBfM
 8x8F9o9x2tLiz365U2XMbgFUTQi/1Oq8mUSJyvenoD1ZJL+4PdJGdqOGhxPgEWNhTbwi7nOc3G+
 KtyLjVpfhXoFpsi5ogNN2Jub50bKAOmYmkY39gQw544luYsmxhu3AQZuVwvBt+YozWShdDn7D85
 2y7e26L6aJuGMNJxh9wA9KRTpLw3XHZxP+Vte9zSfaj+Xa3xFFHHpzqVKBmd6TRkSogMp6indMp
 7XsPTuStHVHk4pZm7i7VCCVFmMFB8hZjHBfSs+CggGhVQ7UJBMi1ojbKqvK70HNNNc0LJx/dqeb
 X5YASCXOFAMYfAZeUJw==
X-Proofpoint-GUID: ximAoSdvHpHMJr-u9VKguODBb3c4P53a
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c18c6 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Bg_4OAC9WBOiayZL:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=YbCnAuTVVcHcSjRvd2IA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX/Uym8Zo/dRmj
 nL0QES0qSNExeEvT27kkhpAcn7+ybUd0EPey1iLDbXDfR6pJw4ACN+w1I6Gslk+souVtgjGyQQH
 oTVDLUn+38LkJt1AnqFMofGpAMJdM/4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110062
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_073743_505735_1B43011A 
X-CRM114-Status: GOOD (  26.97  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 2:16=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Fri, Dec 11, 2026 at 12:29=E2=80=AFPM Ulf Hansson
> <ulf.hansson@oss.qualcomm.com> wrote:
>
> > Alright, so it looks like you decided to pick up the bcm pmdomain
> > changes as well. I still don't have anything queued for that, so this
> > should be fine as is.
> >
> > Rather than pulling this, I will just defer to queue anything for the
> > bcm pmdomain until the next release cycle, to make sure we prevent
> > conflicts.
>
> The driver is pretty simplistic so I don't foresee any urgent fixes
> for it this year.

With AI, I'm sure one can find something. :-)

>
> Maybe this was the first MFD driver with a power domain cell?

We have more I think, but usually it's better suited to use an
auxiliary device/bus, at least if it's the same device node that is
being shared.

>
> I'm kind of used to Lee's large-ish immutable branches since there
> are often GPIO and pin control in the MFDs. If I see conflicts or
> new development I just take a deep breath and pull it all in and
> put some fixes on top.

To me it is case by case, depending on how much there is going on for
the driver in question. If much, it's better to get an immutable
branch with only the minimal dependent parts.

>
> The only problem is that all the other commits from that branch
> end up in my shortlog in the pull request to Torvalds, but I usually
> just write that in my pull request letter and that's fine.
>
> Yours,
> Linus Walleij

Kind regards
Uffe

